errpath is a Blood command-line tool. It reads Blood source and prints each function's error paths as a statechart.

- Run `blood guide` for syntax, `blood guide std` for standard library signatures, `blood guide list` for all topics.
- After an edit, run `blood check`, `blood test` and `blood lint *.blood`.

## Layout

| File | Holds |
|---|---|
| `main.blood` | Command line, file loading, HTML page |
| `index.blood` | Signatures, struct fields and enum variants, by name |
| `resolve.blood` | Types of expressions, and the function a call names |
| `patterns.blood` | What `catch` arms take and bind |
| `walk.blood` | Walks a function body and builds its chart |
| `returns.blood` | The errors in a returned `Result`, and the variants a function can return |
| `exits.blood` | Failures, returns and the cleanups they run |
| `graph.blood` | The chart, and its JSON |
| `trace.blood` | Follows an error through calls, for `--trace` |
| `vendor/bsyntax` | The Blood compiler's parser. Update it with `vendor.sh`; edit only `shim.blood` by hand. |
| `docs` | README images and `index.html`, the examples page that `.github/workflows/pages.yml` publishes |

## Tests

- `errpath_tests.blood` compares a small function's edges with the exact edges you expect. Add one for each language feature you change.
- `model_tests.blood` writes random functions and works out how each can end as it writes them. When you add syntax to `walk.blood`, add an arm to `stmt` too.

When a chart changes, update its image in `docs` and its example in `README.md`. Then regenerate the published page with `./errpath examples --html > docs/index.html`.
