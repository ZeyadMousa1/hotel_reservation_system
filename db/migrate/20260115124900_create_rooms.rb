class CreateRooms < ActiveRecord::Migration[8.1]
  def change
    create_table :rooms do |t|
      t.references :hotel, null: false, foreign_key: true
      t.string :room_number, null: false
      t.integer :room_type
      t.decimal :price_per_neight, precision: 10, scale: 2
      t.integer :capacity
      t.integer :status, default: 0

      t.timestamps
    end
  end
end
