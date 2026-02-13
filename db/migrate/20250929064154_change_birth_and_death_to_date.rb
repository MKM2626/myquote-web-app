class ChangeBirthAndDeathToDate < ActiveRecord::Migration[8.0]
  def change
    change_column :philosophers, :birth, :date
    change_column :philosophers, :death, :date
  end
end
