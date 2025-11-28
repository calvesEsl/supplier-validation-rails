# Versão/histórico de uma importação de fornecedores.
# RNF-01: ajuda na rastreabilidade e integridade dos dados.
class SupplierImportVersion < ApplicationRecord
  belongs_to :supplier_import

  attr_accessor :id, :supplier_import, :size, :event, :event_type

  def initialize(id: nil, supplier_import:, size:, event:, event_type:)
    @id = id
    @supplier_import = supplier_import
    @size = size
    @event = event
    @event_type = event_type
  end
end
