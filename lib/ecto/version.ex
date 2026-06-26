defmodule Ecto.Version do
  use Ecto.Type

  @type t :: Version.t()
  @type raw :: String.t()

  @impl Ecto.Type
  def type, do: :binary

  @impl Ecto.Type
  def cast(%Version{} = version), do: {:ok, version}

  @impl Ecto.Type
  def cast(term) when is_binary(term), do: Version.parse(term)

  @impl Ecto.Type
  def cast(_term), do: :error

  @impl Ecto.Type
  def load(%Version{} = version), do: {:ok, version}

  @impl Ecto.Type
  def load(_term), do: :error

  @impl Ecto.Type
  def dump(%Version{} = version), do: {:ok, version}

  @impl Ecto.Type
  def dump(_term), do: :error
end
