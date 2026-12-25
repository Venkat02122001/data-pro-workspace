# secrets/

Real credential and connection files live here. **Everything in this folder except this README is gitignored.**

Typical contents:
- `connections.toml` (from `config/connections.toml.example`)
- `profiles.yml` (from `config/profiles.yml.example`, with `DBT_PROFILES_DIR` set to this folder)
- `rsa_key.p8` (key-pair auth private key)
- Service-account JSON files

Rules:
- Prefer the company secret manager or OS keychain. Use this folder only when a tool needs a file.
- Agents must never read, print or copy values from here. They may only check that a file exists.
- Never sync this folder to cloud drives or chat. Rotate anything that leaks.
