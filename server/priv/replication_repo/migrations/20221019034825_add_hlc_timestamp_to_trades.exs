defmodule Coinbit.TradingApi.Repo.Migrations.AddHlcTimestampToTrades do
  use Ecto.Migration

  def change do
    alter table("trades") do
      add(:hlc_timestamp, :binary)
    end

    EctoHLClock.Migration.create_hlc_constraint(:trades, :hlc_timestamp)
  end
end
