# Fornecedor importado para validação
# RF-05: origem no arquivo XLSX
# RF-06/RF-07/RF-08: status do telefone (via IA ou web scraping)
class Supplier < ApplicationRecord
  belongs_to :supplier_import
  has_many :call_sessions

  attr_accessor :id, :supplier_import, :name, :company_name, :document,
                :phone_status, :normalized_phone, :phone_source, :phone_raw,
                :call_sessions

  def initialize(id: nil, supplier_import:, name:, company_name: nil,
                 document: nil, phone_status: 'pending', normalized_phone: nil,
                 phone_source: nil, phone_raw: nil)
    @id = id
    @supplier_import = supplier_import
    @name = name
    @company_name = company_name
    @document = document
    @phone_status = phone_status
    @normalized_phone = normalized_phone
    @phone_source = phone_source
    @phone_raw = phone_raw
    @call_sessions = []
  end

  def add_call_session(call_session)
    call_sessions << call_session
    call_session.supplier = self
  end
end
