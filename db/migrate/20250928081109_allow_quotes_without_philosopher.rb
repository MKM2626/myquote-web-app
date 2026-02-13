class AllowQuotesWithoutPhilosopher < ActiveRecord::Migration[8.0]
  def change
    change_column_null :quotes, :philosopher_id, true
  end
end
