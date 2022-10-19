defmodule Realtime.Replication.PendingEvent do
  @moduledoc false

  use Ecto.Schema

  import Ecto.Changeset

  @type t :: %__MODULE__{}

  @primary_key {:id, Ecto.UUID, autogenerate: false}
  @timestamps_opts [type: :utc_datetime_usec]

  schema "pending_events" do
    field(:main_order_id, Ecto.UUID)
    field(:message_type, :string)
    field(:event, :map)
    field(:context, :map, default: %{})
    field(:pending_ids, {:array, :string})
    field(:hlc_timestamp, :binary)

    timestamps()
  end

  @doc false
  def changeset(pending_event, attrs) do
    pending_event
    |> cast(attrs, [
      :id,
      :main_order_id,
      :context,
      :message_type,
      :event,
      :pending_ids,
      :inserted_at,
      :updated_at,
      :hlc_timestamp
    ])
    |> validate_required([
      :id,
      :main_order_id,
      :message_type,
      :event,
      :context,
      :pending_ids,
      :inserted_at,
      :updated_at,
      :hlc_timestamp
    ])
  end
end
