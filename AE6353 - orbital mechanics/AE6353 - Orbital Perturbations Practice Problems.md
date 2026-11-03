---
note_type: practice-problems
course: AE6353
topic: orbital perturbations
tags:
- gt
- notes/practice
permalink: brain/ae6353-orbital-mechanics/ae6353-orbital-perturbations-practice-problems
---

# AE6353 — Orbital Perturbations Practice Problems

Ten graduate-level problems built from the 2026-10-28 lecture (RTN frame, Gauss variational equations, drag, extended-body gravity and $J_2$, sun-synchronous orbits, third-body effects). Nothing here touches patched conics, spheres of influence, Lambert's problem, or flybys. Solutions are in collapsed boxes under each problem. Try each one before opening it.

**Constants** (use unless a problem says otherwise)

| Quantity | Value |
|---|---|
| Earth $\mu$ | $398600.4418\ \text{km}^3/\text{s}^2$ |
| Earth $R_e$ | $6378.137\ \text{km}$ |
| Earth $J_2$ | $1.08263\times10^{-3}$ |
| Earth rotation rate $\omega_E$ | $7.2921159\times10^{-5}\ \text{rad/s}$ |
| Sun $\mu_\odot$ | $1.32712440\times10^{11}\ \text{km}^3/\text{s}^2$ |
| Moon $\mu_{\text{Moon}}$ | $4902.80\ \text{km}^3/\text{s}^2$ |
| 1 AU | $1.495979\times10^{8}\ \text{km}$ |
| Earth–Moon distance | $384400\ \text{km}$ |
| Tropical year | $365.2422\ \text{days}$ |

> [!warning] Corrections to the lecture notes
> Checking the transcribed notes while building these problems turned up several formulas that are wrong as written. The problems and solutions use the corrected forms.
> - $\dot i = \dfrac{rN}{\sqrt{\mu p}}\cos\left(\omega+\theta\right)$ — the notes have $\sin$.
> - $P_2(x) = \dfrac{3x^2-1}{2}$ — the notes drop the $\tfrac12$. This is what makes $\tfrac32 J_2$ appear in the acceleration.
> - The $J_2$ potential is $U = \dfrac{\mu}{r}\left[1 - J_2\left(\dfrac{R_e}{r}\right)^2 P_2\left(\sin\phi\right)\right]$ — the notes have $\mu/R$ in the leading term of the harmonic series.
> - In the shell integral the limits are $R-r'$ to $R+r'$ and the result is $2/R$ — the notes have $R_e\mp r'$ and $2/r$.
> - The two-body part of the $J_2$ acceleration is $-\dfrac{\mu}{r^3}\bar r$, not $-\dfrac{\mu}{r^3}\hat r$.
> - $\dot a$ needs the $e$ in $Re\sin\theta$ (restored in the refined notes).

---

## Problem 1 — Gauss equations from energy and momentum; low-thrust spiral

A spacecraft of unit mass feels a perturbing acceleration $\bar a_p = R\,\hat e_r + T\,\hat e_t + N\,\hat e_n$ in the RTN frame.

**(a)** Show that $\dot\varepsilon = \bar v\cdot\bar a_p$ and, for in-plane forces, $\dot h = rT$. Using $a=-\mu/2\varepsilon$ and $v_r=\dfrac{\mu}{h}e\sin\theta$, $v_\theta=\dfrac{\mu}{h}\left(1+e\cos\theta\right)$, derive

$$
\dot a = \frac{2a^2}{\sqrt{\mu p}}\left[Re\sin\theta + T\left(1+e\cos\theta\right)\right]
$$

**(b)** Starting from $e^2 = 1 + \dfrac{2\varepsilon h^2}{\mu^2}$, derive

$$
\dot e = \sqrt{\frac{p}{\mu}}\left[R\sin\theta + T\left(\cos\theta + \frac{e+\cos\theta}{1+e\cos\theta}\right)\right]
$$

**(c)** A spacecraft starts on a circular orbit of radius $7000\ \text{km}$ and thrusts continuously along $\hat e_t$ with constant acceleration $T = 0.2\ \text{mm/s}^2$ until it reaches the geostationary radius $42164\ \text{km}$. Assume the orbit stays circular. Show $\dot a = 2T\sqrt{a^3/\mu}$, integrate to get the total $\Delta V$ and the transfer time, and compare the $\Delta V$ with a two-impulse Hohmann transfer.

**(d)** With $I_{sp}=3000\ \text{s}$, what fraction of the initial mass is propellant? Then justify the "stays circular" assumption: find the amplitude of the eccentricity oscillation $\Delta e \approx \dfrac{2T}{n V}$ at the start and at the end of the spiral.

