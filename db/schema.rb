# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[7.2].define(version: 2026_12_10_150800) do
  create_table "help_requests", force: :cascade do |t|
    t.integer "user_id", null: false
    t.integer "skill_id", null: false
    t.text "description"
    t.string "status", default: "open", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["skill_id"], name: "index_help_requests_on_skill_id"
    t.index ["user_id"], name: "index_help_requests_on_user_id"
  end

  create_table "matches", force: :cascade do |t|
    t.integer "help_request_id", null: false
    t.integer "offer_id", null: false
    t.integer "matched_by_id", null: false
    t.string "status", default: "active", null: false
    t.text "note"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["help_request_id"], name: "index_matches_on_help_request_id"
    t.index ["matched_by_id"], name: "index_matches_on_matched_by_id"
    t.index ["offer_id"], name: "index_matches_on_offer_id"
  end

  create_table "offers", force: :cascade do |t|
    t.integer "user_id", null: false
    t.integer "skill_id", null: false
    t.string "level"
    t.text "description"
    t.string "availability"
    t.boolean "active", default: true, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["skill_id"], name: "index_offers_on_skill_id"
    t.index ["user_id"], name: "index_offers_on_user_id"
  end

  create_table "skills", force: :cascade do |t|
    t.string "name", null: false
    t.string "category"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["name"], name: "index_skills_on_name", unique: true
  end

  create_table "tutoring_sessions", force: :cascade do |t|
    t.integer "match_id", null: false
    t.datetime "scheduled_at"
    t.integer "duration_minutes", default: 60, null: false
    t.string "location"
    t.string "status", default: "scheduled", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "rating"
    t.text "feedback"
    t.index ["match_id"], name: "index_tutoring_sessions_on_match_id"
  end

  create_table "users", force: :cascade do |t|
    t.string "name", null: false
    t.string "email", null: false
    t.string "password_digest"
    t.string "role", default: "student", null: false
    t.string "student_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_users_on_email", unique: true
  end

  add_foreign_key "help_requests", "skills"
  add_foreign_key "help_requests", "users"
  add_foreign_key "matches", "help_requests"
  add_foreign_key "matches", "offers"
  add_foreign_key "matches", "users", column: "matched_by_id"
  add_foreign_key "offers", "skills"
  add_foreign_key "offers", "users"
  add_foreign_key "tutoring_sessions", "matches"
end
