#set text(size: 16pt)
#set document(title: "STAT 230 References", author: "Oscar Zhou")

#title()

#outline()

= Intro to Probability (Ch. 1)

== Classical Probability

$
"number of ways the event can occur"/"the total number of possible outcomes"
$

== Relative Frequency

The (limiting) proportion or fraction of times the event occurs in a very long series of repetition of an experiment.

== Subjective Probability

Measure of how sure the person making the statement is that the event will happen.

== Sample Space

A sample space $S$ is the set of all possible outcomes in a random experiment where only one outcome can occur in a single trial.

== Simple and Compound Events

A simple event contains only one outcome. A compound event contains two or more outcomes.

Example: Run time of a computer program being greater than 30 seconds is a compound event.

== Probability Function

A probability function $P: S -> bb(R)$ takes an event as input and outputs a non-negative real number. We have the following axioms.

+ Scale: If $A$ is an event, then $0 <= P(A) <= 1$.
+ Something happens: $P(S) = 1$
+ Additivity: If events $A$ and $B$ are disjoint, then $P(A union B) = P(A) + P(B)$.

== Probability Distribution

Let $S = {a_1, a_2, ...}$ be a sample space. A probability distribution is ${P(a_i)}$ for all $i$ such that

+ $0 <= P(a_i) <= 1$
+ $sum_"all i" P(a_i) = 1$

== Odds

$"Odds in favour of A" = P(A)/(1-P(A))$

$"Odds against A" = (1-P(A))/P(A)$

== Permutations

The number of permutations of size $k$ taken from $n$ objects is

$
n^(\(k\)) = n(n-1)(n-2)...(n-k+1)=n!/((n-k)!)
$

Note that $forall n >= 0, n^((0)) = 1$.

== Combinations

The number of combinations of size $k$ taken from $n$ objects is denoted by

$
binom(n, k) = n^((k))/k! = n!/((n-k)!k!)
$

Note that $binom(n, 0) = 1$.

For all $n in bb(Z^+)$ and $k <= n$,

$
binom(n, k) = binom(n, n-k)
$

== Multinomial Coefficient

Consider $n$ objects with $k>=2$ distinguishable types, where there are $n_i$ objects for type $i$ and $sum n_i = n$. Then, the multinomial coefficient is the number of arrangements of the $n$ objects,

$
binom(n, n_1n_2...n_k) = n!/(n_1!n_2!...n_k!)
$

= Probability Rules and Conditional Probability (Ch. 2)

== Probability Rules

=== Normalization

$
P(S) = 1
$

=== Boundedness

For all events A, $0 <= P(A) <= 1$.

=== Monotonicity

If $A$ and $B$ are two events with $A subset.eq B$ then $P(A) <= P(B)$.

== Inclusion-Exclusion Principle

For arbitrary events $A_1, A_2, ..., A_n$, the probability of the union of $n$ events is

$
P(union_(i=1)^n A_i) = sum_(i=1)^n P(A_i) - sum_(i < j) P(A_i A_j) + sum_(i < j < k) P(A_i A_j A_k) - ... \
+ (-1)^(n-1)P(inter_(i=1)^n A_i)
$

== DeMorgan's Laws

$
overline(A union B) = overline(A) inter overline(B)
$

$
overline(A inter B) = overline(A) union overline(B)
$

== Mutually exclusive

The events $A_1, A_2, ..., A_n$ where $n >= 2$ are mutually exclusive if and only if

$
forall i != j, A_i inter A_j = emptyset
$

== Independence

The events $A_1, A_2, ..., A_n$ where $n >= 2$ are mutually independent if and only if

$
P(A_(i 1)A_(i 2)...A_(i k)) = P(A_(i 1)A_(i 2)...A_(i k))
$

for all distinct possible combinations of $A_(i j) in {A_1, A_2, ..., A_n}$.

Note that if the events are mutually independent then so are their complements.

== Conditional Probability

The conditional probability of event $A$, given event $B$, is

$
P(A|B) = P(A inter B)/P(B)
$

provided that $P(B) > 0$.

== Conditional Probability Properties

=== Normalization
$
P(S|B) = 1
$

=== Boundedness

$
0 <= P(A|B) <= 1
$

=== Union

$
P(A_1 union A_2|B) = P(A_1|B) + P(A_2|B) - P(A_1 inter A_2|B)
$

=== Complement

$
P(overline(A)|B) = 1 - P(A|B)
$

== Independence for Conditional

For two events $A$ and $B$ with $P(A), P(B) > 0$, the following are equivalent,

+ $A$ and $B$ are independent
+ $P(A|B) = P(A)$
+ $P(B|A) = P(B)$

== Product Rule

Using the definition of conditional probability, for two events $A$ and $B$,

