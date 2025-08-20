defmodule RpsWeb.PageController do
  use RpsWeb, :controller

  def home(conn, _params) do
    render(conn, :home)
  end
end
