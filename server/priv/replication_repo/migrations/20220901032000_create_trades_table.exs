defmodule Realtime.Replication.Repo.Migrations.CreateTradesTable do
  use Ecto.Migration

  def change do
    create table(:trades, primary_key: false) do
      add(:id, :uuid, null: false, primary_key: true)
      add(:account_id, :string, null: false)
      add(:main_order_id, :uuid, null: false)
      add(:product_symbol, :string, null: false)
      add(:execution_id, :string)
      add(:venue_price, :decimal)
      add(:venue_qty, :decimal)
      add(:venue_fee, :decimal)
      add(:venue_fee_asset, :string)
      add(:timestamp, :bigint)
      add(:liquidity_flag, :string)
      add(:close_order, :boolean)
      add(:venue_id, :string)
      add(:venue_client_id, :uuid)
      add(:venue_order_id, :string)
      add(:qty, :decimal)
      add(:price, :decimal)
      add(:amount, :decimal)
      add(:fee, :decimal)
      add(:fee_asset, :string)
      add(:tax, :decimal)
      add(:tax_asset, :string)

      timestamps([type: :utc_datetime_usec])
    end

    create index(:trades, :account_id)
    create index(:trades, :main_order_id)
  end
end
