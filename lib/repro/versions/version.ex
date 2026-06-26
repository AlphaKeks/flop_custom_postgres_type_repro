defmodule Repro.Versions.Version do
  use Ecto.Schema

  @primary_key {:version, Ecto.Version, []}

  @derive {Flop.Schema,
           filterable: [],
           sortable: [:version],
           default_order: %{order_by: [:version], order_directions: [:asc]},
           pagination_types: [:first, :last],
           default_pagination_type: :first}
  schema "versions" do
  end
end
