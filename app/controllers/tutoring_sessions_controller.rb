class TutoringSessionsController < ApplicationController
  before_action :set_match, only: [:new, :create]
  before_action :set_session, only: [:show, :complete, :cancel, :rate]
  before_action :require_participant_or_admin

  def index
    scope = current_user.admin? ? TutoringSession.all : TutoringSession.where(match_id: current_user.all_matches.select(:id))
    scope = scope.where(status: params[:status]) if TutoringSession::STATUSES.include?(params[:status])
    @tutoring_sessions = scope.includes(match: { offer: [:user, :skill], help_request: :user }).order(scheduled_at: :desc)
  end

  def show; end

  def new
    @tutoring_session = @match.tutoring_sessions.new(duration_minutes: 60, scheduled_at: 1.day.from_now.change(hour: 10))
  end

  def create
    @tutoring_session = @match.tutoring_sessions.new(session_params)
    if @match.status != "active"
      redirect_to @match, alert: "Sessions can only be scheduled for active matches."
    elsif @tutoring_session.save
      redirect_to @tutoring_session, notice: "Session scheduled."
    else
      render :new, status: :unprocessable_entity
    end
  end

  # Tutor or centre staff confirms the session took place
  def complete
    if current_user.admin? || @match.tutor == current_user
      @tutoring_session.complete!
      redirect_to @tutoring_session, notice: "Session marked as completed."
    else
      redirect_to @tutoring_session, alert: "Only the tutor or the centre can complete a session."
    end
  end

  def cancel
    @tutoring_session.update!(status: "cancelled")
    redirect_to @tutoring_session, notice: "Session cancelled."
  end

  # Client change (Sprint 2): the learner rates a completed session
  def rate
    unless @match.learner == current_user
      return redirect_to @tutoring_session, alert: "Only the learner can rate this session."
    end
    if @tutoring_session.rateable? && @tutoring_session.update(params.require(:tutoring_session).permit(:rating, :feedback))
      redirect_to @tutoring_session, notice: "Thanks for your feedback!"
    else
      redirect_to @tutoring_session, alert: "Rating must be 1 to 5 and can only be given once, after the session is completed."
    end
  end

  private

  def set_match
    @match = Match.find(params[:match_id])
  end

  def set_session
    @tutoring_session = TutoringSession.find(params[:id])
    @match = @tutoring_session.match
  end

  def require_participant_or_admin
    return if @match.nil? || current_user.admin? || @match.participant?(current_user)
    redirect_to root_path, alert: "You are not part of this match."
  end

  def session_params
    params.require(:tutoring_session).permit(:scheduled_at, :duration_minutes, :location)
  end
end
