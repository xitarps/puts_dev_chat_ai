class HomeController < ApplicationController
  def index
  end

  def chat
    @chat_history = params[:chat_history]
    @current_chat = params[:current_chat]

    @answer = ChatService.call(chat_history: @chat_history, current_chat: @current_chat)

    @chat_history = "#{@chat_history} \n #{@current_chat}"
  end
end
