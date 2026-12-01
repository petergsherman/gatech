---
title: AE6353 - Exam 3 Practice Exam B
type: practice_problems
note_type: practice-problems
course: AE6353
topic: exam 3 practice exam
tags:
- gt
- notes/practice
- exam-prep
related:
- '[[AE6353 - Exam 3 Practice Exam A]]'
- '[[2026-11-30 refined notes]]'
- '[[2026-10-28 refined notes]]'
permalink: brain/ae6353-orbital-mechanics/exam2/ae6353-exam-3-practice-exam-b
---

# AE6353 — Exam 3 Practice Exam B

| Problem | Topic | Points |
|---|---|---|
| 1 | CR3BP and relative motion concepts | 10 |
| 2 | Limits of a gravity assist | 15 |
| 3 | $\Delta v$ budget and propellant | 15 |
| 4 | Vector transfer and perturbations | 20 |
| 5 | Interplanetary transfer and Jupiter flyby | 40 (+3 extra credit) |

**Rules:** equation sheet and calculator only. Keep solutions collapsed until you finish the whole exam.

**Constants** (planet orbits are circular and coplanar)

| Body | $\mu$ (km³/s²) | Radius (km) | Orbit radius about Sun (km) |
|---|---|---|---|
| Sun | $1.327\times10^{11}$ | | |
| Venus | $3.249\times10^5$ | 6052 | $108.2\times10^6$ |
| Earth | $3.986\times10^5$ | 6378 | $149.6\times10^6$ |
| Jupiter | $1.267\times10^8$ | 71,492 | $778.6\times10^6$ |

$g_0=9.81$ m/s².

---

## Problem 1 (10 pts): CR3BP and relative motion

1. In the CR3BP, why are the spacecraft's two-body energy and angular momentum not constant? What is constant instead?
2. The linearized motion about two Lagrange points has the following eigenvalues. Classify the stability of each and describe the motion.
   - Point P: $\pm2.932,\ \pm2.334i,\ \pm2.269i$
   - Point Q: $\pm0.954i,\ \pm0.298i,\ \pm0.999i$
3. A deputy flies near a chief in a circular orbit with $n=0.00113$ rad/s. In the CW frame ($x$ radial, $y$ tangential), the in-plane position is
$$
\begin{bmatrix}\delta x\\\delta y\end{bmatrix}=\begin{bmatrix}4-3\cos nt&0\\6(\sin nt-nt)&1\end{bmatrix}\begin{bmatrix}\delta x_0\\\delta y_0\end{bmatrix}+\frac1n\begin{bmatrix}\sin nt&2(1-\cos nt)\\2(\cos nt-1)&4\sin nt-3nt\end{bmatrix}\begin{bmatrix}\delta\dot x_0\\\delta\dot y_0\end{bmatrix}
$$
With $\delta x_0=0$, $\delta y_0=100$ m, $\delta\dot y_0=0$: what $\delta\dot x_0$ gives a "football orbit" centered on the chief? Give its dimensions.
4. If instead $\delta\dot y_0=+0.01$ m/s by mistake, how far does the deputy drift per orbit, and in which direction?

> [!success]- Solution
> **1.** The two primaries move in the inertial frame, so the potential is time dependent and there are two attracting centers. Neither two-body energy nor angular momentum about either body is conserved. The **Jacobi constant** is: $C=\tfrac12v^2-U$ in the rotating frame. It is the only known integral of motion.
>
> **2.** **P** (Earth-Moon $L_1$): one real pair gives a saddle with a positive real part, so **unstable**. Two imaginary pairs give oscillatory (center) motion, which allows periodic orbits such as planar Lyapunov orbits. **Q** ($L_4/L_5$): all purely imaginary, **marginally stable**, bounded oscillation.
>
> **3.** $\delta\dot x_0=\dfrac n2\delta y_0=$ **0.0565 m/s**. Then $\delta x=50\sin nt$ and $\delta y=100\cos nt$ (m): a 2:1 ellipse, **50 m radial by 100 m along-track** semi-axes, with the same period as the chief (92.7 min).
>
> **4.** The only secular term is $-3t\,\delta\dot y_0$ in $\delta y$. Over $t=2\pi/n$:
> $$
> \Delta y=-\frac{6\pi\,\delta\dot y_0}{n}=\mathbf{-167\ m\ per\ orbit}
> $$
> It drifts **backward** (negative along-track). A forward push raises the orbit and lengthens the period.

---

## Problem 2 (15 pts): How much can a flyby give?

A spacecraft flies past a planet with excess speed $V_\infty$ and periapsis radius $r_p$.

