---
title: AE6353 - Exam 2 Practice Questions (Set 2)
type: practice_problems
note_type: practice-problems
course: AE6353
topic: exam 2 hard mixed practice
tags:
- gt
- notes/practice
- exam-prep
related:
- '[[AE6353 - Exam 2 Context]]'
- '[[AE6353 - Exam 2 Practice Questions]]'
- '[[AE6353 - Running Notes]]'
- '[[AE6353 - Test 1 Study Guide]]'
---

# AE6353 — Exam 2 Practice Questions, Set 2 (harder)

Fifteen new questions, pitched at or above Exam 1 difficulty. Mix: **5 "given this, show that"**, **4 "not enough information" tricks** (an unknown cancels), **2 arithmetic / closed-form**, **2 orbital maneuvers**, **2 conceptual perturbations**. No iteration anywhere, no interplanetary material.

**Constants:** Earth $\mu=3.986\times10^5\ \text{km}^3/\text{s}^2$, $R_e=6378$ km, 1 TU $\approx 806.8$ s. Mars $\mu=42{,}828\ \text{km}^3/\text{s}^2$, $R=3396$ km.

**Rules:** Test 2 equation sheet + calculator only. Box answers. Sanity-check every result ($e\ge 0$, units, squared ratios). Solutions are collapsed; all numbers were computed, not estimated. Where a question says "given", that equation may or may not be on your sheet, so use it as supplied.

| Q | Type | Topic |
|---|---|---|
| 1 | Show that | Turning points of the radial motion: $r_p+r_a=2a$, $r_pr_a=b^2$ |
| 2 | Show that | Eccentricity-vector route to the trajectory equation and $e^2=1+2\mathcal Eh^2/\mu^2$ |
| 3 | Show that | Time averages via Kepler's equation; virial theorem; Kepler III |
| 4 | Show that | Maximum flight path angle $\sin\gamma_{max}=e$ (hodograph) |
| 5 | Show that + trick | $f,g$ determinant, backward propagation, circular-orbit trick |
| 6 | Trick | Speed at $\theta=90^\circ$ is $1.25\,v_c$, nothing else known |
| 7 | Trick | Hyperbola, only the turn angle known |
| 8 | Trick | Parabola, only "$r=4r_p$" known |
| 9 | Trick | Same period as a circular orbit, $r_p=r_0/2$ |
| 10 | Arithmetic | State vector → elements for a circular inclined orbit |
| 11 | Arithmetic | Mars probe: impact angle and time of flight |
| 12 | Maneuver | Non-tangent transfer burn vs Hohmann |
| 13 | Maneuver | Rotating the line of apsides |
| 14 | Perturbations | Drag on an eccentric orbit |
| 15 | Perturbations | $J_2$, sun-synchronous orbits, third body |

---

## Question 1 — Show that (turning points)

**Given:** $\mathcal E=\frac{v^2}{2}-\frac{\mu}{r}$, $h=r^2\dot\theta$, the speed decomposition $v^2=\dot r^2+(r\dot\theta)^2$, and $\mathcal E=-\mu/2a$, $p=h^2/\mu=a(1-e^2)$, $b^2=a^2(1-e^2)$.

**(a)** Show that $\mathcal E=\frac12\dot r^2+\frac{h^2}{2r^2}-\frac{\mu}{r}$.

**(b)** The apsides are where $\dot r=0$. Show that $r_p$ and $r_a$ are the two roots of $2\mathcal E r^2+2\mu r-h^2=0$.

**(c)** Using only the sum and product of the roots, show that
$$
r_p+r_a=2a,\qquad r_pr_a=b^2 .
$$

**(d)** Show that the roots are real only if $\mathcal E\ge-\dfrac{\mu^2}{2h^2}$, and that equality is the circular orbit. Hence show $e^2=1+\dfrac{2\mathcal Eh^2}{\mu^2}$.

**(e)** With $\mu=1$ (canonical units): is $\mathcal E=-0.4$, $h=1.2$ a possible orbit? Is $\mathcal E=-0.3$, $h=1.1$? Find $e$ where it is.

> [!success]- Solution
> **(a)** $v^2=\dot r^2+r^2\dot\theta^2$ and $r\dot\theta=h/r$, so $v^2=\dot r^2+h^2/r^2$. Substitute into $\mathcal E$.
>
> **(b)** Set $\dot r=0$: $\mathcal E=\frac{h^2}{2r^2}-\frac\mu r$. Multiply by $2r^2$: $2\mathcal Er^2+2\mu r-h^2=0$. Only two radii satisfy it, so they are $r_p$ and $r_a$.
>
> **(c)** Divide by $2\mathcal E$: $r^2+\frac{\mu}{\mathcal E}r-\frac{h^2}{2\mathcal E}=0$.
> $$
> r_p+r_a=-\frac{\mu}{\mathcal E}=-\mu\left(-\frac{2a}{\mu}\right)=2a
> $$
> $$
> r_pr_a=-\frac{h^2}{2\mathcal E}=\frac{h^2a}{\mu}=pa=a^2(1-e^2)=b^2
> $$
>
> **(d)** Discriminant $4\mu^2+8\mathcal Eh^2\ge0\Rightarrow\mathcal E\ge-\mu^2/2h^2$. Equality gives a double root, $r_p=r_a$, which is a circle. Also $(r_a-r_p)^2=(r_a+r_p)^2-4r_ar_p=4a^2-4b^2=4a^2e^2$, and $(r_a-r_p)^2=\text{disc}/(2\mathcal E)^2\Rightarrow$ solving gives $a^2e^2=\frac{\mu^2+2\mathcal Eh^2}{4\mathcal E^2}$. With $a=-\mu/2\mathcal E$, $a^2=\mu^2/4\mathcal E^2$, so $e^2=\dfrac{\mu^2+2\mathcal Eh^2}{\mu^2}=1+\dfrac{2\mathcal Eh^2}{\mu^2}$. ✓
>
> **(e)** $\mathcal E=-0.4,h=1.2$: $e^2=1+2(-0.4)(1.44)=-0.152<0$, **impossible**. The minimum allowed energy for $h=1.2$ is $-1/(2\cdot1.44)=-0.347$. $\mathcal E=-0.3,h=1.1$: $e^2=1-0.6(1.21)=0.274$, so **$e=0.5235$**, possible (lowest allowed energy for $h=1.1$ is $-0.413$).

---

## Question 2 — Show that (eccentricity vector)

