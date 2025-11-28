# Plano Enterprise, multiusuário e com auditoria.
# RN-01: multiusuário em ambiente empresarial.
# RN-02: base para logs de auditoria.
class EnterprisePlan < Plan
  def configure_enterprise_tenant(tenant_id)
    self.usage ||= 0
    self.usage += 1
    tenant_id
  end

  def allow_multi_user?
    allow_multi_user || true
  end
end
