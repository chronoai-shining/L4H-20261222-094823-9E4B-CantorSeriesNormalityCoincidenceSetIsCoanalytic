# Co-analyticity of the set of Cantor series bases where normality and distribution normality agree

## Original statement

The set $S=\{Q\in\mathbb N_{\ge2}^{\mathbb N}:\mathcal N(Q)=\mathcal{DN}(Q)\}$ of basic sequences for which $Q$-normality and $Q$-distribution normality coincide is co-analytic: its complement $\mathbb N^{\mathbb N}\setminus S$ is an analytic subset of the Baire space.

## Source or original work

Sohail Farhangi and Bill Mance, arXiv 2512.01239 version 1, Section 1.1, Question 1.4.

## Definitions and assumptions

A basic sequence is $Q=(q_n)_{n\ge1}$ with all $q_n\ge2$, and $\mathbb N^{\mathbb N}$ is the Baire space with the product of discrete topologies. A digit sequence for $Q$ is $(x_n)_{n\ge1}$ with $0\le x_n<q_n$ and $x_n\ne q_n-1$ for infinitely many $n$, and $\phi_Q(x)=\sum_{n\ge1}x_n/(q_1\cdots q_n)$. It is $Q$-distribution normal, $x\in\mathcal{DN}(Q)$, when $(q_1\cdots q_n\,\phi_Q(x))_{n\ge1}$ is uniformly distributed modulo one. For a block $D=(d_1,\dots,d_\ell)$ of natural numbers with $\ell\ge1$ let $\mathcal I_{Q,j}(D)=1$ if $d_i<q_{j+i-1}$ for $1\le i\le\ell$ and $0$ otherwise, $Q_n(D)=\sum_{j=1}^{n}\mathcal I_{Q,j}(D)/(q_j\cdots q_{j+\ell-1})$, and let $N_n^Q(D,x)$ be the number of start positions $1\le s\le n$ with $x_{s+j-1}=d_j$ for $1\le j\le\ell$. The digit sequence is $Q$-normal, $x\in\mathcal N(Q)$, when $N_n^Q(D,x)/Q_n(D)\to1$ for every block $D$ with $Q_n(D)\to\infty$; the edition counts the $i\le n$ with $x_{i+j}=d_j$, which changes the count by at most one and leaves the limit unchanged. Then $\mathcal N(Q)=\mathcal{DN}(Q)$ means that a digit sequence for $Q$ is $Q$-normal exactly when it is $Q$-distribution normal.

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

Section 1.1, closing passage with Question 1.4 on when normality and distribution normality coincide

https://arxiv.org/pdf/2512.01239v1

Paper 6b2a3d05003f8976b9160ea6 / 3 / s1-1-q14

SHA-256: a34dec07cb1562e774bda22a60501fbc74f58a6e205643e2c23c60ae86d7a19b

Page 4, Section 1.1, Question 1.4, claim that the set is co-analytic

Question 1.4. Consider the subset of the Baire space $$S=\{Q \in \mathbb{N}_{\ge 2}^\mathbb{N} : \mathcal{N}(Q)=\mathcal{DN}(Q)\}.$$ Clearly, $S$ is co-analytic. Is $S$ a Borel set?
