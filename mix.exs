defmodule Repro.MixUmbrella do
  use Mix.Project

  import Mix, only: [env: 0]

  def project do
    [
      app: :repro,
      version: "0.1.0",
      elixir: "~> 1.20",
      consolidate_protocols: env() != :dev,
      start_permanent: env() == :prod,
      aliases: aliases(),
      deps: deps()
    ]
  end

  def application do
    [
      extra_applications: [:logger],
      mod: {Repro, []}
    ]
  end

  defp aliases do
    [
      "ecto.setup": ["ecto.create", "ecto.migrate"]
    ]
  end

  defp deps do
    [
      {:ecto, "~> 3.0"},
      {:ecto_sql, "~> 3.0"},
      {:flop, "~> 0.26"},
      {:jason, "~> 1.0"},
      {:postgrex, ">= 0.0.0"}
    ]
  end
end
