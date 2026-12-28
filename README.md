# Numerical Methods – MATLAB Projects

Implementations of numerical methods, written in MATLAB as part of a university Numerical Methods course.

| Project | Solves | Main function |
|---|---|---|
| [Gauss-Laguerre quadrature](Gauss-Laguerre-Quadrature/) | Double integrals over $[0,\infty)^2$ | `MDO_Gauss_Laguerre` |
| [Adams-Bashforth method](Adams-Bashforth-method/) | First- and second-order linear ODEs | `MDO_Adams_Bashforth` |
| [Bisection method](Bisection-method/) | Real roots of continuous functions | `nlin` |

Run the examples below from inside the given project's folder. Code comments and presentations are in Polish.

## Gauss-Laguerre quadrature

Approximates integrals of the form

$$I(f) = \int_0^\infty \int_0^\infty e^{-x} e^{-y} f(x,y)\,dx\,dy$$

using the 10-point Gauss-Laguerre rule in each variable.

```matlab
I = MDO_Gauss_Laguerre(f)
```

Pass only `f`, without the $e^{-x}e^{-y}$ weight. It must use element-wise operators (`.*`, `.^`).

```matlab
I = MDO_Gauss_Laguerre(@(x,y) (x+y).^2)   % 6
```

**Tests:** `test` (polynomial exactness), `numtest` (accuracy on other functions), `efficiency_test` (comparison with loop and meshgrid versions).
**Slides:** [Presentation.pdf](Gauss-Laguerre-Quadrature/Presentation.pdf)

## Adams-Bashforth method

Solves initial value problems for linear ODEs with variable coefficients:

$$a_2(x)y' + a_1(x)y = b(x)$$

$$a_3(x)y'' + a_2(x)y' + a_1(x)y = b(x)$$

using the 4th-order Adams-Bashforth method. The starting values come from a 4th-order Runge-Kutta method with Ralston's coefficients.

```matlab
y = MDO_Adams_Bashforth(b, a, x0, xN, y0, N)
```

- `b` – handle to the right-hand side
- `a` – cell array of coefficient handles, starting from the one multiplying `y`: `{a1, a2}` or `{a1, a2, a3}`
- `x0`, `xN` – ends of the interval
- `y0` – initial value `y(x0)`, or `[y(x0); y'(x0)]` for a second-order equation
- `N` – number of steps (at least 4)

Returns the approximate solution at the `N+1` points `linspace(x0, xN, N+1)`.

```matlab
% y'' + y = 0, y(0) = 0, y'(0) = 1  ->  y = sin(x)
y = MDO_Adams_Bashforth(@(x) 0, {@(x) 1, @(x) 0, @(x) 1}, 0, pi, [0; 1], 200);
plot(linspace(0, pi, 201), y)
```

**Tests:** `test1` (order of the Runge-Kutta method), `test2` (order of the Adams-Bashforth method), `numtest` (time and error comparison of both).
**Slides:** [Presentation.pdf](Adams-Bashforth-method/Presentation.pdf)

## Bisection method

Finds real solutions of $f(x) = 0$ without a starting interval. It samples `f` across the real line, then runs bisection wherever the sign changes.

```matlab
r = nlin(f)
```

`f` must accept a vector and use element-wise operators. The result is a row vector of roots, or an empty array if none are found.

```matlab
r = nlin(@(x) x.^2 - 2)   % [-1.4142  1.4142]
```

**Limitation:** only sign changes between sample points are detected, so roots where `f` touches zero without crossing it, and roots lying exactly on a sample point (such as `x = 0`), are missed.
