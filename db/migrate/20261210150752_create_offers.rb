class CreateOffers < ActiveRecord::Migration[7.2]
  def change
    create_table :offers do |t|
      t.references :user, null: false, foreign_key: true
      t.references :skill, null: false, foreign_key: true
      t.string :level
      t.text :description
      t.string :availability
      t.boolean :active, null: false, default: true

      t.timestamps
    end
  end
end
