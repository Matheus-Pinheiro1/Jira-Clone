class CreateReminders < ActiveRecord::Migration[8.1]
  def change
    create_table :reminders do |t|
      t.references :user, null: false, foreign_key: true
      t.string :title
      t.datetime :due_at
      t.text :notes
      t.datetime :completed_at

      t.timestamps
    end
  end
end
