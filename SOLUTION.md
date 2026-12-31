---
title: A quadratic Lyapunov proof of scalar convergence
authors: ["Test author 7b98"]
formalizers: ["Test author 7b98"]
methods: ["Lyapunov function", "Monotone convergence"]
paper: []
license: CC BY 4.0
ai-use: "ChatGPT proposed the argument and drafted the Lean proof and explanation."
---

The quadratic energy decreases to a limit. The recursion forces this limit to be zero, which proves convergence for every initial condition.

Set $V_k=x_k^2$. Then $V_{k+1}=a^2 V_k$. Since $0\le a^2<1$, the sequence is nonincreasing and bounded below by zero. It therefore converges to its infimum $L$.

The shifted sequence has the same limit, so taking limits in the energy recursion gives $L=a^2 L$. Since $1-a^2>0$, we obtain $L=0$. Finally, $|x_k|=\sqrt{V_k}\to 0$, and squeezing $x_k$ between $-|x_k|$ and $|x_k|$ proves the claim.

## AI use

ChatGPT proposed the proof and drafted the Lean code and explanation.
