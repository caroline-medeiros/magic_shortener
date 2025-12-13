class CreateLinks < ActiveRecord::Migration[8.0]
  def change
    create_table :links do |t|
      t.string :original_url
      t.string :code
      t.integer :clicks, default: 0

      t.timestamps
    end
    add_index :links, :code, unique: true
  end
end
