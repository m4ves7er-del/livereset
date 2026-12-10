# Reward Psychology of Video-Game "Dopamine Hits" and Its Use in an RPG-Style Habit App (sport, meditation, discipline)

Evidence grades used throughout:
- **A** = meta-analysis or several RCTs, real-world outcomes
- **B** = replicated lab/field experiments, or a single large RCT
- **C** = single study, correlational, or animal-only
- **D** = theory, industry claims, or anecdote

Each section has a lab-vs-real-world flag. Status as of Dec 2026.

Method note: research used web search snippets plus known primary papers. Direct fetches of PubMed and the USC PDF failed because those hosts were blocked in this session. Numbers marked **[unverified]** come from domain knowledge and were not re-checked against the primary text in this session; the report writer should treat them as such.

---

## 1. What dopamine actually does (prediction error, "wanting" vs "liking", uncertainty) and the "dopamine hit" myths

### Takeaway
Dopamine neurons mainly signal **reward prediction error**: they fire for *better-than-expected* outcomes and for cues that *predict* reward, not for the reward itself once it is fully predicted. Dopamine drives **"wanting"** (incentive salience, pursuit) rather than **"liking"** (pleasure). Uncertain rewards sustain dopamine activity during anticipation. So anticipation and surprise drive motivation, and a fully predictable reward stops "registering" neurally. The pop idea that "each like or badge is a dopamine hit of pleasure" (and that a "dopamine detox" resets it) is a misreading.

