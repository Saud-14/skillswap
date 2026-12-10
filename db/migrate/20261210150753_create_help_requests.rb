class CreateHelpRequests < ActiveRecord::Migration[7.2]
  def change
    create_table :help_requests do |t|
      t.references :user, null: false, foreign_key: true
      t.references :skill, null: false, foreign_key: true
      t.text :description
      t.string :status, null: false, default: "open"

      t.timestamps
    end
  end
end
