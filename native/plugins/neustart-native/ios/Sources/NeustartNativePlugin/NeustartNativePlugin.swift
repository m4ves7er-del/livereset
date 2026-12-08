import Foundation
import UIKit
import HealthKit
import UserNotifications
import Capacitor

/// Neustart 66 – native Brücke: Apple Health lesen/schreiben, lokale Erinnerungen, App-Badge, Haptik.
@objc(NeustartNativePlugin)
public class NeustartNativePlugin: CAPPlugin, CAPBridgedPlugin {
    public let identifier = "NeustartNativePlugin"
    public let jsName = "NeustartNative"
    public let pluginMethods: [CAPPluginMethod] = [
        CAPPluginMethod(name: "healthAvailable", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "healthAuthorize", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "healthRead", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "healthSaveMindful", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "notifyPermission", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "notifySchedule", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "notifyOne", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "notifyCancel", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "setBadge", returnType: CAPPluginReturnPromise),
        CAPPluginMethod(name: "haptic", returnType: CAPPluginReturnPromise)
    ]

    private let store = HKHealthStore()

    // MARK: - Apple Health

    private func readTypes() -> Set<HKObjectType> {
        var s = Set<HKObjectType>()
        let q: [HKQuantityTypeIdentifier] = [.stepCount, .activeEnergyBurned, .appleExerciseTime]
        for id in q { if let t = HKObjectType.quantityType(forIdentifier: id) { s.insert(t) } }
        if let t = HKObjectType.categoryType(forIdentifier: .sleepAnalysis) { s.insert(t) }
        if let t = HKObjectType.categoryType(forIdentifier: .mindfulSession) { s.insert(t) }
        s.insert(HKObjectType.workoutType())
        return s
    }

    private func writeTypes() -> Set<HKSampleType> {
        var s = Set<HKSampleType>()
        if let t = HKObjectType.categoryType(forIdentifier: .mindfulSession) { s.insert(t) }
        return s
    }

    @objc func healthAvailable(_ call: CAPPluginCall) {
        call.resolve(["available": HKHealthStore.isHealthDataAvailable()])
    }

    @objc func healthAuthorize(_ call: CAPPluginCall) {
        guard HKHealthStore.isHealthDataAvailable() else {
            call.reject("Apple Health ist auf diesem Gerät nicht verfügbar.")
            return
        }
        store.requestAuthorization(toShare: writeTypes(), read: readTypes()) { ok, err in
            if let err = err {
                call.reject(err.localizedDescription)
                return
            }
            call.resolve(["granted": ok])
        }
    }

    private func dayStart(_ s: String) -> Date? {
        let f = DateFormatter()
        f.calendar = Calendar(identifier: .gregorian)
        f.locale = Locale(identifier: "en_US_POSIX")
        f.timeZone = TimeZone.current
        f.dateFormat = "yyyy-MM-dd"
        guard let d = f.date(from: s) else { return nil }
        return Calendar.current.startOfDay(for: d)
    }

    private func sumQuantity(_ id: HKQuantityTypeIdentifier, _ unit: HKUnit, _ start: Date, _ end: Date,
                             _ done: @escaping (Double?) -> Void) {
        guard let type = HKQuantityType.quantityType(forIdentifier: id) else { done(nil); return }
        let pred = HKQuery.predicateForSamples(withStart: start, end: end, options: .strictStartDate)
        let q = HKStatisticsQuery(quantityType: type, quantitySamplePredicate: pred, options: .cumulativeSum) { _, res, _ in
            done(res?.sumQuantity()?.doubleValue(for: unit))
        }
        store.execute(q)
    }

