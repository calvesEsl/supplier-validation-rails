# Controlador base da aplicação, centraliza autenticação e acesso ao usuário logado
class ApplicationController < ActionController::Base
  protect_from_forgery with: :exception

  helper_method :current_user

  private

  def authenticate_user!
    redirect_to "/login" unless current_user
  end

  def current_user
    @current_user
  end
end
