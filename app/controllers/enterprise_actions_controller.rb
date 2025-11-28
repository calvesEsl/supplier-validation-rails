# Controla ações que devem gerar logs de auditoria para plano Enterprise
# Caso de uso: Registro de Logs para Auditoria (RN-01, RN-02)
class EnterpriseActionsController < ApplicationController
  before_action :authenticate_user!

  def perform
    entity = nil

    AuditLog.register_action(
      current_user,
      params[:action_name],
      entity
    )

    render plain: 'Ação executada.'
  end
end
