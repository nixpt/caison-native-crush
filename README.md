# caison-native-crush

A native [CAISON](../caison/SPEC.md) parser written in pure Crush, packaged as a
capsule. Zero capabilities: standard library only.

It parses CAISON into native Crush values (maps, arrays, strings, floats, bools,
null) and projects to JSON with `json.stringify`.

## API

```crush
import caison_native { parse, parse_all }

let doc = parse(fs.read("card.caison"))["value"]   // {"version": "1.0", "value": <projection>}
let docs = parse_all(text)                          // one entry per document
```

- `parse(text)` -> `{version, value}`: the first document plus its `@caison` version.
- `parse_all(text)` -> an array of `{version, value}`.

## Supported

- comments, blank lines, `@caison("1.0")` / `@caison { version: "1.0" }` (and the
  deprecated `@cson`)
- objects, arrays, trailing commas, strings with escapes, booleans, `null`, numbers
  (all CAISON numbers are IEEE-754 doubles)
- sections `[name]` (sugar for a nested object), nested sections reusing a scope
- semantic keys `~"intent text"`, confidence `~0.8`, annotations
  `@name(args) { k: "v" }` (including pending annotations before a pair), and
  `@synthesize("description")`
- the SPEC section 6 JSON projection: a node with metadata becomes
  `{$value, $confidence?, $annotations?}`; `$`-prefixed bare keys are rejected

## Tests

```sh
./run-tests.sh
```

Runs the language-neutral conformance corpus of the CAISON repo
(`CAISON_REPO=`, default `../caison`) -- every valid vector must project to its
`.expected.json`, every invalid one must be rejected with the substring in its
`.error` file -- then `crush-pkg check`.