1. Show that $e=1+\dfrac{r_pV_\infty^2}{\mu}$.
2. Show that the change in heliocentric velocity has magnitude $\Delta V=2V_\infty\sin(\delta/2)=\dfrac{2V_\infty}{e}$.
3. For fixed $r_p$, what $V_\infty$ maximizes $\Delta V$? What is the maximum value and the turn angle there?
4. Evaluate the maximum for $r_p=1.1R$ at Venus and at Jupiter.
5. The planet-relative speed does not change in a flyby. Where does the heliocentric energy change come from?

> [!success]- Solution
> **1.** $a=-\mu/V_\infty^2$ and $r_p=a(1-e)$, so $e=1-r_p/a=1+r_pV_\infty^2/\mu$.
>
> **2.** $\bar V^\pm=\bar V_{pl}+\bar V_\infty^\pm$, so $\Delta\bar V=\bar V_\infty^+-\bar V_\infty^-$. The two vectors have equal length with angle $\delta$ between them (isosceles triangle):
> $$
> \Delta V=2V_\infty\sin\frac\delta2=\frac{2V_\infty}{e}\qquad\left(\sin\tfrac\delta2=\tfrac1e\right)
> $$
>
> **3.**
> $$
> \Delta V=\frac{2V_\infty}{1+r_pV_\infty^2/\mu},\qquad\frac{d\Delta V}{dV_\infty}=0\ \Rightarrow\ 1-\frac{r_pV_\infty^2}{\mu}=0
> $$
> So $V_\infty=\sqrt{\mu/r_p}$, the circular speed at $r_p$. Then $e=2$, **$\delta=60^\circ$**, and **$\Delta V_{max}=\sqrt{\mu/r_p}$**.
>
> **4.** Venus: **6.99 km/s**. Jupiter: **40.1 km/s**.
>
> **5.** From the planet's orbital motion. The spacecraft and planet exchange momentum; the planet's change is negligible because its mass is enormous. In the Sun frame the direction of $\bar V_\infty$ matters because it adds to $\bar V_{pl}$.

---

## Problem 3 (15 pts): $\Delta v$ budget

A spacecraft has a dry mass of 1500 kg. It must perform a trajectory correction of 150 m/s and later a capture burn of 1800 m/s. Its chemical engine has $I_{sp}=310$ s.

1. Find the propellant for each burn and the launch (wet) mass.
2. How much launch mass is saved if $I_{sp}$ improves to 320 s?
3. An ion engine ($I_{sp}=3000$ s, thrust 0.25 N) is proposed. Assuming the same total $\Delta v$, find the propellant mass and total thrusting time.
4. Give two reasons the comparison in part 3 is optimistic.
5. For the chemical design, $\epsilon=m_s/(m_s+m_p)=0.10$. How much of the dry mass is payload? What is the payload ratio?
6. Write the thrust equation including the pressure term. When does $T=\dot mV_e$?

> [!success]- Solution
> **1.** $V_e=310(9.81)=3041$ m/s. Work backward.
> - Before capture: $1500\,e^{1800/3041}=2711$ kg, so capture propellant **1211 kg**.
> - Launch: $2711\,e^{150/3041}=$ **2848 kg**, so correction propellant **137 kg**.
>
> **2.** $m_0=1500\,e^{1950/3139.2}=2792$ kg: **57 kg saved**.
>
> **3.** $V_e=29{,}430$ m/s, $m_0=1500\,e^{1950/29430}=1603$ kg, propellant **103 kg**. $\dot m=T/V_e=8.49\times10^{-6}$ kg/s, so $t=$ **140 days** of thrusting.
>
> **4.** Any two: low thrust cannot do an impulsive capture; a long spiral burn needs more $\Delta v$ than the impulsive value (gravity losses, no Oberth benefit); power supply and engine add dry mass.
>
> **5.** $m_p=1348$ kg, $m_s=\dfrac{0.1}{0.9}(1348)=150$ kg, $m_L=1500-150=$ **1350 kg**, $\pi=m_L/m_0=$ **0.474**.
>
> **6.** $T=\dot mV_e+(P_e-P_a)A_e$. It reduces to $\dot mV_e$ when $P_e=P_a$ (matched nozzle). In vacuum $P_a=0$, so it needs the pressure term to be negligible, as assumed in class.

---

## Problem 4 (20 pts): Vector transfer

Canonical units, $\mu=1$. A spacecraft in a polar circular orbit of radius 2 DU transfers to a circular orbit of radius 3.2 DU. Departure and arrival positions are