**Given only:** $\mu\bar e=\bar v\times\bar h-\dfrac{\mu}{r}\bar r$, $\bar h=\bar r\times\bar v$, $\mathcal E=\frac{v^2}2-\frac\mu r$, and that $\theta$ is the angle between $\bar e$ and $\bar r$.

**(a)** Show that $\bar e\cdot\bar h=0$ (the eccentricity vector lies in the orbit plane).

**(b)** Dot the given equation with $\bar r$ and show $r=\dfrac{h^2/\mu}{1+e\cos\theta}$.

**(c)** Dot the given equation with itself and show $\mu^2e^2=\mu^2+2\mathcal Eh^2$.

**(d)** Without any other equation, what does (c) say about the sign of $\mathcal E$ for $e<1$, $e=1$, $e>1$?

> [!success]- Solution
> **(a)** $\bar v\times\bar h\perp\bar h$ and $\bar r\perp\bar h$ (since $\bar h=\bar r\times\bar v$). Both terms vanish when dotted with $\bar h$.
>
> **(b)** Use the cyclic property of the triple product, $\bar r\cdot(\bar v\times\bar h)=\bar h\cdot(\bar r\times\bar v)=h^2$:
> $$
> \mu\,\bar e\cdot\bar r=h^2-\frac{\mu}{r}r^2=h^2-\mu r
> $$
> The left side is $\mu e r\cos\theta$. So $\mu er\cos\theta=h^2-\mu r\Rightarrow r(1+e\cos\theta)=h^2/\mu$. ✓
>
> **(c)** $\bar v\perp\bar h$, so $|\bar v\times\bar h|^2=v^2h^2$. Then
> $$
> \mu^2e^2=v^2h^2-\frac{2\mu}{r}\bar r\cdot(\bar v\times\bar h)+\mu^2=v^2h^2-\frac{2\mu h^2}{r}+\mu^2=h^2\left(v^2-\frac{2\mu}{r}\right)+\mu^2=2\mathcal Eh^2+\mu^2
> $$
>
> **(d)** $e^2-1=2\mathcal Eh^2/\mu^2$ has the sign of $\mathcal E$: $\mathcal E<0\Rightarrow e<1$, $\mathcal E=0\Rightarrow e=1$, $\mathcal E>0\Rightarrow e>1$.

---

## Question 3 — Show that (time averages, virial theorem, Kepler III)

**Given:** $r=a(1-e\cos E)$, $M=E-e\sin E=n(t-t_0)$, $n=\sqrt{\mu/a^3}$, $\mathcal E=-\mu/2a$.

**(a)** Show that $dt=\dfrac{1}{n}(1-e\cos E)\,dE$.

**(b)** The time average of a quantity $F$ over one period is $\langle F\rangle=\frac1P\int_0^PF\,dt$. Show that
$$
\langle r\rangle=a\left(1+\frac{e^2}{2}\right),\qquad\left\langle\frac1r\right\rangle=\frac1a .
$$

**(c)** Using (b), show that the time-averaged kinetic energy is $\langle T\rangle=-\mathcal E$ and the time-averaged potential energy is $\langle V\rangle=2\mathcal E$ (per unit mass).

**(d)** Starting from $h=2\,dA/dt$ and the area of an ellipse $A=\pi ab$, show $P=2\pi\sqrt{a^3/\mu}$.

**(e)** MRO capture orbit: $r_a=48{,}389$ km, $r_p=3819$ km. Find $\langle r\rangle$ and compare it with $a$. Why is it not equal to $a$?

> [!success]- Solution
> **(a)** $dM=(1-e\cos E)dE$ and $dM=n\,dt$.
>
> **(b)** With $dt/P=dE/2\pi$ (since $P=2\pi/n$):
> $$
> \langle r\rangle=\frac{a}{2\pi}\int_0^{2\pi}(1-e\cos E)^2dE=\frac{a}{2\pi}\left[2\pi+e^2\pi\right]=a\left(1+\frac{e^2}2\right)
> $$
> $$
> \left\langle\frac1r\right\rangle=\frac1{2\pi}\int_0^{2\pi}\frac{1}{a(1-e\cos E)}(1-e\cos E)\,dE=\frac1a
> $$
>
> **(c)** $\langle V\rangle=-\mu\langle1/r\rangle=-\mu/a=2\mathcal E$. Energy is constant, so $\langle T\rangle=\mathcal E-\langle V\rangle=\mathcal E-2\mathcal E=-\mathcal E=\mu/2a$. This is the virial theorem for a $1/r^2$ force, and it holds for every $e$.
>
> **(d)** $P=A/(dA/dt)=\pi ab/(h/2)=2\pi ab/h$. With $b=a\sqrt{1-e^2}$ and $h=\sqrt{\mu a(1-e^2)}$:
> $$
> P=\frac{2\pi a\cdot a\sqrt{1-e^2}}{\sqrt{\mu a}\sqrt{1-e^2}}=2\pi\sqrt{\frac{a^3}{\mu}}
> $$
>
> **(e)** $a=26{,}104$ km, $e=0.85$, so $\langle r\rangle=26{,}104(1+0.36125)=\mathbf{35{,}534\ km}$, about 36% larger than $a$. The spacecraft moves slowest near apoapsis (Kepler II), so it spends more *time* at large $r$. The *spatial* mean of $r$ along the orbit is $a$ (average of $r_p$ and $r_a$), but the *time* mean is not.

---

## Question 4 — Show that (maximum flight path angle)

**Given:** $\tan\gamma=\dfrac{e\sin\theta}{1+e\cos\theta}$, $\bar v=\bar c_h+\bar s$ with $|\bar c_h|=eR$, $|\bar s|=R$, $R=\mu/h$, and $\bar s\perp\bar r$ (so $\gamma$ is the angle between $\bar v$ and $\bar s$).

**(a)** Show that $\gamma$ is largest at $\cos\theta=-e$ and that there $\sin\gamma_{max}=e$.

**(b)** Prove the same result from the hodograph triangle (origin $O$, center $C$, velocity tip $T$) using the law of sines.

**(c)** Show that at the point of maximum $\gamma$ the radius is $r=a$ and the speed is $v=\sqrt{\mu/a}$.

**(d)** For the MRO capture orbit ($a=26{,}104$ km, $e=0.85$) find $\gamma_{max}$, the true anomaly where it occurs, and $v$ there.

