defmodule Realtime.RLS.Repo.Migrations.SetReplicaIdentityForMainOrdersAndTrades do
  use Ecto.Migration

  def change do
    execute "ALTER TABLE main_orders REPLICA IDENTITY FULL;"
    execute "ALTER TABLE trades REPLICA IDENTITY FULL;"
  end
end
