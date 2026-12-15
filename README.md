# caison-native-crush

A native [CAISON](https://github.com/nixpt/caison/blob/main/SPEC.md) parser written in pure Crush, packaged as a
capsule. Zero capabilities: standard library only.

It parses CAISON into native Crush values (maps, arrays, strings, floats, bools,
null) and projects to JSON with `json.stringify`.

## API

```crush
import caison_native { parse }

let doc = parse(fs.read("card.caison"))["value"]   // {"version": "1.0", "value": <projection>}
```

- `parse(text)` -> `{version, value}`: the document plus its `@caison` version.

The CAISON spec defines one document per text, so there is no multi-document API.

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

## License

MIT OR Apache-2.0, at your option. See LICENSE-MIT and LICENSE-APACHE.
