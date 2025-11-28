class CreateSuppliers < ActiveRecord::Migration[7.2]
  def change
    create_table :suppliers do |t|
      t.string :name
      t.string :company_name
      t.string :document
      t.string :phone_status
      t.string :normalized_phone
      t.string :phone_source
      t.string :phone_raw
      t.references :supplier_import, null: false, foreign_key: true

      t.timestamps
    end
  end
end
