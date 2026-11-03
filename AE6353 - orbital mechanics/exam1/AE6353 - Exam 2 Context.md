---
title: AE6353 - Exam 2 Context
type: context
permalink: brain/ae6353-orbital-mechanics/exam1/ae6353-exam-2-context
note_type: context
course: AE6353
tags:
- gt
- exam-prep
- context
related:
- '[[AE6353 - Running Notes]]'
- '[[AE6353 - Test 1 Study Guide]]'
- '[[AE6353 - Orbital Maneuvers Practice Problems]]'
- '[[AE6353 - Orbital Perturbations Practice Problems]]'
- '[[AE6353_Equation_Sheet_Test2.pdf]]'
---

# AE6353 — Exam 2 Context File

> [!abstract] What this file is
> A briefing for building Exam 2 study guides (by an AI assistant or by hand). It records (1) what Exam 2 will and will not cover, as reported by the student after the professor's guidance, (2) what Exam 1 looked like and where points were lost, (3) what is on the Exam 2 equation sheet and what is *missing* from it, and (4) topic-by-topic depth targets. It does **not** replace the notes. For the lecture content and its form, read [[AE6353 - Running Notes]] (and the per-day files in `refined notes/`). Source material for this file: the seven Exam 1 photos in this folder, `AE6353_Equation_Sheet_Test2.pdf`, the running notes, the Test 1 study guide, and the two practice-problem sets.

---

## 1. Exam 2 profile

### 1.1 Rules relayed by the student (treat as authoritative)

| Item | Guidance |
|---|---|
| **Scope** | **Comprehensive** — everything from the start of the course **up to and including orbital perturbations**. Exam 1 material is fair game again. |
| **Iteration** | **No iterative / numerical-method problems.** Nothing that requires solving Kepler's equation for $E$ from $M$, Newton–Raphson, bisection, $p$-iteration or $z$-iteration for Lambert, or solving for the universal anomaly $\chi$ from $\Delta t$. |
| **Question types** | (a) "Given this, show that…" derivations; (b) arithmetic / plug-and-chug calculations; (c) orbital maneuvers; (d) **maybe one** perturbations question. |
| **Perturbations** | **Conceptual only. No derivations, no computation.** Expect "describe / discuss / explain why / what is the effect of…". |
| **Maneuvers** | **Exactly one** $\Delta V$ / maneuver question **with computation**. It will **not** be an interplanetary transfer. |
| **Base equations** | Keep reviewing the fundamentals: vis-viva, $h=rv\cos\gamma$, $p=h^2/\mu$, $r=p/(1+e\cos\theta)$, $\mathcal E=-\mu/2a$, etc. These resurface inside maneuver and show-that questions. |

> [!note] Interpretation flags (please confirm if any of these are wrong)
> - The shorthand "some of them will be given this show that, arithmetic, maneuvers maybe one perturbation" was read as a list of question *types*, not as "equations will be given". The Exam 1 professor also promised that derivations would **not** be the ones in the notes; assume the same here (see §7).
> - "Up to perturbations" is read as excluding everything after the perturbations lecture block: **sphere of influence, patched conics, interplanetary transfers, gravity assists** are out. Third-body effects sit *inside* the perturbations block and are treated as conceptual-only.
> - "No iteration" is read as removing the *solving* side of Kepler, universal-variable and Lambert problems. The closed-form directions stay in scope (θ → E → M → Δt; given $\chi$ or $z$, evaluate $\Delta t$ or $f,g$; given $f,g$ and $\bar r_1,\bar r_2$, get $\bar v_1$).
> - Hyperbolic trig ($\sinh,\cosh$): Exam 1 excluded it, but the Exam 2 sheet **does** list the hyperbolic Kepler equation and the $z<0$ forms of $C(z),S(z)$. Treat as low-priority but possible; hyperbolic *geometry* ($v_\infty$, $\delta$, $\Delta$, $e>1$) is definitely fair.
> - Date and duration of Exam 2 are not recorded here.

### 1.2 In / out table

