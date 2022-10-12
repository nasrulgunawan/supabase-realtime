defmodule Realtime.Release do
  @app :realtime

  def migrate(type \\ :default) do
    load_app()
    do_migrate(type)
  end

  defp do_migrate(:default) do
    {:ok, _, _} =
      Ecto.Migrator.with_repo(Realtime.Replication.Repo, &Ecto.Migrator.run(&1, :up, all: true))
  end

  defp do_migrate(:realtime) do
    for repo <- repos() do
      {:ok, _, _} =
        Ecto.Migrator.with_repo(repo, &Ecto.Migrator.run(&1, :up, all: true, prefix: "realtime"))
    end
  end

  defp repos do
    Application.fetch_env!(@app, :ecto_repos)
  end

  defp load_app do
    Application.ensure_all_started(:ssl)
    Application.load(@app)
  end
end
