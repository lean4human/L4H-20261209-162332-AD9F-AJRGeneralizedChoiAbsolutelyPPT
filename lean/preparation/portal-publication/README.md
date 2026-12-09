# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Can generalized Choi maps detect entanglement in absolutely PPT two-qutrit states?

## Original statement

    Does every absolutely PPT state $\rho$ on $\mathbb{C}^3\otimes\mathbb{C}^3$ satisfy the following inequality for every positive, non-completely-positive generalized Choi map $\Phi_{b,c}$ of §5.3, including the maps in the light gray region of Figure 3?
    
    $$ (\mathrm{id}_3\otimes\Phi_{b,c})(\rho)\succeq 0 $$

## Source or original work

    Srinivasan Arunachalam, Nathaniel Johnston and Vincent Russo, Is Absolute Separability Determined by the Partial Transpose?, Quantum Information & Computation 15(7–8), 694–720 (2015), arXiv:1405.5853v3 (22 January 2015). §7, Outlook, printed and PDF p. 21, paragraph beginning “Other open problems in this work include”. See §5.3, pp. 14–16, for the definition, parameter domain, Figure 3, Theorem 3 and the light gray region.

## Definitions and assumptions

    Write $M_d=M_d(\mathbb{C})$ and $T$ for ordinary transposition in the standard basis. A state $\rho\in M_3\otimes M_3$ is positive semidefinite with $\operatorname{Tr}(\rho)=1$. It is absolutely PPT if $(\mathrm{id}_3\otimes T)(U\rho U^\dagger)\succeq 0$ for every global unitary $U$ on $\mathbb{C}^3\otimes\mathbb{C}^3$. The symbol $\succeq 0$ denotes positive semidefiniteness.
    
    The real parameters satisfy the following conditions, which specify the positive, non-completely-positive maps in §5.3.
    
    $$ b\ge 0,\quad c\ge 0,\quad (b,c)\ne(0,0),\quad \bigl((b+c\le 1)\ \lor\ ((b+c-1)^2\le bc)\bigr) $$
    
    Set $a=2-b-c$. For $X=(x_{ij})\in M_3$, the map is given by the following matrix.
    
    $$
    \Phi_{b,c}(X)=\frac{1}{2}
    \begin{pmatrix}
    ax_{11}+bx_{22}+cx_{33}&-x_{12}&-x_{13}\\
    -x_{21}&cx_{11}+ax_{22}+bx_{33}&-x_{23}\\
    -x_{31}&-x_{32}&bx_{11}+cx_{22}+ax_{33}
    \end{pmatrix}
    $$
    
    The tensor extension $\mathrm{id}_3\otimes\Phi_{b,c}$ applies $\Phi_{b,c}$ to each $3\times 3$ block indexed by the first tensor factor.
