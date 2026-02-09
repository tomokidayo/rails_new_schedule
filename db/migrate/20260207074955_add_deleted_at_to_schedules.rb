class AddDeletedAtToSchedules < ActiveRecord::Migration[7.2]
  def change
    add_column :schedules, :deleted_at, :datetime
  end
end