+ If $P(B) > 0$, then $P(A inter B) = P(A|B)P(B)$
+ If $P(A) > 0$, then $P(B inter A) = P(B|A)P(A)$

== Partition of the Sample Space

A sequence of sets $B_1, B_2, ..., B_k$ are said to partition the sample space $S$ if and only if

$
union_(i=1)^k B_i = S and (forall j != k, B_j inter B_k = emptyset)
$

== Law of Total Probability

Suppose that $B_1, B_2, ..., B_k$ partition $S$. If $A$ is an arbitrary event in $S$ and $P(B_i) > 0$ for all $i = 1, 2, ..., k$, then

$
P(A) = sum_(i=1)^k P(A|B_i)P(B_i)
$

A common use of this law is

$
P(A) = P(A|B)P(B) + P(A|overline(B))P(overline(B))
$

== Bayes’ Rule

Suppose that $B_1, B_2, ..., B_k$ partition $S$. For all events $A$,

$
P(B_i|A) = (P(A|B_i)P(B_i))/(sum_(i=1)^k P(A|B_i)P(B_i))
$

by the Product Rule and Law of Total Probability.

More commonly,

$
P(A|B) = (P(B|A)P(A))/P(B)
$

= Univariate Discrete Probability Distributions (Ch. 3)

== Geometric Series

$
|r| < 1 => sum_(n=0)^infinity r_n = 1/(1-r)
$

== Binomial Theorem

$
(a+b)^n = sum_(k=0)^n binom(n, k)a^k b^(n-k)
$

== Taylor Series for Exponential Function

$
e^x = sum_(n=0)^infinity x^n/n!
$

== Random Variable

A random variable $X:S->bb(R)$ is a function that assigns a real number to each point in a sample space $S$.

The values that a random variable takes is called the range of the random variable, denoted by $X(S)$ or $A$.

Realizations of a random variable are often denoted with lower case letters such as $x$.

== Discrete vs. Continuous

For a random variable $X$,

it is discrete if and only if $X(S)$ is a finite or countably infinite subset of $bb(R)$;

it is continuous if $X(S)$ is an interval that is a subset of $bb(R)$.

== Probability Mass Function

The probability mass function (pmf), or probability function, of a discrete random variable $X$ is

$
f_X (x) = P(X = x)
$

where $P(X=x)$ is a shorthand for $P({omega in S: X(omega) = x})$.

The pmf is positive if and only if $x in A$.

The set of pairs ${(x, f_X (x)): x in A}$ is the probability distribution of $X$.

== PMF Properties

A probability mass function $f_X (x)$ with range $A$ must satisfy the following,

+ Non-negative
  $
  forall x in bb(R), 0 <= f_X (x) <= 1
  $

+ Sums to one
  $
  sum_("all x") f_X (x) = sum_(x in A) f_X (x) = 1
  $

== Cumulative Distribution Function

The cumulative distribution function (cdf) of a random variable $X$ is

$
F_X (x) = P(X <= x)
$

for all $x in bb(R)$, where $P(X <= x)$ is a shorthand for $P({omega in S: X(omega) <= x})$.

To obtain the CDF from the pmf, we have that

$
F_X (x) = P(X <= x) = sum_(u <= x) f_X (u)
$

== CDF Properties

A cumulative distribution function $F_X (x)$ must satisfy the following,

+ Bounded between zero and one
  $
  0 <= F_X (x) <= 1
  $

+ Non-decreasing
  $
  forall x < y, F_X (x) <= F_X (y)
  $

+ Continuous from the right
  $
  lim_(h -> 0^+) F_X (x + h) = F_X (x)
  $

+ Limits at infinity
  $
  lim_(x->-infinity) F_X (x) = 0 and lim_(x->infinity) F_X (x) = 1
  $

== CDF Remarks

+ Discontinuities occur at points $x in A$ where $f_X (x) > 0$

+ To obtain the pmf from the CDF of $X$ where $A = {a_1, a_2, ...}$ and $0 < F(a_1) < F(a_2) < ...$, we have that $f(a_1) = F(a_1) and (forall i >= 2, f(a_i) = F(a_i) - F(a_(i-1)))$

+ $P(a < X <= b) = F_X (b) - F_X (a)$

== Distributions

The distribution of a random variable $X$ is a probability function (measure) $P_X (B) = P(X in B)$ where $B subset bb(R)$.

The distribution of a random variable $X$ is entirely described by its CDF $F_X (x)$. Two random variables $X$ and $Y$ have the same distribution if and only if $forall x in bb(R), F_X (x) = F_Y (x)$, denoted by $X ~ Y$.

== pmf of Transformed Random Variable

If $X$ is a discrete random variable with range $A$, then $Y = g(X)$ is also a discrete random variable with pmf

