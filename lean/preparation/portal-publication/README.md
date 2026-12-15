# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    The P versus BPP problem

## Original statement

    Does every decision problem with a bounded-error randomized polynomial-time algorithm also have a deterministic polynomial-time algorithm? Equivalently, does $\mathsf{P}=\mathsf{BPP}$?

## Source or original work

    Russell Impagliazzo and Avi Wigderson, authors’ version of their STOC 1997 paper on exponential circuit lower bounds and derandomizing the XOR lemma. Section 1, final paragraph of the Introduction on PDF page 2, beginning “We feel that from these results”.

## Definitions and assumptions

    A language $L$ is a set of finite binary words. It belongs to $\mathsf{P}$ if a deterministic Turing machine halts and decides membership on every input in polynomial time.
    
    For $\mathsf{BPP}$, a single deterministic verifier reads a word $x\#r$, where $x$ is the input, $r$ is a binary random tape, and $\#$ is a separate delimiter. The verifier halts in polynomial time in the length of its full input word. It accepts or rejects each pair encoding, and rejects malformed encodings.
    
    Fix a natural number $d$ for the verifier. On inputs of length $n=|x|$, draw $m=n^d+d$ independent fair bits to form $r$. Every one of the $2^m$ tapes is equally likely. Let $A(x)$ and $D(x)$ count the tapes on which the verifier accepts and rejects, respectively. The same verifier and tape-length rule must satisfy the following for every $x$.
    $$
    \begin{aligned}
    x\in L &\implies 3A(x)\ge 2\cdot 2^m,\\
    x\notin L &\implies 3D(x)\ge 2\cdot 2^m.
    \end{aligned}
    $$
    The probability of a correct decision is therefore at least $\frac{2}{3}$ on each input.
    
    Impagliazzo and Wigderson prove that $\mathsf{P}=\mathsf{BPP}$ follows if some Boolean function in $\mathsf{E}=\mathrm{DTIME}(2^{O(n)})$ has worst-case Boolean circuit complexity $2^{\Omega(n)}$. They also cite two sufficient class-collapse hypotheses, $\mathsf{P}=\mathsf{NP}$ and $\mathsf{E}=\mathsf{EH}$, where $\mathsf{EH}$ is the alternating hierarchy above $\mathsf{E}$. The question asks whether the equality holds unconditionally.
