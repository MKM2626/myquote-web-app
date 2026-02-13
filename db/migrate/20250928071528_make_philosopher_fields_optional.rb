class MakePhilosopherFieldsOptional < ActiveRecord::Migration[8.0]
  def change
    change_column :philosophers, :fname, :string, null: true
    change_column :philosophers, :lname, :string, null: true
    change_column :philosophers, :birth, :integer, null: true
    change_column :philosophers, :death, :integer, null: true
    change_column :philosophers, :bio, :text, null: true
  end
end