$
f_Y (y) = sum_(x in A: g(x) = y) f_X (x)
$

If $g$ is injective, then $f_Y (y) = f_X (g^(-1) (y))$.

If $Y = g(X) = a X + b$ where $a != 0$, then $f_Y (y) = f_X ((Y-b)/a)$

== Expected Value

The expected value, or the mean or the expectation, of a discrete random variable $X$ with range $A$ and pmf $f(x)$ is

$
mu = E(X) = sum_("all x")x f(x) = sum_(x in A)x f(x)
$

- Denoted by $mu$ or $mu_x$
- First moment of $X$
- Weighted average of all possible $X$
- $E(X)$ may not be in $A$
- Not all distributions have an expectation

== Expected Value of a Function

Suppose that $X$ is a discrete random variable with range $A$ and pmf $f(x)$. The expected value of some real-valued function $g(X)$ is

$
E(g(X)) = sum_(x in A)g(x) f(x)
$

== Linearity of Expectation

Let $X$ be a random variable. For all $c_1, c_2, ..., c_n in bb(R)$ and real-valued functions $g_1, g_2, ..., g_n$,

$
E(sum_(i=1)^n c_i g_i (X)) = sum_(i = 1)^n c_i E(g_i (X))
$

Particularly, $forall a, b in bb(R)$,

$
E(a X + b) = a E(X) + b
$

== Variance

The variance of a random variable $X$ is

$
sigma^2 = "Var"(X) = E([X - mu]^2) = E(X^2) - E(X)^2 = E(X(X-1)) + mu - mu^2
$

- Variability or spread associated with a probability distribution

== Variance Properties

+ As $"Var"(X)$ increases, the probability function or distribution of $X$ is more spread out around the mean.

+ For all random variables $X$, $"Var"(X) >= 0$, since $(X - mu)^2 >= 0$.

+ $"Var"(X) = 0 <==> P(X = E(X)) = 1$.

+ Variance is not measured on the same scale as $X$ and $mu$. It is defined on the square scale.

== Standard Deviation

The standard deviation of a random variable $X$ is

$
sigma = "SD"(X) = sqrt("Var"(X)) = sqrt(E((X-mu)^2))
$

- On the same scale as the random variable

== Variance and Standard Deviation of Linear Combinations

For all $a, b in bb(R)$,

$
"Var"(a X + b) = a^2"Var"(X)
$

and

$
"SD"(a X + b) = |a|"SD"(X)
$

== Moments

For some random variable $X$, the $n$th moment of $X$ is $E(X^n)$ for $n = 1, 2, ...$.

- First moment: $E(X) = mu$
  - Measure of central tendency
- Second moment: $E(X^2) = sigma^2 + mu^2$
  - Measure of spread
- Third moment: $E(X^3)$
  - Measure of skewness
  - Quantifies the symmetry of a distribution

== Moment Generating Function

Let $X$ be a discrete random variable $X$ with range $A$ and pmf $f(x)$. The moment generating function (mgf) of $X$ is

$
M(t) = E(e^(t X)) = sum_(x in A) e^(t X) f(x)
$

We assume that $exists a > 0, forall t in (-a, a), M(t) < infinity$
- Function of $t$
- The mgf must exist in an open interval about 0, so $M(0) = 1$
- The mgf is unique, so distributions with the same mgf are identical

== Uniqueness of Moment Generating Functions

Let discrete random variables $X$ and $Y$ have moment generating functions $M_X (t)$ and $M_Y (t)$, respectively.

$
(exists a > 0, forall t in (-a, a), M_X (t) = M_Y (t)) => X ~ Y
$

== Generating Moments

Let $X$ be a discrete random variable with mgf $M(t)$. For all $n in bb(N)$,

$
E(X^n) = M^((n))(0)
$

where

$
M^((n))(0) = lr( d^n/(d t^n) M(t) | )_(t=0)
$

- A reminder that $M(0) = 1$

== Existence of Moment Generating Functions

If $E(e^(t X))$ does not exist in an open neighborhood of 0, then the moment generating function does not exist.

+ None of the moments exist

+ The moments exist but the moment generating function does not

== MGF of Linear Transformations

If $Y = a X + b$, then

$
M_Y (t) = e^(b t)M_X (a t)
$

== Discrete Uniform Distribution

Let $X$ be a random variable with range $A$. We say that $X$ has a discrete uniform distribution on $a$ to $b$, where $a, b in bb(Z) and a <= b$, if and only if $A = {a, a+1, ..., b} and P(X = a) = P(X = a+1) = ... = P(X = b)$. We denote that

$
X ~ "DU"(a, b)
$

== Bernoulli Trial

A Bernoulli trial is an experiment that results in either a success or failure with probability of success $p$, denoted $X ~ "Ber"(p)$.

