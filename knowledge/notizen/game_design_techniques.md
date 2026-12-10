# Game-Design Techniques for Frequent Small Reward Moments (Juice, Game Feel, Feedback Loops) – for a Mobile Web Habit App with RPG Levels

> Method note: Research was done December 2026 via web search. Direct page fetches to several primary hosts (developer.mozilla.org, blog.duolingo.com, asana.com, itch.io, azukiazusa.dev) were blocked by the session's network policy, so many findings below come from search-result summaries of those pages rather than full reads. Where a value is only from a secondary/community source, this is flagged. Items marked "Inference" are the researcher's implementation suggestions, not sourced facts.

## 1. Juice and game feel: what makes actions feel satisfying (with timings)

### Takeaway
"Juice" is maximal sensory output for minimal player input: layering particles, screen shake, sound, tweened/eased animation, hit-stop and knockback on top of an otherwise unchanged mechanic. Concrete timing values found: hit-stop ~2–4 frames (≈33–67 ms) for light, 5–8 frames for medium, 8–12 for heavy, up to ~20 frames (~330 ms) max before it "feels like a bug"; Nuclear Throne pistol shot = 6 px camera kick + 4 units of shake that decays quickly.

### Cited Findings
- Steve Swink's definition (book *Game Feel: A Game Designer's Guide to Virtual Sensation*, 2008/2009): game feel is "real-time control of virtual objects in a simulated space, with interactions emphasised by polish." Polish = "the interactive impression of physicality created by the harmony of animation, sounds, and effects with input-driven motion." Swink: if polish were removed, functionality would be unaltered but the experience "less perceptually convincing and therefore less appealing." — [Wikipedia: Game feel](https://Www.wikipedia.org/wiki/Game_feel); [arXiv 2011.09201](https://arxiv.org/pdf/2011.09201)
- Academic work treats game feel more broadly as "the affective aspect of real-time interactivity" than Swink's narrow definition. — [arXiv 2011.09201](https://arxiv.org/pdf/2011.09201)
- Jonasson & Purho ("Juice it or lose it", 2012) popularized the term "juice"; the talk takes a plain block-breaker (Breakout clone) and adds juice layer by layer: particles, screenshake, sound, animations (tweening). Jonasson's framing of juice: "maximum output for minimum input." — [GameJuice resources: Juice it or lose it](https://gamejuice.pages.dev/resources/juice-it-or-lose-it); [Brad Woods Digital Garden: Juice](https://garden.bradwoods.io/notes/design/juice)
- Tweening = computer interpolation between two values; linear is the most basic; easing curves make motion ease in and/or out. — [Dan Prince devlog: Particles, Tweens & Juice](https://danprince.itch.io/midas/devlog/153070/particles-tweens-juice)
- Vlambeer / Jan Willem Nijman, "The Art of Screenshake" (Control Conference, Amsterdam, ~2013): starts with a dull shooter and applies ~30 small tweaks. Techniques documented in a step-by-step recreation include: animation, lower time-to-kill, higher fire rate, muzzle flash, impact effects, enemy knockback, permanence (corpses/shells stay on screen), camera lerp, screenshake, player knockback, hit pause, weapon recoil, random enemy explosions. — [Game Developer: Vlambeer co-founder shares advice](https://gamedeveloper.com/design/vlambeer-co-founder-shares-advice-on-building-better-action-games); [DK Liao recreation devlog (search summary)](https://dkliao.itch.io/the-art-of-screenshake-recreation/devlog/451576/quick-breakdown-of-all-the-effects)
- Nuclear Throne pistol breakdown (Nijman): sound effect, then camera kicked back 6 px from aim point, screenshake +4, shake decays quickly. — [makegamessa: JW's 30 tricks](https://makegamessa.com/discussion/comment/16542) (search summary)
- Hit-stop ("hitlag", "freeze frames", Japanese ヒットストップ) durations (community guidance, no single standard): light 2–4 frames, medium 5–8, heavy/parry 8–12, boss slams/finishers 12–20; >20 frames "starts to feel like a bug". Alternative guide: 2–3 / 4–6 / 6–10 frames at 60 fps. One frame at 60 fps ≈ 16 ms. Godot example: 0.08 s freeze with time scale 0.05. — [gamejuice: hit stop frame trick](https://gamejuice.pages.dev/articles/hit-stop-frame-trick); [uhiyama-lab: Godot hitstop](https://uhiyama-lab.com/en/notes/godot/hit-feedback-hitstop/); [bugnet: fixing hitstop](https://bugnet.io/blog/how-to-fix-hitstop-or-freeze-frame-feeling-off)
- Super Smash Bros caps hitlag at 20 frames (Melee) and 30 frames (Brawl onward). — [SmashWiki: Hitlag](https://ssbwiki.com/Hitlag)
- Hit-stop implementation tips: freeze both attacker and target (freezing only the target looks like a hiccup); don't freeze the whole game—keep UI and audio running; make damage-taken freezes shorter than damage-dealt. — [bugnet](https://bugnet.io/blog/how-to-fix-hitstop-or-freeze-frame-feeling-off); [uhiyama-lab](https://uhiyama-lab.com/en/notes/godot/hit-feedback-hitstop/)
- Hitstop is considered so central to feel that its reduction in Monster Hunter Wilds drew public criticism. — [PC Gamer](https://www.pcgamer.com/games/rpg/capcom-if-youre-listening-monster-hunter-wilds-needs-its-hitstop-back)

### Inferences
- Mapping to a habit app (researcher suggestion): "tap to complete habit" = the "shot". Layer per Vlambeer: (1) immediate press feedback (button scale to ~0.92 on pointerdown, spring back with overshoot on release), (2) short hit-stop analogue (~60–80 ms hold of the checkmark at full scale before the follow-through), (3) particle burst from the tap point, (4) floating "+XP" number that rises and fades, (5) XP bar tween with ease-out, (6) a small screen/card shake only for big events (boss damage, level-up), (7) "permanence" = completed habit stays visibly marked (filled color, stamp).
- Timing translation of the hit-stop table to UI: small action ≈ 50 ms, medium (streak milestone) ≈ 100 ms, large (boss defeat, level-up) ≈ 150–300 ms; never exceed ~330 ms (20 frames) for a freeze.
- Screen shake on mobile UI should be small (a few px, decaying over ~200–300 ms) and must respect `prefers-reduced-motion` (accessibility); this is an inference, not from the sources above.
- Squash & stretch: apply as CSS `transform: scale(x, y)` keyframes (e.g. 1.0 → 1.15/0.85 → 0.95/1.05 → 1.0) – standard animation principle; specific values are researcher suggestions.

### Gaps
- Could not fetch the original Jonasson & Purho slides or the full Nijman 30-trick list (itch.io/Dropbox blocked); full ordered list and exact parameter values remain unverified.
- No authoritative source found for exact ms values of UI micro-interaction tweens (e.g., XP bar fill duration, number pop-up lifetime); treat any such numbers as tuning starting points.
- Swink's book contents beyond the definition (e.g., his metrics for input response times) not retrieved.

## 2. Progression systems: XP curves, level-ups, unlocks, loops and reward pacing

### Takeaway
Classic RPG curves are exponential (RuneScape: each level ≈10% more XP than the last; XP doubles every ~7 levels; level 92 is the halfway point to 99). Games structure rewards in nested loops (core loop of repeated activity, inside medium/long-term goals); the "compulsion loop" variant adds anticipation of an (often variable) reward and is ethically contested.

### Cited Findings
- RuneScape XP: XP needed per level ≈10% more than the previous; from ~level 30 the exponential factor dominates and XP required doubles every 7th level; level 92 (6,517,253 XP) ≈ halfway to 99; skill XP capped at 200,000,000; levels beyond 99 are tracked as "virtual levels". Formula uses floor functions; a closed-form approximation is within 1 XP of true values. — [OSRS Wiki: Experience](https://oldschool.runescape.wiki/w/Experience); [OSRS Wiki: Experience table](https://oldschool.runescape.wiki/w/Experience_table)
- RuneScape "elite skills" use a different curve: slower early, faster at high levels — showing curves are tuned per content. — [RuneScape Wiki: Level xp](https://runescape.wiki/w/Level_xp)
- Core loop = the primary activity a user repeats (e.g. combat in an RPG); compulsion loop = a loop built to make players anticipate a specific reward; some practitioners use the terms interchangeably. — [Wikipedia: Compulsion loop](https://en.wikipedia.org/wiki/Compulsion_loop); [GameAnalytics: The compulsion loop explained](https://www.gameanalytics.com/blog/the-compulsion-loop-explained); [GameMakers newsletter](https://gamemakers.beehiiv.com/p/compulsion-loop-game-design-explained)
- Variable-ratio reward schedules (Skinner) produce more persistent behavior than fixed rewards and strengthen compulsion loops; critics call this "slot machine mechanics", especially combined with paid loot boxes ("gamblification"); defenders frame it as legitimate retention design; a Unity blog author argues conditioning effects in games are often overstated. — [deceptive.design Ch. 11](https://deceptive.design/book/contents/chapter-11); [Game Developer: Exploitative game design](https://www.gamedeveloper.com/design/exploitative-game-design-beyond-the-f2p-debate); [Unity blog](https://blog.unity.com/kr/games/asking-questions-about-habit-forming-game-design)
- Todoist Karma as a non-game progression example: 8 levels from "Beginner" up to "Enlightened"; points for completing tasks and using features (recurring dates, labels, filters, reminders); points lost for tasks ≥5 days overdue; can be switched off to remove pressure. — [Todoist Help: Introduction to Karma](https://todoist.com/help/articles/introduction-to-karma-OgWkWy)

### Inferences
- For a habit app, a gentle curve is preferable to RuneScape's steep one: e.g. `xpForLevel(n) = round(base * n^1.5)` or a ~10% per-level growth capped so that a consistent user levels up roughly weekly early on and every 2–4 weeks later (researcher suggestion). Show "XP to next level" explicitly so the goal is always visible.
- Rank titles (like Todoist's 8 named Karma levels) give level numbers meaning; tie titles to every ~5 levels.
- Loops for the app: short loop = complete a habit (seconds; +XP, juice); medium loop = daily set / streak day (daily recap screen); long loop = weekly boss fight + level/rank + collection (weekly/monthly). Healthy design: rewards tied to the real behavior, not to app engagement time; avoid punitive loss (Todoist's overdue penalty and opt-out toggle illustrate both a stick and a pressure valve).
- Prestige (reset for a badge) is a long-loop option for users at cap; not sourced here.

### Gaps
- No source retrieved for Pokémon growth-rate curves or for skill-tree/prestige design write-ups (e.g., Lost Garden/Raph Koster articles were not reached).
- No empirical data found on ideal level-up frequency for habit apps.

## 3. Loot and variable rewards: drops, rarity, crits, pity timers, collections

### Takeaway
Random drops create anticipation; well-designed systems add "bad luck protection" (pity timers) so streaks of bad luck end—soft pity (rising odds) plus hard pity (guarantee). Diablo's legendary pity timer guarantees a legendary roughly every two hours of play. Habitica applies random drops (eggs + hatching potions → pets → mounts) to real-life tasks.

### Cited Findings
- Pity timer / bad luck protection: counts failed attempts and guarantees or progressively improves odds of a rare reward after a threshold. Soft pity = odds rise as counter climbs; hard pity = fixed guarantee (e.g., Genshin Impact 90-pull guarantee); most modern gacha combine both. Guarantees usually cover a rarity tier, not a specific item. — [Plarium glossary: Pity system](https://plarium.com/en/glossary/pity-system/); [G2A glossary](https://www.g2a.com/news/glossary/what-is-a-pity-system-in-gaming-how-guaranteed-pulls-and-drop-protection-work/)
- Diablo legendary pity timer: ensures players never go much longer than ~2 hours of gameplay without a legendary; timer advances only on events that could produce a legendary (kills, chests). — [Diablo Wiki: Legendary Pity Timer](https://diablowiki.net/Pity_timer)
- OSRS: bad luck mitigation exists because drops are rolled independently, so individual kills don't guarantee progress. — [OSRS Wiki: Bad luck mitigation](https://oldschool.runescape.wiki/w/Bad_luck_mitigation)
- Article on "fair randomness feels unfair": games adjust luck because true randomness is perceived as unfair. — [GameTyrant](https://gametyrant.com/news/when-fair-randomness-feels-unfair-why-games-adjust-your-luck)
- Habitica drops: eggs can drop after completing the 2nd task; Habits, Dailies and To-Dos can drop eggs (each egg type equal probability) and hatching potions (not equal: Base/Desert/White most common, Golden rarest); egg + potion = pet; feeding pets creates mounts; there is a daily drop cap that subscribers get doubled. Separate Daily Check-In incentives give equipment, quest scrolls, food, unique potions. (Community fandom wiki, not official docs.) — [Habitica Wiki: Pet Egg](https://habitica.fandom.com/wiki/File:Pet_Egg_Monkey.png); [Habitica Wiki: Daily Check-In Incentives](https://habitica.fandom.com/wiki/Daily_Check-In_Incentives); [Habitica Wiki: FAQ](https://habitica.fandom.com/wiki/FAQ)
- Habitica overview: players collect gold, armor, pets and level up by maintaining real-life Habits, Dailies, To-Dos. — [Wikipedia: Habitica](https://Www.Wikipedia.org/wiki/Habitica)

### Inferences
- Rarity tiers with color conventions (grey/white common, green uncommon, blue rare, purple epic, orange/gold legendary) are a de-facto industry convention (WoW/Diablo lineage) but no source was retrieved in this session—treat as convention, verify before citing.
- App implementation (suggestion): on habit completion roll a drop table, e.g. 70% nothing extra / 20% common / 7% rare / 2.5% epic / 0.5% legendary, with soft pity (+X% legendary chance per drop without one) and hard pity (guaranteed epic+ every N completions). Make the "chest open" a 2-stage reveal: shake (~400–600 ms anticipation) → burst with rarity-colored glow/particles. Never sell randomness for money (ethics, see §2).
- "Critical hit" analogue: small chance (e.g. 5–10%) of 2× XP on a completion, shown with a distinct "CRIT!" pop-up, larger number, and higher-pitched sound.
- Collections (pets, badges, cosmetics) convert randomness into long-term goals; show silhouettes of uncollected items (collection completion as a progress bar).

### Gaps
- No source retrieved for standard rarity color conventions or published drop rates of Habitica/other habit apps.
- Habitica's exact free daily drop cap and per-item rates not found.

## 4. Combos, multipliers, daily login rewards, quests/achievements, challenges, battle pass

### Takeaway
Streak-style mechanics are the strongest evidence-backed retention tool in productivity/learning apps (Duolingo's Streak Wager: +14% Day-7 retention; decoupling daily goal from streak: +3.3% Day-14 retention). Battle passes structure a season into ~70–100 tiers with free and premium tracks plus weekly challenge sets that stack until season end.

### Cited Findings
- Duolingo Streak Wager: learners stake in-game currency on a 7-day streak, receive double on success; statistically significant increases in D1, D7, D14 retention, with D7 +14%. — [Duolingo engineering blog: How streaks keep learners committed](https://making.duolingo.com/how-streaks-keep-duolingo-learners-committed-to-their-language-goals)
- Duolingo decoupling the daily goal from the streak produced +3.3% Day-14 retention (relative). Streak Freeze lets learners protect a streak for a day; Duolingo later allowed equipping up to two freezes. — [Duolingo blog: Improving the streak](https://blog.duolingo.com/improving-the-streak) (search summary; page not fetched)
- A claim that Streak Freeze reduced churn 21% for at-risk users appears only on a personal portfolio page – unverified. — [jiwonvyoo portfolio](https://jiwonvyoo.github.io/portfolio/case/duolingo/duo.html)
- Fortnite battle pass: Season 3 expanded to 100 tiers (from 70 in Season 2); replaced daily with weekly challenges—7 new challenges per week, stacking and completable any time before season end (e.g., complete 4 of 7 to unlock reward); Season 5 split weekly challenges into free and premium sections, premium tiers paid back V-Bucks. Later reporting (Chapter 6) says passes progress simultaneously from XP in any mode and some passes move to a single track mixing free and premium rewards (date unconfirmed). — [Fortnite: Season 3 Battle Pass breakdown](https://www.fortnite.com/news/welcome-to-season-3-battle-pass-breakdown); [GameSpot: Season 5 battle pass](https://www.gamespot.com/articles/fortnite-battle-pass-for-season-5-free-v-bucks-ski/1100-6460351/); [Digital Trends](https://www.digitaltrends.com/gaming/fornite-new-battle-pass-explained/); [Game Developer: Let's Talk Battle Passes](https://www.gamedeveloper.com/game-platforms/let-s-talk-battle-passes-part-1)
- Apple Activity: closing all three rings on special days earns limited-edition awards plus animated Messages stickers and an animated badge (e.g., Global Close Your Rings Day, April 24, 2025); goals can be customized per weekday and rings paused for rest days. — [Apple Newsroom: Get active with Apple Watch (Apr 2025)](https://www.apple.com/uk/newsroom/2025/04/get-active-with-apple-watch/)
- Habitica Daily Check-In incentives = cumulative login rewards (equipment, quest scrolls, food, unique potions). — [Habitica Wiki](https://habitica.fandom.com/wiki/Daily_Check-In_Incentives)
- Duolingo achievement badges exist as a feature (blog post). — [Duolingo blog: Achievement badges](https://blog.duolingo.com/achievement-badges) (title only, not fetched)

### Inferences
- Combo/multiplier for habits (suggestion): completing several habits within a short window (or all of today's habits) increases a visible combo counter; multiplier steps (×1.0 → ×1.25 → ×1.5, capped) with rising-pitch sounds (see §5). Reset gently (no punishment beyond losing the bonus).
- Streak protection is evidence-backed: offer "streak freezes" earnable via XP/gold, rest days (like Apple's pause), and decouple "daily goal" from "streak" as Duolingo did.
- Weekly boss fight maps naturally to a battle-pass-like week: each completed habit deals damage (hit-stop + shake + damage number), a weekly challenge set of ~5–7 tasks where completing a subset (e.g., 4 of 7, Fortnite-style) defeats the boss; seasonal (4–8 week) track with ~20–30 tiers is a scaled-down battle pass.
- Achievements: mix visible progress-bar achievements (e.g., "Complete 50 habits: 37/50") with a few hidden ones for surprise (Asana yeti-style, see §6). Hidden-achievement design is common but not sourced here.

### Gaps
- No primary source fetched on hidden achievement design or achievement progress bars (e.g., Xbox/Steam design guidance).
- No retention data found for daily login reward calendars.

## 5. Audio design for rewards and haptics (Web Audio, Vibration API, iOS)

### Takeaway
Rising pitch per combo step (one semitone = ×~1.059 playback rate; 12 semitones = octave = ×2) is a standard, cheap technique; cap or loop the climb. Haptics: `navigator.vibrate()` works on Android Chrome/Firefox-based browsers but is NOT implemented in WebKit/iOS Safari; the only known iOS workaround is the Safari 17.4+ `<input type="checkbox" switch>` toggle haptic hack.

### Cited Findings
- Pitch shifting: one semitone ≈ ×1.06 frequency; N semitones = 1.06^N; recommended for chained actions/combos; adds natural variation and reduces repetitiveness. — [Game Developer: The power of pitch shifting](https://gamedeveloper.com/audio/the-power-of-pitch-shifting)
- 12 semitones = octave = doubling of pitch (FMOD). — [search summary of FMOD/engine docs](https://forums.unrealengine.com/t/how-to-make-the-sound-increase-the-note-as-it-goes-through-a-sequence-like-the-game-helix-jump/446066)
- Web Audio API: `playbackRate` changes pitch but also changes sample duration. — [O'Reilly: Web Audio API, Ch. 4 Pitch](https://www.oreilly.com/library/view/web-audio-api/9781449332679/ch04.html)
- Roblox coin-combo example caps pitch at ×1.15, then switches to a repeating loop after a threshold; Helix Jump-style approach tracks an integer combo count and raises pitch per increment, resetting on miss/timeout. — [Roblox DevForum](https://devforum.roblox.com/t/coin-sound-effect-should-get-a-bit-faster-if-you-collect-multiple-in-a-straight-row/2128658); [Unreal forums: Helix Jump](https://forums.unrealengine.com/t/how-to-make-the-sound-increase-the-note-as-it-goes-through-a-sequence-like-the-game-helix-jump/446066)
- Peggle "Extreme Fever" as the canonical over-the-top reward: clearing all 25 orange pegs triggers fireworks, rainbow, and Beethoven's "Ode to Joy"; dramatic slow-down buildup as the ball nears the last peg; started as a placeholder that stuck. In Peggle Blast, score is MIDI/samples until a win triggers a full orchestral recording. — [PC Gamer: The making of Peggle](https://www.pcgamer.com/the-making-of-peggle/2/); [Gamezebo](https://www.gamezebo.com/news/peggle-how-a-spark-started-a-fever/); [Audiogang: Scoring Peggle Blast](https://www.audiogang.org/?p=3097)
- Vibration API: W3C implementation report lists WebKit as "Not implemented"; Apple has given no indication it will support it. Feature-detect and treat as unavailable on iOS. — [W3C Vibration implementation report](https://w3c.github.io/vibration/reports/implementation.html); [web-features explorer: Vibration – Limited availability](https://web-platform-dx.github.io/web-features-explorer/features/vibration); [caniuse: navigator.vibrate](https://caniuse.com/mdn-api_navigator_vibrate); [Apple Developer Forums thread](https://developer.apple.com/forums/thread/760504)
- Conflicting/unofficial: an MDN browser-compat-data issue claims it works in iOS Safari, and a polyfill project reportedly triggered vibration without user interaction on iOS 18–18.3 – unverified, likely closed loophole. — [mdn/browser-compat-data issue #29166](https://github.com/mdn/browser-compat-data/issues/29166); [ios-vibrator-pro-max](https://awesome.ecosyste.ms/projects/github.com%2Fsamdenty%2Fios-vibrator-pro-max)
- iOS workaround: Safari 17.4+ supports `<input type="checkbox" switch>`, whose toggling produces a system haptic; libraries (e.g., web-haptics) toggle a hidden switch on iOS and fall back to `navigator.vibrate()` on Android. — [web-haptics: browser support](https://www.mintlify.com/lochie/web-haptics/advanced/browser-support); [azukiazusa.dev: WebHaptics on iOS Safari](https://azukiazusa.dev/blog/ios-safari-web-haptics.md) (search summary)
- Firefox: long-open bug on vibration support (Bugzilla 1653318). — [Bugzilla](https://bugzilla.mozilla.org/show_bug.cgi?id=1653318)

### Inferences
- Synthesize reward sounds with Web Audio `OscillatorNode` (no assets): e.g. completion "ding" = sine/triangle note with ~5 ms attack and ~150–300 ms exponential decay; combo step n plays base frequency × 2^(n/12) (semitone up), capped at ~an octave; level-up = ascending major arpeggio (root–3rd–5th–octave, ~80–120 ms apart). Major-chord/ascending = "positive" is a common convention, not sourced here.
- AudioContext must be created/resumed from a user gesture (autoplay policy) – known browser behavior; verify on MDN (blocked in this session).
- Haptic patterns (Android): tap `vibrate(10–15)`, success `vibrate([20, 40, 20])`, level-up `vibrate([30, 50, 30, 50, 80])` – suggested values. Always feature-detect (`'vibrate' in navigator`), make haptics/sound toggleable, honor iOS silent-mode expectations and `prefers-reduced-motion` for visuals.
- Never rely on haptics alone; on iOS the visual+audio layers must carry the feedback.

### Gaps
- MDN pages for Vibration API and Web Audio could not be fetched (host blocked); exact user-activation rules for `navigator.vibrate` (Chrome requires sticky user activation) are from training knowledge and unverified here.
- No sourced data on which tones/chords users perceive as most rewarding.

## 6. Celebration design in productivity apps (Duolingo, Todoist, Apple Watch, Asana, Habitica, Finch, Forest)

### Takeaway
Productivity apps use tiered celebrations: a small, consistent confirmation for every action, a richer screen at session end (Duolingo: XP earned → small celebration → streak increment), and rare, special full-screen animations reserved for milestones (Duolingo streak milestones) or random surprise (Asana creatures that appear only occasionally). Users can usually turn them off (Asana, Todoist Karma).

### Cited Findings
- Duolingo has dedicated motion designers working on lesson completions, streak updates, leaderboard changes. — [Duolingo design studio (search summary)](https://blog.duolingo.com/streak-milestone-design-animation)
- Duolingo streak screen: shows Duo (owl) and streak count, then Duo spins and bursts into an orange flame; milestone days get a special version. Full-screen custom animations (e.g., phoenix/owl-on-fire) reserved for milestone days only. — [Duolingo blog: Streak milestone design animation](https://blog.duolingo.com/streak-milestone-design-animation); [Deconstructor of Fun: Duolingo streaks](https://duolingo.deconstructoroffun.com/mechanics/streaks)
- Duolingo post-lesson sequence (first lesson of the day): XP earned → small celebration → (tap Continue) → streak increment screen. — [Deconstructor of Fun](https://duolingo.deconstructoroffun.com/mechanics/streaks)
- Duolingo color semantics (unofficial reconstruction): yellow = XP/rewards, orange = streak/flame. "Lesson complete!" screen with large mascot and confetti; short confetti burst + trumpets. — [blakecrosley.com Duolingo design guide](https://blakecrosley.com/guides/design/duolingo); [Raw Studio](https://raw.studio/blog/how-duolingo-utilises-gamification/)
- Asana celebrations: creatures (unicorn, narwhal, phoenix, yeti) fly across the screen; they don't appear every time—"complete a few tasks in a row however, and one might just pop across your screen"; the shy yeti appears "beneath the deepest, oldest, hardest-to-complete tasks"; toggled in profile Display settings (2016 posts; current behavior may differ). — [Asana: New celebrations – meet the yeti](https://asana.com/inside-asana/new-celebrations-meet-the-yeti); [Asana: Celebrations revamped](https://asana.com/inside-asana/new-celebrations.md)
- Todoist Karma: 8 levels, Beginner → Enlightened; points from completing tasks, lost for tasks ≥5 days overdue; can be disabled. — [Todoist Help: Karma](https://todoist.com/help/articles/introduction-to-karma-OgWkWy)
- Apple Activity: special-day ring closure → limited-edition award + 10 animated stickers + animated badge; customizable goals per weekday; pausable rings. — [Apple Newsroom (Apr 2025)](https://www.apple.com/uk/newsroom/2025/04/get-active-with-apple-watch/)
- Habitica: real-life tasks drop eggs/potions → pets → mounts; gold, gear, levels. — [Wikipedia: Habitica](https://Www.Wikipedia.org/wiki/Habitica); [Habitica Wiki](https://habitica.fandom.com/wiki/FAQ)
- Finch: virtual bird pet that levels up when the user does self-care (little detail found). — [Yu-kai Chou: best gamified productivity apps](https://yukaichou.com/lifestyle-gamification/best-gamified-productivity-apps/)

### Inferences
- Three-tier celebration system for the app (suggestion): Tier 1 (every completion, <600 ms total: checkmark pop, +XP float, ding, light haptic); Tier 2 (all daily habits done / streak day: recap card with XP count-up, streak flame animation, ~1.5–3 s, tap to continue like Duolingo); Tier 3 (level-up, boss defeated, streak milestones 7/30/100/365 days: full-screen takeover with confetti, mascot/character, fanfare, reward reveal; rare by design).
- Random surprise celebrations (Asana-style) for "hard/old" habits add delight without escalating every action; keep them occasional (e.g., ~10–20% chance after ≥3 completions in a row – suggested value).
- Provide toggles for celebrations, sound, haptics (Asana/Todoist precedent) and avoid punitive mechanics that create anxiety.

### Gaps
- Apple Watch ring-closing animation/sound/haptic specifics not found in sources (only awards).
- Forest (tree-planting focus app) mechanics not researched due to tool budget; Finch reward details sparse.
- Duolingo's official internal specs (durations, easing) for lesson-complete screens are not public; details above are from blog summaries and third-party teardowns.
