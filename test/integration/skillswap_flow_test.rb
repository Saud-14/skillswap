require "test_helper"

class SkillswapFlowTest < ActionDispatch::IntegrationTest
  setup { setup_world }

  test "guests are sent to the login page" do
    get root_path
    assert_redirected_to login_path
  end

  test "student can sign up, offer a skill and ask for help" do
    post signup_path, params: { user: { name: "New", email: "new@test.com", password: "secret1", password_confirmation: "secret1" } }
    assert_redirected_to root_path
    post offers_path, params: { offer: { skill_id: @skill.id, level: "Beginner", description: "I can show Rails basics" } }
    assert_response :redirect
    post help_requests_path, params: { help_request: { skill_id: @skill.id, description: "Need help with forms" } }
    assert_response :redirect
    assert_equal 1, User.find_by(email: "new@test.com").help_requests.count
  end

  test "students cannot create matches" do
    log_in @learner
    post matches_path, params: { match: { help_request_id: @help_req.id, offer_id: @offer.id } }
    assert_redirected_to root_path
    assert_equal 0, Match.count
  end

  test "full flow: admin matches, tutor completes, learner rates, report counts it" do
    log_in @admin
    get new_match_path(help_request_id: @help_req.id)
    assert_response :success
    assert_match @tutor.name, response.body
    post matches_path, params: { match: { help_request_id: @help_req.id, offer_id: @offer.id } }
    match = Match.last
    assert_redirected_to match_path(match)
    delete logout_path

    log_in @tutor
    post match_tutoring_sessions_path(match), params: { tutoring_session: { scheduled_at: 1.day.from_now, duration_minutes: 90, location: "Library" } }
    session_record = TutoringSession.last
    patch complete_tutoring_session_path(session_record)
    assert_equal "completed", session_record.reload.status
    patch rate_tutoring_session_path(session_record), params: { tutoring_session: { rating: 5 } }
    assert_nil session_record.reload.rating, "tutor must not rate their own session"
    delete logout_path

    log_in @learner
    patch rate_tutoring_session_path(session_record), params: { tutoring_session: { rating: 5, feedback: "Great" } }
    assert_equal 5, session_record.reload.rating
    delete logout_path

    log_in @admin
    get report_path
    assert_response :success
    assert_match "1.5", response.body
  end

  test "learner cannot complete a session" do
    match = Match.create!(help_request: @help_req, offer: @offer, matched_by: @admin)
    s = match.tutoring_sessions.create!(scheduled_at: 1.day.from_now, location: "Library")
    log_in @learner
    patch complete_tutoring_session_path(s)
    assert_equal "scheduled", s.reload.status
  end
end
