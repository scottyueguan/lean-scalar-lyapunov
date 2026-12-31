# Scalar decay by a quadratic Lyapunov argument

Lean solution for [Open Problems in Control, staging problem 2612.00029v1](https://lean-controls-site-staging.adam-thorpe-g.workers.dev/problems/2612.00029v1). This is a workflow test. Staging records are temporary.

For a scalar recursion with multiplier of absolute value less than one, the quadratic energy decreases to a limit. The recursion forces that limit to vanish. See [the explanation](SOLUTION.md) and [the proof](Solution.lean).

## Local verification

Run the following with the pinned Lean toolchain and Mathlib version.

```sh
lake update
lake build Problem
lake env lean Solution.lean
```

The manual certify workflow checks the proof against the registered statement and sends verified results to the registry.
