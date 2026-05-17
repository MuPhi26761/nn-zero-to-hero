# Episode 01 — Micrograd

> Scalar autograd engine from scratch.
> **Source:** [The spelled-out intro to neural networks and backpropagation](https://www.youtube.com/watch?v=VMj-3S1tku0)

## Goal

Build a scalar-valued autograd engine (`Value`) that supports the chain rule, then train a tiny MLP on a toy dataset using only this engine.

## Theory in one screen

Every elementary operation `f(a, b) -> c` stores `(a, b)` as parents and a local rule `dc/da`, `dc/db`. Calling `c.backward()` performs a reverse-topological traversal that accumulates gradients via the chain rule:

$$\frac{\partial \mathcal{L}}{\partial a} = \frac{\partial \mathcal{L}}{\partial c} \cdot \frac{\partial c}{\partial a}$$

## What's in here

```
01_micrograd/
├── README.md       ← this file
├── train.py        ← reproducible training script
└── notes.md        ← derivations and observations
```

## Running

```bash
python train.py
```

## Tests

See `tests/test_autograd.py` for parity tests against `torch.autograd`.

## References

- Karpathy, A. *The spelled-out intro to neural networks and backpropagation*.
- Griewank & Walther, *Evaluating Derivatives*, 2008.
