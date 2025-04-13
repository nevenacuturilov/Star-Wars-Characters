class CreateCharacters < ActiveRecord::Migration[8.0]
  def change
    create_table :characters do |t|
      t.string :name
      t.string :gender
      t.string :planet
      t.integer :voters_count
      t.string :films, array: true, default: []

      t.timestamps
    end
  end
end
