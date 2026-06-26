import Config

config :repro, Repro.Repo, url: System.fetch_env!("DATABASE_URL")
