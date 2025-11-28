# Controla o fluxo de importação de arquivo XLSX de fornecedore
# Caso de uso: Importar Arquivo XLSX de Fornecedores (RF-05, RF-06, RF-08, RF-09, RNF-04)
class SupplierImportsController < ApplicationController
  before_action :authenticate_user!

  def new
    @supplier_import = SupplierImport.new(user: current_user)
  end

  def create
    file = params[:file]

    supplier_import = SupplierImport.new(
      user: current_user,
      xlsx_data: file,
      status: "pending"
    )

    supplier = Supplier.new(
      supplier_import: supplier_import,
      name: params[:name],
      phone_raw: params[:phone]
    )
    supplier_import.add_supplier(supplier)
    supplier_import.total_rows = supplier_import.suppliers.size

    ai_client = ApiAiClient.new
    web_scraper_client = WebScraperClient.new
    supplier_import.validate_import(ai_client, web_scraper_client)

    redirect_to export_path(supplier_import_id: supplier_import.id),
                notice: "Importação iniciada com sucesso."
  end
end
