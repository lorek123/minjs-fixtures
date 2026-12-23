# Minified JavaScript fixtures with expected purls

147 minified files from 134 npm packages, each with the purl it should resolve to. Made for [cdxgen#723](https://github.com/cdxgen/cdxgen/issues/723).

- `expected.tsv`: purl, path inside the npm package, SHA-256
- `fetch.sh`: downloads the files from npm into `fixtures/` and checks each SHA-256. It also adds two banners that name no package.
- `check.sh`: scans `fixtures/` with cdxgen 13.11.0 and compares. Set `CDXGEN` to test another build.
- `results.txt`: output for cdxgen 13.11.0. "In the banner" means in the first 600 characters of the file.
- `results-patched.txt`: output for cdxgen `918a3f7` with the patch
- `parseMinJs.patch`: a small change against cdxgen `918a3f7`, not a full fix. It is derived from cdxgen (Apache-2.0).

```shell
./fetch.sh && ./check.sh
```

The files themselves are not in the repository, because each has its own license.

The expected purl is the package the file was published in. Five files have an older version in their banner than in their `package.json`: `hammerjs`, `corejs-typeahead`, `perfect-scrollbar`, `picturefill` and `wowjs`.
