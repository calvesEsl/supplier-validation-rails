# Plano Pro com fornecedores ilimitados.
# RN-01: plano com fornecedores ilimitados.
class ProPlan < Plan
  def validate_supplier_limit(_current_supplier_count)
    true
  end
end
