class CreateTutoringSessions < ActiveRecord::Migration[7.2]
  def change
    create_table :tutoring_sessions do |t|
      t.references :match, null: false, foreign_key: true
      t.datetime :scheduled_at
      t.integer :duration_minutes, null: false, default: 60
      t.string :location
      t.string :status, null: false, default: "scheduled"

      t.timestamps
    end
  end
end
