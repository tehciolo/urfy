defmodule UrfyWeb.LobbyLive do
  use UrfyWeb, :live_view

  alias Urfy.Users

  def render(assigns) do
    ~H"""
    <.header class="text-center">
      Lobby
      <:subtitle>Let's get ready to rumble!</:subtitle>
    </.header>

    <main id="lobby-live" phx-hook="LobbyLive" class="space-y-12 divide-y">
      The content
    </main>
    """
  end

  def mount(_params, _session, socket) do
    {:ok, socket}
  end
end
