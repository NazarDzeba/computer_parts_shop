class CreateProducts < ActiveRecord::Migration[7.2]
  def change
    create_table :products do |t|
      t.string :name, null: false
      t.text :description
      t.decimal :price, precision: 10, scale: 2, null: false
      t.integer :stock_quantity, default: 0
      t.jsonb :specifications, default: {}
      t.references :category, foreign_key: true

      t.timestamps
    end
  end
end
