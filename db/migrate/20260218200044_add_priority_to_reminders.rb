class AddPriorityToReminders < ActiveRecord::Migration[8.1]
  def change
    add_column :reminders, :priority, :integer, null: false, default: 1
  end
end
