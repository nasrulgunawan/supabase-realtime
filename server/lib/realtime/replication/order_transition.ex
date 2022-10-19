defmodule Realtime.Replication.OrderTransition do
  @moduledoc false

  use Ecto.Schema
  import Ecto.Changeset

  @type t :: %__MODULE__{}

  @primary_key {:id, Ecto.UUID, autogenerate: false}
  @timestamps_opts [type: :utc_datetime_usec]

  schema "order_transitions" do
    field(:order_client_id, Ecto.UUID)
    field(:transition, :map)
    field(:hlc_timestamp, :binary)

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
      :updated_at,
      :hlc_timestamp
    ])
    |> validate_required([
      :id,
      :order_client_id,
      :transition,
      :inserted_at,
      :updated_at,
      :hlc_timestamp
    ])
  end
end
