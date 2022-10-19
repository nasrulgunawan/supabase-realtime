defmodule Realtime.Replication.FailedOrderTransition do
  @moduledoc false

  use Ecto.Schema
  import Ecto.Changeset

  @type t :: %__MODULE__{}

  @timestamps_opts [type: :utc_datetime_usec]

  schema "failed_order_transitions" do
    field(:order_client_id, Ecto.UUID)
    field(:type, :string)
    field(:error, EctoTerm)
    field(:hlc_timestamp, :binary)

    timestamps()
  end

  @doc false
  def changeset(failed_order_transition, attrs) do
    failed_order_transition
    |> cast(attrs, [:id, :order_client_id, :type, :error, :inserted_at, :updated_at, :hlc_timestamp])
    |> validate_required([:order_client_id, :error, :inserted_at, :updated_at,  :hlc_timestamp])
  end
end