    /// Summe der Dauer aller passenden Einträge, Überschneidungen (z. B. iPhone + Uhr) werden zusammengelegt.
    private func mergedSeconds(_ type: HKSampleType, _ start: Date, _ end: Date,
                               _ keep: @escaping (HKSample) -> Bool, _ done: @escaping (Double) -> Void) {
        let pred = HKQuery.predicateForSamples(withStart: start, end: end, options: [])
        let sort = [NSSortDescriptor(key: HKSampleSortIdentifierStartDate, ascending: true)]
        let q = HKSampleQuery(sampleType: type, predicate: pred, limit: HKObjectQueryNoLimit, sortDescriptors: sort) { _, samples, _ in
            var total = 0.0
            var curStart: Date?
            var curEnd: Date?
            for s in samples ?? [] {
                if !keep(s) { continue }
                let a = max(s.startDate, start)
                let b = min(s.endDate, end)
                if b <= a { continue }
                if let ce = curEnd, a <= ce {
                    curEnd = max(ce, b)
                } else {
                    if let cs = curStart, let ce = curEnd { total += ce.timeIntervalSince(cs) }
                    curStart = a
                    curEnd = b
                }
            }
            if let cs = curStart, let ce = curEnd { total += ce.timeIntervalSince(cs) }
            done(total)
        }
        store.execute(q)
    }

    @objc func healthRead(_ call: CAPPluginCall) {
        guard HKHealthStore.isHealthDataAvailable() else {
            call.reject("Apple Health ist auf diesem Gerät nicht verfügbar.")
            return
        }
        guard let start = dayStart(call.getString("date") ?? ""),
              let end = Calendar.current.date(byAdding: .day, value: 1, to: start) else {
            call.reject("Ungültiges Datum")
            return
        }
        var out: [String: Any] = [:]
        let lock = NSLock()
        func put(_ key: String, _ value: Any) {
            lock.lock()
            out[key] = value
            lock.unlock()
        }
        let group = DispatchGroup()

        group.enter()
        sumQuantity(.stepCount, HKUnit.count(), start, end) { v in
            if let v = v { put("steps", Int(v.rounded())) }
            group.leave()
        }
        group.enter()
        sumQuantity(.activeEnergyBurned, HKUnit.kilocalorie(), start, end) { v in
            if let v = v { put("burn", Int(v.rounded())) }
            group.leave()
        }
        group.enter()
        sumQuantity(.appleExerciseTime, HKUnit.minute(), start, end) { v in
            if let v = v { put("active", Int(v.rounded())) }
            group.leave()
        }
        // Schlaf der Nacht vor diesem Tag: 18 Uhr am Vortag bis 14 Uhr.
        if let sleepType = HKObjectType.categoryType(forIdentifier: .sleepAnalysis) {
            let sStart = start.addingTimeInterval(-6 * 3600)
            let sEnd = start.addingTimeInterval(14 * 3600)
            let inBed = HKCategoryValueSleepAnalysis.inBed.rawValue
            let awake = HKCategoryValueSleepAnalysis.awake.rawValue
            group.enter()
            mergedSeconds(sleepType, sStart, sEnd, { s in
                guard let c = s as? HKCategorySample else { return false }
                return c.value != inBed && c.value != awake
            }) { secs in
                if secs > 0 { put("sleep", (secs / 360).rounded() / 10) }
                group.leave()
            }
        }
        if let mindType = HKObjectType.categoryType(forIdentifier: .mindfulSession) {
            group.enter()
            mergedSeconds(mindType, start, end, { _ in true }) { secs in
                if secs > 0 { put("medit", Int((secs / 60).rounded())) }
                group.leave()
            }
        }
        group.enter()
        mergedSeconds(HKObjectType.workoutType(), start, end, { _ in true }) { secs in
            if secs > 0 { put("workout", Int((secs / 60).rounded())) }
            group.leave()
        }

        group.notify(queue: .main) {
            call.resolve(out)
        }
    }