- $X(S) = A = {0, 1}$
- $
f_X (x) = cases(p "if" x = 1, 1-p "if" x = 0)
$
- $E(X) = E(X^2) = p$
- $"Var"(X) = p(1-p)$

== Binomial Distributions

Consider $n$ Bernoulli trials independently performed, each with probability of success $p$. Let $X$ denote the number of successes. We say that $X$ has a binomial distribution with $n$ trials and probability of success $p$,

$
X ~ "Bin"(n, p)
$

If $n = 1$, then we have that
$X ~ "Bin"(1, p) = "Ber"(p)$.

== Properties of Binomial Distributions

If $X ~ "Bin"(n, p)$, then

+ $E(X) = n p$

+ $"Var"(X) = n p (1-p)$

+ $M(t) = (p e^t + 1 - p)^n$

+ No closed form CDF.

== Hypergeometric Distribution

Consider a population of $N$ objects with $r$ successes. Suppose that $n <= N$ objects are drawn without replacement. Let $X$ denote the number of successes drawn. We say that $X$ has a hypergeometric distribution,

$
X ~ "HG"(N, r, n)
$

== Hypergeometric Identity

$
binom(N, n) = sum_(x = 0)^n binom(r, x) binom(N-r, n-x)
$

== Properties of Hypergeometric Distributions

If $X ~ "HG"(N, r, n)$, then

+ $E(X) = (n r)/N$

+ $"Var"(X) = (n r (N - r) (N - n))/(N^2 (N - 1))$

+ No simple closed form mgf.

+ No closed form CDF.

== Geometric Distribution

Consider a series of independently performed Bernoulli trials. Let $X$ denote the number of failures before the first success. We say that $X$ has a geometric distribution,

$
X ~ "Geo"(p)
$

with CDF

$
F(X) = cases(0 "if" x < 0, 1 - (1-p)^(floor(x) + 1) "if" x >= 0)
$

== Properties of Geometric Distributions

If $X ~ "Geo"(p)$, then

+ $E(X) = (1-p)/p$

+ $"Var"(X) = (1-p)/p^2$

+ $M(t) = p/(1-(1-p)e^t)$

== Negative Binomial Distribution

Consider a series of independently performed Bernoulli trials each with probability of success $p$. Let $X$ denote the number of failures before the $k$th success. We say that $X$ has a negative binomial distribution,

$
X ~ "NB"(k, p)
$

We have that $"NB"(1, p) = "Geo"(p)$

== Properties of Negative Binomial Distributions

If $X ~ "NB"(n, p)$, then

+ $E(X) = k(1-p)/p$

+ $"Var"(X) = k(1-p)/p^2$

+ $M(t) = (p/(1-(1-p)e^t))^k$

== Poisson Distribution

We say that the random variable has a Poisson distribution with parameter $mu$, denoted $X ~ "Poi"(mu)$, if and only if for all $x = 0, 1, 2, 3, ...$

$
f_X (x) = (mu^x e^(-mu))/x!
$

where $mu > 0$.

== Approximation of the Binomial

If $n$ is large and $p$ is close to zero, then we can use the Poisson distribution to approximate the Binomial distribution. Let $mu = n p$.

$
binom(n, x)p^x (1-p)^(n-x) approx e^(-mu) mu^x/x!
$

== Properties of the Poisson Distribution

If $X ~ "Poi"(mu)$, then

+ $E(X) = mu$

+ $"Var"(X) = mu$

+ $M(t) = e^(mu (e^t - 1))$

+ No closed form CDF.

== Poisson Process

Consider counting the number of occurrences of an event that happens at random points in time or space. Suppose that the events you are counting satisfy the following assumptions,

+ Independence
  - The number of occurrences in non-overlapping intervals are independent
+ Individuality
  - For sufficiently short time periods of length $Delta t$, the probability of 2 or more events occurring in the interval is close to 0.
  - As $Delta t -> 0$, $
  P("2 or more events in" (t, t + Delta t))/(Delta t) -> 0
  $
+ Homogeneity or Uniformity
  - Events occur at a uniform or homogeneous rate $mu$
  - $
  (P("one event in" (t, t + Delta t)) - mu Delta t)/(Delta t) -> 0
  $

Let $X(t)$ denote the number of events observed in time $(0, t]$. We have that

$
X(t) ~ "Poi"(mu t)
$

A process that satisfies the prior conditions on the occurrence of events is often called a Poisson Process.

= Multivariate Discrete Probability Distributions (Ch. 4)

== Joint Probability Mass Function

The joint pmf of two discrete random variables $X$ and $Y$ is

$
f(x, y) = P(X = x, Y = y)
$

where $x in A_x and y in A_y$.

