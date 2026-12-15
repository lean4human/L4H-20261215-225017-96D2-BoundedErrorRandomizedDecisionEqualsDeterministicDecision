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

## Source attribution

Authors: Russell Impagliazzo, Avi Wigderson

Location: Section 1, final paragraph of the Introduction on PDF page 2, beginning “We feel that from these results”.

Impagliazzo and Wigderson state the working hypothesis and prove the exponential Boolean circuit lower bound implication in Theorem 2. They also credit earlier class-collapse implications in Section 1. The Formal Conjectures authors supply the upstream equality statement. The deterministic machine and marked-pair encoding are adapted from Lean4Human’s frozen P versus NP target, which uses Stephen Cook’s machine model.

Previous manuscript commit: `ee9fb174e09005be76a4359658bd96399dcf7e0e`

## 中文题名

P 与 BPP 问题

## 中文题面

每个能用随机多项式时间算法以有界错误求解的判定问题，是否都有确定性多项式时间算法？等价地，是否有 $\mathsf{P}=\mathsf{BPP}$？

## 中文假设

语言 $L$ 是有限二进制字的集合。若存在确定性图灵机，对每个输入都在多项式时间内停机并判定成员关系，则该语言属于 $\mathsf{P}$。

对 $\mathsf{BPP}$，用同一台确定性验证机读取字 $x\#r$，其中 $x$ 是输入，$r$ 是二进制随机带，$\#$ 是独立的分隔符。验证机在关于完整输入字长度的多项式时间内停机，对每个配对编码作出接受或拒绝的判定，并拒绝格式错误的编码。

为验证机固定自然数 $d$。当输入长度为 $n=|x|$ 时，选取 $m=n^d+d$ 个独立均匀的比特组成 $r$。全部 $2^m$ 条随机带等可能。记 $A(x)$ 和 $D(x)$ 分别为使验证机接受和拒绝的随机带数。对每个 $x$，同一台验证机和同一带长规则须满足下式。
$$
\begin{aligned}
x\in L &\implies 3A(x)\ge 2\cdot 2^m,\\
x\notin L &\implies 3D(x)\ge 2\cdot 2^m.
\end{aligned}
$$
因此，每个输入上的正确判定概率至少为 $\frac{2}{3}$。

Impagliazzo 与 Wigderson 证明，若 $\mathsf{E}=\mathrm{DTIME}(2^{O(n)})$ 中有一个布尔函数的最坏情形布尔电路复杂度为 $2^{\Omega(n)}$，则 $\mathsf{P}=\mathsf{BPP}$。他们还引用两个足以推出该等式的类坍缩假设 $\mathsf{P}=\mathsf{NP}$ 和 $\mathsf{E}=\mathsf{EH}$，其中 $\mathsf{EH}$ 是 $\mathsf{E}$ 之上的交替层级。本题询问该等式是否无条件成立。

## 中文来源说明

Russell Impagliazzo 与 Avi Wigderson，STOC 1997 关于指数电路下界与异或引理去随机化的论文作者版。PDF 第 2 页第 1 节引言左栏的末段，以“We feel that from these results”开头。
