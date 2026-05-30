class CreateAnswers < ActiveRecord::Migration[8.1]
  def change
    create_table :answers do |t|
      t.string :category
      t.string :word
      t.integer :score
      t.references :player, null: false, foreign_key: true

      t.timestamps
    end
  end
end