> [!success]- Solution
> **(a)** Work–energy gives $\dot\varepsilon = \bar v\cdot\bar a_p = v_rR+v_\theta T+0\cdot N$. Then
>
> $$\dot a = \frac{2a^2}{\mu}\dot\varepsilon = \frac{2a^2}{\mu}\frac{\mu}{h}\left[Re\sin\theta+T\left(1+e\cos\theta\right)\right],\qquad h=\sqrt{\mu p}$$
>
> The torque is $\dot h = rT$ because only the tangential component has a moment arm.
>
> **(b)** Differentiating, $e\dot e = \dfrac{1}{\mu^2}\left(\dot\varepsilon h^2 + 2\varepsilon h\dot h\right)$. Substitute $\dot\varepsilon$, $\dot h = rT$, $\varepsilon=-\mu/2a$, $h^2=\mu a\left(1-e^2\right)$, $r=\dfrac{p}{1+e\cos\theta}$, and $\cos E = \dfrac{e+\cos\theta}{1+e\cos\theta}$. The $R$ terms collect to $R\sin\theta$ and the $T$ terms to $T\left(\cos\theta+\cos E\right)$. (I checked this identity numerically for random $e,\theta,R,T$ and it matches to machine precision.)
>
> **(c)** For a circular orbit $e=0$, $p=a$, so $\dot a = \dfrac{2a^2}{\sqrt{\mu a}}T = 2T\sqrt{a^3/\mu}$. Since $V=\sqrt{\mu/a}$, $dV=-\tfrac12\sqrt{\mu}\,a^{-3/2}\,da$ and therefore $T\,dt=-dV$. The spiral costs
>
> $$\Delta V = V_0 - V_f = 7.546 - 3.075 = \boxed{4.471\ \text{km/s}},\qquad t = \frac{\Delta V}{T} = 2.236\times10^{7}\ \text{s} = \boxed{258.8\ \text{days}}$$
>
> Hohmann: $\Delta V_1 = 2.337$, $\Delta V_2 = 1.434$, total $\boxed{3.771\ \text{km/s}}$ in $5.33\ \text{h}$. The spiral costs about $0.70\ \text{km/s}$ (19%) more but needs a far smaller thruster.
>
> **(d)** $m_p/m_0 = 1 - e^{-\Delta V/(I_{sp}g_0)} = \boxed{14.1\%}$ for $I_{sp}=3000\ \text{s}$ ($22.4\%$ for $1800\ \text{s}$).
>
> At $e\approx0$ the bracket is $2T\cos\theta$, so $\dot e = \dfrac{2T}{nV}\,n\cos\theta$ averages to zero over a revolution and the oscillation amplitude is $\dfrac{2T}{nV}$. At LEO ($n=1.078\times10^{-3}\ \text{s}^{-1}$, $V=7.546\ \text{km/s}$) this is $\boxed{4.9\times10^{-5}}$. At GEO ($n=7.29\times10^{-5}$, $V=3.075$) it is $\boxed{1.8\times10^{-3}}$ (about $75\ \text{km}$). So the circular assumption is excellent at the start and acceptable at the end.

---

## Problem 2 — Drag decay of a circular orbit

A satellite has $m=500\ \text{kg}$, $C_D=2.2$ and $A=4\ \text{m}^2$, on a circular orbit at $400\ \text{km}$ altitude. Model the atmosphere as

$$
\rho(h) = \rho_0\,e^{-(h-400)/H},\qquad \rho_0 = 3.0\times10^{-12}\ \text{kg/m}^3,\quad H=60\ \text{km}
$$

**(a)** Compute the ballistic coefficient $\beta$ and the initial decay rate $\dot a$ in m/day.

**(b)** Show that the decay per revolution is $\Delta a = -2\pi a^2\rho/\beta$ and evaluate it.

**(c)** Integrate $\dot a = -\sqrt{\mu a}\,\rho(a)/\beta$ to find the time to decay from $400\ \text{km}$ to $200\ \text{km}$. By what factor does the lifetime change if solar maximum raises $\rho_0$ tenfold?

**(d)** Show that although drag removes energy, the circular speed *increases*, with $\dot V = +\left|a_D\right|$. Confirm numerically.

> [!success]- Solution
> **(a)** $\beta = \dfrac{m}{C_DA} = \dfrac{500}{2.2\cdot4} = \boxed{56.8\ \text{kg/m}^2}$.
>
> $$\dot a = -\sqrt{\mu a}\,\frac{\rho}{\beta} = -\frac{\sqrt{(3.986\times10^{14})(6.778\times10^{6})}\,(3\times10^{-12})}{56.8} = -2.74\ \text{mm/s} = \boxed{-237\ \text{m/day}}$$
>
> **(b)** $\Delta a = \dot a\,P$ with $P = 2\pi\sqrt{a^3/\mu}$, so $\Delta a = -\sqrt{\mu a}\dfrac{\rho}{\beta}\,2\pi\sqrt{\dfrac{a^3}{\mu}} = -2\pi a^2\dfrac{\rho}{\beta}$. With $P=5554\ \text{s}$: $\boxed{\Delta a = -15.2\ \text{m/rev}}$.
>
> **(c)** Separate variables, $dt = -\dfrac{\beta\,da}{\sqrt{\mu a}\,\rho(a)}$, and integrate numerically from $a=6778.137$ down to $6578.137\ \text{km}$:
>
> $$t \approx \boxed{245\ \text{days}\ (0.67\ \text{yr})}$$
>
> For reference, the first scale height (400 to 340 km) takes 160 days, and the last 100 km (300 to 200 km) takes only about 39 days. Since $t\propto 1/\rho_0$, a tenfold density increase shortens the lifetime tenfold to roughly $\boxed{25\ \text{days}}$.
>
> **(d)** $V=\sqrt{\mu/a}\Rightarrow \dot V = -\dfrac{V}{2a}\dot a$. With $\dot a = -\sqrt{\mu a}\,\rho/\beta$ and $V^2=\mu/a$,
>
> $$\dot V = \frac{V}{2a}\sqrt{\mu a}\frac{\rho}{\beta} = \frac{1}{2}\frac{\rho V^2}{\beta} = \left|a_D\right|$$
>
> Numerically $V=7668\ \text{m/s}$ gives $\dot V = 1.55\times10^{-6}\ \text{m/s}^2$, and $\tfrac12\rho V^2/\beta = 1.55\times10^{-6}\ \text{m/s}^2$. The tangential force removes energy, but the orbit shrinks faster than the energy loss slows the satellite: the lost potential energy is twice the kinetic energy gained.

