# Neural Networks: Zero to Hero — From Scratch

> Faithful from-scratch reimplementations of Andrej Karpathy's *Neural Networks: Zero to Hero* lecture series, with extended notes, ablations, and engineering polish.

![CI](https://github.com/MuPhi26761/nn-zero-to-hero/actions/workflows/ci.yml/badge.svg)
![Python](https://img.shields.io/badge/python-3.11+-blue.svg)
![License](https://img.shields.io/badge/license-MIT-green.svg)

## TL;DR

This repository reimplements Karpathy's lecture series from a scalar autograd engine (`micrograd`) up to a working GPT trained on Tiny Shakespeare, with a custom BPE tokenizer. Every component is built from scratch and unit-tested against PyTorch.

Beyond the lectures, the repo includes:

- a shared library (`nnzh/`) so components are reusable across episodes,
- parity tests against `torch.autograd`,
- personal extensions (positional encoding comparison, optimizer zoo, scaling micro-study),
- engineering hygiene: typed code, tests, CI, conventional commits.

## Quick start

```bash
git clone https://github.com/MuPhi26761/nn-zero-to-hero.git
cd nn-zero-to-hero
make setup            # creates venv, installs nnzh in editable mode
make test             # runs the test suite
```

## Episodes

| #   | Episode                                                                                   | Status      | Topic                            |
| --- | ----------------------------------------------------------------------------------------- | ----------- | -------------------------------- |
| 1   | [`01_micrograd`](episodes/01_micrograd/)                                                  | 🚧          | Scalar autograd from scratch     |
| 2   | [`02_bigram`](episodes/02_bigram/)                                                        | ⬜          | Bigram language model            |
| 3   | [`03_mlp`](episodes/03_mlp/)                                                              | ⬜          | MLP language model (Bengio 2003) |
| 4   | [`04_activations_batchnorm`](episodes/04_activations_batchnorm/)                          | ⬜          | Activations, gradients, BatchNorm|
| 5   | [`05_manual_backprop`](episodes/05_manual_backprop/)                                      | ⬜          | Backprop by hand                 |
| 6   | [`06_wavenet`](episodes/06_wavenet/)                                                      | ⬜          | WaveNet-like hierarchical model  |
| 7   | [`07_gpt`](episodes/07_gpt/)                                                              | ⬜          | Decoder-only Transformer (GPT)   |
| 8   | [`08_tokenizer`](episodes/08_tokenizer/)                                                  | ⬜          | BPE tokenizer                    |

## Repository layout

```
nn-zero-to-hero/
├── nnzh/             # core library (autograd, models, tokenizers, training)
├── episodes/         # one folder per lecture, with README + train.py + notes
├── tests/            # pytest suite, including parity tests vs PyTorch
├── .github/          # CI workflow
└── ...
```

## Acknowledgements

This work follows the structure of Andrej Karpathy's [*Neural Networks: Zero to Hero*](https://karpathy.ai/zero-to-hero.html). All extensions, notes, and experiments are mine.

## License

MIT — see [LICENSE](LICENSE).