| Topic (notes order) | Status | Depth |
|---|---|---|
| N-body, constants of motion (10 of 12), CM motion | **In** | Conceptual + could be a short show-that |
| Two-body EOM, $\mathcal E$, $\bar h$, conservation proofs | **In** | Show-that candidate |
| Trajectory eq., eccentricity vector, conics, $a,e,p,r_a,r_p,P$ | **In** | Core arithmetic |
| Hyperbola / parabola ($v_\infty$, $\Delta$, $\delta$, $v_{esc}$) | **In** | Arithmetic |
| 6 orbital elements, ICRF/ECI/ECEF, time systems, DU/TU | **In** | Identification + canonical-unit arithmetic |
| Perifocal frame, 3-1-3 rotation, $\bar r,\bar v\leftrightarrow$ elements | **In** | Procedure fluency |
| Hodograph ($R=\mu/h$, $\bar c_h$, $\beta$) | **In** | Show-that candidate (was Exam 1 P4) |
| Kepler's eq., $E$, $M$, $n$, closed-form time of flight | **In (closed form only)** | Arithmetic |
| Barker (parabolic), hyperbolic Kepler | In, low priority | Formula recognition |
| Universal variables ($\chi$, $z$, $C$, $S$), $f$ and $g$ | **In (no solving for $\chi$)** | Evaluate / identify / show-that |
| Lambert's problem | **Setup only** | Know the inputs/outputs, short-way vs long-way, $\bar v_1=\frac1g(\bar r_2-f\bar r_1)$. No iteration. |
| Impulsive maneuvers, Hohmann, bi-elliptic, bi-parabolic, plane changes, general transfer | **In — the one computation question** | Full computation |
| Perturbations: RTN frame, Gauss equations, drag, $J_2$, sun-sync, 3rd body | **In — conceptual only** | Describe / discuss |
| SOI, patched conics, interplanetary transfers, gravity assist | **Out** | — |
| Attitude dynamics, SRP, anything not in notes | Out (SRP appears only in the practice set) | — |

---

## 2. Exam 1 post-mortem (30 Sep 2026, graded **76/100**)

### 2.1 Format evidence
- 100 points: **legibility 5**, P1 10, P2 10, P3 10, P4 15, P5 15, P6 35. Closed book, closed notes, **calculator allowed**, no AI/MATLAB. "Show all work to receive full credit; write legibly and **box your answers**." Honor-code signature on page 1.
- Equation sheet was provided (Test 1 sheet). Expect the same for Exam 2 (`AE6353_Equation_Sheet_Test2.pdf`).
- Question archetypes seen: **label a diagram**, **"what can you compute?" reasoning**, **conceptual numeric (ratio given)**, **"show that" from the hodograph**, **"show that" vector algebra**, **multi-part applied problem with a sketch and a time of flight**.

### 2.2 Problem-by-problem

| # | Task | Score | What happened | Lesson for Exam 2 |
|---|---|---|---|---|
| 1 | Label $a,b,c,p,\theta,\bar r,\bar v,\gamma,\beta$, foci on an ellipse | 9/10 | Nearly full; the $\bar v$/$\gamma$/$\beta$ angle drawing at the bottom was marked up in red. | Be able to draw the velocity vector, local horizontal, local vertical, $\gamma$ (from horizontal) and $\beta$ (hodograph heading) correctly and distinguish them. |
| 2 | $r=1.5$ DU, $v=1$ DU/TU: which of $a,p,e,\mathcal E,h,r_p$ can be computed? | 9/10 | Got $\mathcal E=-0.1667$ DU²/TU² and $a=3.0$ DU. Correctly said $p,e,h,r_p$ are not computable, but the *reason* was graded as partly wrong: "don't need $\theta$", "don't need vector form". | The missing ingredient is the **flight path angle $\gamma$** (equivalently $\bar r\cdot\bar v$): $h=rv\cos\gamma$ needs it. Magnitudes alone give only $\mathcal E$ and $a$ (plus $P$, orbit type, $v_c$, $v_{esc}$ comparisons). |
| 3 | At periapsis $v=1.2\,v_c$. Find $e$, orbit type. | **2/10** | Wrote $\mu=v^2r/1.2$ (forgot to square the 1.2), got $p=r/1.2$ and **$e=-0.1667$**, noticed $e<0$ was impossible, then guessed "probably elliptical". | **Sanity-check every result: $e\ge 0$.** Correct: $\gamma=0$ at periapsis, $h=r_pv_p$, $p=h^2/\mu=r_pv_p^2/\mu=1.44\,r_p$, so $1+e=1.44$, **$e=0.44$, elliptical** ($1.2<\sqrt2=v_{esc}/v_c$). General shortcut: $e=(v_p/v_c)^2-1$. |
| 4 | Show $a=\mu/(R^2-\bar c_h\cdot\bar c_h)$ from hodograph | 15/15 | Clean: $a=p/(1-e^2)$, $e^2=c_h^2/R^2$, $R=\mu/h$. | Model of a good show-that: start from known identities, substitute, cancel $h$. |
| 5 | From $\mu\bar e=\bar v\times\bar h-\frac\mu r\bar r$ show $\mu\bar e=(\mathcal E+\frac{v^2}2)\bar r-(\bar r\cdot\bar v)\bar v$ | 10/15 | BAC–CAB applied correctly but wrote $(\bar v\cdot\bar v)=1$ instead of $v^2$, and a sign slip combining terms; ran out of time ("need more time to think"). | $\bar v\times(\bar r\times\bar v)=v^2\bar r-(\bar r\cdot\bar v)\bar v$. Use $\mu/r=v^2/2-\mathcal E$: $\mu\bar e=v^2\bar r-(\bar r\cdot\bar v)\bar v-(\frac{v^2}2-\mathcal E)\bar r=(\mathcal E+\frac{v^2}2)\bar r-(\bar r\cdot\bar v)\bar v$. Drill vector-identity algebra for speed and sign care. |
| 6 | LLO probe impact (7 parts, 35 pts) | 26/35 | Parts 1–4 (a, e, $\mathcal E$, impact speed) were fully correct. The 9 lost points were in parts 5–7 (impact angle from local vertical, sketch, time apoapsis → impact); those pages were not photographed. | Time-of-flight with Kepler's equation and the flight-path-angle / "angle from vertical" bookkeeping need rehearsal. See the model solution below. |

