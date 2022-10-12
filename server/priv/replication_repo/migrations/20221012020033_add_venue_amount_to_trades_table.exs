defmodule Realtime.Replication.Repo.Migrations.AddVenueAmountToTradesTable do
  use Ecto.Migration

  def change do
    alter table(:trades) do
      add(:venue_amount, :decimal)
    end
  end
end
