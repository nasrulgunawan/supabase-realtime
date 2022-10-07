defmodule Realtime.Replication.Replicator do
  @moduledoc """
    Replicate data from write DB to Read DB
  """

  import Ecto.Query

  require Logger

  alias Realtime.Adapters.Changes.{
    NewRecord,
    UpdatedRecord
  }

  alias Realtime.Replication.{MainOrder, Repo, Trade}

  @supported_tables ~w[main_orders trades]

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
    Ecto.Multi.insert(multi, {:insert, idx}, changeset(table, record))
  end

  defp do_replicate(
         multi,
         idx,
         %UpdatedRecord{
           old_record: old_record,
           record: record
         } = update_record
       ) do
    data_changes =
      record
      |> MapSet.new()
      |> MapSet.difference(MapSet.new(old_record))
      |> keys_to_atoms()

    do_update(multi, idx, update_record, data_changes)
  end

  # ignore another events
  defp do_replicate(multi, _idx, _record), do: multi

  defp do_update(multi, _idx, _update_record, []), do: multi

  defp do_update(multi, idx, %{table: table, record: %{"id" => id} = record}, data_changes) do
    %mod{} = get_schema_struct(table)
    query = where(mod, id: ^id)
    update_result_key = "update:#{idx}"

    multi
    |> Ecto.Multi.update_all(update_result_key, query, set: data_changes)
    |> Ecto.Multi.run(
      {:insert_or_update, idx},
      fn _repo, %{^update_result_key => update_result} ->
        do_insert_or_update(table, record, update_result)
      end
    )
  end

  defp do_insert_or_update(table, record, {0, _data}) do
    table
    |> changeset(record)
    |> Repo.insert()
  end

  defp do_insert_or_update(_table, record, _update_result) do
    {:ok, record}
  end

  defp changeset(table, changes) do
    %mod{} = struct = get_schema_struct(table)
    mod.changeset(struct, changes)
  end

  defp get_schema_struct("main_orders"), do: %MainOrder{}
  defp get_schema_struct("trades"), do: %Trade{}
  defp get_schema_struct(_table), do: raise("unknown table")

  defp keys_to_atoms(record) do
    for {key, val} <- record, into: [], do: {String.to_existing_atom(key), val}
  end
end
