class ReportsController < ApplicationController
  before_action :require_admin

  def show
    completed = TutoringSession.completed.joins(match: { offer: [:user, :skill] })
    @total_sessions = completed.count
    @total_hours = (completed.sum(:duration_minutes) / 60.0).round(1)
    @average_rating = TutoringSession.completed.where.not(rating: nil).average(:rating)&.round(2)
    @by_tutor = completed.group("users.name").order(Arel.sql("COUNT(*) DESC"))
                         .pluck(Arel.sql("users.name"), Arel.sql("COUNT(*)"), Arel.sql("SUM(tutoring_sessions.duration_minutes)"), Arel.sql("AVG(tutoring_sessions.rating)"))
    @by_skill = completed.group("skills.name").order(Arel.sql("COUNT(*) DESC")).pluck(Arel.sql("skills.name"), Arel.sql("COUNT(*)"))
    @unmatched = HelpRequest.open.count
  end
end