**Pattern across the misses:** (i) algebra / squaring / sign slips (P3, P5), (ii) wrong *reasoning* even with right conclusions (P2), (iii) multi-step time-of-flight and angle parts (P6). No conceptual gap in the fundamentals — the fixes are drills and sanity checks.

### 2.3 Model solution for P6 (verified numerically; use as a template)
Moon: $R_m=1737$ km, $\mu=4903$ km³/s². Probe: $r_a=1737+300=2037$ km, $r_p=1737-700=1037$ km (periapsis is *below the surface*, so the ellipse is cut off by the Moon).
1. $a=(r_a+r_p)/2=1537$ km  2. $e=(r_a-r_p)/(r_a+r_p)=0.3253$  3. $\mathcal E=-\mu/2a=-1.5950$ km²/s²
4. Impact speed at $r=1737$: $v=\sqrt{2(\mathcal E+\mu/r)}=1.5670$ km/s
5. $p=a(1-e^2)=1374.3$ km, $h=\sqrt{\mu p}=2595.8$ km²/s, $\cos\gamma=h/(rv)=0.9537\Rightarrow|\gamma|=17.5^\circ$ (descending). **Angle from local vertical $=90^\circ-17.5^\circ=72.5^\circ$.** (Read the wording: "local vertical", not "local horizontal".)
6. Sketch: LLO circle of radius 2037 km; ellipse tangent to it at apoapsis (release point), periapsis point inside the Moon, impact point where the ellipse crosses the lunar surface circle ($r=1737$), and mark $a$ along the major axis.
7. At impact $\cos\theta=(p/r-1)/e=-0.642\Rightarrow\theta=129.9^\circ$ (inbound: $230.1^\circ$, i.e. $50.1^\circ$ past apoapsis). $\cos E=(\cos\theta+e)/(1+e\cos\theta)=-0.400\Rightarrow E=113.6^\circ$ (inbound branch measured from apoapsis, $E=\pi\to2\pi-1.982$). $n=\sqrt{\mu/a^3}=1.162\times10^{-3}$ s⁻¹. $\Delta M=\pi-(E-e\sin E)=1.4573$ rad, so **$\Delta t=\Delta M/n\approx1254$ s $\approx20.9$ min.**

---

## 3. The Test 2 equation sheet (3 pages) — what you get, what you don't

