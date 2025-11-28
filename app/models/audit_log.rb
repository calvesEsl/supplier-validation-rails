# Log de auditoria de ações do usuário
# RN-02: logs para plano Enterprise
# RNF-01/RNF-02: integridade e conformidade LGPD
class AuditLog < ApplicationRecord
  belongs_to :user

  attr_accessor :id, :user, :action, :entity_type, :entity_id

  def initialize(id: nil, user:, action:, entity_type: nil, entity_id: nil)
    @id = id
    @user = user
    @action = action
    @entity_type = entity_type
    @entity_id = entity_id
  end

  # Registra ação apenas para usuários com plano Enterprise (RN-02)
  def self.register_action(user, action, entity = nil)
    return nil unless user&.enterprise_plan?

    log = new(
      user: user,
      action: action,
      entity_type: entity&.class&.name,
      entity_id: entity&.id
    )
    user.add_audit_log(log)
    log
  end
end
