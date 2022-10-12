defmodule Realtime.Replication.Repo.Migrations.CreateMainOrderEventsTable do
  use Ecto.Migration

  def change do
    create table(:main_order_events, primary_key: false) do
      add(:id, :uuid, null: false, primary_key: true)
      add(:main_order_id, :uuid, null: false)
      add(:message_type, :string, null: false)
      add(:event, :map, null: false)
      add(:context, :map, null: false)
      add(:sequence_number, :integer)

      timestamps([type: :utc_datetime_usec])
    end

    create index(:main_order_events, :main_order_id)
  end
end
