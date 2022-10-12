defmodule Realtime.Replication.Repo.Migrations.CreateMainOrdersTable do
  use Ecto.Migration

  def change do
    create table(:main_orders, primary_key: false) do
      add(:id, :uuid, null: false, primary_key: true)
      add(:client_token, :string, null: false)
      add(:account_id, :string, null: false)
      add(:credential_id, :binary)
      add(:product_symbol, :string, null: false)
      add(:side, :string, null: false)
      add(:time_in_force, :string, null: false)

      add(:limit_price, :decimal)
      add(:limit_qty, :decimal)
      add(:limit_amount, :decimal)
      add(:minimum_qty, :decimal)
      add(:visible_qty, :decimal)

      add(:cumulative_qty, :decimal, default: 0)
      add(:cumulative_amount, :decimal, default: 0)

      add(:trigger_price, :decimal)
      add(:trailing_distance_type, :string, size: 1)
      add(:trailing_distance_price, :decimal)
      add(:trailing_distance_step, :decimal)

      add(:type, :string, null: false)
      add(:limit_by, :string, null: false)
      add(:status, :string, null: false)
      add(:closed, :boolean)

      add(:accepted_at, :bigint, null: false)

      # For storing and tracking tokens used for modify and replace
      add(:replacement_token, :string)
      add(:modify_tokens, {:array, :string})
      add(:replacement_id, :uuid)
      # For creating next sequence number of events
      add(:version, :integer)

      timestamps([type: :utc_datetime_usec])
    end

    create index(:main_orders, [:account_id, :client_token])
  end
end
