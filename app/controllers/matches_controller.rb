class MatchesController < ApplicationController
  before_action :require_admin, only: [:new, :create, :update]
  before_action :set_match, only: [:show, :update]

  def index
    scope = current_user.admin? ? Match.all : current_user.all_matches
    @matches = scope.includes(offer: [:user, :skill], help_request: :user).order(created_at: :desc)
  end

  def show
    unless current_user.admin? || @match.participant?(current_user)
      redirect_to matches_path, alert: "You are not part of this match."
    end
  end

  # Admin picks an open request and sees suggested tutors for the same skill
  def new
    @help_request = HelpRequest.find(params[:help_request_id])
    @suggested = @help_request.suggested_offers
    @match = Match.new(help_request: @help_request)
  end

  def create
    @match = Match.new(match_params.merge(matched_by: current_user))
    if @match.save
      redirect_to @match, notice: "Match created between #{@match.tutor.name} and #{@match.learner.name}."
    else
      @help_request = @match.help_request
      @suggested = @help_request&.suggested_offers || Offer.none
      render :new, status: :unprocessable_entity
    end
  end

  def update
    status = params.dig(:match, :status)
    if Match::STATUSES.include?(status) && @match.update(status: status)
      @match.help_request.update(status: "closed") if status == "completed"
      @match.help_request.update(status: "open") if status == "cancelled"
      redirect_to @match, notice: "Match marked as #{status}."
    else
      redirect_to @match, alert: "Could not update the match."
    end
  end

  private

  def set_match
    @match = Match.find(params[:id])
  end

  def match_params
    params.require(:match).permit(:help_request_id, :offer_id, :note)
  end
end
