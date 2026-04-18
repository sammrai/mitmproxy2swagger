# mitmproxy2swagger (XML fork)

Fork of [alufers/mitmproxy2swagger](https://github.com/alufers/mitmproxy2swagger) with XML response schema inference added. Use this when the target API returns XML and you want response bodies populated in the generated OpenAPI spec (upstream leaves them empty).

## Install

Via pip:

```bash
pip install "git+https://github.com/sammrai/mitmproxy2swagger.git@feat/xml-response-support"
```

Or as a Docker image (no local Python needed):

```bash
docker build -t m2s "https://github.com/sammrai/mitmproxy2swagger.git#feat/xml-response-support"
```

Then invoke via `docker run --rm -v "$PWD:/work" m2s ...` in place of the `mitmproxy2swagger` CLI.

## Usage

### Step 1 — Capture traffic

Run mitmproxy and save flows to `flows.mitm` while exercising the target app. See [mitmproxy docs](https://docs.mitmproxy.org/stable/).

### Step 2 — First pass (draft)

```bash
mitmproxy2swagger -i flows.mitm -o openapi.yaml -p https://api.example.com -f flow
```

Every detected endpoint appears under `x-path-templates` prefixed with `ignore:`.

### Step 3 — Select endpoints

Edit `openapi.yaml` and remove the `ignore:` prefix from endpoints to include. Quick way to un-ignore all templated paths:

```bash
sed -i -E '/\{id\}/ s/^- ignore:/- /' openapi.yaml
```

### Step 4 — Second pass (materialize schemas)

```bash
mitmproxy2swagger -i flows.mitm -o openapi.yaml -p https://api.example.com -f flow -s
```

Add `-e` to include response examples. Supported response content types: `application/json`, `application/msgpack`, `application/xml`.

## License

MIT (inherits from upstream)