$$
\bar r_1=\begin{bmatrix}2\\0\\0\end{bmatrix},\qquad\bar r_2=\begin{bmatrix}0\\1.92\\2.56\end{bmatrix}\text{DU}
$$

Solving Lambert's problem for the chosen flight time gives $p=2.56$ DU.

1. Find $\Delta\theta$, then $\bar v_1$ and $\bar v_2$ using the $f$ and $g$ functions.
2. Find $a$, $e$ and the true anomalies at departure and arrival.
3. The initial orbit goes over the north pole before the south pole. The final orbit lies in the transfer plane with the same angular momentum direction. Find both circular velocity vectors.
4. Find the total $\Delta v$.
5. Find the angle between the initial orbit plane and the transfer plane.
6. For the harmonics $(n,m)=(2,0)$, $(4,4)$ and $(4,2)$, name each type and describe its spatial pattern.
7. If drag acts on the final orbit, what happens to $a$, $e$ and the orbital speed over time?

Use:
$$
f=1-\frac{r_2}{p}(1-\cos\Delta\theta),\quad g=\frac{r_1r_2\sin\Delta\theta}{\sqrt{\mu p}},\quad\dot g=1-\frac{r_1}{p}(1-\cos\Delta\theta)
$$
$$
\dot f=\sqrt{\frac{\mu}{p}}\tan\frac{\Delta\theta}{2}\left(\frac{1-\cos\Delta\theta}{p}-\frac1{r_1}-\frac1{r_2}\right)
$$

> [!success]- Solution
> **1.** $\bar r_1\cdot\bar r_2=0$, short way, so $\Delta\theta=90^\circ$. $f=-0.25$, $g=4$, $\dot f=-0.26367$, $\dot g=0.21875$.
> $$
> \bar v_1=\frac{\bar r_2-f\bar r_1}{g}=\begin{bmatrix}0.125\\0.48\\0.64\end{bmatrix},\qquad\bar v_2=\dot f\bar r_1+\dot g\bar v_1=\begin{bmatrix}-0.500\\0.105\\0.140\end{bmatrix}
> $$
>
> **2.** $\varepsilon=\tfrac12v_1^2-\tfrac1{r_1}=-0.1722$, **$a=2.904$**, **$e=\sqrt{1-p/a}=0.344$**.
> $e\cos\theta_1=p/r_1-1=0.28$ and $e\sin\theta_1=v_rh/\mu=(0.125)(1.6)=0.20$, so **$\theta_1=35.5^\circ$**, **$\theta_2=125.5^\circ$**.
>
> **3.** Initial: $v=\sqrt{1/2}$, **$\bar v_{c1}=[0,0,0.7071]^T$**.
> Final: $\bar h=\bar r_1\times\bar v_1=[0,-1.28,0.96]^T$, $\hat h=[0,-0.8,0.6]^T$. Direction is $\hat h\times\hat r_2=[-1,0,0]^T$, so
> $$
> \bar v_{c2}=\begin{bmatrix}-0.5590\\0\\0\end{bmatrix}
> $$
>
> **4.** Magnitude **after** the vector difference:
> $$
> \Delta v_1=\|\bar v_1-\bar v_{c1}\|=0.5005,\qquad\Delta v_2=\|\bar v_{c2}-\bar v_2\|=0.1847
> $$
> $$
> \Delta v_{tot}=\mathbf{0.685\ DU/TU}
> $$
> Subtracting speeds instead would give 0.132, which is wrong by a factor of five.
>
> **5.** $\bar h_{c1}\propto[0,-1,0]^T$, so $\cos^{-1}(\hat h_{c1}\cdot\hat h)=\cos^{-1}0.8=$ **$36.87^\circ$**.
>
> **6.** $(2,0)$: **zonal** ($J_2$), bands in latitude. $(4,4)$: **sectoral** ($m=n$), slices in longitude. $(4,2)$: **tesseral** ($m\ne n$, $m\ne0$), checkerboard. The coefficients for the last two are $C_{n,m},S_{n,m}$.
>
> **7.** $\dot a=-\sqrt{\mu a}\,\rho/\beta<0$, so $a$ decreases. $e$ stays near zero (drag reduces eccentricity). Speed $\sqrt{\mu/a}$ **increases** even though energy decreases.

---

## Problem 5 (40 pts): Earth to Jupiter flyby

A probe leaves a 200 km circular parking orbit at Earth. After escape its heliocentric velocity is 39.5 km/s, parallel to Earth's velocity. All motion is coplanar.

