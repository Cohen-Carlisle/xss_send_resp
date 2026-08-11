defmodule XssSendRespWeb.Router do
  use XssSendRespWeb, :router

  pipeline :api do
    plug :accepts, ["json"]
  end

  scope "/api", XssSendRespWeb do
    pipe_through :api

    get "/false_positive", MyController, :false_positive
    get "/true_negative", MyController, :true_negative
  end
end
