class CreateSchedules < ActiveRecord::Migration[7.2]
  def change
    create_table :schedules do |t|
      t.string  :title, limit: 20, null: false
      t.text    :memo
      t.date    :start_date, null: false
      t.date    :finish_date, null: false
      t.boolean :all_day, null: false, default: false

      t.timestamps
    end
  end
end