1. (5 pts) Find $V_\infty$ at Earth and the departure $\Delta v$.
2. (5 pts) Find $a$, $e$ and aphelion of the heliocentric orbit. Does it reach Jupiter?
3. (5 pts) Find the heliocentric speed and flight path angle on arrival at Jupiter's orbit.
4. (7 pts) Draw the velocity triangle at SOI entrance. Find $V_\infty^-$ and the angle $\alpha^-$ between $\bar V_\infty^-$ and Jupiter's velocity.
5. (6 pts) The flyby periapsis is $10R_J$. Find $e$, $\delta$ and the miss distance $\Delta$.
6. (8 pts) Choose the side that **increases** heliocentric speed. Find $\alpha^+$, $V^+$ and $\gamma^+$. Does the probe escape the solar system? If so, find its excess speed relative to the Sun.
7. (2 pts) Pass on the other side instead. Find $V^+$ and $\gamma^+$. What is the new perihelion?
8. (2 pts) If an engine ($I_{sp}=320$ s) had to supply the same $\Delta\bar V$ as the flyby, what fraction of the probe's mass would be propellant?
9. (3 pts extra credit) Find the time of flight from Earth to Jupiter's orbit.

> [!success]- Solution
> **1.** $V_E=29.783$, $V_{\infty}=39.5-29.783=$ **9.717 km/s**. $r_p=6578$ km.
> $$
> \Delta v=\sqrt{V_\infty^2+\frac{2\mu_E}{r_p}}-\sqrt{\frac{\mu_E}{r_p}}=14.684-7.784=\mathbf{6.899\ km/s}
> $$
>
> **2.** $\varepsilon=-106.9$ km²/s², **$a=6.206\times10^8$ km**. Departure is at perihelion, so $e=1-r_E/a=$ **0.759**, $r_a=$ **$1.092\times10^9$ km** $>r_J$, so it reaches Jupiter.
>
> **3.** $V^-=\sqrt{2(\varepsilon+\mu_s/r_J)}=$ **11.272 km/s**. $h=r_E(39.5)=5.909\times10^9$, $\cos\gamma=h/(r_JV^-)$, so **$\gamma^-=47.68^\circ$** (outbound, positive).
>
> **4.** $V_J=13.055$ km/s.
> $$
> (V_\infty^-)^2=(V^-)^2+V_J^2-2V^-V_J\cos\gamma^-\ \Rightarrow\ V_\infty=\mathbf{9.966\ km/s}
> $$
> In axes (along $\bar V_J$, radially outward): $\bar V_\infty^-=[-5.466,\,8.334]$ km/s, so **$\alpha^-=123.26^\circ$**. The law of sines alone gives $56.7^\circ$; the correct root is the obtuse one because the component along $\bar V_J$ is negative.
>
> **5.** $e=1+r_pV_\infty^2/\mu_J=$ **1.560**, **$\delta=79.71^\circ$**.
> $$
> \Delta=\frac{r_p\sqrt{V_\infty^2+2\mu_J/r_p}}{V_\infty}=\mathbf{1.528\times10^6\ km}
> $$
>
> **6.** Rotate $\bar V_\infty$ **toward** $\bar V_J$ (backside/trailing flyby): $\alpha^+=\alpha^--\delta=$ **$43.55^\circ$**.
> $$
> (V^+)^2=V_J^2+V_\infty^2+2V_JV_\infty\cos\alpha^+\ \Rightarrow\ V^+=\mathbf{21.41\ km/s}
> $$
> $$
> \sin\gamma^+=\frac{V_\infty\sin\alpha^+}{V^+}\ \Rightarrow\ \gamma^+=\mathbf{18.71^\circ}
> $$
> $V_{esc}=\sqrt{2\mu_s/r_J}=18.46<V^+$, so it **escapes**. $V_{\infty,\odot}=\sqrt{(V^+)^2-V_{esc}^2}=$ **10.84 km/s**.
>
> **7.** $\alpha^+=\alpha^-+\delta=202.97^\circ$: **$V^+=5.49$ km/s**, **$\gamma^+=-45.07^\circ$** (now inbound). $e=0.916$, perihelion **$3.59\times10^7$ km**, inside Mercury's orbit.
>
> **8.** $\Delta V=2V_\infty\sin(\delta/2)=12.77$ km/s. $m_p/m_0=1-e^{-12774/3139.2}=$ **0.983**. That is a mass ratio of about 58.
>
> **9.** $p=h^2/\mu_s=2.631\times10^8$ km. $\cos\theta=(p/r_J-1)/e$, so $\theta=150.7^\circ$, $E=109.6^\circ$, $M=E-e\sin E=1.198$ rad.
> $$
> t=M\sqrt{a^3/\mu_s}=\mathbf{588\ days\ (1.61\ years)}
> $$