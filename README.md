Steps to reproduce:

1. Create a PostgreSQL database with the [`pg-semver`] extension.
2. Set `DATABASE_URL` in your environment accordingly.
3. `mix do ecto.setup + run priv/repo/seeds.exs`
4. `iex -S mix run`
5. `Repro.repro()`

[`pg-semver`]: https://github.com/theory/pg-semver
