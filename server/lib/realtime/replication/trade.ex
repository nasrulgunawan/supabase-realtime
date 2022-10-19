defmodule Realtime.Replication.Trade do
  @moduledoc false

  use Ecto.Schema
  import Ecto.Changeset

  @type id :: Ecto.UUID.t()
  @type t :: %__MODULE__{}

  @required_fields ~w[
    id
    account_id
    main_order_id
    product_symbol
    execution_id
    venue_amount
    venue_price
    venue_qty
    venue_fee
    venue_fee_asset
    timestamp
    liquidity_flag
    close_order
    venue_id
    venue_client_id
    venue_order_id
    qty
    price
    amount
    fee
    fee_asset
    tax
    tax_asset
    inserted_at
    updated_at
    hlc_timestamp
  ]a

  @primary_key {:id, Ecto.UUID, autogenerate: true}
  @timestamps_opts [type: :utc_datetime_usec]

  schema "trades" do
    field(:account_id, :string)
    field(:main_order_id, Ecto.UUID)
    field(:product_symbol, :string)
    field(:execution_id, :string)
    field(:venue_amount, :decimal)
    field(:venue_price, :decimal)
    field(:venue_qty, :decimal)
    field(:venue_fee, :decimal)
    field(:venue_fee_asset, :string)
    field(:timestamp, :integer)
    field(:liquidity_flag, :string)
    field(:close_order, :boolean)
    field(:venue_id, :string)
    field(:venue_client_id, Ecto.UUID)
    field(:venue_order_id, :string)
    field(:qty, :decimal)
    field(:price, :decimal)
    field(:amount, :decimal)
    field(:fee, :decimal)
    field(:fee_asset, :string)
    field(:tax, :decimal)
    field(:tax_asset, :string)
    field(:hlc_timestamp, :binary)

    timestamps()
  end

  def changeset(order, attrs) do
    order
    |> cast(attrs, @required_fields)
    |> validate_required(@required_fields)
    |> unique_constraint(:id, name: :trades_pkey)
    |> unique_constraint(:id, name: :trades_id_index)
    |> foreign_key_constraint(:main_order_id)
  end
end
