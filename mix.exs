defmodule LiveViewUtils.MixProject do
  @moduledoc false

  use Mix.Project

  def project do
    [
      app: :live_view_utils,
      version: "0.1.0",
      elixir: "~> 1.19",
      start_permanent: Mix.env() == :prod,
      deps: deps()
    ]
  end

  def application do
    [
      extra_applications: [:logger]
    ]
  end

  defp deps do
    [
      {:live_bite, git: "git@github.com:sezaru/live_bite.git"}
    ]
  end
end
