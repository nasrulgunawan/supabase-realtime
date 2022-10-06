defmodule Realtime.RLS.Repo.Migrations.CreatePublicationsForMainOrdersAndTradesTable do
  use Ecto.Migration

  def change do
    execute """
      CREATE PUBLICATION supabase_realtime FOR TABLE main_orders, trades
      WITH (publish = 'insert', publish = 'update');
    """
  end
end