- In general, when considering two or more random variables, it is assumed that they are defined on the same sample space $S$.

== Properties of Joint pmf

A joint pmf $f(x, y)$ must satisfy

+ Non-negative
  $
  forall (x, y) in bb(R)^2, 0 <= f(x, y) <= 1
  $

+ Sums to one
  $
  sum_("all" (x, y)) f(x, y) = 1
  $

== Marginal Probability Mass Function

Suppose that $X$ and $Y$ are discrete random variables with joint pmf $f(x, y)$. The marginal pmf of $X$ is

$
f_X (x) = sum_(y in A_Y) f(x, y)
$

- The marginal distribution of $X$ and the pmf of $X$ are the same.

== Functions of Jointly Distributed RVs

Let $h: RR^2 -> RR$. For jointly distributed random variables $X$ and $Y$, let $V = h(X, Y)$. If $X$ and $Y$ have joint pmf $f(x, y)$, then $V$ has pmf

$
f_V (v) = sum_((x, y): h(x, y) = v) f(x, y)
$

== Independent RVs

Suppose that $X$ and $Y$ are discrete random variables with joint pmf $f(x, y)$ and marginal pmf's $f_X (x)$ and $f_Y (y)$. We say that $X$ and $Y$ are independent if and only if

$
forall x in A_X, y in A_Y, f(x, y) = f_X (x) f_Y (y)
$

== Sum of Independent Variables

+ If $X ~ "Bin"(n, p)$ and $Y ~ "Bin"(m, p)$ are independent, then $X + Y ~ "Bin"(n + m, p)$

+ If $X ~ "Geo"(p)$ and $Y ~ "Geo"(p)$ are independent, then $X + Y ~ "NB"(2, p)$

+ If $X$ and $Y$ are independent with $X ~ "Poi"(mu)$ and $Y ~ "Poi"(lambda)$, then $X + Y ~ "Poi"(mu + lambda)$.

== Joint pmf - n variables

For a collection of $n$ discrete random variables $X_1, X_2, ..., X_n$,

+ The joint pmf is $
f(x_1, x_2, ..., x_n) = P(X_1 = x_1, X_2 = x_2, ..., X_n, x_n)
$

+ The marginal pmf's take the form $
f_1 (x_1) = sum_("all" (x_2, x_3, ..., x_n)) f(x_1, x_2, ..., x_n)
$ and for something like $n = 3$, $
f_(1, 3)(x_1, x_3) = sum_("all" x_2) f(x_1, x_2, x_3)
$

+ $X_1, ..., X_n$ are independent if and only if for all n-tuples $(x_1, x_2, ..., x_n)$, $
f(x_1, x_2, ..., x_n) = f_(X_1) (x_1) f_(X_2) (x_2) ... f_(X_n) (x_n)
$
  - Note that independence means mutual independence

== Multinomial Distribution

Consider trials with $k$ possible outcomes repeated $n$ times. Let $p_i > 0$ denote the probabilities of each individual outcome for $1 <= i <= k$, where $sum_(i=1)^k p_i = 1$. Let $X_i$ denote the number of times outcome $i$ occurs, where $sum_(i=1)^k X_i = n$. We say that $(X_1, X_2, ..., X_n)$ is a Multinomial distribution,

$
(X_1, X_2, ..., X_n) ~ "MN"(n; p_1, p_2, ..., p_k)
$

== Joint pmf of Multinomial Distribution

If $X_1, X_2, ..., X_k ~ "MN"(n; p_1, p_2, ..., p_k)$, then their joint pmf

$
f(x_1, x_2, ..., x_k) = n!/(x_1 ! x_2 ! ... x_k !) p_1^(x_1) ... p_k^(x_k)
$

where $x_i = 0, 1, 2, ..., n$ for each $i = 1, 2, ..., k$ subject to the condition that $sum_(i=1)^k x_i = n$.

== Properties of Multinomial Distributions

If $(X_1, X_2, ..., X_n) ~ "MN"(n; p_1, p_2, ..., p_n)$, then

+ $(X_1, X_2, ..., X_n)$ are dependent random variables.

+ The marginal distribution for $1 <= i <= k$ is $X_i ~ "Bin"(n, p_i)$, where $E(X_i) = n p_i and "Var"(X_i) = n p_i (1-p_i)$

+ The sum $X_i + X_j ~ "Bin"(n, p_i + p_j)$

== Expected Value of Independent RVs

Let $X_1, X_2, ..., X_n$ independent random variables and $g_1, g_2, ..., g_n$ be real-valued functions. We have that

$
E[product_(i=1)^n g_i(X_i)] = product_(i=1)^k E[g_i(X_i)]
$

== Moment Generating Function of Independent RVs