### 3.1 Provided
- **Page 1:** gravitation / N-body energy; $\ddot{\bar r}=-\mu\bar r/r^3$; $\mathcal E=v^2/2-\mu/r$, $\bar h$, $h=rv\cos\gamma$; $r=p/(1+e\cos\theta)$, $p=h^2/\mu$; $\mu\bar e=\bar v\times\bar h-\frac\mu r\bar r$; $r_p,r_a,p$ in $a,e$; $e=c/a$, $e=\frac{r_a-r_p}{r_a+r_p}$; $\mathcal E=-\mu/2a$; $P$; $v_c$, $v_{esc}$; perifocal velocity; hodograph ($R,\bar c_h,\tan\beta$).
- **Page 2:** Kepler: $M=n(t-t_0)=E-e\sin E$, $n$, the $\theta\leftrightarrow E$ conversions, $\tan\frac E2=\sqrt{\frac{1-e}{1+e}}\tan\frac\theta2$; **Barker's** equation; **hyperbolic Kepler**; universal variables ($\chi$ written as $x$): $z=x^2/a$, $\sqrt\mu\Delta t$, $r$, $C(z)$, $S(z)$, $x=\sqrt a\Delta E$; **$f,g,\dot f,\dot g$** (in $\Delta\theta$, $x$, $C$, $S$) and $f\dot g-\dot fg=1$.
- **Page 3:** bi-parabolic ratio $\frac{\Delta v}{v_1}=(\sqrt2-1)(1+\sqrt{1/R})$; plane change $\Delta v=2v_1\sin(\Delta i/2)$; RTN force decomposition; **Gauss equations** for $\dot a,\dot e,\dot\Omega,di/dt$; ballistic coefficient $\beta=m/(C_DA)$ and $\dot a=-\sqrt{\mu a}\,\rho/\beta$; $J_2$ potential $U_{CB+J_2}$; $\dot\Omega_{J_2}$ (instantaneous) and the orbit-averaged $\bar{\dot\Omega}_{J_2}=-\frac32nJ_2(R_e/p)^2\cos i$; vector triple-product identities.

### 3.2 **Not** on the sheet — must be known or derived from vis-viva
- Hohmann $\Delta V_1,\Delta V_2$, total, and time of flight $\pi\sqrt{a_t^3/\mu}$.
- Bi-elliptic $\Delta V_{1,2,3}$, and the crossover ratios.
- Combined plane-change + speed-change (law of cosines).
- General coplanar transfer with flight path angles ($\Delta V^2=V_1^2+V_{t1}^2-2V_1V_{t1}\cos\Delta\gamma$).
- $v^2=\mu(2/r-1/a)$ (derive in one line from the two $\mathcal E$ equations).
- $\tan\gamma=\frac{e\sin\theta}{1+e\cos\theta}$, $v_pv_a=\mu/a$, $h=\sqrt{\mu a(1-e^2)}$, etc. (see [[AE6353 - Test 1 Study Guide]] §9).
- Everything about the RTN-frame definitions, drag direction, and the *meaning* of each perturbation term.

> [!warning] Errata — do not trust these as printed
> - **Sheet:** $di/dt=\frac{rN}{\sqrt{\mu p}}\sin(\omega+\theta)$ should be **$\cos(\omega+\theta)$**. (Physical check: inclination changes most efficiently at the nodes, where $\omega+\theta=0^\circ$ or $180^\circ$; $\dot\Omega$ with $\sin(\omega+\theta)$ peaks $90^\circ$ from the nodes.)
> - **Running notes (2026-10-28):** $\dot\Omega_{J_2}$ is printed with $hp$ and $(1+e\cos\theta)^2$; the sheet's $hp^3$ and $[1+e\cos\theta]^3$ are correct. $P_2(x)=(3x^2-1)/2$ (notes drop the ½). $J_2$ potential leading term is $\mu/r$. $\Delta V_{tot}=|\Delta V_1|+|\Delta V_2|$ (a **sum**, not a difference). Bi-elliptic $\Delta V_2$ first-ellipse speed is $\sqrt{2(\mu/r_b+\varepsilon_{t1})}$. Phase-3 $V_p$ must be squared (out of scope anyway). The $\dot a$ Gauss equation needs $Re\sin\theta$. The full correction lists are at the top of the two practice-problem files.
> - **Crossover ratio:** the lecture quotes $R>15.88$ for "any bi-elliptic beats Hohmann"; the standard textbook value is $R\approx15.58$. Likely a lecture typo — quote $11.94$ (bi-parabolic beats Hohmann) and $15.58$/$15.88$ as "about 15.6–15.9", and follow whatever the professor's slides say.

---

## 4. Review of foundations (comprehensive part) — what must be automatic

Keep every item below in the study guide as quick-fire drills, mixed in with the new material. Numeric examples already in the notes: ISS circular orbit ($v_c=7.663$ km/s, $P=92.76$ min), MRO capture orbit ($a=26{,}104$ km, $e=0.85$, $v_p=4.57$ km/s), Venus flyby ($e=1.508$, $\delta=83^\circ$), perigee-time example ($e=0.3$, $15^\circ\to130^\circ$, $\Delta t=2424$ s).

