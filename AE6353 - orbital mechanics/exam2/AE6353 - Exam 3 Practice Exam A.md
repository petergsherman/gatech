---
title: AE6353 - Exam 3 Practice Exam A
type: practice_problems
note_type: practice-problems
course: AE6353
topic: exam 3 practice exam
tags:
- gt
- notes/practice
- exam-prep
related:
- '[[AE6353 - Exam 3 Practice Exam B]]'
- '[[2026-11-30 refined notes]]'
- '[[2026-10-28 refined notes]]'
permalink: brain/ae6353-orbital-mechanics/exam2/ae6353-exam-3-practice-exam-a
---

# AE6353 — Exam 3 Practice Exam A

| Problem | Topic | Points |
|---|---|---|
| 1 | CR3BP concepts | 10 |
| 2 | Oberth effect | 15 (+2 extra credit) |
| 3 | Rocket equation and propellant | 15 |
| 4 | Two-body orbit and maneuvers | 20 |
| 5 | Interplanetary transfer, Earth to Mars | 40 (+3 extra credit) |

**Rules:** equation sheet and calculator only. Keep solutions collapsed until you finish the whole exam.

**Constants** (planet orbits are circular and coplanar)

| Body | $\mu$ (km³/s²) | Radius (km) | Orbit radius about Sun (km) |
|---|---|---|---|
| Sun | $1.327\times10^{11}$ | | |
| Earth | $3.986\times10^5$ | 6378 | $149.6\times10^6$ |
| Mars | $4.283\times10^4$ | 3396 | $227.9\times10^6$ |

$g_0=9.81$ m/s². Earth $J_2=1.0826\times10^{-3}$.

---

## Problem 1 (10 pts): CR3BP

In the rotating frame the Jacobi constant, as defined in class, is

$$
C=\tfrac12v^2-U,\qquad U=\tfrac12\omega^2\left(x^2+y^2\right)+\frac{\mu_1}{r_1}+\frac{\mu_2}{r_2}
$$

1. What is a zero-velocity curve? Using the equation, explain why some regions of space are forbidden to a spacecraft with a given $C$.
2. Sketch the two primaries and all five Lagrange points. Which are collinear? What is special about the geometry of the other two?
3. A spacecraft starts near the larger primary with a very negative $C$. As $C$ is raised, describe the order in which new regions become reachable.
4. For the Earth-Moon system, which Lagrange points are unstable? What property of the eigenvalues tells you this?

> [!success]- Solution
> **1.** A zero-velocity curve is where $v=0$ for a given $C$, so $U=-C$. Since $\tfrac12v^2=C+U\ge0$, the spacecraft can only be where $U\ge-C$. Where $U<-C$ the speed would be imaginary, so that region is forbidden. The curve is the boundary. It says where the spacecraft **cannot** go, not which path it takes.
>
> **2.** $L_1$ (between the primaries), $L_2$ (beyond the smaller) and $L_3$ (beyond the larger) lie on the $x$-axis. $L_4$ and $L_5$ form equilateral triangles with the primaries: $r_1=r_2=r_{12}$, at $x=r_{12}/2-\alpha_2r_{12}$, $y=\pm\frac{\sqrt3}{2}r_{12}$.
>
> **3.** Raising $C$ shrinks the forbidden region.
> - Very negative $C$: closed regions around each primary, plus a far exterior region, none connected.
> - First a neck opens at $L_1$: travel between the primaries.
> - Then at $L_2$: escape past the smaller primary to the exterior.
> - Then at $L_3$.
> - Finally the forbidden region shrinks to $L_4,L_5$ and vanishes.
>
> Earth-Moon values in this sign convention: $C_{L_1}=-1.594$, $C_{L_2}=-1.586$, $C_{L_3}=-1.506$, $C_{L_4,L_5}=-1.494$ (canonical units). Many textbooks use $C_J=-2C$, which reverses the direction of the inequalities.
>
> **4.** $L_1,L_2,L_3$ are unstable: each has a real eigenvalue pair $\pm\lambda$, so one has $\text{Re}(\lambda)>0$ (saddle). $L_4,L_5$ (Earth-Moon) have purely imaginary eigenvalues, so they are marginally stable.

---

## Problem 2 (15 pts): Where should you burn?

A spacecraft is in a circular orbit of radius $r_0$ about a planet. It must leave the planet with hyperbolic excess speed $V_\infty$. Use canonical units: $\mu=1$, $r_0=1$ DU.

- **Option A:** one tangential burn from the circular orbit.
- **Option B:** a first burn that lowers periapsis to $r_p=0.25$ DU, then a second burn at that periapsis.