---

## Problem 3 — Drag on a highly eccentric orbit

A geostationary transfer orbit has perigee altitude $250\ \text{km}$ ($r_p=6628.137\ \text{km}$) and apogee radius $42164\ \text{km}$. The spacecraft has $\beta = 100\ \text{kg/m}^2$ and the density is

$$
\rho(r) = 6\times10^{-11}\ \text{kg/m}^3\ \exp\!\left(-\frac{r-r_p}{40\ \text{km}}\right)
$$

**(a)** Using the Gauss equations (drag is purely tangential, $T=-\tfrac12\rho V^2/\beta$), determine the sign of $\dot a$ and $\dot e$ at perigee and at apogee. Compute the drag acceleration and $\dot e$, $\dot a$ at perigee.

**(b)** Integrate $\dfrac{da}{d\theta}=\dot a/\dot\theta$ and $\dfrac{de}{d\theta}=\dot e/\dot\theta$ over one revolution (numerically, with $\dot\theta = h/r^2$) to get $\Delta a$, $\Delta e$, $\Delta r_p$, $\Delta r_a$ per revolution.

**(c)** Explain physically why $\Delta r_p\approx0$ while $\Delta r_a<0$, and find the equivalent tangential impulse at perigee. Estimate how many revolutions it takes to lower apogee by $1000\ \text{km}$.

> [!success]- Solution
> **(a)** Here $a=24396\ \text{km}$, $e=0.7283$, $p=11455\ \text{km}$. With $R=N=0$, $T<0$:
>
> - Perigee ($\theta=0$): the bracket is $\cos0+\cos E = 2>0$, so $\dot e<0$ and $\dot a<0$.
> - Apogee ($\theta=\pi$): $\cos\pi + \cos E = -1 + \dfrac{e-1}{1-e} = -2$, so $\dot e>0$ (drag at apogee would raise $e$ by lowering perigee), but here $\rho\approx0$ so nothing happens.
>
> At perigee $a_D = \tfrac12\rho V^2/\beta = 3.12\times10^{-5}\ \text{m/s}^2$, and
>
> $$\dot e = -1.06\times10^{-8}\ \text{s}^{-1},\qquad \dot a = -0.949\ \text{m/s}$$
>
> **(b)** Numerical quadrature over $-\pi<\theta<\pi$ gives, per revolution,
>
> $$\Delta a = -0.185\ \text{km},\quad \Delta e = -2.05\times10^{-6},\quad \Delta r_p \approx -6\times10^{-5}\ \text{km},\quad \Delta r_a = -0.369\ \text{km}$$
>
> (period $10.53\ \text{h}$).
>
> **(c)** Drag acts in a short window around perigee. A tangential velocity change at perigee leaves $r_p$ fixed (the new orbit still passes through the same point with a velocity parallel to the old one) and changes only the opposite end of the ellipse. So $\Delta r_p\approx0$ and $\Delta r_a = 2\Delta a$. The equivalent impulse is $\Delta V = \dfrac{\mu\,\Delta a}{2a^2V_p} = \boxed{-6.1\ \text{mm/s per pass}}$ ($V_p=10.19\ \text{km/s}$).
>
> Lowering apogee by $1000\ \text{km}$ takes about $1000/0.369 \approx 2700$ revolutions, roughly $1200\ \text{days}$ (assuming a constant per-revolution loss).

---

## Problem 4 — The $J_2$ acceleration

Take the geopotential through $J_2$:

$$
U = \frac{\mu}{r}\left[1 - J_2\left(\frac{R_e}{r}\right)^2 P_2\left(\sin\phi\right)\right],\qquad P_2(x)=\frac{3x^2-1}{2},\quad \sin\phi=\frac{z}{r}
$$

**(a)** Compute $\nabla U$ and show that

$$
\ddot{\bar r} = -\frac{\mu}{r^3}\bar r - \frac{3}{2}J_2\frac{\mu}{r^2}\left(\frac{R_e}{r}\right)^2\begin{bmatrix}\left(1-5\dfrac{z^2}{r^2}\right)\dfrac{x}{r}\\[2mm]\left(1-5\dfrac{z^2}{r^2}\right)\dfrac{y}{r}\\[2mm]\left(3-5\dfrac{z^2}{r^2}\right)\dfrac{z}{r}\end{bmatrix}
$$

