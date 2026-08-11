defmodule XssSendRespWeb.MyController do
  use XssSendRespWeb, :controller

  def false_positive(conn, params) do
    conn
    |> put_resp_header("content-type", "application/json")
    |> send_resp(200, Jason.encode!(%{name: params["name"]}))
  end

  def true_negative(conn, params) do
    conn
    |> put_resp_content_type("application/json")
    |> send_resp(200, Jason.encode!(%{name: params["name"]}))
  end
end