1. For a tangential burn $\Delta v$ at speed $v$, show that $\Delta\varepsilon=v\Delta v+\tfrac12\Delta v^2$. What does this imply about where to burn?
2. Find the total $\Delta v$ of each option for $V_\infty=0.5$ DU/TU.
3. Repeat for $V_\infty=2$ DU/TU.
4. Does the better option depend on $V_\infty$? Explain physically.
5. (2 pts extra credit) Find the $V_\infty$ at which the two options cost the same.

> [!success]- Solution
> **1.** At the instant of the burn $r$ is unchanged, so
> $$
> \Delta\varepsilon=\frac{(v+\Delta v)^2}{2}-\frac{v^2}{2}=v\Delta v+\frac{\Delta v^2}{2}
> $$
> The same $\Delta v$ buys more energy when $v$ is large, so burn deep in the gravity well (periapsis).
>
> **Option A:** $\Delta v_A=\sqrt{V_\infty^2+2}-1$.
>
> **Option B:** the lowering ellipse has apoapsis 1 and periapsis 0.25, so $a=0.625$.
> $$
> v_a=\sqrt{2-\tfrac1{0.625}}=0.6325,\qquad\Delta v_1=1-0.6325=0.3675
> $$
> $$
> v_p=\sqrt{\tfrac{2}{0.25}-\tfrac1{0.625}}=2.5298,\qquad\Delta v_2=\sqrt{V_\infty^2+8}-2.5298
> $$
>
> | $V_\infty$ | A | B: $\Delta v_1+\Delta v_2$ | Winner |
> |---|---|---|---|
> | 0.5 | **0.500** | $0.3675+0.3425=$ **0.710** | A |
> | 2.0 | **1.449** | $0.3675+0.9343=$ **1.302** | B |
>
> **4.** Yes. Option B pays a fixed entry cost ($\Delta v_1$, which removes energy) to get a faster burn point. At small $V_\infty$ the Oberth gain does not repay that cost. At large $V_\infty$ it does.
>
> **5.** Setting $\sqrt{V_\infty^2+2}-1=0.3675+\sqrt{V_\infty^2+8}-2.5298$ gives $V_\infty=\sqrt2\approx1.414$ DU/TU.

---

## Problem 3 (15 pts): Rocket equation

A spacecraft with initial (wet) mass 5000 kg performs two burns, $\Delta v_1=1.20$ km/s then $\Delta v_2=0.90$ km/s. Its engine has $I_{sp}=320$ s and thrust $T=450$ N.

1. Starting from conservation of linear momentum, derive $\Delta v=V_e\ln(m_0/m_f)$.
2. Find the propellant used in each burn.
3. Would one burn of 2.10 km/s use a different total amount of propellant? Explain.
4. How long does the first burn last? If it starts in a 300 km circular Earth orbit, is the impulsive assumption reasonable?
5. All the propellant is gone after burn 2. The structural ratio is $\epsilon=m_s/(m_s+m_p)=0.12$. Find the structural mass, payload mass and payload ratio.
6. With this $\epsilon$, can the vehicle reach $\Delta v=9$ km/s? What $\epsilon$ would be needed with zero payload?

> [!success]- Solution
> **1.** $mv=(m+dm)(v+dv)+(-dm)(v-V_e)$. Cancel and drop $dm\,dv$: $m\,dv=-V_e\,dm$. Integrate:
> $$
> \Delta v=-V_e\ln\frac{m_f}{m_0}=V_e\ln\frac{m_0}{m_f}
> $$
>
> **2.** $V_e=I_{sp}g_0=3139.2$ m/s.
> $$
> m_{p1}=5000\left(1-e^{-1200/3139.2}\right)=\mathbf{1588\ kg},\qquad m_1=3412\ \text{kg}
> $$
> $$
> m_{p2}=3412\left(1-e^{-900/3139.2}\right)=\mathbf{850\ kg},\qquad m_f=2561\ \text{kg}
> $$
>
> **3.** No. The exponentials multiply, $e^{-\Delta v_1/V_e}e^{-\Delta v_2/V_e}=e^{-(\Delta v_1+\Delta v_2)/V_e}$, so the total is 2439 kg either way. The second burn is cheaper per m/s because the vehicle is lighter.
>
> **4.** $\dot m=T/(I_{sp}g_0)=0.1433$ kg/s, so $t_b=1588/0.1433=$ **11,080 s (3.08 h)**. The 300 km orbit period is 5431 s, so the burn spans about two revolutions. **Not impulsive.**
>
> **5.** $m_p=2439$ kg.
> $$
> m_s=\frac{\epsilon}{1-\epsilon}m_p=\mathbf{333\ kg},\qquad m_L=2561-333=\mathbf{2229\ kg},\qquad\pi=\frac{m_L}{m_0}=\mathbf{0.446}
> $$
> Check: $\frac{m_f}{m_0}=\epsilon+(1-\epsilon)\pi=0.5122$. ✓
>
> **6.** Zero payload gives $\Delta v_{max}=-V_e\ln\epsilon=6.66$ km/s, so **no**. Need $\epsilon=e^{-9000/3139.2}=$ **0.057**.

