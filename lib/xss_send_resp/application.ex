defmodule XssSendResp.Application do
  # See https://elixir.hexdocs.pm/Application.html
  # for more information on OTP Applications
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    children = [
      XssSendRespWeb.Telemetry,
      {DNSCluster, query: Application.get_env(:xss_send_resp, :dns_cluster_query) || :ignore},
      {Phoenix.PubSub, name: XssSendResp.PubSub},
      # Start a worker by calling: XssSendResp.Worker.start_link(arg)
      # {XssSendResp.Worker, arg},
      # Start to serve requests, typically the last entry
      XssSendRespWeb.Endpoint
    ]

    # See https://elixir.hexdocs.pm/Supervisor.html
    # for other strategies and supported options
    opts = [strategy: :one_for_one, name: XssSendResp.Supervisor]
    Supervisor.start_link(children, opts)
  end

  # Tell Phoenix to update the endpoint configuration
  # whenever the application is updated.
  @impl true
  def config_change(changed, _new, removed) do
    XssSendRespWeb.Endpoint.config_change(changed, removed)
    :ok
  end
end
