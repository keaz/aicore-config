# Configuration for Liyana

Reads the settings of a program from a JSON file or from the environment. This is a package for the programming language [Liyana](https://github.com/keaz/aicore).

```toml
[dependencies]
config = { git = "https://github.com/keaz/aicore-config", tag = "v0.1.0" }
```

```liyana
import config;
import std.env;
import std.fs;
import std.io;
import std.map;

fn settings() -> Result[Map[String, String], ConfigError] effects { env, fs } capabilities { env, fs } {
    let mut all = load_json("settings.json")?;
    for entry in load_env_prefix("APP_") {
        all = map.insert(all, entry.key, entry.value);
    };
    Ok(all)
}

fn main() -> Int effects { env, fs, io } capabilities { env, fs, io } {
    let Ok(all) = settings() else { return 1 };
    println_str(get_or_default(all, "PORT", "8080"));
    0
}
```

Here the variable `APP_PORT` of the environment goes before `PORT` in the file. [examples/config_loading.liy](examples/config_loading.liy) is a program with a file.

## Functions

A configuration is a `Map[String, String]`, so all functions of `std.map` work with it.

| Function | Result |
| --- | --- |
| `load_json(path)` | The entries of a file with one JSON object |
| `from_json(text)` | The same for a text, such as one of `Dir.read_text` |
| `load_env_prefix(prefix)` | The variables of the environment whose names begin with `prefix`, without it. Large and small letters are different. |
| `require(config, key)` | The value, or the error `MissingKey` |
| `get_or_default(config, key, fallback)` | The value, or `fallback` |

- Each value in the JSON has to be a text: `{"port": "8080"}`, not `{"port": 8080}`. A number, a list or an object inside is the error `InvalidValue`.
- The package has no order of its own between the file and the environment. The program puts one over the other, as above.

| Error | Meaning |
| --- | --- |
| `FileNotFound`, `PermissionDenied`, `Io` | The file cannot be read |
| `InvalidJson` | The text is not JSON |
| `InvalidValue` | The JSON is not an object whose values are all texts |
| `InvalidInput` | The path is not valid, or a name is there twice |
| `MissingKey` | `require` did not find the name |

For a file with numbers, lists and objects, a struct of the program with `#[derive(Deserialize)]` fits better: `Settings::from_json(parse(text)?)` with `std.json`.

## Work on the package

`./ci.sh` checks the format, the types, the tests, the examples and the memory. `LIYANA=<path> ./ci.sh` uses another compiler.

- The package is written in Liyana. It has no intrinsic function and no C code.
- When it needs something that only the compiler or `std` can give, the general feature gets an issue in the compiler repository.

## License

Apache License 2.0 ([LICENSE-APACHE](LICENSE-APACHE)) or MIT license ([LICENSE-MIT](LICENSE-MIT)), as you choose.