Let $X_1, X_2, ..., X_n$ independent random variables with moment generating functions $M_(X_1) (t), M_(X_2) (t), ..., M_(X_n) (t)$. The moment generating function of $T = sum_(i = 1)^n X_i$ is

$
M_T (t) = product_(i=1)^k M_(X_i) (t)
$

== Covariance

The covariance of random variables $X$ and $Y$ is

$
sigma_(X Y) = "Cov"(X, Y) = E[(X - E(X))(Y - E(Y))] = E(X Y) - E(X)E(Y)
$

- $"Cov"(X, Y) = "Cov"(Y, X)$
- $"Cov"(X, X) = "Var"(X)$

== Covariance of Multinomial Distribution

If $(X_1, X_2, ..., X_n) ~ "MN"(n; p_1, p_2, ..., p_n)$, then

$
forall i != j and x_i, x_j >= 0 and x_i + x_j <= n, "Cov"(X_i, X_j) = -n p_i p_j
$

Also,

$
E(X_i X_j) = n(n-1)p_i p_j
$

== Properties of Covariance

For all random variables $X, Y, Z$ and $a, b, c, d in RR$,

+ $"Cov"(X, a)$ = 0

+ $"Cov"(a X, Y)$ = $a"Cov"(X, Y)$

+ $"Cov"(X, Y + Z)$ = $"Cov"(X, Y) + "Cov"(X, Z)$

+ $"Cov"(a X + b, c Y + d)$ = $a c"Cov"(X, Y)$

== Uncorrelated Random Variables

We say that random variables $X$ and $Y$ are uncorrelated if and only if
$"Cov"(X, Y) = 0$.

We have that if two random variables are independent, then $"Cov"(X, Y) = 0$, but the converse is false.

== Correlation

The correlation coefficient of random variables $X$ and $Y$ having positive standard deviations $sigma_X$ and $sigma_Y$ is

$
rho = "Corr"(X, Y) = "Cov"(X, Y)/(sigma_X sigma_Y)
$

- $-1 <= "Corr"(X, Y) <= 1$
- $|"Corr"(X, Y)| = 1 <==> Y = a X + b$
- Measure of the linear relationship between $X$ and $Y$
- $forall a, c in RR, |"Corr"(a X + b, c Y + d) = "Corr"(X, Y)|$
  - The sign depends on whether $a$ and $c$ have the same sign

== Linear Combination of Random Variables

A linear combination of random variables $X_1, X_2, ..., X_n$ is of the form

$
V = sum_(i = 1)^n c_i X_i
$

where $c_1, c_2, ..., c_n in RR$

== Covariance of Two Linear Combinations

$
"Cov"(sum_(i=1)^n c_i X_i, sum_(j=1)^m d_j Y_j) = sum_(i=1)^n sum_(j=1)^m c_i d_j "Cov"(X_i, Y_j)
$

== Variance of a Linear Combination

$
"Var"(sum_(i=1)^n c_i X_i) = sum_(i=1)^n c_i^2"Var"(X_i) + 2sum_(i=1)^(n-1)sum_(j=i+1)^n c_i c_j"Cov"(X_i, X_j)
$

If $X_1, ..., X_n$ are mutually uncorrelated, then

$
"Var"(sum_(i=1)^n c_i X_i) = sum_(i=1)^n c_i^2"Var"(X_i)
$

== Sample Mean of Independent RVs

If independent random variables $X_1, ..., X_n$ have the same mean $mu$ and variance $sigma^2$, then

$
E(overline(X)) = mu and "Var"(overline(X)) = sigma^2/n
$

== Indicator Variables

Let $A subset S$ be an event and let $X = 1_A$ be the indicator for the event $A$. An indicator variable $1_A (omega)$ is

$
1_A (omega) = cases(1 "if" omega in A, 0 "if" omega in overline(A))
$

- $E(X) = E(X^2) = p and "Var"(X) = p(1-p)$

== Properties of Indicator Variables

Let $X$ be an indicator for event $A$ and $Y$ be an indicator for event $B$.

+ $"Cov"(X, Y) = E(X Y) - E(X)E(Y) = P(A inter B) - P(A)P(B)$

+ If $A$ and $B$ are independent, then $X$ and $Y$ are independent.

+ If $X$ and $Y$ are uncorrelated, then $A$ and $B$ are independent.

== Markov's Inequality

If $X$ is a random variable with $E(|X|) < infinity$, then $forall epsilon > 0,$

$
P(|X| > epsilon) <= E(|X|)/epsilon
$

== Chebyshev's Inequality

Let $X$ be a random variable with $E(X) = mu$ and $"Var"(X) = sigma^2$. For all $epsilon > 0$,

$
P(|X| > epsilon) <= E(X^2)/epsilon^2
$

, so

$
P(|X - mu| > epsilon) <= sigma^2/epsilon^2
$

