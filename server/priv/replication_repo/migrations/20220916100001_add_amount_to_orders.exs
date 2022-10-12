defmodule Tai.Orders.OrderRepo.Migrations.AddAmountToOrders do
  use Ecto.Migration

  def change do
    alter table(:orders) do
      add(:amount, :decimal)
    end
  end
end
