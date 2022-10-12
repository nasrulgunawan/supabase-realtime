defmodule Tai.Orders.OrderRepo.Migrations.AddVenueAndVenueOrderIdIndex do
  use Ecto.Migration

  def change do
    # Used to lookup the order by venue + venue_order_id
    create index(:orders, [:venue, :venue_order_id])
  end
end
