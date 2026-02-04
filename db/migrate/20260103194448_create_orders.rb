class CreateOrders < ActiveRecord::Migration[7.2]
  def change
    create_table :orders do |t|
      t.references :user, foreign_key: true
      t.integer :status, default: 0, null: false
      t.integer :payment_method, null: false
      t.integer :delivery_method, null: false
      t.decimal :total_price, precision: 10, scale: 2
      t.jsonb :delivery_address

      t.timestamps
    end
  end
end
