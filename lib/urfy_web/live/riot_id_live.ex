defmodule UrfyWeb.RiotIdLive do
  use UrfyWeb, :live_view

  alias Urfy.Users

  def render(assigns) do
    ~H"""
    <.header class="text-center">
      Riot Settings
      <:subtitle>Set your Riot credentials</:subtitle>
    </.header>

    <div class="space-y-12 divide-y">
      <div>
        <.simple_form for={@form} id="id_form" phx-submit="save" phx-change="validate">
          <.input field={@form[:riot_id_game_name]} type="text" label="Riot Id" required />
          <:actions>
            <.button phx-disable-with="Changing...">Change Riot Id</.button>
          </:actions>
        </.simple_form>
      </div>
    </div>
    """
  end

  def mount(_params, _session, socket) do
    IO.inspect(socket, label: "socket")

    {:ok,
     assign(socket,
       form: to_form(Users.change_user_riot_id_game_name(socket.assigns.current_user))
     )}
  end

  # def handle_event("update_riot_id", params, socket) do
  #   IO.inspect(params, label: "params")
  #   IO.inspect(socket, label: "socket")

  #   {:noreply, socket}
  # end

  # def handle_event("validate_riot_id", params, socket) do
  #   %{"user" => user_params} = params

  #   riot_id_game_name_form =
  #     socket.assigns.current_user
  #     |> Users.change_user_riot_id_game_name(user_params)
  #     |> Map.put(:action, :validate)
  #     |> to_form()

  #   {:noreply,
  #    assign(socket,
  #      riot_id_game_name_form: riot_id_game_name_form,
  #      riot_id_game_name: user_params.riot_id_game_name
  #    )}
  # end
  def handle_event("validate", %{"user" => params}, socket) do
    form =
      socket.assigns.current_user
      |> Users.change_user_riot_id_game_name(params)
      |> to_form(action: :validate)

    {:noreply, assign(socket, form: form)}
  end

  def handle_event("save", %{"user" => user_params}, socket) do
    case Users.update_user_riot_id_game_name(socket.assigns.current_user, user_params) do
      {:ok, _user} ->
        {:noreply,
         socket
         |> put_flash(:info, "riot id updated")
         |> redirect(to: ~p"/")}

      {:error, %Ecto.Changeset{} = changeset} ->
        {:noreply, assign(socket, form: to_form(changeset))}
    end
  end
end
