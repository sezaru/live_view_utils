defmodule LiveViewUtils.Process.HandleTerminate do
  @moduledoc false

  require Logger

  def attach_telemetry! do
    :ok =
      :telemetry.attach(
        "live_view_utils_process_destroyed_handler",
        [:phoenix, :live_component, :destroyed],
        &handle/4,
        nil
      )
  end

  defp handle(_, _, %{socket: socket, component: component}, _) do
    if Kernel.function_exported?(component, :handle_terminate, 1) do
      component.handle_terminate(socket)
    end
  rescue
    error ->
      Logger.error(Exception.format(:error, error, __STACKTRACE__))
  catch
    error ->
      Logger.error(Exception.format(:error, error, __STACKTRACE__))
  end
end
