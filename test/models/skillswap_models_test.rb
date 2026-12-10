require "test_helper"

class SkillswapModelsTest < ActiveSupport::TestCase
  setup { setup_world }

  test "user email is normalised and must be unique" do
    u = User.new(name: "X", email: "  TUTOR@test.com ", password: "secret1")
    assert_not u.valid?
    assert_includes u.errors[:email], "has already been taken"
  end

  test "a student cannot offer the same skill twice" do
    dup = Offer.new(user: @tutor, skill: @skill, level: "Beginner", description: "Another Rails offer")
    assert_not dup.valid?
  end

  test "suggested offers are same skill and exclude the requester" do
    own = Offer.create!(user: @learner, skill: Skill.create!(name: "Math", category: "Mathematics"), level: "Beginner", description: "I teach basic math")
    assert_equal [@offer], @help_req.suggested_offers.to_a
    assert_not_includes @help_req.suggested_offers, own
  end

  test "creating a match marks the request as matched" do
    Match.create!(help_request: @help_req, offer: @offer, matched_by: @admin)
    assert_equal "matched", @help_req.reload.status
  end

  test "match must be for the same skill" do
    other = Offer.create!(user: @tutor, skill: Skill.create!(name: "Physics", category: "Science"), level: "Advanced", description: "Physics tutoring")
    assert_not Match.new(help_request: @help_req, offer: other, matched_by: @admin).valid?
  end

  test "a student cannot be matched with themselves" do
    own = Offer.create!(user: @learner, skill: @skill, level: "Beginner", description: "I also know Rails")
    assert_not Match.new(help_request: @help_req, offer: own, matched_by: @admin).valid?
  end

  test "rating is only allowed on completed sessions and must be 1 to 5" do
    match = Match.create!(help_request: @help_req, offer: @offer, matched_by: @admin)
    s = match.tutoring_sessions.create!(scheduled_at: 1.day.from_now, location: "Library")
    s.rating = 5
    assert_not s.valid?
    s.complete!
    s.rating = 6
    assert_not s.valid?
    s.rating = 4
    assert s.valid?
  end
end