1. **Vis-viva in all forms:** $\mathcal E=\frac{v^2}2-\frac\mu r=-\frac\mu{2a}\Rightarrow v^2=\mu(\frac2r-\frac1a)$; $v_c=\sqrt{\mu/r}$, $v_{esc}=\sqrt2\,v_c$; $v_p=\sqrt{\mu(1+e)/r_p}$, $v_a=\sqrt{\mu(1-e)/r_a}$.
2. **Angular momentum:** $h=rv\cos\gamma=\sqrt{\mu p}$; at apsides $\gamma=0$ so $h=rv$; $h=v_\infty\Delta$ for hyperbolas; $h=2\,dA/dt$ (Kepler II).
3. **Conic geometry:** $p=a(1-e^2)$, $r_p=a(1-e)$, $r_a=a(1+e)$, $e=\frac{r_a-r_p}{r_a+r_p}$, $b=\sqrt{ap}$, $c=ae$; classification by $e$ and by sign of $\mathcal E$ ($<0$ ellipse, $=0$ parabola, $>0$ hyperbola).
4. **"What can I compute?" logic:** from $(r,v)$ magnitudes only → $\mathcal E,a,P$, orbit type; adding $\gamma$ → $h,p,e,r_p,r_a,\theta$ (quadrant from sign of $\gamma$).
5. **Time:** $M=E-e\sin E$, $n=\sqrt{\mu/a^3}$, $\tan\frac E2=\sqrt{\frac{1-e}{1+e}}\tan\frac\theta2$; multi-rev bookkeeping $2\pi k$; $P=2\pi\sqrt{a^3/\mu}$ (the *proof* of Kepler III was flagged "could show up on a test").
6. **Frames/elements:** six elements and what each controls, ICRF vs ECI vs ECEF, solar vs sidereal day, TAI vs UTC, DU/TU canonical units (Earth: 1 DU $=6378$ km, 1 TU $\approx807$ s, $\mu=1$). $R_P^I=R_3(\omega)R_1(i)R_3(\Omega)$.
7. **Hodograph:** circle of radius $\mu/h$, centered $\frac{\mu e}h\hat q$; $\bar e=\frac1R\bar c_h\times\hat w$; $\bar s\perp\hat r$ and the angle between $\bar v$ and $\bar s$ is $\gamma$.
8. **Universal variables / $f,g$:** $z=\chi^2/a$ with $z>0$ ellipse, $=0$ parabola, $<0$ hyperbola; $\chi=\sqrt a\,\Delta E$; $f,g$ as linear map of $(\bar r_1,\bar v_1)$; $f\dot g-\dot fg=1$ (proof: $\bar h$ conserved).
9. **Lambert:** inputs $\bar r_1,\bar r_2,\Delta t$, direction; $\cos\Delta\theta=\frac{\bar r_1\cdot\bar r_2}{r_1r_2}$ is quadrant-ambiguous (short way vs long way); outputs $\bar v_1,\bar v_2$ via $f,g$. **Concept only — no iteration.**

---

## 5. Maneuvers — the computation question

The professor's single computed question will be a coplanar and/or plane-change problem (not interplanetary). The sheet gives almost nothing here, so fluency with vis-viva is the whole game.

### 5.1 Concepts to cover
- **Impulsive vs finite burns:** $\Delta\bar V\approx\bar F\,\Delta t/m$; impulsive means position is unchanged during the burn and only velocity jumps.
- **Maneuver classes:** duration (impulsive / low-thrust) and direction (coplanar / non-coplanar). Coplanar burns change $a,e,\omega$ (and timing); non-coplanar burns can change $i$ and $\Omega$ too.
- **Intersection rule:** a transfer ellipse between circular orbits must satisfy $r_p\le r_1$ and $r_a\ge r_2$.
- **Burn direction:** $\Delta\bar V=\bar V_{after}-\bar V_{before}$ evaluated at the *same position*; $\Delta V_{tot}=\sum|\Delta\bar V_k|$.
- **Optimality statements:** Hohmann is the minimum-$\Delta V$ two-impulse transfer between coplanar circular orbits; not always best overall (bi-elliptic for large $R$); tangent burns are most efficient; plane changes are cheapest where speed is lowest (apoapsis) and must occur at a node.
- **Non-coplanar categories:** $i$ only, $\Omega$ only, or both; $i$-only change happens at a node.