> [!success]- Solution
> **(a)** $\dfrac{d}{d\theta}\tan\gamma=\dfrac{e\cos\theta(1+e\cos\theta)+e^2\sin^2\theta}{(1+e\cos\theta)^2}=\dfrac{e(\cos\theta+e)}{(1+e\cos\theta)^2}$. It is zero at $\cos\theta=-e$, and positive before, negative after, so this is the maximum. There $\sin\theta=\sqrt{1-e^2}$, $1+e\cos\theta=1-e^2$:
> $$
> \tan\gamma_{max}=\frac{e\sqrt{1-e^2}}{1-e^2}=\frac{e}{\sqrt{1-e^2}}\ \Rightarrow\ \sin\gamma_{max}=e
> $$
>
> **(b)** In triangle $OCT$: $|OC|=eR$, $|CT|=R$, the angle at $T$ is $\gamma$, and the angle at $O$ is $\phi$ (between $\bar c_h$ and $\bar v$). Law of sines: $\dfrac{\sin\gamma}{eR}=\dfrac{\sin\phi}{R}\Rightarrow\sin\gamma=e\sin\phi\le e$, with equality when $\phi=90^\circ$, i.e. when $\bar v\perp\bar c_h$. Since $\bar c_h\parallel\hat q$, that means $v_q=0$, i.e. $e+\cos\theta=0$. ✓ Same condition.
>
> **(c)** $r=\dfrac{p}{1+e\cos\theta}=\dfrac{a(1-e^2)}{1-e^2}=a$. Vis-viva: $v^2=\mu(2/a-1/a)=\mu/a$. (Check from the perifocal form: $v=\frac\mu h|\sin\theta|=\frac\mu h\sqrt{1-e^2}$, and $\frac{\mu^2}{h^2}(1-e^2)=\frac{\mu}{a}$ ✓.) Geometrically $r=a$ marks the ends of the minor axis, where $\bar v$ is parallel to the major axis.
>
> **(d)** $\gamma_{max}=\sin^{-1}0.85=\mathbf{58.2^\circ}$, at $\theta=\cos^{-1}(-0.85)=\mathbf{148.2^\circ}$, with $v=\sqrt{398{,}600/26{,}104}=\mathbf{3.908\ km/s}$.

---

## Question 5 — Show that ($f$ and $g$) + a trick

**Given:** a satellite propagates from $(\bar r_1,\bar v_1)$ to $(\bar r_2,\bar v_2)$ via
$$
\bar r_2=f\bar r_1+g\bar v_1,\qquad\bar v_2=\dot f\bar r_1+\dot g\bar v_1 ,
$$
and in terms of $\Delta\theta$: $f=1-\frac{r_2}{p}(1-\cos\Delta\theta)$, $\dot g=1-\frac{r_1}{p}(1-\cos\Delta\theta)$, $g=\frac{r_1r_2\sin\Delta\theta}{\sqrt{\mu p}}$.

**(a)** Cross the first equation into the second and use conservation of $\bar h$ to show $f\dot g-\dot fg=1$.

**(b)** Hence show the *backward* propagation $\bar r_1=\dot g\,\bar r_2-g\,\bar v_2$ and $\bar v_1=-\dot f\,\bar r_2+f\,\bar v_2$.

**(c)** **Trick.** A satellite is on a **circular** orbit of unknown radius about an unknown body. After some unspecified time the Lagrange coefficient is $f=0.6$. With no other information, find $\dot g$, the product $\dot f g$, the angle $\Delta\theta$ swept (give every possibility), and the *shortest* possible elapsed time as a fraction of the period.

> [!success]- Solution
> **(a)** $\bar h=\bar r_2\times\bar v_2=(f\bar r_1+g\bar v_1)\times(\dot f\bar r_1+\dot g\bar v_1)=f\dot g\,(\bar r_1\times\bar v_1)+g\dot f\,(\bar v_1\times\bar r_1)=(f\dot g-\dot fg)\,\bar h_1$ (the $\bar r_1\times\bar r_1$ and $\bar v_1\times\bar v_1$ terms vanish). Since $\bar h_2=\bar h_1\neq0$, $f\dot g-\dot fg=1$.
>
> **(b)** In matrix form $\begin{bmatrix}\bar r_2\\\bar v_2\end{bmatrix}=\begin{bmatrix}f&g\\\dot f&\dot g\end{bmatrix}\begin{bmatrix}\bar r_1\\\bar v_1\end{bmatrix}$. The determinant is 1, so the inverse is $\begin{bmatrix}\dot g&-g\\-\dot f&f\end{bmatrix}$, which gives the stated results.
>
> **(c)** Circular: $r_1=r_2=p$, so $f=1-(1-\cos\Delta\theta)=\cos\Delta\theta$ and $\dot g=\cos\Delta\theta$ too. So $\dot g=f=\mathbf{0.6}$. Then from (a): $\dot fg=f\dot g-1=0.36-1=\mathbf{-0.64}$. ($\mu$ and $r$ never entered.) $\cos\Delta\theta=0.6\Rightarrow\Delta\theta=\mathbf{53.13^\circ}$ or $\mathbf{306.87^\circ}$, plus any whole number of revolutions $360^\circ k$; $f$ alone cannot tell which. The shortest time is $53.13/360=\mathbf{0.1476}$ of a period. Check: for a circle $g=\sin\Delta\theta/n$ and $\dot f=-n\sin\Delta\theta$, so $\dot fg=-\sin^2\Delta\theta=-0.64$ ✓.

---

## Question 6 — Trick: only a speed ratio at $\theta=90^\circ$

A spacecraft orbits an unknown body. At the instant its true anomaly is $\theta=90^\circ$, its speed is **1.25 times the local circular speed**. No other numbers are given.

**(a)** Find $e$. **(b)** Find $\gamma$ at that point. **(c)** Find $r_a/r_p$ and $v_p/v_a$. **(d)** Find $v_p$ divided by the speed at $\theta=90^\circ$. **(e)** The period as a multiple of the circular-orbit period at radius $r_p$. **(f)** The fraction of the period it takes to go from periapsis to $\theta=90^\circ$.