**(b)** A satellite is at $r=7378.137\ \text{km}$ (1000 km altitude), latitude $45^\circ$, longitude $0^\circ$. Compute the $J_2$ acceleration vector, its magnitude relative to the two-body term, and its radial and northward components.

**(c)** Evaluate the $J_2$ acceleration at the same $r$ over the equator and over the pole. In which direction does it point in each case, and why?

> [!success]- Solution
> **(a)** Write the $J_2$ part as $U_{J_2} = -\dfrac{\mu J_2R_e^2}{2}\left(3z^2r^{-5}-r^{-3}\right)$ and use $\nabla r^{-n} = -n\,r^{-n-2}\,\bar r$. For the $x$ component,
>
> $$\frac{\partial U_{J_2}}{\partial x} = -\frac{\mu J_2R_e^2}{2}\left(-15z^2xr^{-7}+3xr^{-5}\right) = -\frac{3}{2}J_2\frac{\mu}{r^2}\left(\frac{R_e}{r}\right)^2\left(1-5\frac{z^2}{r^2}\right)\frac{x}{r}$$
>
> and likewise for $y$. For $z$ there is an extra $6zr^{-5}$ from differentiating $z^2$, giving $-\dfrac{\mu J_2R_e^2}{2}\left(9zr^{-5}-15z^3r^{-7}\right)$, which is the $\left(3-5z^2/r^2\right)\dfrac zr$ row. The point-mass part gives $-\dfrac{\mu}{r^3}\bar r$. A numeric central-difference gradient of $U$ at the point in (b) reproduces the closed form to six digits.
>
> **(b)** $\bar r = 7378.137\left(\cos45^\circ,0,\sin45^\circ\right)$ km. The prefactor is $-\tfrac32 J_2\dfrac{\mu}{r^2}\left(\dfrac{R_e}{r}\right)^2 = -8.886\times10^{-3}\ \text{m/s}^2$ and $\left(z/r\right)^2=\tfrac12$:
>
> $$\bar a_{J_2} = \left(+9.425,\ 0,\ -3.142\right)\times10^{-3}\ \text{m/s}^2$$
>
> $$\left|\bar a_{J_2}\right| = 9.93\times10^{-3}\ \text{m/s}^2 = 1.36\times10^{-3}\left(\mu/r^2\right),\qquad a_r = +4.44\times10^{-3}\ \text{m/s}^2,\quad a_N = -8.89\times10^{-3}\ \text{m/s}^2$$
>
> So it points slightly outward (weakening gravity) and, more strongly, toward the equator.
>
> **(c)** Equator ($z=0$): $\bar a = -8.886\times10^{-3}\hat x$, radially inward, $1.21\times10^{-3}$ of $\mu/r^2$. Pole ($x=y=0$, $z=r$): $\left(3-5\right)=-2$, so $\bar a = +17.77\times10^{-3}\hat z$, radially *outward*, $2.43\times10^{-3}$ of $\mu/r^2$. The equatorial bulge puts extra mass near the equatorial plane, so at fixed $r$ the attraction is stronger over the equator and weaker over the pole. The polar magnitude is exactly twice the equatorial one, with opposite sign.

---

## Problem 5 — Nodal regression and sun-synchronous orbits

Use the orbit-averaged nodal rate $\dot\Omega = -\tfrac32 nJ_2\left(R_e/p\right)^2\cos i$.

**(a)** Find the inclination of a circular sun-synchronous orbit at $700\ \text{km}$ altitude (nodal rate $=2\pi/\text{tropical year}$).

**(b)** What is the highest circular altitude at which a sun-synchronous orbit can exist? What does this say about the geometry there?

**(c)** A launch error leaves the inclination $0.1^\circ$ above the target value in (a). How fast does the ascending-node local time drift per year?

**(d)** Find the altitude and inclination of a circular sun-synchronous orbit whose ground track repeats after one day, with 15 revolutions per nodal day. Use the first-order secular rates (given): $\dot\omega = \tfrac34 nJ_2\left(R_e/p\right)^2\left(5\cos^2i-1\right)$ and $\dot M = n\left[1+\tfrac34J_2\left(R_e/p\right)^2\sqrt{1-e^2}\left(3\cos^2i-1\right)\right]$, and the repeat condition $15\left(\omega_E-\dot\Omega\right) = \dot M+\dot\omega$. How much does $J_2$ shift the semi-major axis relative to a purely Keplerian estimate?

