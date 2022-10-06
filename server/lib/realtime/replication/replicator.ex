defmodule Realtime.Replication.Replicator do
  @moduledoc false
  import Ecto.Query

  require Logger

  alias Realtime.Adapters.Changes.{
    NewRecord,
    UpdatedRecord
  }

  alias Realtime.Replication.{MainOrder, Repo, Trade}

  def replicate(changes) when is_list(changes) do
    changes
    |> Enum.with_index()
    |> Enum.reduce(Ecto.Multi.new(), fn {change, idx}, multi ->
      replicate(multi, idx, change)
    end)
    |> Repo.transaction()
  end

  def replicate(multi, idx, %NewRecord{table: table, record: record}) do
    %mod{} = struct = get_schema_struct(table)
    Ecto.Multi.insert(multi, {:insert, idx}, mod.changeset(struct, record))
  end

  def replicate(multi, idx, %UpdatedRecord{
        table: table,
        old_record: old_record,
        record: %{"id" => id} = record
      }) do
    %mod{} = struct = get_schema_struct(table)

    data_changes =
      record
      |> MapSet.new()
      |> MapSet.difference(MapSet.new(old_record))
      |> keys_to_atoms(%{})

    query = where(mod, id: ^id)
    ecto_multi_key = "data:#{idx}"

    multi
    |> Ecto.Multi.one(ecto_multi_key, query)
    |> Ecto.Multi.merge(fn %{^ecto_multi_key => data} ->
      case data do
        nil ->
          Ecto.Multi.insert(Ecto.Multi.new(), {:insert, idx}, mod.changeset(struct, record))

        existing_record ->
          Ecto.Multi.update(
            Ecto.Multi.new(),
            {:update, idx},
            mod.changeset(existing_record, data_changes)
          )
      end
    end)
  end

  # ignore another events
  def replicate(_multi, _idx, _record) do
    Logger.info("Event ignored")
    Ecto.Multi.new()
  end

  defp get_schema_struct("main_orders"), do: %MainOrder{}
  defp get_schema_struct("trades"), do: %Trade{}
  defp get_schema_struct(_table), do: raise("unknown table")

  defp keys_to_atoms(record, into \\ []) do
    for {key, val} <- record, into: into, do: {String.to_existing_atom(key), val}
  end
end
