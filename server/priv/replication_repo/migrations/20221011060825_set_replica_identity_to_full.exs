defmodule Realtime.Replication.Repo.Migrations.SetReplicaIdentityToFull do
  use Ecto.Migration

  def change do
    execute "ALTER TABLE main_orders REPLICA IDENTITY FULL;"
    execute "ALTER TABLE main_order_events REPLICA IDENTITY FULL;"
    execute "ALTER TABLE failed_order_transitions REPLICA IDENTITY FULL;"
    execute "ALTER TABLE order_transitions REPLICA IDENTITY FULL;"
    execute "ALTER TABLE orders REPLICA IDENTITY FULL;"
    execute "ALTER TABLE pending_events REPLICA IDENTITY FULL;"
    execute "ALTER TABLE trades REPLICA IDENTITY FULL;"
  end
end
