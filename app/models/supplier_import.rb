# Importação de fornecedores via arquivo XLSX.
# RF-05: importação do arquivo XLSX.
# RF-06/RF-10: integração com API de IA para processamento/normalização.
# RF-08: web scraping como apoio.
# RF-09: geração do XLSX de resultado.
# RNF-04: pensado para processamento assíncrono.
class SupplierImport < ApplicationRecord
  belongs_to :user
  has_many :suppliers
  has_many :supplier_import_versions

  attr_accessor :id, :user, :xlsx_data, :valid_xlsx_data, :invalid_xlsx_data,
                :status, :total_rows, :valid_rows, :invalid_rows,
                :suppliers, :supplier_import_versions

  def initialize(id: nil, user:, xlsx_data: nil, status: "pending",
                 total_rows: 0, valid_rows: 0, invalid_rows: 0)
    @id = id
    @user = user
    @xlsx_data = xlsx_data
    @valid_xlsx_data = nil
    @invalid_xlsx_data = nil
    @status = status
    @total_rows = total_rows
    @valid_rows = valid_rows
    @invalid_rows = invalid_rows
    @suppliers = []
    @supplier_import_versions = []
  end

  def add_supplier(supplier)
    suppliers << supplier
    supplier.supplier_import = self
  end

  def add_version(version)
    supplier_import_versions << version
    version.supplier_import = self
  end

  # Representa o fluxo RF-06/RF-07/RF-08.
  def validate_import(ai_client, web_scraper_client)
    self.status = "processing"

    suppliers.each do |supplier|
      ai_result = ai_client.validate_phone(supplier.phone_raw)

      if ai_result[:status] == "valid"
        supplier.normalized_phone = ai_result[:normalized_phone]
        supplier.phone_status = "validated"
        supplier.phone_source = "call"
      else
        scraping = web_scraper_client.search_phone_for_supplier(supplier)

        if scraping[:found]
          supplier.normalized_phone = scraping[:normalized_phone]
          supplier.phone_status = "validated"
          supplier.phone_source = "web_scraping"
        else
          supplier.phone_status = "invalid"
        end
      end
    end

    calculate_valid_suppliers
    self.status = "finished"

    version = SupplierImportVersion.new(
      supplier_import: self,
      size: total_rows,
      event: "validate_import",
      event_type: status
    )
    add_version(version)
  end

  def calculate_valid_suppliers
    valid = suppliers.count { |s| s.phone_status == "validated" }
    self.valid_rows = valid
    self.invalid_rows = total_rows.to_i - valid.to_i
  end

  def generate_result_file
    "validated_suppliers_#{id || object_id}.xlsx"
  end
end