### 5.2 Formulas to have ready (all derived from vis-viva; $R=r_2/r_1>1$, $V_1=\sqrt{\mu/r_1}$)
- **Generic coplanar transfer:** $a_t$, $e_t$ → $\mathcal E_t=-\mu/2a_t$, $h_t=\sqrt{\mu p_t}$; $V_{t1}=\sqrt{2(\mu/r_1+\mathcal E_t)}$; $\cos\gamma_{t1}=h_t/(r_1V_{t1})$; $\Delta V_1^2=V_1^2+V_{t1}^2-2V_1V_{t1}\cos\gamma_{t1}$ (circular start has $\gamma_1=0$); repeat at $r_2$; total is the **sum**.
- **Hohmann** ($a_t=\frac{r_1+r_2}2$, $\mathcal E_t=-\frac\mu{r_1+r_2}$, all burns tangent): $\Delta V_1=V_1\left(\sqrt{\tfrac{2R}{1+R}}-1\right)$, $\Delta V_2=\frac{V_1}{\sqrt R}\left(1-\sqrt{\tfrac2{1+R}}\right)$, ToF $=\pi\sqrt{a_t^3/\mu}$ (half the transfer period).
- **Bi-elliptic** ($r_b>r_2$): $a_{t1}=\frac{r_1+r_b}2$, $a_{t2}=\frac{r_2+r_b}2$; $\Delta V_1=\sqrt{2(\frac\mu{r_1}+\varepsilon_{t1})}-\sqrt{\frac\mu{r_1}}$, $\Delta V_2=\sqrt{2(\frac\mu{r_b}+\varepsilon_{t2})}-\sqrt{2(\frac\mu{r_b}+\varepsilon_{t1})}$, $\Delta V_3=\sqrt{\frac\mu{r_2}}-\sqrt{2(\frac\mu{r_2}+\varepsilon_{t2})}$ (corrected form; take magnitudes). ToF is the sum of two half-periods.
- **Bi-parabolic limit** ($r_b\to\infty$): $\Delta V/V_1=(\sqrt2-1)(1+1/\sqrt R)$ (on the sheet). Crossovers: Hohmann best for $R<11.94$; bi-parabolic better for $R>11.94$; any bi-elliptic better for $R\gtrsim15.6$–$15.9$ (see errata).
- **Pure plane change:** $\Delta V=2V\sin(\Delta i/2)$ (speed unchanged, at a node).
- **Plane change + speed change in one burn:** $\Delta V^2=V_a^2+V_b^2-2V_aV_b\cos\Delta i$.
- **General (non-tangent, non-coplanar) transfer:** $\Delta\bar V_k=\bar V_{t,k}-\bar V_k$ with $\bar V_t$ from Lambert's problem — conceptual only (needs iteration to solve).

