defmodule Tai.Orders.OrderRepo.Migrations.AddMainOrderIdToOrders do
  use Ecto.Migration

  def change do
    alter table(:orders) do
      add(:main_order_id, :uuid)
    end

    create index(:orders, [:main_order_id])
  end
end
