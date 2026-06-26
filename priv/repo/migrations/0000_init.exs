defmodule Repro.Repo.Migrations.Init do
  use Ecto.Migration

  def change do
    create table("versions", primary_key: [name: :version, type: :semver]) do
    end
  end
end
