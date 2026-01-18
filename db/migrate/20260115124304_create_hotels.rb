class CreateHotels < ActiveRecord::Migration[8.1]
  def change
    create_table :hotels do |t|
      t.string :name, null: false
      t.string :locaion_string, null: false
      t.string :description
      t.float :rating, default: 0

      t.timestamps
    end
  end
end
