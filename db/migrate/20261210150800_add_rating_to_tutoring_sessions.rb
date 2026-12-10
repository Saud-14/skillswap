class AddRatingToTutoringSessions < ActiveRecord::Migration[7.2]
  def change
    add_column :tutoring_sessions, :rating, :integer
    add_column :tutoring_sessions, :feedback, :text
  end
end
