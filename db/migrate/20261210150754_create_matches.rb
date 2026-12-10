class CreateMatches < ActiveRecord::Migration[7.2]
  def change
    create_table :matches do |t|
      t.references :help_request, null: false, foreign_key: true
      t.references :offer, null: false, foreign_key: true
      t.references :matched_by, null: false, foreign_key: { to_table: :users }
      t.string :status, null: false, default: "active"
      t.text :note

      t.timestamps
    end
  end
end
