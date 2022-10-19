defmodule Realtime.Replication.MainOrder do
  @moduledoc false

  use Ecto.Schema
  import Ecto.Changeset

  @type id :: Ecto.UUID.t()
  @type client_token :: String.t()
  @type status :: atom
  @type side :: atom
  @type type :: atom
  @type limit_by :: atom
  @type time_in_force :: atom
  @type t :: %__MODULE__{}

  @status ~w[
    accepted
    open
    rejected
    partially_filled
    filled
    cancel_pending
    canceled
    modify_pending
    modified
    replace_pending
    replaced
  ]a

  @time_in_force ~w[gtc ioc]a
  @side ~w[buy sell]a
  @order_type ~w[limit market]a
  @limit_by ~w[qty amount]a

  @required_fields ~w[
    id
    client_token
    account_id
    product_symbol
    type
    time_in_force
    limit_qty
    minimum_qty
    limit_price
    side
    status
    limit_by
    accepted_at
    inserted_at
    updated_at
    hlc_timestamp
  ]a

  @optional_fields ~w[
    credential_id
    visible_qty
    limit_amount
    cumulative_qty
    trigger_price
    trailing_distance_type
    trailing_distance_price
    trailing_distance_step
    closed
    version
    replacement_token
    replacement_id
    modify_tokens
    trades_count
  ]a

  @fields @required_fields ++ @optional_fields

  @primary_key {:id, Ecto.UUID, autogenerate: false}
  @timestamps_opts [type: :utc_datetime_usec]

  schema "main_orders" do
    field(:client_token, :string)
    field(:account_id, :string)
    field(:credential_id, :binary)
    field(:product_symbol, :string)
    field(:type, Ecto.Enum, values: @order_type)
    field(:time_in_force, Ecto.Enum, values: @time_in_force)

    field(:limit_qty, :decimal)
    field(:limit_price, :decimal)
    field(:limit_amount, :decimal)
    field(:minimum_qty, :decimal)
    field(:visible_qty, :decimal)

    field(:cumulative_qty, :decimal)
    field(:cumulative_amount, :decimal)

    field(:trigger_price, :decimal)
    field(:trailing_distance_type, :string)
    field(:trailing_distance_price, :decimal)
    field(:trailing_distance_step, :decimal)

    field(:side, Ecto.Enum, values: @side)
    field(:limit_by, Ecto.Enum, values: @limit_by)
    field(:status, Ecto.Enum, values: @status)
    field(:closed, :boolean, default: false)

    field(:version, :integer, default: 0)

    field(:accepted_at, :integer)
    field(:replacement_token, :string)
    field(:modify_tokens, {:array, :string})
    field(:replacement_id, Ecto.UUID)
    field(:trades_count, :integer, default: 0)
    field(:hlc_timestamp, :binary)

    timestamps()
  end

  def changeset(order, attrs) do
    order
    |> cast(attrs, @fields)
    |> validate_required(@required_fields)
  end
end
