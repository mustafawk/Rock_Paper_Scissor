defmodule RpsWeb.RpsLive do
  use RpsWeb, :live_view

  def mount(_params, _session, socket) do
    {:ok, assign(socket, :game_state, %{
      player1: nil,
      player2: nil,
      winner: nil,
      turn: :p1
    })}
  end

  def render(assigns) do
    ~H"""
    <div class="flex flex-col items-center justify-center h-screen bg-gray-800">
      <h1 class="text-center text-4xl"> Rock Paper Scissors </h1>

      <div class="flex space-x-4 justify-center mt-4 distance-y-4">
       <button phx-click="rock" class="bg-gray-500 text-white px-4 py-4 rounded-xl hover:bg-gray-600">
        <img src={~p"/images/Rock.png"} alt="Rock" class="w-10 h-10" /></button>
       <button phx-click="paper" class="bg-gray-500 text-white px-4 py-2 rounded-xl hover:bg-gray-600">
        <img src={~p"/images/Paper.png"} alt="Paper" class="w-10 h-10" /></button>
       <button phx-click="scissor" class="bg-gray-500 text-white px-4 py-2 rounded-xl hover:bg-gray-600">
        <img src={~p"/images/Scissors.png"} alt="Scissors" class="w-10 h-10" /></button>
      </div>

      <div class="mt-4">
        <%= cond do %>
          <% @game_state.turn == :p1 -> %>
            <p class="text-blue-500">Player 1 Turn</p>
          <% @game_state.turn == :p2 -> %>
            <p class="text-orange-500">Player 2 Turn</p>
          <% @game_state.turn == :p3 -> %>
            <p class="text-green-500 font-bold"><%= @game_state.winner || "Error" %></p>
        <%end %>
      </div>
      <button phx-click="reset" class="mt-4 bg-red-500 text-white px-8 py-2 rounded-xl hover:bg-red-600">
        ⟳ Reset Game
      </button>
    </div>

    """
  end

  def handle_event(choice,_, socket) when choice in ["rock", "paper", "scissor"] do
    case socket.assigns.game_state.turn do
      :p1 ->
        new_state = %{
          player1: choice,
          player2: nil,
          winner: nil,
          turn: :p2
        }
        {:noreply, assign(socket, game_state: new_state)}

      :p2 ->
        winner = determine_winner(socket.assigns.game_state.player1, choice)
        new_state = %{
          player1: socket.assigns.game_state.player1,
          player2: choice,
          winner: winner,
          turn: :p3
        }
        {:noreply, assign(socket, game_state: new_state)}
      :p3 ->
        new_state = %{
          player1: nil,
          player2: nil,
          winner: nil,
          turn: :p1
        }
        {:noreply, assign(socket, game_state: new_state)}
    end

  end

  def handle_event("reset", _, socket) do
    new_state = %{
      player1: nil,
      player2: nil,
      winner: nil,
      turn: :p1
    }
    {:noreply, assign(socket, game_state: new_state)}
  end

  defp determine_winner(p1,p2) do
    cond do
      p1 == p2 -> "It's a tie 🤝"
      (p1 == "rock" and p2 == "scissor") or
      (p1 == "paper" and p2 == "rock") or
      (p1 == "scissor" and p2 == "paper") -> "Player 1 wins 🎉"
      true -> "Player 2 wins 🎉"
    end
  end
end