---

## Problem 4 (20 pts): Two-body problem

An Earth satellite has the following state in an inertial frame (canonical units, $\mu=1$ DU³/TU², $1$ DU $=R_e$):

$$
\bar r=\begin{bmatrix}0\\1.2990\\0.7500\end{bmatrix}\text{DU},\qquad\bar v=\begin{bmatrix}-0.8165\\0.3536\\0.2041\end{bmatrix}\text{DU/TU}
$$

1. Find $\bar h$ and the inclination.
2. Find the eccentricity vector, $e$, $a$ and the true anomaly.
3. Find the speed and flight path angle.
4. Find the time of flight from this point to apoapsis.
5. At apoapsis, one impulse places the satellite in a circular **equatorial** orbit. Find $\Delta v$. Compare it with (i) circularizing then changing plane and (ii) changing plane then circularizing. Why is apoapsis a valid place for this burn?
6. For the original orbit, find the average $J_2$ nodal rate. Which direction does the node move?

> [!success]- Solution
> **1.**
> $$
> \bar h=\bar r\times\bar v=\begin{bmatrix}0\\-0.6124\\1.0607\end{bmatrix},\quad h=1.2247,\quad i=\cos^{-1}\frac{h_z}{h}=\mathbf{30^\circ}
> $$
>
> **2.** $\bar e=\bar v\times\bar h-\bar r/r=[0.5,\,0,\,0]^T$, so **$e=0.5$**. $r=1.5$, $v^2=0.8333$:
> $$
> a=\left(\tfrac2r-v^2\right)^{-1}=\mathbf{2\ DU}
> $$
> $\bar e\cdot\bar r=0$ and $\bar r\cdot\bar v>0$, so **$\theta=90^\circ$**.
>
> **3.** $v=$ **0.9129 DU/TU**. $\sin\gamma=\dfrac{\bar r\cdot\bar v}{rv}\Rightarrow\gamma=$ **$26.57^\circ$**.
>
> **4.** $\cos E=\dfrac{e+\cos\theta}{1+e\cos\theta}=0.5\Rightarrow E=60^\circ$. $M=E-e\sin E=0.6142$. $n=\sqrt{1/a^3}=0.3536$.
> $$
> \Delta t=\frac{\pi-M}{n}=\mathbf{7.149\ TU}
> $$
>
> **5.** $r_a=3$ DU, $v_a=h/r_a=0.4082$, $v_c=\sqrt{1/3}=0.5774$.
> $$
> \Delta v=\sqrt{v_a^2+v_c^2-2v_av_c\cos30^\circ}=\mathbf{0.303\ DU/TU}
> $$
> - (i) circularize, then plane change: $0.169+2(0.577)\sin15^\circ=0.468$
> - (ii) plane change, then circularize: $2(0.408)\sin15^\circ+0.169=0.380$
>
> A plane change must be at a node. $\bar e$ points along $+x$, which lies in the equator, so periapsis and apoapsis are both nodes.
>
> **6.** $p=1.5$ DU.
> $$
> \bar{\dot\Omega}=-\tfrac32nJ_2\left(\frac{R_e}{p}\right)^2\cos i=\mathbf{-2.21\times10^{-4}\ rad/TU}
> $$
> Negative: the node regresses westward (prograde orbit).

---

## Problem 5 (40 pts): Earth to Mars, patched conics

A spacecraft leaves a 300 km circular parking orbit at Earth on a heliocentric Hohmann transfer to Mars. All motion is coplanar.

1. (4 pts) Sketch the three phases. State the assumptions of the patched conic method. Compute the sphere of influence radius of Earth and of Mars.
2. (9 pts) For the heliocentric phase, find the departure and arrival speeds of the spacecraft, the time of flight, and $V_\infty$ at each planet. Draw the velocity vectors at both ends.
3. (7 pts) Find the departure $\Delta v$. Where on the parking orbit must the burn occur? Give the angle between periapsis and the outgoing asymptote.
4. (6 pts) At Mars, the spacecraft enters a 300 km circular orbit with a burn at periapsis. Find the capture $\Delta v$ and the required miss distance $\Delta$.
5. (6 pts) A navigation error gives $\Delta=5000$ km. Does the spacecraft fly by or hit Mars? If it hits, find the flight path angle magnitude at a 125 km atmospheric interface. What is the smallest $\Delta$ that avoids the surface?
6. (5 pts) Return to the nominal $\Delta$ of part 4. The capture burn fails. Find the turn angle, the new heliocentric speed and flight path angle, and the new heliocentric $a$ and $e$. Does it matter for the speed which side of Mars the spacecraft passes?
7. (3 pts) The spacecraft's dry mass is 1200 kg and its single engine ($I_{sp}=320$ s) does both the departure and capture burns. Find the mass in the parking orbit and the total propellant.
8. (3 pts extra credit) What angle must Mars lead Earth by at departure?

