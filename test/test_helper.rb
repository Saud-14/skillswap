ENV["RAILS_ENV"] ||= "test"
require_relative "../config/environment"
require "rails/test_help"

module ActiveSupport
  class TestCase
    parallelize(workers: 1)

    def make_user(name, role: "student")
      User.create!(name: name, email: "#{name.parameterize}@test.com", password: "secret1", role: role)
    end

    def setup_world
      @admin = make_user("Centre", role: "admin")
      @tutor = make_user("Tutor")
      @learner = make_user("Learner")
      @skill = Skill.create!(name: "Rails", category: "Programming")
      @offer = Offer.create!(user: @tutor, skill: @skill, level: "Advanced", description: "I can teach Rails well")
      @help_req = HelpRequest.create!(user: @learner, skill: @skill, description: "Need help with Rails")
    end
  end
end

class ActionDispatch::IntegrationTest
  def log_in(user)
    post login_path, params: { email: user.email, password: "secret1" }
  end
end