> [!success]- Solution
> **(a)** At $\theta=90^\circ$, $r=p$. Vis-viva: $v^2=\mu(2/p-1/a)$, and $v_c^2=\mu/p$, so
> $$
> \frac{v^2}{v_c^2}=2-\frac pa=2-(1-e^2)=1+e^2 .
> $$
> $1+e^2=1.25^2=1.5625\Rightarrow\boxed{e=0.75}$ (note the squaring).
>
> **(b)** $\tan\gamma=\frac{e\sin90^\circ}{1+0}=e=0.75\Rightarrow\gamma=\mathbf{36.87^\circ}$.
>
> **(c)** $\frac{r_a}{r_p}=\frac{1+e}{1-e}=\mathbf{7}$, and $v_p/v_a=r_a/r_p=\mathbf 7$.
>
> **(d)** $v_p=\frac\mu h(1+e)$ and $v_{90}=\frac\mu h\sqrt{1+e^2}$ (perifocal components $-\frac\mu h$ and $\frac{\mu e}{h}$), so $v_p/v_{90}=1.75/1.25=\mathbf{1.4}$.
>
> **(e)** $a=r_p/(1-e)=4r_p$, so $P/P_c=(a/r_p)^{3/2}=4^{3/2}=\mathbf 8$.
>
> **(f)** $\cos E=\frac{\cos\theta+e}{1+e\cos\theta}=e=0.75\Rightarrow E=41.41^\circ=0.7227$ rad; $M=E-e\sin E=0.7227-0.75(0.6614)=0.2267$ rad, which is $0.2267/2\pi=\mathbf{0.0361}$ of the period (3.6%).

---

## Question 7 — Trick: hyperbola, only the turn angle

A spacecraft flies past a planet on a hyperbola with **turn angle $\delta=60^\circ$**. $\mu$, $v_\infty$ and $\Delta$ are not given.

**(a)** Find $e$. **(b)** Find $v_p/v_\infty$ (periapsis speed over hyperbolic excess speed). **(c)** Find $\Delta/r_p$. **(d)** Find the speed at $\theta=90^\circ$ in units of $v_\infty$. **(e)** Find the true anomaly of the asymptote.

> [!success]- Solution
> **(a)** $\sin(\delta/2)=1/e\Rightarrow e=1/\sin30^\circ=\mathbf 2$.
>
> **(b)** $v_\infty^2=2\mathcal E=\mu/|a|$, and $r_p=|a|(e-1)$, so $r_p=\mu(e-1)/v_\infty^2$. Then
> $$
> v_p^2=v_\infty^2+\frac{2\mu}{r_p}=v_\infty^2\left(1+\frac{2}{e-1}\right)=v_\infty^2\frac{e+1}{e-1}=3v_\infty^2\ \Rightarrow\ \boxed{v_p=\sqrt3\,v_\infty}
> $$
>
> **(c)** $h=v_\infty\Delta=r_pv_p\Rightarrow\Delta/r_p=v_p/v_\infty=\boxed{\sqrt3}$. (Also $b=|a|\sqrt{e^2-1}$, so $\Delta/r_p=\sqrt{\frac{e+1}{e-1}}=\sqrt3$ ✓.)
>
> **(d)** At $\theta=90^\circ$, $r=p=|a|(e^2-1)=3|a|$. $v^2=\mu\left(\frac2p+\frac1{|a|}\right)=\frac{\mu}{|a|}\left(\frac23+1\right)=\frac53v_\infty^2\Rightarrow v=\mathbf{1.291\,v_\infty}$.
>
> **(e)** $\cos\theta_\infty=-1/e=-0.5\Rightarrow\theta_\infty=\mathbf{120^\circ}$, consistent with $\delta=2\theta_\infty-180^\circ=60^\circ$ ✓.

---

## Question 8 — Trick: parabola, only "$r=4r_p$"

A spacecraft is on a **parabolic** trajectory about a body of unknown $\mu$ with unknown periapsis radius $r_p$. At some point on the outbound leg its radius is $r=4r_p$.

**(a)** Find the true anomaly. **(b)** Find the flight path angle there. **(c)** Find the speed there as a fraction of the periapsis speed. **(d)** Use Barker's equation $t-t_0=\dfrac{1}{2\sqrt\mu}\left(pD+\dfrac{D^3}{3}\right)$, $D=\sqrt p\tan\frac\theta2$, to find the time since periapsis, expressed as a multiple of the *circular-orbit period at radius $r_p$*, $P_c=2\pi\sqrt{r_p^3/\mu}$.

> [!success]- Solution
> **(a)** Parabola: $p=2r_p$, $r=\frac{2r_p}{1+\cos\theta}=4r_p\Rightarrow\cos\theta=-\frac12\Rightarrow\theta=\mathbf{120^\circ}$.
>
> **(b)** $\tan\gamma=\frac{\sin\theta}{1+\cos\theta}=\frac{0.866}{0.5}=\sqrt3\Rightarrow\gamma=\mathbf{60^\circ}$. (For a parabola this is always $\gamma=\theta/2$.)
>
> **(c)** $v=\sqrt{2\mu/r}\propto r^{-1/2}$, so $v/v_p=\sqrt{r_p/r}=\boxed{\tfrac12}$.
>
> **(d)** $p=2r_p$, $\tan60^\circ=\sqrt3$, so $D=\sqrt{2r_p}\sqrt3$ and
> $$
> t-t_0=\frac{p^{3/2}}{2\sqrt\mu}\left(\tan\tfrac\theta2+\tfrac13\tan^3\tfrac\theta2\right)=\frac{(2r_p)^{3/2}}{2\sqrt\mu}\left(\sqrt3+\sqrt3\right)=2\sqrt6\sqrt{\frac{r_p^3}{\mu}}
> $$
> $$
> \frac{t-t_0}{P_c}=\frac{2\sqrt6}{2\pi}=\mathbf{0.780}
> $$
> About 78% of one circular period, and $\mu$, $r_p$ never needed individual values.

---

## Question 9 — Trick: same period as a circular orbit

Satellite A is on a circular orbit of radius $r_0$ about a planet. Satellite B is on an elliptical orbit about the same planet with the **same period** as A and periapsis radius $r_0/2$. $\mu$ and $r_0$ are not given.

**(a)** Find $e_B$ and $r_{a,B}$. **(b)** Find $\mathcal E_B/\mathcal E_A$. **(c)** Find $h_B/h_A$. **(d)** Find $v_{p,B}$ in units of $v_A$. **(e)** The orbits cross at two points. Show the two speeds are equal there and find the angle between the two velocity vectors. **(f)** Find the fraction of the common period for B to go from periapsis to the first crossing.

