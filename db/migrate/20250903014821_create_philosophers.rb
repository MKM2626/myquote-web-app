class CreatePhilosophers < ActiveRecord::Migration[8.0]
  def change
    create_table :philosophers do |t|
      t.string :fname, null: true
      t.string :lname, null: true
      t.date :death, null: true
      t.date :birth, null: true
      t.text :bio, null: true

      t.timestamps
    end
  end
end