== The Weak Law of Large Numbers

Suppose $X_1, X_2, ..., X_n$ are independent random variables that have the same mean $mu$ and variance $sigma^2$. We have that

$
forall epsilon > 0, lim_(n -> infinity) P(|overline(X) - mu| > epsilon) = 0
$

== Conditional Probability Mass Function

Suppose that $X$ and $Y$ are discrete random variables with joint pmf $f(x, y)$, and marginal pmf's $f_X (x)$ and $f_Y (y)$, respectively. If $f_Y (y) > 0$, then the conditional pmf of $X|Y = y$ is

$
f_(X|Y)(x|y) = f(x, y)/f_Y(y)
$

The conditional pmf of $Y|X = x$ is defined similarly.

- If $X$ and $Y$ are independent, then $f_(X|Y)(x|y) = f_X (x) and f_(Y|X)(y|x) = f_Y (y)$

== Extension to More Variables

For example, if $f_3(x_3) > 0$, then the conditional pmf of $(X_1, X_2)$ given $X_3 = x_3$ is

$
f_(12|3) (x_1, x_2|x_3) = f(x_1, x_2, x_3)/(f_3(x_3))
$

Similarly, if $f_13 (x_1, x_3) > 0$, then the conditional pmf of $X_2$ given $(X_1 = x_1, X_3 = x_3)$ is

$
f_(2|13) (x_2|x_1, x_3) = f(x_1, x_2, x_3)/(f_13(x_1, x_3))
$

== Named Distributions in Conditional Probability

+ If $X~"Bin"(n, p)$ and $Y~"Bin"(m, p)$ are independent, then the conditional pmf of $X|(X+Y=t) ~ "HG"(n+m, n, t)$

+ If $X ~ "Geo"(p)$ and $Y ~ "Geo"(p)$ are independent, then the conditional pmf of $X|(X+Y=t)~"DU"(0, t)$

+ If $(X_1, X_2, ..., X_n)~"MN"(n; p_1, p_2, ..., p_n)$, then $X_1 ... X_(k-1)|X_k = x_k ~ "MN"(n-x_k; p_i/(1-p_k))$ for all $1 <= i <= k$. Further, $X_i|X_j=m ~ "Bin"(n-m, p_i/(1-p_j))$.

+ If $X ~ "Poi"(mu)$ and $Y ~ "Poi"(lambda)$ are independent, then $X|(X+Y=t) ~ "Bin"(t, mu/(mu+lambda))$

== Conditional Expectation

Let $X, Y$ be jointly distributed random variables with joint pmf $f(x, y)$. The conditional mean of $X$ given $Y = y$ is

$
E(X|Y=y) = sum_(x in A_X) x f_(X|Y)(x|y)
$

Note the property that $E(g(X)h(Y)|Y=y) = h(Y)E(g(X)|Y=y)$ since $h(Y)$ is a constant with respect to the conditional probability distribution $f_(X|Y)$.

= Univariate Continuous Probability Distributions (Ch. 5)

== Continuous Random Variables

A random variable $X$ is continuous if its range is a collection of interval subsets of $RR$.

== CDF of a continuous random variable

For a continuous random variable $X$, we have that

$
forall x in RR, F_X (x) = P(X <= x)
$

- $forall x in RR, P(X = x) = 0$
- $F_X (x)$ is continuous on $RR$
- $0 <= F(x) <= 1$
- $forall x < y, F(x) <= F(y)$
- $lim_(x -> -infinity) F(x) = 0 and lim_(x -> infinity) F(x) = 1$

== Probability density function

The pdf of a continuous random variable, $X$, is

$
f(x) = F'(x)
$

Therefore,

$
F(x) = integral_(-infinity)^x f(t) d t
$

For small $epsilon > 0$, we have that

$
P(x-epsilon/2 <= X <= x+epsilon/2) approx epsilon f(x)
$

Note that $f(x) != P(X = x).$

- $forall x in RR, f(x) >= 0$
- $integral_(-infinity)^infinity f(x) d x = 1$
- $P(a <= X <= b) = F(b) - F(a) = integral_a^b f(x) d x$

== Percentile and Quantile

Let $X$ be a continuous random variable with CDF $F(x)$. For all $p in (0, 1)$, $q(p)$ is the $100p$th percentile of $X$. Namely,

$
p = F(q(p))
$

The median of $X$ is $m = q(0.5)$.

== CDF Method

We're interested in finding information about random variable $Y = g(X)$ given information about $X$.

+ Find $Y(S)$ using $X(S)$ and $g$.

+ Find the CDF of $Y$, $F_Y (y) = P(Y <= y) = P(g(X) <= y) = F_X (g^(-1)(y))$.