> [!success]- Solution
> **1.** Phase 1: hyperbola inside Earth's SOI. Phase 2: heliocentric ellipse. Phase 3: hyperbola inside Mars's SOI. Assumptions: one gravitating body at a time; SOI is negligibly small on the heliocentric scale (endpoints are the planet centers); SOI is effectively infinite on the planetary scale ($\varepsilon=V_\infty^2/2$).
> $$
> r_{SOI}=R\left(\frac{\mu_p}{\mu_s}\right)^{2/5}:\qquad\text{Earth }\mathbf{9.25\times10^5\ km},\quad\text{Mars }\mathbf{5.77\times10^5\ km}
> $$
>
> **2.** $a_t=188.75\times10^6$ km. $V_E=29.783$ km/s, $V_M=24.130$ km/s.
> $$
> V_1=\sqrt{\mu_s\left(\tfrac{2}{r_E}-\tfrac1{a_t}\right)}=\mathbf{32.726},\qquad V_2=\mathbf{21.483\ km/s}
> $$
> $$
> TOF=\pi\sqrt{a_t^3/\mu_s}=\mathbf{258.8\ days}
> $$
> $V_{\infty1}=V_1-V_E=$ **2.943 km/s**, along Earth's velocity. $V_{\infty2}=V_M-V_2=$ **2.648 km/s**. The vector $\bar V_{\infty2}=\bar V_2-\bar V_M$ points **opposite** to Mars's velocity.
>
> **3.** $r_p=6678$ km.
> $$
> \Delta v=\sqrt{V_{\infty1}^2+\frac{2\mu_E}{r_p}}-\sqrt{\frac{\mu_E}{r_p}}=11.316-7.726=\mathbf{3.590\ km/s}
> $$
> $e=1+r_pV_\infty^2/\mu=1.145$. The outgoing asymptote is at $\theta_\infty=\cos^{-1}(-1/e)=$ **$150.8^\circ$** from periapsis. Burn at the point on the parking orbit that is $150.8^\circ$ behind the direction of Earth's velocity.
>
> **4.** $r_p=3696$ km.
> $$
> v_p=\sqrt{V_{\infty2}^2+\frac{2\mu_M}{r_p}}=5.494,\quad v_c=3.404,\quad\Delta v=\mathbf{2.090\ km/s}
> $$
> $$
> \Delta=\frac{r_pv_p}{V_{\infty2}}=\mathbf{7669\ km}
> $$
>
> **5.** $h=V_\infty\Delta=13{,}239$ km²/s, $p=h^2/\mu=4092$ km, $a=-\mu/V_\infty^2=-6109$ km, $e=\sqrt{1-p/a}=1.292$.
> $$
> r_p=\frac{p}{1+e}=1785\ \text{km}<3396\ \text{km}\ \Rightarrow\ \textbf{impact}
> $$
> At $r=3521$ km, $v=\sqrt{V_\infty^2+2\mu/r}=5.598$ km/s and $\cos\gamma=h/(rv)\Rightarrow|\gamma|=$ **$47.8^\circ$**.
> Smallest safe miss distance: $\Delta_{min}=R\sqrt{1+\dfrac{2\mu}{RV_\infty^2}}=$ **7282 km**.
>
> **6.** $e=1+r_pV_\infty^2/\mu=1.605$, $\delta=2\sin^{-1}(1/e)=$ **$77.08^\circ$**.
> $\bar V_\infty^-$ is antiparallel to $\bar V_M$ and is rotated by $\delta$, so
> $$
> (V^+)^2=V_M^2+V_\infty^2-2V_MV_\infty\cos\delta\ \Rightarrow\ V^+=\mathbf{23.68\ km/s}
> $$
> $$
> \sin\gamma^+=\frac{V_\infty\sin\delta}{V^+}\ \Rightarrow\ |\gamma^+|=\mathbf{6.26^\circ}
> $$
> $\varepsilon=-301.9$ km²/s², $a=$ **$2.198\times10^8$ km**, $e=$ **0.115** (perihelion $1.945\times10^8$, aphelion $2.450\times10^8$ km).
> **Side:** the speed is the same either way (both rotate $\bar V_\infty$ away from antiparallel). The side only sets the sign of $\gamma^+$.
>
> **7.** Work backward. Before capture: $1200\,e^{2090/3139.2}=2335$ kg. Before departure: $2335\,e^{3590/3139.2}=$ **7327 kg**. Total propellant **6127 kg**.
>
> **8.** $\phi=180^\circ-n_M\,TOF=$ **$44.3^\circ$** ahead of Earth.