> [!success]- Solution
> The required rate is $\dot\Omega_{ss} = 2\pi/\left(365.2422\cdot86400\right) = 1.99106\times10^{-7}\ \text{rad/s} = 0.9856^\circ/\text{day}$ (eastward, so $\cos i<0$).
>
> **(a)** $a=7078.137\ \text{km}$, $n=1.0602\times10^{-3}\ \text{s}^{-1}$, $J_2\left(R_e/a\right)^2 = 8.791\times10^{-4}$:
>
> $$\cos i = -\frac{\dot\Omega_{ss}}{\tfrac32 nJ_2\left(R_e/a\right)^2} = -0.1428\ \Rightarrow\ \boxed{i = 98.19^\circ}$$
>
> (For $400/600/800/1000\ \text{km}$: $97.03^\circ/97.79^\circ/98.60^\circ/99.48^\circ$.)
>
> **(b)** $\cos i\to-1$ gives $a = 12352.5\ \text{km}$, i.e. $\boxed{h \approx 5974\ \text{km}}$. At that altitude the "sun-synchronous" orbit would have to be equatorial and retrograde ($i=180^\circ$), which makes it useless for sun-synchronous imaging. Practically the usable range is far lower.
>
> **(c)** $\delta\dot\Omega = \tfrac32 nJ_2\left(R_e/a\right)^2\sin i\,\delta i = 1.196\times10^{-2}\ ^\circ/\text{day}= 4.37^\circ/\text{yr}$. Since $1^\circ$ of node corresponds to 4 minutes of local time, the drift is $\boxed{\approx 17.5\ \text{min per year}}$.
>
> **(d)** Solving the two equations $\dot\Omega=\dot\Omega_{ss}$ and $\dot M+\dot\omega = 15\left(\omega_E-\dot\Omega\right)$ simultaneously gives
>
> $$a = 6939.13\ \text{km}\ (h = 561.0\ \text{km}),\qquad i = 97.64^\circ$$
>
> A Keplerian estimate with $P = 86164.09/15\ \text{s}$ gives $a=6932.4\ \text{km}$, so $J_2$ shifts $a$ by about $+6.7\ \text{km}$. (Other repeat patterns: $29/2\to 720\ \text{km},\ 98.27^\circ$; $14/1\to 888\ \text{km},\ 98.98^\circ$.)

---

## Problem 6 — Critical inclination and the Molniya orbit

**(a)** Using $\dot\omega = \tfrac34 nJ_2\left(R_e/p\right)^2\left(5\cos^2i-1\right)$, find the critical inclinations at which the apsidal line is stationary.

**(b)** A Molniya orbit has period $43082\ \text{s}$, eccentricity $0.74$, and $i=63.435^\circ$. Find $a$, the perigee and apogee altitudes, and $\dot\Omega$ in deg/day.

**(c)** Suppose a launch error leaves the inclination at $60^\circ$. Compute $\dot\omega$ and how long before the apogee has migrated $10^\circ$ from the intended latitude.

**(d)** Compare $\dot\Omega$ and $\dot\omega$ for a polar orbit of the same size and shape.

> [!success]- Solution
> **(a)** $\dot\omega=0\Rightarrow\cos^2i=\tfrac15$, so $\boxed{i_c = 63.435^\circ\ \text{or}\ 116.565^\circ}$.
>
> **(b)** $a = \left[\mu\left(P/2\pi\right)^2\right]^{1/3} = \boxed{26561.7\ \text{km}}$. Then $r_p = a\left(1-e\right) = 6906\ \text{km}$ and $r_a = 46218\ \text{km}$, i.e. altitudes $\boxed{528\ \text{km}}$ and $\boxed{39839\ \text{km}}$. With $p = 12016.5\ \text{km}$ and $n=1.4584\times10^{-4}\ \text{s}^{-1}$, $J_2\left(R_e/p\right)^2=3.05\times10^{-4}$:
>
> $$\dot\Omega = -\tfrac32 nJ_2\left(R_e/p\right)^2\cos i = \boxed{-0.148^\circ/\text{day}}$$
>
> **(c)** At $60^\circ$: $\dot\omega = +0.0413^\circ/\text{day}$, so a $10^\circ$ drift takes $\approx\boxed{242\ \text{days}}$. This is why Molniya orbits must be launched at the critical inclination or need periodic apsidal corrections.
>
> **(d)** At $i=90^\circ$: $\dot\Omega = 0$ and $\dot\omega = -0.165^\circ/\text{day}$. A polar orbit has a stationary node but a large apsidal rotation, the opposite of the nodal-regression-dominated equatorial case.

---

## Problem 7 — Luni-solar perturbations on a geostationary satellite

**(a)** Following the notes, expand the third-body perturbing acceleration $-\mu_3\left[\dfrac{\bar R+\bar r}{\left\|\bar R+\bar r\right\|^3}-\dfrac{\bar R}{R^3}\right]$ to first order in $r/R$ and show that

$$
\bar a_{tide} = \frac{\mu_3}{R^3}\left[3\left(\bar r\cdot\hat R\right)\hat R-\bar r\right]
$$

**(b)** Compute the maximum magnitude $\left(2\mu_3 r/R^3\right)$ for the Sun and for the Moon acting on a GEO satellite ($r=42164\ \text{km}$). Compare each to the two-body acceleration and to the $J_2$ acceleration at GEO.

**(c)** For a circular equatorial orbit, the third body at declination $\delta$ above the orbit plane exerts a normal acceleration $a_N=\dfrac{3\mu_3 r}{R^3}\sin\delta\cos\delta\cos\left(u-\lambda\right)$, where $u$ is the satellite's argument of latitude and $\lambda$ the in-plane angle of the third body's projection. Use $\dot i = \dfrac{r\,a_N}{h}\cos u$ and orbit-average to show

