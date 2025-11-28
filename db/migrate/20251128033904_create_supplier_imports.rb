class CreateSupplierImports < ActiveRecord::Migration[7.2]
  def change
    create_table :supplier_imports do |t|
      t.references :user, null: false, foreign_key: true
      t.binary :xlsx_data
      t.binary :valid_xlsx_data
      t.binary :invalid_xlsx_data
      t.string :status
      t.integer :total_rows
      t.integer :valid_rows
      t.integer :invalid_rows

      t.timestamps
    end
  end
end
