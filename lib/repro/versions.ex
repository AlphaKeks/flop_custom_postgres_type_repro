defmodule Repro.Versions do
  def paginate_versions(params) do
    Repro.Versions.Version
    |> Flop.validate_and_run!(params, for: Repro.Versions.Version, repo: Repro.Repo)
  end
end
