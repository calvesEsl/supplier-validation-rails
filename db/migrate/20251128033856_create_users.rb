class CreateUsers < ActiveRecord::Migration[7.2]
  def change
    create_table :users do |t|
      t.integer :tenant_id
      t.string :tokens
      t.string :email
      t.string :phone
      t.integer :calls_count
      t.string :name
      t.references :plan, null: false, foreign_key: true

      t.timestamps
    end
  end
end