$$
\left\langle\dot i\right\rangle = \frac{3}{2}\frac{\mu_3}{nR^3}\sin\delta\cos\delta\cos\lambda
$$

Evaluate the peak rate ($\lambda=0$) for the Sun ($\delta=23.44^\circ$) and the Moon ($\delta=28.6^\circ$) in deg/yr.

**(d)** Real luni-solar drift is of order $0.85^\circ/\text{yr}$. How much north–south stationkeeping $\Delta V$ per year does that require?

> [!success]- Solution
> **(a)** Let $f\left(\bar x\right)=\bar x/\left\|\bar x\right\|^3$ with Jacobian $\dfrac{\partial f}{\partial\bar x}=\dfrac{1}{\left\|\bar x\right\|^3}\bar{\bar 1}-\dfrac{3}{\left\|\bar x\right\|^5}\bar x\bar x^T$. Then $f\left(\bar R+\bar r\right)\approx\dfrac{\bar R}{R^3}+\left(\dfrac{1}{R^3}\bar{\bar 1}-\dfrac{3}{R^5}\bar R\bar R^T\right)\bar r$, so the bracket equals $\dfrac{1}{R^3}\left[\bar r-3\left(\bar r\cdot\hat R\right)\hat R\right]$ (the $\bar R/R^3$ terms cancel). Multiplying by $-\mu_3$ gives the stated result. Its maximum magnitude is $2\mu_3 r/R^3$ at $\bar r\parallel\hat R$.
>
> **(b)**
>
> | Body | $2\mu_3r/R^3$ | vs two-body ($0.2242\ \text{m/s}^2$) |
> |---|---|---|
> | Sun | $3.34\times10^{-6}\ \text{m/s}^2$ | $1.5\times10^{-5}$ |
> | Moon | $7.28\times10^{-6}\ \text{m/s}^2$ | $3.2\times10^{-5}$ |
>
> The $J_2$ acceleration at GEO is $\tfrac32J_2\dfrac{\mu}{r^2}\left(R_e/r\right)^2 = 8.3\times10^{-6}\ \text{m/s}^2$, so the Moon is nearly as large as $J_2$ and the Sun about 40% as large. The Moon wins because $\mu_{\text{Moon}}/R_{\text{Moon}}^3$ is about $2.2\times$ larger than $\mu_\odot/\text{AU}^3$.
>
> **(c)** The normal component follows from $a_N = \hat e_n\cdot\bar a_{tide}$ with $\bar r\cdot\hat e_n=0$, giving $\dfrac{3\mu_3}{R^3}\left(\bar r\cdot\hat R\right)\left(\hat R\cdot\hat e_n\right)$, with $\bar r\cdot\hat R = r\cos\delta\cos\left(u-\lambda\right)$ and $\hat R\cdot\hat e_n=\sin\delta$. Then $\dot i = \dfrac{r}{h}a_N\cos u$ with $\left\langle\cos u\cos\left(u-\lambda\right)\right\rangle = \tfrac12\cos\lambda$ and $r^2/h = 1/n$ gives the stated average. Peak rates:
>
> $$\text{Sun: } 2.98\times10^{-10}\ \text{rad/s} = \boxed{0.54^\circ/\text{yr}},\qquad \text{Moon: } 7.46\times10^{-10}\ \text{rad/s} = \boxed{1.35^\circ/\text{yr}}$$
>
> These are peak values at fixed geometry. Actual secular drifts are smaller because $\delta$ and $\lambda$ change over the year (and the nodal cycle).
>
> **(d)** $\Delta V = 2V\sin\left(\Delta i/2\right) = 2\left(3074.7\right)\sin\left(0.425^\circ\right) = \boxed{\approx 46\ \text{m/s per year}}$, consistent with the typical $45$–$50\ \text{m/s/yr}$ budget for GEO north–south stationkeeping.

---

## Problem 8 — Potential of a spherical body (the shell integral)

Use the method in the notes: $\sin\phi\,d\phi = \dfrac{r}{r'R}\,dr$ with $r^2 = R^2+r'^2-2Rr'\cos\phi$.

**(a)** For a thin uniform spherical shell of radius $s$ and mass $M_s$, derive the potential $U=\iint G\sigma\,dA/r$ at a point a distance $R$ from the center, for both $R>s$ and $R<s$. What is the field inside the shell?

**(b)** A planet of radius $R_p$ has density $\rho\left(r'\right) = \rho_c\left(1-r'/R_p\right)$. Find the total mass and the gravitational acceleration $g(r)$ at an interior radius $r$.

**(c)** At what radius is $g$ largest, and what is $g_{max}/g_{surface}$?

**(d)** Show that every zonal coefficient $J_n$, $n\geq1$, vanishes for a body whose density depends only on $r'$. (Use $J_n = -\dfrac{1}{MR_e^n}\iiint r'^nP_n\left(\sin\phi\right)dm$.)

