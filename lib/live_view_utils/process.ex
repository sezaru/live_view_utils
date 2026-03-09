defmodule LiveViewUtils.Process do
  @moduledoc false

  alias LiveBite.Utils.Message

  use GenServer

  @callback handle_terminate(Phoenix.Socket.t()) :: any

  def stop(pid), do: GenServer.stop(pid, :normal)

  def start_link(lv_pid, cid, setup_fn),
    do: GenServer.start_link(__MODULE__, {lv_pid, cid, setup_fn})

  def init({lv_pid, cid, setup_fn}) do
    setup_fn.()

    {:ok, %{lv_pid: lv_pid, cid: cid}}
  end

  def handle_info(message, state) do
    %{lv_pid: pid, cid: cid} = state

    Message.send_message(cid, {:live_component_process, message}, pid: pid)

    {:noreply, state}
  end
end
