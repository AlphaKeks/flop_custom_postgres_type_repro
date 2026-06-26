Steps to reproduce:

1. Create a PostgreSQL database with the [`pg-semver`] extension.
2. Set `DATABASE_URL` in your environment accordingly.
3. `iex -S mix run`
4. `Repro.repro()`

[`pg-semver`]: https://github.com/theory/pg-semver