> [!success]- Solution
> **(a)** Same $P\Rightarrow$ same $a=r_0$. $r_p=a(1-e)=r_0/2\Rightarrow\mathbf{e_B=0.5}$, $r_{a,B}=a(1+e)=\mathbf{1.5\,r_0}$.
>
> **(b)** $\mathcal E=-\mu/2a$ is the same: **ratio 1**.
>
> **(c)** $h_B=\sqrt{\mu a(1-e^2)}$, $h_A=\sqrt{\mu a}\Rightarrow h_B/h_A=\sqrt{1-e^2}=\mathbf{0.866}$.
>
> **(d)** $v_{p,B}=\sqrt{\frac\mu a\frac{1+e}{1-e}}=\sqrt3\,v_A=\mathbf{1.732\,v_A}$.
>
> **(e)** The crossings are at $r=a=r_0$ (that is where B reaches A's circle). B's vis-viva: $v^2=\mu(2/a-1/a)=\mu/a=v_A^2$, so the speeds are equal. A's flight path angle is $0$; B's is $\gamma=\sin^{-1}e$ at $r=a$ (Q4), so the angle between the velocity vectors is $\sin^{-1}0.5=\mathbf{30^\circ}$. Crossings are at $\theta=\pm120^\circ$ ($\cos\theta=-e$).
>
> **(f)** At $\theta=120^\circ$: $\cos E=\frac{-0.5+0.5}{1-0.25}=0\Rightarrow E=\pi/2$. $M=\pi/2-0.5=1.0708$ rad, a fraction $1.0708/2\pi=\mathbf{0.1704}$ of the period.

---

## Question 10 — Arithmetic: a state vector that hides a trap

Canonical units ($\mu=1\ \text{DU}^3/\text{TU}^2$). An Earth satellite has
$$
\bar r=[2,\ 0,\ 0]\ \text{DU},\qquad\bar v=[0,\ 0.5,\ 0.5]\ \text{DU/TU}.
$$

**(a)** Compute $\mathcal E$, $a$, $\bar h$, $h$, $p$, and $\bar e$. What is the orbit shape?

**(b)** Compute $i$ and $\Omega$. Which classical elements are **undefined** and why? What quantity do you use instead to locate the spacecraft?

**(c)** Find the period in TU and in seconds.

**(d)** Now change the velocity to $\bar v=[0.1,\ 0.5,\ 0.5]$ DU/TU. Find $a$, $e$, $i$, $\omega$ and $\theta$. What does this tell you about $\omega$ for nearly circular orbits?

> [!success]- Solution
> **(a)** $v^2=0.5$, $\mathcal E=0.25-0.5=-0.25$, $a=-\frac{1}{2\mathcal E}=2$ DU. $\bar h=\bar r\times\bar v=[0,-1,1]$, $h=\sqrt2$, $p=h^2=2$ DU. $\bar v\times\bar h=[1,0,0]$ and $\mu\bar r/r=[1,0,0]$, so $\bar e=\bar 0$. Since $p=a=r$ and $\bar r\cdot\bar v=0$: **circular**.
>
> **(b)** $i=\cos^{-1}(h_z/h)=\cos^{-1}(1/\sqrt2)=\mathbf{45^\circ}$. $\bar n=\hat k\times\bar h=[1,0,0]$, so $\Omega=\mathbf{0^\circ}$. With $e=0$ there is no periapsis, so **$\omega$ and $\theta$ are undefined**. Use the **argument of latitude** $u=\omega+\theta$, the angle from the ascending node to $\bar r$: $\bar r\parallel\bar n$, so $u=\mathbf{0^\circ}$ (the satellite is at the ascending node).
>
> **(c)** $P=2\pi\sqrt{a^3}=2\pi\sqrt8=\mathbf{17.77\ TU}\approx\mathbf{14{,}340\ s}\ (3.98\ \text{hr})$.
>
> **(d)** $v^2=0.51$, $\mathcal E=-0.245$, $a=2.041$ DU. $\bar h$ is unchanged (the new component is along $\bar r$), $[0,-1,1]$, so $i=45^\circ$. $\bar e=\bar v\times\bar h-\bar r/r$ gives $\bar e=[0,-0.1,-0.1]$, so $e=0.1414$. $\bar n=[1,0,0]$, $\bar n\cdot\bar e=0$ gives $\cos^{-1}=90^\circ$, but $e_z<0$, so $\omega=\mathbf{270^\circ}$. Since $\bar r\cdot\bar v>0$ and $u=0$: $\theta=u-\omega=-270^\circ\equiv\mathbf{90^\circ}$. A tiny radial velocity kick took $e$ from 0 to 0.14 and fixed $\omega$ to an arbitrary-looking value: **$\omega$ and $\theta$ are ill-conditioned near $e=0$, but $u=\omega+\theta$ stays well behaved.**

---

## Question 11 — Arithmetic: Mars probe (Exam 1 P6 structure)

A probe is released at the **top** of an elliptical trajectory about Mars. The release point (apoapsis) is at altitude $1200$ km; the trajectory's periapsis radius is $600$ km **below** the surface (so the probe hits the ground before reaching it). $R_{Mars}=3396$ km, $\mu=42{,}828$ km³/s².

**(a)** Find $a$, $e$, $\mathcal E$. **(b)** Find the speed at release and at impact. **(c)** Find the flight path angle at impact and the angle between the velocity vector and the **local vertical**. **(d)** Find the true anomaly at impact. **(e)** Find the time from release to impact. **(f)** Sketch: release circle, trajectory, Mars, periapsis, impact point, $a$.

> [!success]- Solution
> $r_a=3396+1200=4596$ km, $r_p=3396-600=2796$ km.
>
> **(a)** $a=3696$ km, $e=\frac{4596-2796}{7392}=\mathbf{0.2435}$, $\mathcal E=-\frac{\mu}{2a}=\mathbf{-5.794\ km^2/s^2}$. $p=a(1-e^2)=3476.8$ km, $h=\sqrt{\mu p}=12{,}203\ \text{km}^2/\text{s}$.
>
> **(b)** Release: $v_a=h/r_a=\mathbf{2.655\ km/s}$. Impact ($r=3396$): $v=\sqrt{2(\mathcal E+\mu/R)}=\mathbf{3.693\ km/s}$.
>
> **(c)** $\cos\gamma=\frac{h}{rv}=0.9731\Rightarrow|\gamma|=13.3^\circ$ (descending). Angle from local vertical $=90^\circ-13.3^\circ=\mathbf{76.7^\circ}$.
>
> **(d)** $\cos\theta=\frac{p/r-1}{e}=\frac{1.0238-1}{0.2435}=0.0977\Rightarrow\theta=84.4^\circ$ on the outbound branch, so the probe (inbound from apoapsis) arrives at $\theta=360^\circ-84.4^\circ=\mathbf{275.6^\circ}$.
>
> **(e)** $\cos E=\frac{\cos\theta+e}{1+e\cos\theta}=0.3333\Rightarrow E=70.53^\circ$ (outbound value), $M=E-e\sin E=1.2310-0.2295=1.0015$ rad on the outbound branch. From apoapsis ($M=\pi$) to the inbound crossing: $\Delta M=\pi-1.0015=2.1402$ rad. $n=\sqrt{\mu/a^3}=9.210\times10^{-4}$ s⁻¹, so $\Delta t=\mathbf{2324\ s\approx38.7\ min}$ (period $=113.7$ min).
>
> **(f)** Mars as a circle of radius $R$; the larger circle ($r_a$) tangent to the trajectory at the release point; the ellipse (center displaced by $ae$ from the focus) crossing the surface at $\theta=275.6^\circ$ and continuing, imaginary, to a periapsis inside Mars.

---

## Question 12 — Maneuver: a non-tangent transfer burn

A spacecraft is in a circular Earth orbit of radius $r_1=9000$ km. It will move to a circular orbit of radius $r_2=18{,}000$ km using a transfer ellipse with **periapsis radius $r_p=7000$ km and apoapsis radius $r_a=18{,}000$ km**, so the ellipse crosses the starting circle at an angle (burn 1 is not tangent) and touches the target circle at apoapsis (burn 2 is tangent).

**(a)** Find $a_t$, $e_t$, and the transfer speed $V_{t1}$ and flight path angle $\gamma_{t1}$ at $r_1$.

**(b)** Show that $\Delta V_1^2=V_1^2+V_{t1}^2-2V_1V_{t1}\cos\gamma_{t1}$, and compute $\Delta V_1$ and the **direction of $\Delta\bar V_1$ relative to the local horizontal**.

**(c)** Compute $\Delta V_2$, the total, and the time of flight from the first burn to the second.

**(d)** Compute the Hohmann $\Delta V_{tot}$ and time of flight for $r_1\to r_2$. Compare.

**(e)** Show that for any transfer ellipse crossing at flight path angle $\gamma$, $\Delta V_1^2=(V_{t1}-V_1)^2+2V_1V_{t1}(1-\cos\gamma)$, and explain what this says about tangent burns.

> [!success]- Solution
> **(a)** $a_t=12{,}500$ km, $e_t=\frac{18000-7000}{25000}=\mathbf{0.44}$. $p=10{,}080$ km, $h=\sqrt{\mu p}=63{,}387\ \text{km}^2/\text{s}$. $V_{t1}=\sqrt{\mu(2/9000-1/12500)}=\mathbf{7.529\ km/s}$, $\cos\gamma_{t1}=\frac{h}{r_1V_{t1}}=0.9354\Rightarrow\gamma_{t1}=\mathbf{20.7^\circ}$. $V_1=\sqrt{\mu/9000}=6.655$ km/s.
>
> **(b)** Both velocities act at the same point. $\bar V_1=V_1\hat e_h$ (horizontal), $\bar V_{t1}=V_{t1}(\cos\gamma\,\hat e_h+\sin\gamma\,\hat e_r)$. $|\Delta\bar V|^2=(V_{t1}\cos\gamma-V_1)^2+(V_{t1}\sin\gamma)^2=V_1^2+V_{t1}^2-2V_1V_{t1}\cos\gamma$ ✓. Numerically $\Delta V_1=\mathbf{2.690\ km/s}$. Components: horizontal $7.529(0.9354)-6.655=0.388$, vertical $7.529\sin20.7^\circ=2.662$, so the burn points $\tan^{-1}(2.662/0.388)=\mathbf{81.7^\circ}$ above the local horizontal, almost purely radial.
>
> **(c)** At apoapsis the transfer speed is $h/r_a=3.522$ km/s; circular speed there is $4.706$ km/s, so $\Delta V_2=\mathbf{1.184\ km/s}$. Total: $\mathbf{3.874\ km/s}$. Time of flight: $\theta_1=\cos^{-1}\frac{p/r_1-1}{e}=74.17^\circ$, $E_1=50.48^\circ$, $M_1=0.5416$ rad; $\Delta M=\pi-M_1=2.600$ rad; $n=\sqrt{\mu/a_t^3}=4.5\times10^{-4}$ s⁻¹ gives $\mathbf{5755\ s}\ (1.60\ \text{hr})$.
>
> **(d)** $R=2$: $\Delta V_1=V_1(\sqrt{4/3}-1)=1.030$, $\Delta V_2=\frac{V_1}{\sqrt2}\left(1-\sqrt{2/3}\right)=0.864$, total $\mathbf{1.893\ km/s}$, time of flight $\pi\sqrt{13500^3/\mu}=\mathbf{2.17\ hr}$. The non-tangent transfer is faster by 0.57 hr but costs more than **twice** the $\Delta V$ (3.874 vs 1.893 km/s).
>
> **(e)** Expand: $V_1^2+V_{t1}^2-2V_1V_{t1}\cos\gamma=(V_{t1}-V_1)^2+2V_1V_{t1}(1-\cos\gamma)$. The second term is $\ge0$ and is zero only for $\gamma=0$, so $\Delta V_1\ge|V_{t1}-V_1|$ with equality only for a tangent burn. Here the penalty term is $6.47$ versus $(V_{t1}-V_1)^2=0.76$ (km/s)²: nearly all of the cost is wasted turning the velocity vector.

---

## Question 13 — Maneuver: rotating the line of apsides

A spacecraft is on an Earth orbit with $r_p=7000$ km and $r_a=21{,}000$ km. A single impulsive burn must put it on an orbit with the **same $a$ and $e$** but with the line of apsides rotated by $\Delta\omega=60^\circ$ in the same plane.

**(a)** Show that the two orbits intersect where the true anomaly on the first orbit is $\theta=\Delta\omega/2$ (and $\Delta\omega/2+180^\circ$), and that $r$, $v$, and $h$ are the same on both orbits at those points.

**(b)** Show that the required $\Delta\bar V$ is purely **radial** and
$$
\Delta V=\frac{2\mu e}{h}\sin\frac{\Delta\omega}{2}.
$$

**(c)** Compute $\Delta V$ for $\Delta\omega=60^\circ$. Is it cheaper at the first or the second intersection?

**(d)** What is the largest $\Delta V$ for any $\Delta\omega$, and for what $\Delta\omega$? What is the small-angle limit?

> [!success]- Solution
> **(a)** Orbit 1: $r=\frac{p}{1+e\cos\varphi}$. Orbit 2 (rotated by $\Delta\omega$): $r=\frac{p}{1+e\cos(\varphi-\Delta\omega)}$. Equal radii need $\cos\varphi=\cos(\varphi-\Delta\omega)$, so $\varphi=\Delta\omega/2$ or $\Delta\omega/2+\pi$. There, the true anomalies on the two orbits are $\theta_1=\Delta\omega/2$ and $\theta_2=-\Delta\omega/2$ (or $180^\circ\pm\Delta\omega/2$). Same $a$ and $e$ give the same $h=\sqrt{\mu a(1-e^2)}$ and same $\mathcal E$, hence the same $v$ at the same $r$.
>
> **(b)** Decompose the velocity: transverse part $r\dot\theta=h/r$ and radial part $\dot r=\frac{\mu e}{h}\sin\theta$. Both orbits have the same $h$ and same $r$, so the **transverse components are identical**. The radial components are $\frac{\mu e}h\sin(\pm\Delta\omega/2)$, equal and opposite. Hence $\Delta\bar V$ is purely radial with $\Delta V=2\frac{\mu e}{h}\sin\frac{\Delta\omega}2$. (Equivalent velocity-triangle form: $\Delta V=2v\sin\gamma$ since the speeds match and the paths differ by $2\gamma$, and $v\sin\gamma=\dot r$.)
>
> **(c)** $a=14{,}000$ km, $e=0.5$, $p=10{,}500$ km, $h=64{,}694\ \text{km}^2/\text{s}$, $\mu/h=6.161$ km/s.
> $$
> \Delta V=2(6.161)(0.5)\sin30^\circ=\mathbf{3.081\ km/s}
> $$
> The intersections are at $\theta=30^\circ$ ($r=7327$ km) and $\theta=210^\circ$ ($r=18{,}519$ km). The $|\sin\theta|$ is the same at both ($0.5$), so the cost is **identical (3.081 km/s)**; the burn is inward at the first point and outward at the second. (The numbers were checked by rotating the perifocal velocities of both orbits and subtracting.)
>
> **(d)** Maximum at $\Delta\omega=180^\circ$: $\Delta V_{max}=2\mu e/h=\mathbf{6.161\ km/s}$ (the intersections are at the ends of the latus rectum, $\theta=90^\circ$, where $|\dot r|$ is largest). Small angles: $\Delta V\approx\mu e\,\Delta\omega/h$, linear in $\Delta\omega$ and in $e$; for $e\to0$ the apsides are undefined and the cost vanishes.

---

## Question 14 — Perturbations (conceptual): drag on an eccentric orbit

A satellite is on an orbit with perigee altitude 250 km, apogee altitude 2500 km, and inclination $40^\circ$. Atmospheric drag is the only perturbation.

**(a)** In the RTN frame, which components of the drag acceleration are nonzero? Is the drag purely "tangential" everywhere on this orbit? Where is it purely tangential?

**(b)** Over many revolutions, describe how perigee radius, apogee radius, $a$, and $e$ evolve and **why** the apogee changes much more than perigee at first.

**(c)** What happens to $i$ and $\Omega$? Why?

**(d)** Explain the "paradox": drag opposes the motion, yet the satellite speeds up as it decays. What is happening to the energy?

**(e)** Two identical-shape satellites in the same orbit have ballistic coefficients $\beta_A=50$ and $\beta_B=200\ \text{kg/m}^2$. Which decays faster, and by what factor are their $\dot a$ different at the same instant?

**(f)** Describe the end state and why decay accelerates near the end.

> [!success]- Solution (model answers)
> **(a)** Drag acts opposite the velocity, $\bar a_D=-\frac{\rho}{2\beta}v\bar v$. On an eccentric orbit $\bar v$ has a radial part (except at the apsides), so drag has both **$R$ and $T$** components, and **$N=0$** (no out-of-plane force for a co-rotating atmosphere; it is neglected in the lecture model). It is purely along $\hat e_t$ only at perigee and apogee (and everywhere for a circular orbit).
>
> **(b)** Density falls roughly exponentially with altitude, so nearly all of the drag impulse is delivered near perigee. A small loss of energy at perigee lowers the *apogee* (the far point) because the orbit has to stay tangent to the perigee point: after each perigee pass the satellite cannot rise as high. Perigee radius stays nearly constant while apogee falls, so $a$ decreases ($\dot a=-\sqrt{\mu a}\rho/\beta<0$) and $e$ decreases: the orbit **circularizes**, then shrinks as a whole.
>
> **(c)** Unchanged: the perturbation lies in the orbit plane ($N=0$), and the Gauss equations for $di/dt$ and $d\Omega/dt$ depend only on $N$.
>
> **(d)** Drag removes total energy, so $\mathcal E=-\mu/2a$ becomes more negative and $a$ shrinks. For a near-circular orbit $\mathcal E=-\mu/2r$ and $v=\sqrt{\mu/r}$, so smaller $r$ means larger $v$. The potential energy drops by *twice* the energy removed, and the kinetic energy rises by exactly that energy lost: gravity does more work than drag takes away.
>
> **(e)** B has the larger $\beta$ (heavier per unit area, less drag-sensitive), so **A decays faster**. Since $\dot a\propto1/\beta$, $\dot a_A/\dot a_B=\beta_B/\beta_A=4$.
>
> **(f)** The orbit ends nearly circular and low; lower altitude means higher density, which means more drag, which means faster descent, a feedback that ends in reentry (the last revolutions pass quickly).

---

## Question 15 — Perturbations (conceptual): $J_2$, sun-synchronous orbits, third body

**(a)** What is the physical origin of $J_2$, and what component of the $J_2$ acceleration points out of the orbit plane for an inclined orbit? What secular effect results for a circular orbit?

**(b)** State the direction of the nodal drift for $i=28.5^\circ$, $51.6^\circ$, $90^\circ$ and $98^\circ$. Which of these is a good choice for a sun-synchronous orbit and why?

**(c)** Two circular orbits have the same inclination, 500 km and 1500 km altitude. Which regresses faster, and why? What does the secular result depend on that the *instantaneous* $\dot\Omega$ does not?

**(d)** A mission designer wants a sun-synchronous orbit with the ascending node at a fixed local solar time. Why is "retrograde" a *requirement* and not a preference?

**(e)** For third-body perturbations from the Moon and Sun: state the two terms in the acceleration, how the magnitude scales with the satellite's distance from Earth and with the perturber's distance, and why this matters for GEO but hardly for LEO. Contrast with how the $J_2$ effect changes between LEO and GEO.

> [!success]- Solution (model answers)
> **(a)** Earth's rotation makes it **oblate**: mass concentrated in the equatorial bulge. This breaks spherical symmetry; the extra attraction has a component toward the equatorial plane ($z$-direction) that differs from the in-plane components, and for an inclined orbit it creates a torque that tries to pull the orbit plane toward the equator. Because $\bar h$ is conserved except for this torque, the plane precesses instead (like a tilted gyroscope), which is **nodal regression**: $\bar{\dot\Omega}=-\frac32nJ_2(R_e/p)^2\cos i$.
>
> **(b)** $28.5^\circ$ and $51.6^\circ$: $\cos i>0$, so $\dot\Omega<0$, regressing **westward** (faster for $28.5^\circ$ than for $51.6^\circ$). $90^\circ$: $\cos i=0$, **no drift**. $98^\circ$: $\cos i<0$, drifts **eastward**; this is the one used for sun-synchronous orbits.
>
> **(c)** The 500 km orbit regresses (or advances) faster: the effect scales with $n(R_e/p)^2$, which is larger for smaller $p$. The orbit-averaged (secular) rate depends only on $a,e,i$ (through $n$, $p$, $\cos i$), not on where the satellite is in its orbit, whereas the instantaneous $\dot\Omega$ depends on position (it varies with $\theta$) and averages to the secular term over one revolution.
>
> **(d)** To keep a fixed angle to the Sun the node must advance **eastward** by $\approx360^\circ/\text{yr}\approx0.986^\circ$/day. With $\bar{\dot\Omega}\propto-\cos i$ and all other factors positive, a positive rate requires $\cos i<0$, i.e. $i>90^\circ$, which is retrograde. A prograde orbit regresses west, and a polar orbit does not move.
>
> **(e)** The acceleration is $\sum_j\mu_j\left(\frac{\bar r_{sj}}{r_{sj}^3}-\frac{\bar r_{1j}}{r_{1j}^3}\right)$: the **direct** pull on the satellite minus the **indirect** pull on the central body (the differential, or tidal, pull). Its magnitude is $\sim\mu_jr/R^3$: **grows linearly with the satellite's distance $r$** from Earth and falls as the cube of the perturber's distance $R$. At GEO ($r\approx42{,}164$ km) it is roughly 6 times larger than at LEO and is the dominant cause of inclination drift, so GEO needs north-south station keeping. $J_2$ goes the opposite way: the potential falls like $r^{-3}$ (acceleration $\sim r^{-4}$), so it is strong in LEO and weak at GEO.

---

## Answer key at a glance

| Q | Key results |
|---|---|
| 1 | $r_p+r_a=2a$, $r_pr_a=b^2$; $e^2=1+2\mathcal Eh^2/\mu^2$; $(\mathcal E,h)=(-0.4,1.2)$ impossible; $(-0.3,1.1)\Rightarrow e=0.5235$ |
| 2 | $\bar e\cdot\bar h=0$; trajectory eq. from $\bar e\cdot\bar r$; $\mu^2e^2=\mu^2+2\mathcal Eh^2$ |
| 3 | $\langle r\rangle=a(1+e^2/2)$, $\langle1/r\rangle=1/a$; $\langle T\rangle=-\mathcal E$; MRO $\langle r\rangle=35{,}534$ km |
| 4 | $\sin\gamma_{max}=e$ at $\cos\theta=-e$, $r=a$, $v=\sqrt{\mu/a}$; MRO: $58.2^\circ$, $148.2^\circ$, $3.908$ km/s |
| 5 | $f\dot g-\dot fg=1$; $\bar r_1=\dot g\bar r_2-g\bar v_2$; circular: $\dot g=0.6$, $\dot fg=-0.64$, $\Delta\theta=53.13^\circ/306.87^\circ$, min fraction $0.1476$ |
| 6 | $e=0.75$, $\gamma=36.87^\circ$, $r_a/r_p=7$, $v_p/v_{90}=1.4$, $P=8P_c$, $0.0361P$ |
| 7 | $e=2$, $v_p=\sqrt3v_\infty$, $\Delta/r_p=\sqrt3$, $v_{90}=1.291v_\infty$, $\theta_\infty=120^\circ$ |
| 8 | $\theta=120^\circ$, $\gamma=60^\circ$, $v=v_p/2$, $t=2\sqrt6\sqrt{r_p^3/\mu}=0.780P_c$ |
| 9 | $e_B=0.5$, $r_a=1.5r_0$, $\mathcal E$ ratio 1, $h$ ratio $0.866$, $v_p=\sqrt3v_A$, crossing angle $30^\circ$, $0.1704P$ |
| 10 | circular, $a=2$ DU, $i=45^\circ$, $\Omega=0^\circ$, $u=0^\circ$, $P=17.77$ TU; with kick: $e=0.1414$, $\omega=270^\circ$, $\theta=90^\circ$ |
| 11 | $e=0.2435$, $v_a=2.655$, $v_{imp}=3.693$ km/s, $\gamma=13.3^\circ$ ($76.7^\circ$ from vertical), $\theta=275.6^\circ$, $\Delta t=2324$ s |
| 12 | $\Delta V_1=2.690$ at $81.7^\circ$ from horizontal, $\Delta V_2=1.184$, total $3.874$ km/s, ToF $1.60$ hr; Hohmann $1.893$ km/s, $2.17$ hr |
| 13 | radial burn, $\Delta V=\frac{2\mu e}{h}\sin\frac{\Delta\omega}2=3.081$ km/s (same at both crossings); max $6.161$ km/s at $180^\circ$ |
| 14 | Perigee fixed, apogee falls, circularizes; $i,\Omega$ unchanged; $\dot a_A/\dot a_B=4$ |
| 15 | Nodal regression $\propto-\cos i$; sun-sync needs $i>90^\circ$; third body $\propto r/R^3$; $J_2\propto r^{-4}$ |

> [!note] Notes on scope
> - **Q8** gives Barker's equation in the question; if it is on your sheet you do not need to memorize it, but it is a low-priority topic.
> - **Q13** is the "coplanar burns change $\omega$" case from the maneuver classes; it needs only vis-viva, $h=rv\cos\gamma$, and the perifocal velocity, so no new formulas.
> - **Q15(e)**'s $J_2\propto r^{-4}$ point follows from the $r^{-3}$ potential term; it is an extra, not a lecture result.
