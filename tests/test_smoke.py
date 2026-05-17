"""Smoke tests: ensure the package imports cleanly."""

import nnzh


def test_version() -> None:
    assert isinstance(nnzh.__version__, str)
    assert nnzh.__version__


def test_submodules_import() -> None:
    import nnzh.autograd  # noqa: F401
    import nnzh.models  # noqa: F401
    import nnzh.tokenizers  # noqa: F401
    import nnzh.training  # noqa: F401
