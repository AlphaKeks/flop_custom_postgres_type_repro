import Config

config :repro, :ecto_repos, [
  Repro.Repo
]

config :repro, Repro.Repo, types: Repro.PostgrexTypes