### 5.3 Likely computation shapes
- LEO → GEO Hohmann (both $\Delta V$s, total, time of flight, transfer-orbit $a$ and $e$).
- Raise only apoapsis or periapsis of an elliptical orbit; resulting new $a,e,P$.
- Circular-orbit inclination change at a node ($\Delta V$ and propellant intuition), then combined with a Hohmann burn.
- Compare Hohmann vs bi-parabolic/bi-elliptic for a given $R$ (use the sheet's bi-parabolic formula).
- A "show that" version: e.g. show the Hohmann total $\Delta V$ in terms of $R$, show $\Delta V=2V\sin(\Delta i/2)$ from a velocity-triangle sketch, or show why a burn at periapsis is more efficient at changing apoapsis (Oberth-style, see [[AE6353 - Orbital Maneuvers Practice Problems]] Problem 3).

> [!tip] Study-guide instruction
> Skip practice problems 8–10 of the maneuvers set (patched-conic departure/arrival, gravity assist): out of scope. Problems 1–7 are in scope.

---

## 6. Perturbations — conceptual only

No derivations and no computation. The study guide should provide **short discussion answers** (3–6 sentences) a student could write on an exam, plus a few "which direction does it change?" questions. Points to cover:

1. **Why perturbations exist:** the 2BP assumes two point masses and gravity only. Real effects: non-spherical central body, atmospheric drag, solar radiation pressure, third bodies, and more.
2. **RTN (LVLH) frame:** $\hat e_r=\bar r/r$, $\hat e_n=\bar h/h$, $\hat e_t=\hat e_n\times\hat e_r$; perturbing force $\bar F=R\hat e_r+T\hat e_t+N\hat e_n$. Note $\hat e_t$ is *transverse* (perpendicular to $\hat r$), equal to the velocity direction only for circular orbits.
3. **Variational (Gauss) equations:** what they are (time rate of change of orbital elements as a function of perturbing force components) and how to *read* them: $R$ and $T$ change $a$ and $e$ (in-plane); $N$ changes only $i$ and $\Omega$ (plane); $\dot a\propto\dot{\mathcal E}$ because $\mathcal E=-\mu/2a$; $di/dt$ is largest at the nodes and $\dot\Omega$ is largest at maximum latitude (see errata).
4. **Atmospheric drag:** $T<0$, $R=N=0$ (near-circular); $\dot a=-\sqrt{\mu a}\,\rho/\beta<0$ so altitude decays and the orbit speeds up (paradox worth explaining); $\beta=m/(C_DA)$ — high $\beta$ means less drag; averaged $\dot e<0$, so drag **circularizes** elliptical orbits (drag acts hardest near periapsis, so apoapsis drops first); altitude-loss relation $\sqrt{a_f}-\sqrt{a_i}=-\frac{\sqrt\mu}2\frac\rho\beta\Delta t$ (just know what it says, no arithmetic); drag does not change the plane.
5. **Extended-body gravity:** potential from $\iiint G\rho\,dV/r$; a spherically symmetric (radially varying density, "onion") body acts as a point mass $U=\mu/R$ (shell-theorem result); real bodies need **spherical harmonics**: **zonal** ($m=0$, latitude only; $J_n$), **sectoral** ($m=n$, longitude bands), **tesseral** (all others). $J_2$ (equatorial bulge) dominates.
6. **$J_2$ effects:** the acceleration has a $z$-component that differs from the in-plane components (pulls toward the equatorial plane); the *secular* effect is **nodal regression**, $\bar{\dot\Omega}=-\frac32nJ_2(R_e/p)^2\cos i$: prograde orbits ($i<90^\circ$) regress westward, retrograde ($i>90^\circ$) precess eastward, polar orbits ($i=90^\circ$) do not move; faster for low altitude / small $p$ and small $e$-dependence through $p$.
7. **Sun-synchronous orbits:** choose $i$ so $\bar{\dot\Omega}$ equals Earth's heliocentric rate ($\approx360^\circ$/year $\approx0.986^\circ$/day) so the orbit keeps a fixed geometry relative to the Sun; requires $\cos i<0$, i.e. **retrograde** ($i\approx97$–$99^\circ$ for typical LEO).
8. **Third-body effects:** same $n$-body formulation with the origin shifted to the primary; the perturbing acceleration is $\sum_j\mu_j\left(\frac{\bar r_{sj}}{r_{sj}^3}-\frac{\bar r_{1j}}{r_{1j}^3}\right)$ = **direct term minus indirect term** (the differential/tidal pull on the satellite relative to the primary); magnitude $\sim\mu_jr/R^3$ so it grows with distance from the primary and with the third body's mass and shrinks with the third body's distance cubed.

> [!note] Beyond the lecture
> The practice set also touches the $J_2$ drift of $\omega$, the critical inclination ($63.4^\circ$), Molniya orbits, and solar radiation pressure. Those are **not** in the running notes; include them only as a clearly labeled "bonus / if you have time" block. Practice problems 1, 8 and 9 are derivation-style and therefore *less* relevant given the "conceptual only" rule; use them as optional depth.

---

## 7. "Show that" questions — what to expect and how to drill

Exam 1 evidence: P4 (hodograph) and P5 (eccentricity-vector identity) were the show-that problems. The Exam 1 professor said derivations would use *unfamiliar* combinations of sheet equations, not the notes' proofs. Plan on the same for Exam 2.

**High-probability show-that targets** (each is a few lines from the sheet):
- $v^2=\mu(2/r-1/a)$; $v_pv_a=\mu/a$; $r_pr_a=b^2$; $h=\sqrt{\mu a(1-e^2)}$; $\tan\gamma=\frac{e\sin\theta}{1+e\cos\theta}$; $v_{esc}=\sqrt2v_c$ (all in [[AE6353 - Test 1 Study Guide]] §9).
- Hodograph relations: $a=\mu/(R^2-\bar c_h\cdot\bar c_h)$ (done on Exam 1), $e=|\bar c_h|/R$, expressions for $p$ and $r_p$ from $R,\bar c_h$.
- Vector-identity derivations: eccentricity vector → energy form (Exam 1 P5), $h^2=(\bar r\times\bar v)\cdot\bar h$, $\dot r=\frac{\bar r\cdot\bar v}r$.
- $f,g$: $f\dot g-\dot fg=1$; $\bar v_1=\frac1g(\bar r_2-f\bar r_1)$; $f=1-\frac{r_2}p(1-\cos\Delta\theta)$ ↔ $f=1-\frac{\chi^2}{r_1}C$.
- Kepler: $P=2\pi\sqrt{a^3/\mu}$ from $h=2\,dA/dt$ and $A=\pi ab$ (flagged by the professor).
- Maneuvers: Hohmann $\Delta V$ in terms of $R$; bi-parabolic ratio (verify it from the sheet's definition); $\Delta V=2V\sin(\Delta i/2)$; compare two burn strategies.
- Perturbation-flavored show-thats are *possible but unlikely* given "conceptual only"; the safest in-scope one is $\dot a=\frac{2a^2}{\mu}\dot{\mathcal E}$ (from $\mathcal E=-\mu/2a$).

**Recurring moves** (full list in [[AE6353 - Test 1 Study Guide]] §9): $r\dot r=\bar r\cdot\bar v$; dot/cross the EOM with $\bar v$ or $\bar h$; BAC–CAB; permute triple products; evaluate at periapsis/apoapsis; $\mathcal E\leftrightarrow a$ substitution; $p=h^2/\mu=a(1-e^2)$ as the bridge. Always check units, signs and $e\ge0$.

---

## 8. Recommended structure for the Exam 2 study guide

Mirror [[AE6353 - Test 1 Study Guide]] (callout-based, collapsed solutions `> [!question]-`, Obsidian math). Suggested sections:

0. **Exam rules** (copy §1.1) + hard exclusions (iteration; interplanetary/SOI/patched conics/gravity assist).
1. **One-page "master map":** diagram of how $r$, $v$, $\gamma$, $h$, $p$, $e$, $a$, $\mathcal E$ connect, with the "what can I compute from what?" table (§4 item 4).
2. **Annotated equation-sheet walk-through** for the Test 2 sheet, with the errata flagged inline, and a "not on the sheet" box listing the maneuver formulas to memorize (§3.2).
3. **Foundations rapid-fire:** 15–20 short calculation/identification drills (circle/ellipse/hyperbola, $v_p$ vs $v_c$ ratios, canonical units, Kepler time, orbital elements). Include a drill on the **Exam 1 P3 trap** (squared ratio, $e\ge0$) and the **P2 trap** (needs $\gamma$).
4. **Show-that workshop:** 6–10 problems from §7, hints first, full solutions collapsed. Include the Exam 1 P5 BAC–CAB problem for redo.
5. **Maneuvers (priority):** Hohmann, bi-elliptic/bi-parabolic, plane change, combined burn; 5–6 numeric problems with Earth and non-Earth bodies, answers verified numerically; one fully worked LEO→GEO example with ToF; one problem mirroring Exam 1 P6's structure (multi-part, sketch, time-of-flight) but with a maneuver.
6. **Perturbations Q&A (conceptual):** ~12 short-answer prompts covering §6, each with a model answer of a few sentences, plus a "predict the sign" table (drag: $\dot a,\dot e$; $J_2$: $\dot\Omega$ for prograde/retrograde/polar; third body: scaling).
7. **Lambert / universal-variable concepts (no iteration):** short quiz on inputs/outputs, short vs long way, meaning of $z$, $f,g$ identities.
8. **Mixed practice exam (100 pts, mirroring Exam 1):** legibility 5 + 6 problems: label-the-diagram, "what can you compute", ratio/arithmetic, show-that, maneuver (35 pts, multi-part), conceptual perturbation. Provide a grading rubric and time targets.
9. **Night-before checklist** (extend the Test 1 list with maneuver formulas and perturbation sign table).

**Quality rules:** all numeric answers must be computed, not estimated; show units; box final answers; flag any place where the lecture notes disagree with a standard result (§3.2 errata) rather than silently correcting; do not include iterative-solution problems; keep perturbation items non-computational.

---

## 9. Source index

| Need | Where |
|---|---|
| Lecture content, in order | [[AE6353 - Running Notes]]; per-day files in `../refined notes/` |
| Exam 1 study guide (format to copy; derivation toolkit; worked examples) | [[AE6353 - Test 1 Study Guide]] |
| Maneuver drills (in scope: P1–P7) | [[AE6353 - Orbital Maneuvers Practice Problems]] |
| Perturbation drills (conceptual use) | [[AE6353 - Orbital Perturbations Practice Problems]] |
| Exam 2 equation sheet | `AE6353_Equation_Sheet_Test2.pdf` (this folder) |
| Exam 1 scans (graded) | seven `.jpg` files in this folder: cover/instructions (76/100), P1, P2, P3, P4, P5, P6 page 1 |
| Missing from the scans | Exam 1 P6 parts 5–7 and any second page; solutions reconstructed in §2.3 |