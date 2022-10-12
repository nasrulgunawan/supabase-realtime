defmodule Realtime.Replication.OrderTransition do
  @moduledoc false

  use Ecto.Schema
  import Ecto.Changeset

  @type t :: %__MODULE__{}

  @primary_key {:id, Ecto.ULID, autogenerate: false}
  @timestamps_opts [type: :utc_datetime_usec]

  schema "order_transitions" do
    field(:order_client_id, Ecto.ULID)
    field(:transition, :map)

    timestamps()
  end

  @doc false
  def changeset(order_transition, attrs) do
    order_transition
    |> cast(attrs, [
      :id,
      :order_client_id,
      :transition,
      :inserted_at,
      :updated_at
    ])
    |> validate_required([
      :id,
      :order_client_id,
      :transition,
      :inserted_at,
      :updated_at
    ])
  end
end