> [!success]- Solution
> **(a)** With $dA = s^2\sin\phi\,d\phi\,d\theta$ and $M_s=4\pi s^2\sigma$,
>
> $$U = G\sigma s^2\left(2\pi\right)\int_0^\pi\frac{\sin\phi\,d\phi}{r} = 2\pi G\sigma s^2\,\frac{1}{sR}\int_{\left|R-s\right|}^{R+s}dr = 2\pi G\sigma s\,\frac{\left(R+s\right)-\left|R-s\right|}{R}$$
>
> - $R>s$: $U = \dfrac{4\pi G\sigma s^2}{R} = \boxed{\dfrac{GM_s}{R}}$ (point-mass result).
> - $R<s$: $U = \dfrac{4\pi G\sigma s^2}{s} = \boxed{\dfrac{GM_s}{s}}$, a constant, so $\nabla U = 0$: no field inside a uniform shell.
>
> **(b)** $M = 4\pi\rho_c\left(\dfrac{R_p^3}{3}-\dfrac{R_p^3}{4}\right) = \boxed{\dfrac{\pi\rho_cR_p^3}{3}}$. By (a), only the mass inside radius $r$ attracts:
>
> $$M\left(<r\right) = 4\pi\rho_c\left(\frac{r^3}{3}-\frac{r^4}{4R_p}\right),\qquad g(r) = \frac{GM\left(<r\right)}{r^2} = 4\pi G\rho_c\left(\frac{r}{3}-\frac{r^2}{4R_p}\right)$$
>
> **(c)** $dg/dr=0\Rightarrow r = \tfrac23R_p$. Then $g\left(\tfrac23R_p\right) = 4\pi G\rho_cR_p\cdot\tfrac19$ and $g\left(R_p\right) = 4\pi G\rho_cR_p\cdot\tfrac1{12}$, so $\boxed{g_{max}/g_{surface} = 4/3}$. Gravity peaks inside the body, not at the surface.
>
> **(d)** For $\rho=\rho\left(r'\right)$ the angular integral separates. With $\phi$ the latitude the area element is $\cos\phi\,d\phi\,d\lambda$, and with $x=\sin\phi$,
>
> $$\int_{-\pi/2}^{\pi/2}P_n\left(\sin\phi\right)\cos\phi\,d\phi = \int_{-1}^{1}P_n(x)\,dx = 0\quad\left(n\geq1\right)$$
>
> by orthogonality with $P_0=1$. So all $J_n$ vanish and only the point-mass term survives: spherically symmetric bodies attract like point masses.

---

## Problem 9 — $J_2$ from the moments of inertia

**(a)** Starting from $J_n=-\dfrac{1}{MR_e^n}\iiint r^nP_n\left(\sin\phi\right)dm$ and $P_2\left(\sin\phi\right)=\dfrac{3\sin^2\phi-1}{2}$, show that for an axisymmetric body with $A=B$

$$
J_2 = \frac{C-A}{MR_e^2}
$$

where $A,C$ are the equatorial and polar moments of inertia.

**(b)** For a *uniform-density* oblate spheroid with equatorial radius $R_e$ and polar semi-axis $c$, $C=\tfrac25MR_e^2$ and $A=\tfrac15M\left(R_e^2+c^2\right)$. Find $J_2$ and evaluate it for Earth's flattening $f=1/298.257$. Compare with the real $J_2=1.0826\times10^{-3}$.

**(c)** Earth's dynamical ellipticity is $H=\dfrac{C-A}{C}=3.2738\times10^{-3}$. Find $C/\left(MR_e^2\right)$ and interpret it.

**(d)** Mars has $\mu=42828.375\ \text{km}^3/\text{s}^2$, $R=3396.19\ \text{km}$, $J_2=1.96045\times10^{-3}$, and a year of $686.98$ Earth days. Find the inclination of a circular sun-synchronous Mars orbit at $400\ \text{km}$ altitude.

> [!success]- Solution
> **(a)** Write $r^2P_2 = \tfrac12\left(3z^2-r^2\right)$. With $A=\int\left(y^2+z^2\right)dm=\int\left(x^2+z^2\right)dm$ and $C=\int\left(x^2+y^2\right)dm$, we get $\int z^2\,dm = A-\tfrac C2$ and $\int r^2\,dm = A+\tfrac C2$. Then
>
> $$J_2 = -\frac{1}{2MR_e^2}\left[3\left(A-\tfrac C2\right)-\left(A+\tfrac C2\right)\right] = -\frac{2A-2C}{2MR_e^2} = \boxed{\frac{C-A}{MR_e^2}}$$
>
> **(b)** $C-A = \tfrac15M\left(2R_e^2-R_e^2-c^2\right)=\tfrac15M\left(R_e^2-c^2\right)$, so $J_2=\tfrac15\left[1-\left(c/R_e\right)^2\right]\approx\tfrac25f$. With $c/R_e = 1-f$, $J_2 = \boxed{1.339\times10^{-3}}$, about 24% *higher* than the real value.
>
> **(c)** $\dfrac{C}{MR_e^2} = \dfrac{J_2}{H} = \dfrac{1.0826\times10^{-3}}{3.2738\times10^{-3}} = \boxed{0.331}$. A uniform sphere has $0.4$; the smaller value says Earth is strongly centrally condensed (dense core), which is also why the uniform-density $J_2$ in (b) overestimates the real one.
>
> **(d)** The required rate is $2\pi/\left(686.98\cdot86400\right) = 1.0586\times10^{-7}\ \text{rad/s}$ ($0.524^\circ/\text{day}$). At $a=3796.19\ \text{km}$: $\cos i = \dfrac{\dot\Omega_{ss}}{-\tfrac32nJ_2\left(R/a\right)^2} = -0.0508$, so $\boxed{i = 92.91^\circ}$. Mars sun-synchronous orbits are nearly polar because Mars's year is long and its required nodal rate is small.

---

## Problem 10 — Solar radiation pressure on a high area-to-mass-ratio GEO object

A GEO object (radius $42164\ \text{km}$) experiences a solar radiation pressure acceleration $a_{SRP} = P\,C_R\,\dfrac{A}{m}$, with $P=4.56\times10^{-6}\ \text{N/m}^2$ and $C_R=1.3$, directed along a fixed inertial direction in the orbit plane (the Sun-line, rotating at one revolution per year).

**(a)** Compute $a_{SRP}$ for a large satellite ($A/m=0.02\ \text{m}^2/\text{kg}$) and for a thin-film debris fragment ($A/m=1\ \text{m}^2/\text{kg}$). Compare each to the two-body and $J_2$ accelerations at GEO.

**(b)** For a near-circular orbit let the acceleration direction make a constant angle $\alpha$ with the perigee direction, so that $R = a_{SRP}\cos\left(\alpha-\theta\right)$ and $T=a_{SRP}\sin\left(\alpha-\theta\right)$. Use the Gauss equation for $\dot e$ (to lowest order in $e$) to show that the orbit-averaged rate is

$$
\left\langle\dot e\right\rangle = \frac{3}{2}\frac{a_{SRP}}{na}\sin\alpha
$$

**(c)** Evaluate the maximum $\langle\dot e\rangle$ for both objects. Because the Sun-line rotates at $\omega_\odot = 2\pi/\text{yr}$ relative to the orbit, the eccentricity vector traces a circle of radius $\left\langle\dot e\right\rangle_{max}/\omega_\odot$. Find that radius and the corresponding radial excursion $a\,\Delta e$.

**(d)** If $\alpha$ stays near $90^\circ$ for a month (a crude approximation), what is the change in $e$ for the $A/m=1$ object?

> [!success]- Solution
> **(a)** $a_{SRP} = 4.56\times10^{-6}\left(1.3\right)\left(A/m\right)$:
>
> | $A/m$ | $a_{SRP}$ | / two-body | / $J_2$ at GEO |
> |---|---|---|---|
> | $0.02$ | $1.19\times10^{-7}\ \text{m/s}^2$ | $5.3\times10^{-7}$ | $1.4\times10^{-2}$ |
> | $1.0$ | $5.93\times10^{-6}\ \text{m/s}^2$ | $2.6\times10^{-5}$ | $0.71$ |
>
> A film-like fragment feels SRP almost as strongly as $J_2$ at GEO.
>
> **(b)** To lowest order in $e$ the bracket is $R\sin\theta + T\left(2\cos\theta+e\sin^2\theta\right)\approx R\sin\theta+2T\cos\theta$. Then
>
> $$\dot e = \sqrt{\frac{p}{\mu}}\,a_{SRP}\left[\cos\left(\alpha-\theta\right)\sin\theta + 2\sin\left(\alpha-\theta\right)\cos\theta\right]$$
>
> Averaging over $\theta$ (uniform for $e\approx0$): $\left\langle\cos\left(\alpha-\theta\right)\sin\theta\right\rangle=\tfrac12\sin\alpha$ and $\left\langle\sin\left(\alpha-\theta\right)\cos\theta\right\rangle=\tfrac12\sin\alpha$, so the bracket averages to $\tfrac32\sin\alpha$ and $\sqrt{a/\mu}=1/(na)$ gives the result.
>
> **(c)**
>
> | $A/m$ | $\left\langle\dot e\right\rangle_{max}$ | Circle radius $e_{max}$ | $a\,\Delta e$ |
> |---|---|---|---|
> | $0.02$ | $5.0\times10^{-6}\ \text{/day}$ | $2.9\times10^{-4}$ | $12\ \text{km}$ |
> | $1.0$ | $2.5\times10^{-4}\ \text{/day}$ | $1.45\times10^{-2}$ | $612\ \text{km}$ |
>
> A normal satellite is barely affected, but a high-$A/m$ fragment is driven to an eccentricity that swings it hundreds of kilometres through the GEO belt, which is why such debris is a particular hazard.
>
> **(d)** $\Delta e \approx \dfrac{3}{2}\dfrac{a_{SRP}}{na}\left(30\ \text{days}\right) = \boxed{7.5\times10^{-3}}$ (about $316\ \text{km}$ of $a\,\Delta e$), an overestimate for a full month since $\sin\alpha$ decreases as the Sun-line rotates $\sim30^\circ$.