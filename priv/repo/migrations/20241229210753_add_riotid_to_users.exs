defmodule Urfy.Repo.Migrations.AddRiotidToUsers do
  use Ecto.Migration

  def change do
    alter table(:users) do
      add :riot_id_game_name, :string
    end
  end
end
