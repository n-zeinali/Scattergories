class CreateRooms < ActiveRecord::Migration[8.1]
  def change
    create_table :rooms do |t|
      t.string :letter
      t.string :language
      t.string :status

      t.timestamps
    end
  end
end
