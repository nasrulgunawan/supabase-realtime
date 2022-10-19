defmodule Realtime.Replication.Replicator do
  @moduledoc """
    Replicate data from write DB to Read DB
  """

  import Ecto.Query

  alias Realtime.Adapters.Changes.{
    NewRecord,
    UpdatedRecord
  }

  alias Realtime.Replication.Repo

  alias Realtime.Replication.{
    MainOrder,
    MainOrderEvent,
    Order,
    OrderTransition,
    FailedOrderTransition,
    PendingEvent,
    Trade
  }

  @supported_tables ~w[
    main_orders
    main_order_events
    orders
    order_transitions
    failed_order_transitions
    pending_events
    trades
  ]

  def replicate(changes) when is_list(changes) do
    changes
    |> Enum.filter(fn %{table: table} -> table in @supported_tables end)
    |> Enum.with_index()
    |> Enum.reduce(Ecto.Multi.new(), fn {change, idx}, multi ->
      do_replicate(multi, idx, change)
    end)
    |> Repo.transaction()
  end

  defp do_replicate(multi, idx, %NewRecord{table: table, record: record}) do
    Ecto.Multi.insert(multi, {:insert, idx}, changeset(table, record), on_conflict: :nothing)
  end

  defp do_replicate(
         multi,
         idx,
         %UpdatedRecord{
           old_record: old_record,
           record: record
         } = updated_record
       ) do
    data_changes =
      record
      |> MapSet.new()
      |> MapSet.difference(MapSet.new(old_record))
      |> keys_to_atoms()

    do_update(multi, idx, updated_record, data_changes)
  end

  # ignore another events
  defp do_replicate(multi, _idx, _record), do: multi

  defp do_update(multi, _idx, _updated_record, []), do: multi

  defp do_update(multi, idx, %UpdatedRecord{table: table, record: record}, data_changes) do
    %mod{} = get_schema_struct(table)
    update_result_key = {:update, idx}
    query = query_by_primary_key(mod, record)

    multi
    |> Ecto.Multi.update_all(update_result_key, query, set: data_changes)
    |> Ecto.Multi.run(
      {:insert_or_update, idx},
      fn _repo, %{^update_result_key => update_result} ->
        do_insert_or_update(table, record, update_result)
      end
    )
  end

  defp query_by_primary_key(schema, %{"id" => id, "hlc_timestamp" => hlc_timestamp}) do
    where(schema, [d], d.id == ^id and d.hlc_timestamp < ^hlc_timestamp)
  end

  defp query_by_primary_key(schema, %{"client_id" => client_id, "hlc_timestamp" => hlc_timestamp}) do
    where(schema, [d], d.client_id == ^client_id and d.hlc_timestamp < ^hlc_timestamp)
  end

  defp do_insert_or_update(table, record, {0, _data}) do
    table
    |> changeset(record)
    |> Repo.insert(on_conflict: :nothing)
  end

  defp do_insert_or_update(_table, record, _update_result) do
    {:ok, record}
  end

  defp changeset(table, changes) do
    %mod{} = struct = get_schema_struct(table)
    mod.changeset(struct, changes)
  end

  defp get_schema_struct("main_orders"), do: %MainOrder{}
  defp get_schema_struct("orders"), do: %Order{}
  defp get_schema_struct("order_transitions"), do: %OrderTransition{}
  defp get_schema_struct("failed_order_transitions"), do: %FailedOrderTransition{}
  defp get_schema_struct("pending_events"), do: %PendingEvent{}
  defp get_schema_struct("main_order_events"), do: %MainOrderEvent{}
  defp get_schema_struct("trades"), do: %Trade{}
  defp get_schema_struct(_table), do: raise("unknown table")

  defp keys_to_atoms(record) do
    for {key, val} <- record, into: [], do: {String.to_existing_atom(key), val}
  end
end
