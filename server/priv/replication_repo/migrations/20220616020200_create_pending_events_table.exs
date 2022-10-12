defmodule Realtime.Replication.Repo.Migrations.CreatePendingEventsTable do
  use Ecto.Migration

  def change do
    create table(:pending_events, primary_key: false) do
      add(:id, :uuid, null: false, primary_key: true)
      add(:main_order_id, :uuid, null: false)
      add(:message_type, :string, null: false)
      add(:event, :map, null: false)
      add(:context, :map, null: false)
      add(:pending_ids, {:array, :string})

      timestamps([type: :utc_datetime_usec])
    end

    create index(:pending_events, :main_order_id)
  end
end
