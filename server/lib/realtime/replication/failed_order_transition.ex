defmodule Realtime.Replication.FailedOrderTransition do
  @moduledoc false

  use Ecto.Schema
  import Ecto.Changeset

  @type t :: %__MODULE__{}

  @timestamps_opts [type: :utc_datetime_usec]

  schema "failed_order_transitions" do
    field(:order_client_id, Ecto.ULID)
    field(:type, :string)
    field(:error, EctoTerm)

    timestamps()
  end

  @doc false
  def changeset(failed_order_transition, attrs) do
    failed_order_transition
    |> cast(attrs, [:id, :order_client_id, :type, :error])
    |> validate_required([:order_client_id, :error])
  end
end
