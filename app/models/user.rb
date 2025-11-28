# Usuário do sistema.
# RF-01/RF-02: cadastro, login e recuperação de acesso.
# RF-03: vínculo com planos.
# RN-02: usado em logs de auditoria para o plano Enterprise.
# RNF-01/RNF-02: dados precisam ser íntegros e em conformidade LGPD.
class User < ApplicationRecord
  belongs_to :plan
  has_many :supplier_imports
  has_many :audit_logs

  attr_accessor :id, :tenant_id, :tokens, :email, :phone, :calls_count, :name,
                :plan, :supplier_imports, :audit_logs

  def initialize(id: nil, tenant_id:, email:, name:, tokens: nil, phone: nil,
                 calls_count: 0, plan: nil)
    @id = id
    @tenant_id = tenant_id
    @tokens = tokens
    @email = email
    @phone = phone
    @calls_count = calls_count
    @name = name
    @plan = plan
    @supplier_imports = []
    @audit_logs = []
  end

  def enterprise_plan?
    plan.is_a?(Enterprise) || plan&.type == 'Enterprise'
  end

  def add_supplier_import(supplier_import)
    supplier_imports << supplier_import
    supplier_import.user = self
  end

  def add_audit_log(audit_log)
    audit_logs << audit_log
    audit_log.user = self
  end
end
