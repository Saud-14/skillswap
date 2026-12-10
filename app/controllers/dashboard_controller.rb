class DashboardController < ApplicationController
  def show
    if current_user.admin?
      @open_requests = HelpRequest.open.includes(:user, :skill).order(:created_at)
      @active_matches = Match.where(status: "active").includes(offer: [:user, :skill], help_request: :user).order(created_at: :desc).limit(10)
      @stats = {
        students: User.where(role: "student").count,
        offers: Offer.active.count,
        open_requests: @open_requests.size,
        completed_sessions: TutoringSession.completed.count
      }
    else
      @offers = current_user.offers.includes(:skill)
      @requests = current_user.help_requests.includes(:skill).order(created_at: :desc)
      @matches = current_user.all_matches.includes(offer: [:user, :skill], help_request: :user).order(created_at: :desc)
      @upcoming = TutoringSession.upcoming.where(match_id: @matches.select(:id)).includes(match: { offer: [:user, :skill], help_request: :user })
      @to_rate = TutoringSession.completed.where(rating: nil, match_id: current_user.learner_matches.select(:id))
    end
  end
end
