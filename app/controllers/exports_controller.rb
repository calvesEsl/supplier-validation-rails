# Controla o acesso à tela de exportação e o download do XLSX
# Caso de uso: Acessar Tela de Exportação e Exportar Dados (RF-09)
class ExportsController < ApplicationController
  before_action :authenticate_user!

  def show
    @supplier_import = SupplierImport.find(params[:supplier_import_id])
  end

  def download
    supplier_import = SupplierImport.find(params[:supplier_import_id])
    filename = supplier_import.generate_result_file

    send_data(
      "conteudo do arquivo XLSX",
      filename: filename,
      type: 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet'
    )
  end
end
