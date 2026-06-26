defmodule Repro do
  use Application

  def repro do
    {_, %{end_cursor: end_cursor}} = Repro.Versions.paginate_versions(%{"first" => 1})
    Repro.Versions.paginate_versions(%{"first" => 1, "after" => end_cursor})
  end

  @impl true
  def start(_type, _args) do
    children = [
      Repro.Repo
    ]

    Supervisor.start_link(children, strategy: :one_for_one, name: Repro.Supervisor)
  end
end
