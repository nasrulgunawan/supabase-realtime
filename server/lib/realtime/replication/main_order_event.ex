defmodule Realtime.Replication.MainOrderEvent do
  @moduledoc false

  use Ecto.Schema

  import Ecto.Changeset

  @type t :: %__MODULE__{}

  @primary_key {:id, Ecto.UUID, autogenerate: false}
  @timestamps_opts [type: :utc_datetime_usec]

  schema "main_order_events" do
    field(:main_order_id, Ecto.UUID)
    field(:message_type, :string)
    field(:event, :map)
    field(:context, :map, default: %{})
    field(:sequence_number, :integer, default: 1)
    field(:hlc_timestamp, :binary)

    timestamps()
  end

  @doc false
  def changeset(main_order_event, attrs) do
    main_order_event
    |> cast(attrs, [
      :id,
      :main_order_id,
      :context,
      :message_type,
      :event,
      :sequence_number,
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
      :sequence_number,
      :inserted_at,
      :updated_at,
      :hlc_timestamp
    ])
  end
end
