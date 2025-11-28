class CreatePlans < ActiveRecord::Migration[7.2]
  def change
    create_table :plans do |t|
      t.string :type
      t.integer :usage
      t.float :value
      t.integer :supplier_limit
      t.boolean :allow_multi_user

      t.timestamps
    end
  end
end
