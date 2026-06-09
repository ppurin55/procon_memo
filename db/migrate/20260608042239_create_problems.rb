class CreateProblems < ActiveRecord::Migration[8.1]
  def change
    create_table :problems do |t|
      t.string :title
      t.string :difficulty
      t.string :algorithm
      t.text :memo
      t.date :solved_at

      t.timestamps
    end
  end
end
