defmodule Realtime.Replication.MainOrder do
  @moduledoc false

  use Ecto.Schema
  import Ecto.Changeset

  @type id :: Ecto.ULID.t()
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
    modify_tokens
    trades_count
  ]a

  @pending_statuses ~w[
    cancel_pending
    modify_pending
    replace_pending
  ]a

  @fields @required_fields ++ @optional_fields

  @primary_key {:id, Ecto.ULID, autogenerate: false}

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
    field(:replacement_id, Ecto.ULID)
    field(:trades_count, :integer, default: 0)

    has_many(:trades, Realtime.Replication.Trade)

    timestamps()
  end

  @doc false
  def changeset(order, attrs) do
    order
    |> cast(attrs, @fields)
    |> validate_required(@required_fields)
  end

  def pending_statuses, do: @pending_statuses
end
