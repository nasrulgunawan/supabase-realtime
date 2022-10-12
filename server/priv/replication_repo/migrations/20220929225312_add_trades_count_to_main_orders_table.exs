defmodule Realtime.Replication.Repo.Migrations.AddTradesCountToMainOrdersTable do
  use Ecto.Migration

  def change do
    alter table(:main_orders) do
      add(:trades_count, :integer, default: 0)
    end
  end
end
