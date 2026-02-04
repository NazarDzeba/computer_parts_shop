class AddFieldsToOrders < ActiveRecord::Migration[7.2]
  def change
    add_column :orders, :order_number, :string
    add_column :orders, :subtotal, :decimal, precision: 10, scale: 2
    add_column :orders, :shipping_cost, :decimal, precision: 10, scale: 2, default: 0
    add_column :orders, :discount_amount, :decimal, precision: 10, scale: 2, default: 0
    add_column :orders, :grand_total, :decimal, precision: 10, scale: 2
    
    # Видаляємо стару колонку total_price якщо потрібно
    remove_column :orders, :total_price, :decimal
    
    add_index :orders, :order_number, unique: true
  end
end