# Changes

## Not released yet

- The files of the package have the names of Liyana, the new name of the language: `.liy` and `liyana.toml`. A program with the former names can use the package too, with Liyana 0.3.0 or newer.
- It builds with the errors of `std.json` that have the path of the value.

## 0.1.0 (2026-12-26)

The first version. The module was `std.config` in the standard library before. The names, the types and the errors are the same.

- `load_env_prefix` gives the right names for a prefix with letters such as `ö`. It cut too much of the name before.
- New: `from_json` reads a text that the program has already.
