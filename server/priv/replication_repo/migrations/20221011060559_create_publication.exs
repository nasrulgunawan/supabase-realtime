defmodule Realtime.Replication.Repo.Migrations.CreatePublication do
  use Ecto.Migration

  def change do
    execute """
      CREATE PUBLICATION supabase_realtime
      FOR TABLE main_orders, main_order_events, failed_order_transitions, order_transitions, orders, pending_events, trades
      WITH (publish = 'insert, update');
    """
  end
end
