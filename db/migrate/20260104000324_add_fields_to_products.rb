class AddFieldsToProducts < ActiveRecord::Migration[7.2]
  def change
    add_column :products, :manufacturer, :string
    add_column :products, :sku, :string
    add_column :products, :status, :integer, default: 0
    
    add_index :products, :sku, unique: true
    add_index :products, :status
  end
end