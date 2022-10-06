defmodule Realtime.RLS.Repo.Migrations.SetWalLevelToLogical do
  use Ecto.Migration

  def change do
    execute "ALTER SYSTEM SET wal_level = logical;"
  end
end
