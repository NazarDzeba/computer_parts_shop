class AddFieldsToOrderItems < ActiveRecord::Migration[7.2]
  def change
    add_column :order_items, :unit_price, :decimal, precision: 10, scale: 2
    add_column :order_items, :snapshot_name, :string
    add_column :order_items, :snapshot_specifications, :jsonb, default: {}
    
    # Видаляємо стару колонку price
    remove_column :order_items, :price, :decimal
  end
end