    @objc func healthSaveMindful(_ call: CAPPluginCall) {
        guard let type = HKObjectType.categoryType(forIdentifier: .mindfulSession),
              let s = call.getDouble("start"), let e = call.getDouble("end"), e > s else {
            call.reject("Ungültige Zeitangabe")
            return
        }
        let sample = HKCategorySample(type: type, value: HKCategoryValue.notApplicable.rawValue,
                                      start: Date(timeIntervalSince1970: s / 1000),
                                      end: Date(timeIntervalSince1970: e / 1000))
        store.save(sample) { ok, err in
            if let err = err {
                call.reject(err.localizedDescription)
            } else {
                call.resolve(["saved": ok])
            }
        }
    }

    // MARK: - Erinnerungen

    @objc func notifyPermission(_ call: CAPPluginCall) {
        UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .sound, .badge]) { ok, err in
            if let err = err {
                call.reject(err.localizedDescription)
                return
            }
            call.resolve(["granted": ok])
        }
    }

    private func request(_ item: [String: Any]) -> UNNotificationRequest? {
        guard let id = item["id"] as? String,
              let title = item["title"] as? String,
              let atNum = item["at"] as? NSNumber else { return nil }
        let date = Date(timeIntervalSince1970: atNum.doubleValue / 1000)
        if date <= Date() { return nil }
        let content = UNMutableNotificationContent()
        content.title = title
        content.body = (item["body"] as? String) ?? ""
        content.sound = .default
        if let b = item["badge"] as? NSNumber { content.badge = b }
        let comps = Calendar.current.dateComponents([.year, .month, .day, .hour, .minute, .second], from: date)
        let trigger = UNCalendarNotificationTrigger(dateMatching: comps, repeats: false)
        return UNNotificationRequest(identifier: id, content: content, trigger: trigger)
    }

    /// Ersetzt alle geplanten Erinnerungen, deren ID mit "rem-" beginnt.
    @objc func notifySchedule(_ call: CAPPluginCall) {
        let items = (call.options["items"] as? [[String: Any]]) ?? []
        let center = UNUserNotificationCenter.current()
        center.getPendingNotificationRequests { pending in
            let old = pending.map { $0.identifier }.filter { $0.hasPrefix("rem-") }
            center.removePendingNotificationRequests(withIdentifiers: old)
            var n = 0
            for item in items {
                if let req = self.request(item) {
                    center.add(req, withCompletionHandler: nil)
                    n += 1
                }
            }
            call.resolve(["scheduled": n])
        }
    }

    @objc func notifyOne(_ call: CAPPluginCall) {
        guard let req = request(call.options as? [String: Any] ?? [:]) else {
            call.reject("Ungültige Erinnerung")
            return
        }
        UNUserNotificationCenter.current().add(req) { err in
            if let err = err { call.reject(err.localizedDescription) } else { call.resolve() }
        }
    }

    @objc func notifyCancel(_ call: CAPPluginCall) {
        let ids = (call.options["ids"] as? [String]) ?? []
        UNUserNotificationCenter.current().removePendingNotificationRequests(withIdentifiers: ids)
        call.resolve()
    }

    @objc func setBadge(_ call: CAPPluginCall) {
        let n = call.getInt("count") ?? 0
        if #available(iOS 16.0, *) {
            UNUserNotificationCenter.current().setBadgeCount(n) { _ in call.resolve() }
        } else {
            DispatchQueue.main.async {
                UIApplication.shared.applicationIconBadgeNumber = n
                call.resolve()
            }
        }
    }

    // MARK: - Haptik

    @objc func haptic(_ call: CAPPluginCall) {
        let style = call.getString("style") ?? "light"
        DispatchQueue.main.async {
            switch style {
            case "success":
                UINotificationFeedbackGenerator().notificationOccurred(.success)
            case "heavy":
                UIImpactFeedbackGenerator(style: .heavy).impactOccurred()
            case "medium":
                UIImpactFeedbackGenerator(style: .medium).impactOccurred()
            default:
                UIImpactFeedbackGenerator(style: .light).impactOccurred()
            }
            call.resolve()
        }
    }
}