### Cited Findings
- **(A/B, animal and human converging)** Schultz, Dayan and Montague (1997, *Science* 275:1593) proposed that midbrain dopamine neurons encode a temporal-difference reward prediction error:
  - unexpected reward produces a burst
  - after learning, the burst moves to the predictive cue
  - an omitted expected reward produces a dip below baseline

  — [Schultz, Dayan & Montague 1997, Science](https://doi.org/10.1126/science.275.5306.1593) (canonical; not re-fetched this session)
- **(B/C, primate)** Fiorillo, Tobler and Schultz (2003, *Science* 299:1898–1902):
  - The phasic dopamine response to cues scaled monotonically with reward probability.
  - A separate **sustained activation that ramped up until reward time** appeared under uncertainty. It was greatest at p = 0.5 and absent at p = 0 or p = 1.

  — [Fiorillo et al. 2003 (PubMed record)](https://pubmed.ncbi.nlm.nih.gov/12649484/); [PDF](https://www.pdn.cam.ac.uk/system/files/documents/2003-fiorillo-science.pdf)
- **Contested:** Niv, Duff and Dayan (2005) argued that the "uncertainty ramp" could be an averaging artifact of backpropagating TD errors. The original authors and later reviews report the ramp is visible in single trials. — [summary of the debate, PMC4293327](https://pmc.ncbi.nlm.nih.gov/articles/PMC4293327); [Fiorillo 2003 PDF](https://www.pdn.cam.ac.uk/system/files/documents/2003-fiorillo-science.pdf)
- **(B, mostly animal)** Berridge and Robinson: dopamine is "neither necessary nor sufficient" for hedonic "liking" but contributes causally to "wanting" (incentive salience).
  - Raising mesolimbic dopamine by stimulation **quadrupled rats' "wanting"** for food without increasing "liking".
  - Liking depends on opioid "hotspots" in the nucleus accumbens and ventral pallidum.

  — [Berridge, Robinson & Aldridge 2009, PMC2756052](https://pmc.ncbi.nlm.nih.gov/articles/2756052); [Berridge & Robinson 2016, American Psychologist, PMC5171207](https://pmc.ncbi.nlm.nih.gov/articles/PMC5171207); [Berridge 2007, Psychopharmacology](https://link.springer.com/doi/10.1007/s00213-006-0578-x)
- **(B/C)** Incentive-sensitization theory: with repeated exposure, "wanting" can grow while "liking" stays the same or falls. This is the mechanism of compulsive pursuit without enjoyment. — [Berridge & Robinson 2016, PMC5171207](https://pmc.ncbi.nlm.nih.gov/articles/PMC5171207)
- **Myth correction, "dopamine detox"** (D, expert commentary):
  - The term was coined in 2019 by psychologist Cameron Sepah as a behavioural metaphor; he said it "shouldn't be taken literally".
  - Abstaining from stimulation does not lower dopamine, and there are no well-controlled studies of "dopamine fasting" (UConn's John Salamone).

  — [Harvard Health Blog](https://www.health.harvard.edu/blog/dopamine-fasting-misunderstanding-science-spawns-a-maladaptive-fad-2020022618917); [The Scientist](https://www.the-scientist.com/debunking-the-dopamine-detox-trend-72036); [UConn Q&A with Salamone](https://today.uconn.edu/?p=157670)

### Inferences
- Myth list for the report:
  - **"Dopamine = pleasure"** is wrong. It is mainly a wanting/learning/prediction-error signal.
  - **"Every reward = a hit"** is wrong. Fully predicted rewards produce little phasic response at delivery; the response moves to the cue.
  - **"Dopamine detox resets you"** has no evidence base.
  - **"More dopamine = more motivation, always"** is oversimplified, because the system is tonic + phasic and multi-region.
- **App implication:** design the *cue and anticipation* moment as carefully as the reward, e.g. a "chest" or progress bar that fills before the reveal. The reveal matters less than the run-up and the uncertainty about it.
- **App implication:** the same +10 XP every day becomes neurally "expected" and loses its signal value. Keep a predictable backbone (for competence and trust) and add *occasional* better-than-expected surprises.
- **App implication:** because wanting can separate from liking, don't optimize for compulsive opens. Measure whether users *like* the behaviour (enjoyment ratings after a workout or meditation), not only whether they open the app.
- Lab vs real world: almost all mechanistic evidence comes from primates and rodents. Linking it to app engagement is an extrapolation.

### Gaps
- No human study directly links dopamine prediction-error magnitude to long-term habit-app adherence. "Dopamine hit" claims about specific app features are unmeasured.
- The phasic vs tonic dopamine distinction and its relevance to "dopamine detox" did not come up in these searches.

---

## 2. Reinforcement schedules: variable-ratio vs fixed rewards, games/apps, loot boxes and gambling

### Takeaway
Classic operant work shows variable-ratio (VR) schedules produce high, steady response rates and resistance to extinction. Games use them deliberately through loot and random drops. In health apps, though, **randomized lotteries have not reliably beaten simpler incentives**, and **loss-framed or "return" incentives did better**. Monetized random rewards (loot boxes) correlate consistently but modestly with problem gambling (r ≈ .2–.3, cross-sectional). This is the main ethical red line.

### Cited Findings
- **(B, animal lab)** Ferster and Skinner (1957) and Zeiler's reviews: VR schedules give high, steady responding and strong resistance to extinction compared with fixed-ratio and fixed-interval schedules, which show post-reinforcement pauses. — textbook operant literature; **[unverified in this session; no URL fetched]**
- **(B, human lab)** Near-misses in a slot-machine task:
  - increased the desire to keep playing even though they are objectively losses
  - recruited win-related striatal and insula circuitry

  — [Clark et al. 2009, Neuron 61:481](https://doi.org/10.1016/j.neuron.2008.12.031) (canonical; not re-fetched)
- **(C, cross-sectional, large)** Zendle and Cairns (2018, PLOS ONE):
  - n = 7,422 gamers; loot box spending was linked to problem gambling severity
  - direction unknown: it may be a gateway, or problem gamblers may spend more

  — [Zendle & Cairns 2018, White Rose eprint](https://eprints.whiterose.ac.uk/139116/1/journal.pone.0206767.pdf); [Univ. York press release](https://www.york.ac.uk/news-and-events/news/2018/research/researchers-find-link-problem-gambling-loot-boxes/)
- **(C)** The 2019 replication used a non-self-selected sample unaware of the study aims and found a similar link (η² = 0.051). — [Zendle & Cairns 2019, PMC6599795](https://pmc.ncbi.nlm.nih.gov/articles/PMC6599795)
- **(C)** Zendle et al. (2020): whatever the specific loot box features, selling them for real money is linked to problem gambling. — [White Rose eprint](https://eprints.whiterose.ac.uk/148267/1/CHB_Loot_Box_Features_Accepted.pdf)
- **(A-, review of correlational studies)** Spicer et al. (2022, *New Media & Society*), systematic review and meta-synthesis:
  - the mean effect for loot boxes ↔ problem gambling / problem video gaming was small (r = .21)
  - only 11 of 20 studies were significant

  — [Spicer et al., BCU open access](https://www.open-access.bcu.ac.uk/14466)
- **(A-)** The meta-analysis by Garea, Drummond, Sauer, Hall and Williams found significant small-to-moderate positive correlations between loot box spending and problem gambling (15 studies) and excessive gaming (7 studies). Causality is unresolved. — [Garea et al., UTAS figshare](https://figshare.utas.edu.au/articles/journal_contribution/Meta-analysis_of_the_relationship_between_problem_gambling_excessive_gaming_and_loot_box_spending/22996898/1/files/40746986.pdf)
- **(A, RCT, real world)** The Milkman et al. (2021, *Nature*) megastudy at 24 Hour Fitness:
  - n = 61,293; 54 four-week programs
  - 45% of interventions significantly raised gym visits, by 9–27%
  - **Best:** a small *bonus for returning after a missed workout* (+125 points ≈ $0.09), which gave **+27%** visits
  - Several interventions that experts expected to work did not

  — [Penn Today](https://penntoday.upenn.edu/news/wharton-study-best-ways-boost-workout-habits); [Milkman et al. 2021 (Caltech record)](https://authors.library.caltech.edu/records/mys88-cc756)
- **(B, RCT)** Patel et al. (2016, *Annals of Internal Medicine*), financial incentives for steps: the **loss-framed** incentive increased goal attainment, while gain-framed and **lottery** incentives did not differ significantly from control. — [Patel et al. 2016](https://doi.org/10.7326/M15-1635) **[unverified details; from domain knowledge]**

### Inferences
- **App implication:** use randomness only for *cosmetic or no-cost* surprises, e.g. a rare title, skin or lore card, or a "critical hit" double-XP day. Never put it behind payment or as paid loot boxes. Randomness bought with money is where the gambling correlation sits.
- **App implication:** don't make core progress (level, attributes) random. Competence feedback must be reliable (see §4). Randomness belongs on top, as a bonus layer.
- **App implication:** the strongest field result is a **"comeback bonus"** after a missed session (Milkman). Reward the *return*, not only the unbroken run. It also counters the streak "what-the-hell" problem in §6.
- **App implication:** don't use near-miss visuals that suggest "you almost got the legendary drop". That copies a gambling mechanic with lab evidence of increased persistence despite losses.
- Lab vs real world: VR superiority is mainly animal lab data. In real health-incentive trials, lotteries were not clearly superior.

### Gaps
- No RCT was found that isolates *variable vs fixed non-monetary XP/loot* in a habit app.
- Zeiler's specific review was not retrieved.
- The exact Spicer et al. problem-gambling-only effect (separate from problem video gaming) was not confirmed.
- Regulatory status of loot boxes in 2026 (e.g., Belgium, Netherlands, EU consumer-protection activity) was not researched.

---

## 3. Progress mechanics: goal-gradient, endowed progress, Zeigarnik, near-misses, completion/collection drive

### Takeaway
Effort accelerates as a goal gets closer (goal-gradient). Giving people *illusory* head-start progress raises completion (endowed progress). Both are robust field effects from loyalty programs. Evidence for the Zeigarnik effect (better memory for unfinished tasks) is weak or contested. Completion and collection drives are mainly theory and industry lore.

### Cited Findings
- **(B, field and online experiments)** Kivetz, Urminsky and Zheng (2006, *Journal of Marketing Research* 43:39–58):
  - Café "buy 10, get 1 free" customers **bought coffee more often as they approached the free coffee**.
  - A **12-stamp card with 2 pre-filled "bonus" stamps was completed faster** than a plain 10-stamp card (illusionary goal progress).
  - In a song-rating site, users visited more, rated more and persisted longer as they neared the reward.

  — [Columbia Business School summary](https://business.columbia.edu/faculty/research/goal-gradient-hypothesis-resurrected-purchase-acceleration-illusionary-goal); [full PDF](https://business.columbia.edu/sites/default/files-efs/pubfiles/1200/goalgradient.pdf)
- **(B, field experiment)** Nunes and Drèze (2006, *Journal of Consumer Research* 32:504–512):
  - car wash, ~300 customers
  - an 8-stamp card vs a 10-stamp card with 2 pre-stamped (same number of real purchases required)
  - the pre-stamped group completed more often and shortened inter-visit times as they approached the goal

  — [Nunes & Drèze summary (Silicon Canals)](https://siliconcanals.com/t-car-wash-loyalty-cards-endowed-progress/); [Game Developer article](https://gamedeveloper.com/game-platforms/the-psychology-of-games-the-endowed-progress-effect-and-game-quests)
  - The commonly cited completion rates are **34% (endowed) vs 19% (plain)**. **[unverified this session; check the original paper]**
- **(B, human lab)** Near-misses increase motivation to continue gambling. — [Clark et al. 2009](https://doi.org/10.1016/j.neuron.2008.12.031) (see §2)

### Inferences
- **App implication (endowed progress):** start every new level or quest at e.g. 10–20% filled, through onboarding XP or "you already did today's walk". It's cheap and field-validated.
- **App implication (goal-gradient):** use short, visible progress bars, like a weekly quest of 5 sessions or a level bar. Avoid long horizons with no visible movement. Consider sub-goals so users are always "near" something.
- **Caution:** goal-gradient also predicts a **post-reward slump**: motivation dips right after a reward is earned. Immediately show the next bar, partly pre-filled, after each level-up.
- **App implication (Zeigarnik / open loops):** an "unfinished quest" indicator can prompt resumption, but don't rely on it as a memory effect. Too many open loops will create guilt and stress.
- **App implication (collection):** badge or achievement collections should map onto *meaningful variety*, e.g. "tried 5 meditation types". That way the completion drive supports real behaviour, not grinding.

### Gaps
- **Zeigarnik:** no source was fetched. A 2025 meta-analysis reportedly found no reliable general memory advantage for interrupted tasks, with some support for a tendency to resume (the Ovsiankina effect). **[unverified; needs checking before use]**
- Completion/collection drive in games is mainly design lore. No controlled habit-app evidence was found.

---

## 4. Competence feedback, flow, Self-Determination Theory (PENS) and "juice"

### Takeaway
The best-supported explanation of why games feel good is need satisfaction, especially **competence** and **autonomy** (plus relatedness), rather than rewards per se. Immediate, informative feedback ("juice") supports perceived competence. Flow needs a challenge–skill balance, which a level system should provide adaptively.

### Cited Findings
- **(B, 4 studies, survey/lab)** Ryan, Rigby and Przybylski (2006, *Motivation and Emotion*):
  - Perceived in-game **autonomy and competence predicted enjoyment, game preference and pre→post-play well-being change**.
  - Competence and autonomy were tied to intuitive controls and to presence or immersion.
  - Autonomy, competence and relatedness independently predicted enjoyment and future play.
  - The work led to the **PENS** (Player Experience of Need Satisfaction) measure.

  — [Springer PDF, doi 10.1007/s11031-006-9051-8](https://link.springer.com/content/pdf/10.1007%2Fs11031-006-9051-8.pdf); [Rochester PDF](https://www.rochester.edu/warner/lida/wp-content/uploads/2022/11/02bfe513dd59366750000000.pdf); [SDT Center on PENS](https://selfdeterminationtheory.org/player-experience-of-needs-satisfaction-pens/)
- **(A-)** Deci et al. (1999): **positive informational feedback enhanced intrinsic motivation** (free-choice d ≈ +0.33; self-reported interest d ≈ +0.31). The effect was stronger in college students than children. — [Deci, Koestner & Ryan 1999 PDF](https://leeds-faculty.colorado.edu/dahe7472/deci%201999.pdf) **[d values from domain knowledge; abstract not re-fetched]**
- **(A, education meta-analysis)** Sailer and Homner (2020, *Educational Psychology Review*):
  - gamification had small positive effects on cognitive, motivational and behavioural learning outcomes
  - roughly g ≈ .49 / .36 / .25

  — [Sailer & Homner 2020](https://doi.org/10.1007/s10648-019-09498-w) **[values unverified this session]**

### Inferences
- **App implication (competence):** XP and levels should *inform* the user ("your 20-min run pace improved 4%", "meditation consistency up"). Pure points with no meaning don't. Informational feedback is the motivation-enhancing kind.
- **App implication (flow):** adapt quest difficulty to recent performance, keeping challenges slightly above current level. Let users pick difficulty (autonomy).
- **App implication (juice):** add instant micro-feedback on check-in, such as animation, sound, haptics or XP particles. It's cheap and signals competence. Keep it short, and give it to *the behaviour*, not to opening the app.
- **App implication (autonomy):** let users choose quests, class or skill trees, and rest days. Imposed daily quotas reduce autonomy.
- **App implication (relatedness):** an optional party or guild can add relatedness. See the STEP UP results in §7: competition beat pure support.

### Gaps
- No controlled evidence was found on "juice" in health apps. Jonasson and Purho's "Juice it or lose it" (2012 talk) and a CHI PLAY study on juicy design were not retrieved.
- Csikszentmihalyi's flow work was not re-fetched. The challenge–skill balance is classic theory, but the evidence for flow-adaptive habit apps is thin.

---

## 5. Overjustification effect: can gamification crush intrinsic motivation, and how to avoid it

### Takeaway
A 128-study meta-analysis found that **expected, tangible, task-contingent rewards undermine later free-choice intrinsic motivation**, while **positive verbal or informational feedback enhances it**. The size and generality of the effect are contested (Cameron & Pierce). The risk is highest for behaviours people already enjoy (e.g. meditation or running for its own sake) and for children.

### Cited Findings
- **(A, meta-analysis, mostly lab)** Deci, Koestner and Ryan (1999, *Psychological Bulletin*), 128 studies:
  - Engagement-contingent, completion-contingent and performance-contingent rewards significantly undermined free-choice intrinsic motivation (d = −0.40, −0.36, −0.28).
  - All rewards, all tangible rewards and all expected rewards did too.
  - Tangible rewards were more detrimental for children than for college students.

  — [Deci, Koestner & Ryan 1999, PubMed 10589297](https://pubmed.ncbi.nlm.nih.gov/10589297/); [PDF](https://leeds-faculty.colorado.edu/dahe7472/deci%201999.pdf)
  - Further values: all tangible rewards d ≈ −0.34; **unexpected tangible rewards and task-noncontingent rewards were non-significant**. **[unverified; from domain knowledge of Table/abstract]**
- **Contested:** Cameron and Pierce (1994) and later reanalyses concluded that negative effects are limited. On their reading, they appear mainly for **high-interest tasks** when rewards are **tangible, expected, and loosely tied to performance level**, and they are easily avoided in applied settings. — [Cameron & Pierce critique, Springer](https://link.springer.com/doi/10.1007/BF03392017); [Deci, Koestner & Ryan 2001 reply, Review of Educational Research](https://selfdeterminationtheory.org/SDT/documents/2001_DeciKoestnerRyan.pdf)

### Inferences
- **App implication:** frame XP and levels as **information about growth**, e.g. a "skill tree of real abilities". Avoid framing them as **payment for doing the activity** ("meditate → earn coins → buy stuff").
- **App implication:** surprise rewards (unexpected loot after a session) carry less overjustification risk than announced "do X, get Y" contracts. That fits the dopamine-surprise logic in §1.
- **App implication:** for activities users already love (e.g. a habitual runner), keep gamification **light or optional**. Offer a "minimal mode" without XP. Gamification helps most where intrinsic motivation starts low (e.g. early discipline habits).
- **App implication:** avoid controlling language ("You must complete today's quest!"). Use informational language ("3 sessions this week, your most consistent month").
- **App implication:** design for **internalization** (identity: "you are a runner"), so value remains when points stop mattering.
- Lab vs real world: most overjustification data come from short lab sessions with puzzles. Real-world app evidence of undermining is sparse.

### Gaps
- No RCT was found measuring post-gamification intrinsic motivation drop in a habit app.
- The exact d values for tangible, unexpected and verbal reward subgroups could not be verified (PubMed blocked).

---

## 6. Loss aversion and streaks (streak freeze, Duolingo): benefits and downsides (anxiety, burnout, "what-the-hell" quitting)

### Takeaway
Streaks are a strong engagement lever that Duolingo openly bases on **loss aversion**. Peer-reviewed work shows intact streaks increase continued engagement, and **broken streaks reduce it**: people may switch or quit, especially when they blame themselves. Mitigations: streak freezes or repairs, and rewarding comebacks. Hard retention data on freezes is not public.

### Cited Findings
- **(D, company source)** Duolingo says it uses loss aversion ("you're particularly averse to losing something, like a learning streak"). The Streak Freeze lets users pause a day, and up to two freezes can be equipped. Motivation varies with streak length. — [Duolingo blog: How the streak builds habit](https://blog.duolingo.com/how-duolingo-streak-builds-habit)
- **(D, secondary)** A Mobbin analysis of 859 streak designs argues that streaks are "about losing". It quotes a Duolingo retention lead calling a streak change "a massive win", tied to ~10,000 more daily openers. The specific change was not confirmed. — [Mobbin](https://mobbin.com/blog/streaks-are-about-losing-a-study-of-859-streak-designs)
- **(B, 7 studies)** Silverman and Barasch (2023, *Journal of Consumer Research* 49(6):1095–1117), "On or Off Track":
  - **intact streaks** shown in behaviour logs increase further engagement compared with broken ones, independent of actual past behaviour
  - the effect is stronger when people **blame themselves** for the break and weaker when the streak **can be repaired**
  - people will pay costs (e.g. watch ads) to repair streaks
  - maintaining a streak becomes a goal in itself
  - in a language-learning example, people switched to a new language after a break rather than rebuilding

  — [CU Boulder summary](https://www.colorado.edu/business/faculty-research/2023/04/19/or-track-how-broken-streaks-affect-consumer-decisions); [UDaily](https://udel.edu/udaily/2024/march/power-of-streaks-motivation-jackie-silverman); [Psychology Today (Markman)](https://www.psychologytoday.com/us/blog/ulterior-motives/202306/how-broken-streaks-sap-motivation)
  - In one study, ~66% chose another strength exercise when the streak was intact vs ~58% when it was broken. This figure is from secondary coverage, single study.
  - Silverman advises apps **not to highlight broken streaks** (e.g. no "you lost your streak" notifications).
- **(A, megastudy)** A small bonus for **returning after a missed workout** was the top intervention (+27% gym visits). Milkman's interpretation is that it focuses attention on not missing twice. — [Penn Today](https://penntoday.upenn.edu/news/wharton-study-best-ways-boost-workout-habits)
- **(B, RCT)** Loss-framed incentives outperformed gain and lottery framing for steps. — [Patel et al. 2016](https://doi.org/10.7326/M15-1635) **[unverified details]**
- **(B, field)** Habit formation took a median of ~66 days (range ~18–254), and **missing a single day did not materially impair habit formation**. — [Lally et al. 2010, EJSP](https://doi.org/10.1002/ejsp.674) (canonical; not re-fetched)

### Inferences
- **App implication:** use streaks, but build in **forgiveness**:
  - earnable streak freezes or "rest day" tokens
  - **repairable** streaks (e.g. do a double session within 48 h)
  - weekly targets ("4 of 7 days") instead of strict daily chains for sport, which needs rest days
- **App implication:** never shame a broken streak. Show "longest streak", "total sessions" and a **"comeback quest" with bonus XP** instead. This directly counters the what-the-hell or abstinence-violation reaction and matches the Milkman result.
- **App implication:** let lifetime XP and level **never decrease**. Losses should apply only to bonus multipliers (e.g. a "streak buff"), so loss aversion motivates without wiping out competence signals.
- **App implication:** for sport, daily streaks conflict with recovery science. Count rest and mobility days as valid streak actions to avoid overtraining and burnout.
- **App implication:** watch for streak *anxiety*, i.e. checking in only to save the streak with minimal effort ("1-minute meditation"). Track session quality, not just the tick.
- Lab vs real world: the Silverman and Barasch studies are mostly online experiments plus field logs. Duolingo's claims are unreviewed company data.

### Gaps
- No public, peer-reviewed data was found on how much Streak Freeze changes Duolingo retention.
- The weekend-dip figure (5–10% fewer daily users) appears only in a secondary source.
- The "what-the-hell effect" (Cochran & Tesser; Polivy & Herman abstinence violation) was not re-fetched. Its application to streaks is inferred from the Silverman/Barasch and Lally findings.
- No validated measure or prevalence data on "streak anxiety" was found.

---

## 7. Gamification effectiveness for physical activity and health behaviour, including decay after rewards stop

### Takeaway
Gamification reliably produces **small-to-moderate short-term increases** in physical activity (g ≈ 0.4 in RCT meta-analysis; ~+500 steps/day compared with non-gamified apps). Effects **shrink substantially after the intervention ends** (g ≈ 0.15–0.20 at follow-up), though some effect remains. In the best-known RCT, only the **competition** arm stayed significantly above control after the game stopped.

### Cited Findings
- **(B/A, RCT)** Patel et al. (2019) STEP UP trial, *JAMA Internal Medicine* 179(12):1624–1632:
  - n = 602 adults with overweight or obesity in 40 US states
  - 24 weeks, using wearables with behavioural-economics gamification (points, levels) plus **support, collaboration or competition**
  - All three arms increased activity vs control; **competition was best (≈ +920 steps/day)**
  - In 12-week follow-up, activity **declined in all arms**; only competition stayed significant (adjusted +569 steps/day). Support and collaboration were not significant.
  - Funded by Deloitte and the Penn Nudge Unit

  — [PMC6735420](https://pmc.ncbi.nlm.nih.gov/articles/PMC6735420); [Penn Medicine release](https://www.pennmedicine.org/news/news-releases/2019/september/using-a-wearable-device-to-exercise-more-add-competition-to-improve-your-results); [ACC Quick Take](https://www.acc.org/latest-in-cardiology/articles/2019/11/26/08/23/key-takeaways-regarding-gamification-to-increase-physical-activity)
- **(A, meta-analysis)** Mazeas et al. (2022, *JMIR* 24:e26779), PROSPERO-registered:
  - 16 RCTs, n = 2,407
  - pooled effect on PA **g = 0.42 (95% CI 0.14–0.69)**
  - **long-term effect at ~14 weeks post-intervention g = 0.15 (0.07–0.23)**, which the authors argue is not merely novelty
  - a published comment questions heterogeneity (very different gamification durations) and generalizability to older adults

  — [JMIR 2022 e26779](https://www.jmir.org/2022/1/e26779); [PMC8767479](https://www.ncbi.nlm.nih.gov/pmc/articles/PMC8767479/); [Comment, PMC9115653](https://www.ncbi.nlm.nih.gov/pmc/articles/PMC9115653/)
- **(A, meta-analysis)** *EClinicalMedicine* 2024 (vol. 76, 102798), gamified vs **non-gamified** health apps, adult controlled trials of ≥8 weeks:
  - **+489 steps/day (95% CI 64–914; high certainty)**
  - BMI −0.28 kg/m² (moderate certainty)
  - weight ≈ −0.70 kg
  - the authors call this a "slight" improvement

  — [PubMed 39764571](https://pubmed.ncbi.nlm.nih.gov/39764571/)
- **(A-, small meta-analysis)** In 6 RCTs of cardiovascular patients (*JMIR Serious Games* 2025):
  - short-term g = 0.32 (0.19–0.45)
  - maintenance at ~2.5 months post-intervention g = 0.20 (0.12–0.29), with the **95% prediction interval −0.01 to 0.41 including zero**

  — [JMIR Serious Games 2025 e64410](https://games.jmir.org/2025/1/e64410)
- **(A-, meta-analysis)** In children and adolescents (2025), gamification increased MVPA (SMD 0.15, 95% CI 0.01–0.29) and reduced BMI. — [PMC12445784](https://pmc.ncbi.nlm.nih.gov/articles/PMC12445784)
- **(A, megastudy)** Real-world gym nudges: 45% of 54 programs worked during 4 weeks (+9–27%). Persistence after the program was a stated limitation of most interventions. — [Penn Today](https://penntoday.upenn.edu/news/wharton-study-best-ways-boost-workout-habits); [CMU news](https://www.cmu.edu/dietrich/news/news-stories/2021/megastudy-exercise.html)
- **(B/C, early review)** Hamari, Koivisto and Sarsa (2014) found gamification effects generally positive but context- and user-dependent, with many studies showing novelty effects. — [Hamari et al. 2014, HICSS](https://doi.org/10.1109/HICSS.2014.377) (canonical; not re-fetched)

### Inferences
- Realistic expectation: an RPG layer should add roughly **+5–10% activity (≈ 500 steps/day scale)** over a plain tracker, *while active*. Expect decay after the novelty, i.e. after a few months.
- **App implication:** plan for decay. Use content cadence (new seasons or arcs every 6–12 weeks), **adaptive difficulty**, and above all transfer motivation to *intrinsic and identity* sources before the points wear off.
- **App implication:** social **competition** had the best persistence in STEP UP. Offer optional leaderboards or duels among friends, matched by level (and opt-out, for users who dislike competition).
- **App implication:** "graduate" users rather than holding them, e.g. "habit mastered" milestones at ~2–3 months (Lally median 66 days) that taper rewards for automatic habits. Rewarding behaviour that is already habitual adds little and risks overjustification.
- **App implication:** combine gamification with proven behaviour-change techniques (goal setting, self-monitoring, implementation intentions). Meta-analyses show gamification *adds* to apps; it doesn't replace them.
- Lab vs real world: §7 is the only section with strong real-world RCT evidence. The effects are real but modest, and they decay.

### Gaps
- No meta-analysis specifically on **meditation or mindfulness** app gamification was found.
- No direct evidence was found on **RPG/level systems** (as opposed to points, badges and leaderboards) for health behaviour, e.g. Habitica-style trials.
- The 2024 *EClinicalMedicine* paper's author list and post-intervention follow-up data were not confirmed.
- Long-term (>12-month) data after gamification stops are essentially absent.
