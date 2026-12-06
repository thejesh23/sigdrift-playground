# sigdrift playground

A tiny fake package, `shop`, for trying [sigdrift](https://github.com/thejesh23/sigdrift):
one example per scenario, plus real docs wired into Sphinx, pre-commit and
GitHub Actions.

## Set up

```console
$ uv venv && source .venv/bin/activate      # or python -m venv .venv
$ pip install -e ".[docs]"                    # shop, sigdrift, sphinx, myst-parser
$ ./demo.sh                                   # every scenario
$ ./demo.sh 7                                 # just one
```

## What's here

| Path | What it is |
|---|---|
| `src/shop/` | The code: `total`, `apply_discount`, `round_price`, `log`, `Cart`, `GiftCart`, and a Windows-only module |
| `docs/` | The real docs, all correct. Sphinx with `sigdrift.sphinxext` and MyST |
| `examples/` | One deliberately wrong (or deliberately tricky) docs file per scenario |
| `demo.sh` | Runs each scenario and shows the command, output and exit status |
| `.pre-commit-config.yaml` | The sigdrift hook, on `docs/` |
| `.github/workflows/docs.yml` | CI: `sigdrift --format github` and `sphinx-build -W` |

## Scenarios

| # | Scenario | Example | What you'll see |
|---|---|---|---|
| 0 | Real docs are clean | `docs/` | 0 findings, exit 0 |
| 1 | Docs use a different name | `01-renamed-parameter.rst` | `SD001 shop.total: 'items' ... the real name is 'prices'` |
| 2 | Docs list a parameter that doesn't exist | `02-removed-parameter.rst` | `SD003 shop.total: no parameter named 'currency'` |
| 3 | Positional-only without `/` | `03-positional-only.rst` | Quiet by default; with `--select SD001,SD002,SD003`, `SD002 ... 'amount' is positional-only` |
| 4 | Correct docs | `04-correct.rst` | 0 findings |
| 5 | A name chosen on purpose | `05-deliberate-name.rst` | Silenced by `.. sigdrift: ignore pct`; or `--ignore 'shop.total:items'` on the command line |
| 6 | MyST Markdown | `06-myst-markdown.md` | `SD001 shop.apply_discount: 'discount' ... 'percent'` |
| 7 | Classes and methods | `07-classes-and-methods.rst` | `Cart(user)` → `owner` and nested `add(product)` → `item`. The classmethod and staticmethod are fine |
| 8 | Looks wrong, isn't | `08-no-false-alarms.rst` | Quiet for `*args`/`**kwargs`, base-class lists and `self`. `[qty]` is reported only with `--include-brackets` |
| 9 | Can't be checked here | `09-unresolved.rst` | `-v` lists 2 unresolved: a Windows-only module and a docs-only name. `--alias shop.Basket=shop.Cart` checks the latter and finds `colour` |
| 10 | Output for tools | `01-renamed-parameter.rst` | `--format json` for scripts, `--format github` for CI annotations |
| 11 | Adopting with a baseline | `10-baseline/` | `--update-baseline` accepts 2 old mistakes; the next run passes; a new mistake still fails |
| 12 | Code changes, docs don't | `src/` + `docs/` | Renaming `Cart.add`'s `item` in code makes `docs/api.rst:22` fail |
| 13 | Sphinx `-W` | `docs/` | One wrong name fails the docs build: `docs/api.rst:10: WARNING: SD001 ...` |

Scenarios 11–13 change files, so `demo.sh` runs them in a throwaway copy.

## Try it in a pull request

The `docs-drift-demo` branch renames a parameter in the code without updating
the docs. Its pull request shows both CI jobs failing, with the finding
annotated on the docs line. To try it yourself:

1. Change a parameter name in `src/shop/__init__.py`, or a signature in `docs/api.rst`.
2. Commit. With `pre-commit install`, the hook stops the commit.
3. Push and open a pull request to see the GitHub annotation and the failed
   Sphinx build.
