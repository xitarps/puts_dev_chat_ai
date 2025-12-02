class HomeController < ApplicationController
  def index
  end

  def chat
    @chat_history = params[:chat_history]
    @current_chat = params[:current_chat]

    @answer = 'uma resposta da ia'

    @chat_history = "#{@chat_history} \n #{@current_chat}"
  end
end
