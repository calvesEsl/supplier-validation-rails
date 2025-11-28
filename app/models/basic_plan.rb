# Plano Basic com limite de fornecedores.
# RN-01: plano com número de fornecedores limitado.
class Basic < Plan
  def validate_supplier_limit(current_supplier_count)
    return true if supplier_limit.nil?
    current_supplier_count <= supplier_limit
  end
end