+ Find the pdf of $Y$, $f_Y (y) = F'_Y (y)$

== pdf Method

Let $X$ be a continuous random variable with pdf $f_X (x)$. If $g$ is strictly monotonic and differentiable on $X(S)$, then the pdf of $Y = g(X)$ where $f_Y (y) > 0$ is

$
f_Y (y) = f_X (g^(-1)(y))lr(|d/(d y) g^(-1)(y)|)
$

As a result, $forall a, b in RR$ with $a != 0$, if $Y = a X + b$, then

$
f_Y (y) = 1/(|a|) f_X ((y-b)/a)
$

== Expectation of a Continuous Random Variable

If $X$ is a continuous random variable with pdf $f_X (x)$, and $g: RR -> RR$, then

$
E[g(X)] = integral_(-infinity)^infinity g(x) f_X (x) d x
$

- $E(X) = integral_(-infinity)^infinity x f_X (x) d x$
- The expected value does not exist if $E[ |g(X)| ] = infinity$

== Moment Generating Function of a Continuous RV

For all $n in NN$, the $n$th moment of a continuous random variable $X$ is

$
E(X^n) = integral_(-infinity)^infinity x^n f_X (x) d x
$

The moment generating function of $X$ is

$
M_X (t) = E(e^(t x)) = integral_(-infinity)^infinity e^(t x) f_X (x) d x
$

if $exists a > 0, forall t in (-a, a), M_X (t)$ exists.

== Standard Uniform Distribution

We say that $Z$ has a standard uniform distribution if and only if

$
forall z in (0, 1), f_Z (z) = 1 and F_Z (z) = z
$

== Continuous Uniform Distribution

Consider $X = (b-a)Z + a$ where $a < b$. We say that $X ~ U(a, b)$ has a continuous uniform distribution and

$
f(x) = cases(1/(b-a) "if" a < x < b, 0 "otherwise")
$

== Transformation Theorem for Continuous Uniform Distribution

Let $X$ be a continuous random variable and let $Y = F_X (x)$. If $F_X (x)$ is strictly increasing, then $Y ~ U(0, 1)$.

== Standard Exponential Distribution

We say that $Z$ has a standard exponential distribution if and only if

$
forall z > 0, f_Z (z) = e^(-z) and F_Z (z) = 1 - e^(-z)
$

== Exponential Distribution

Consider $X = theta Z$ where $theta > 0$. We say that $X ~ "Exp"(theta)$ and

$
f(x) = cases(1/theta e^(-x/theta) "if" x > 0, 0 "if" x <= 0)
$

and

$
F(x) = cases(1-e^(-x/theta) "if" x > 0, 0 "if" x <= 0)
$

== Memoryless Property of the Exponential

For all nonnegative $a, b in RR$, if $X ~ "Exp"(theta)$, then

$
P(X > a + b|X > a) = P(X > b)
$

== Standard Normal Distribution

We say that $Z$ has a standard normal distribution, or Gaussian distribution, if and only  if

$
forall z in RR, f(z) = 1/sqrt(2pi) e^(-z^2/2)
$

- $integral_(-infinity)^infinity f(z) d z = 1$ by some result proven by Laplace.
- $Z$ is symmetric about 0, so $phi(t) = phi(-t) and Phi(t) = 1 - Phi(-t)$
- The pdf is unimodal with peak at $z = 0$
- No closed form CDF.

== Normal Distribution

Consider $X = sigma Z + mu$ where $sigma > 0$. We say that $X ~ N(mu, sigma^2)$ and

$
forall x in RR, f(x) = 1/sqrt(2pi sigma^2) e^(-(x-mu)^2/(2sigma^2))
$

== Standardization

If $Y ~ N(mu, sigma^2)$, then

$
F_Y (q) = F_Z ((q-mu)/sigma) = Phi((q-mu)/sigma)
$

== Sum of Normals

If $X_1, X_2, ..., X_n$ are independent random variables where $forall 1 <= i <= n, X_i ~ N(mu_i, sigma_i^2)$, then

+ $sum_(i=1)^n a_i X_i ~ N(sum_(i=1)^n a_i mu_i, sum_(i=1)^n a_i^2 sigma_i^2)$

+ If $X_i ~ N(mu, sigma^2)$, $overline(X) = 1/n sum_(i=1)^n X_i ~ N(mu, sigma^2/n)$

== Central Limit Theorem

Let $X_1, X_2, ..., X_n$ be independent and identically distributed random variables. As $n -> infinity$, the cdf of $(overline(X) - mu)/(sigma/sqrt(n))$ approaches the cdf of $N(0, 1)$.

In other words,

$
overline(X) ~ N(mu, sigma^2/n)
$

and

$
sum_(i=1)^n X_i ~ N(n mu, n sigma^2)
$
