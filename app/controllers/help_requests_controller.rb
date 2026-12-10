class HelpRequestsController < ApplicationController
  before_action :set_request, only: [:show, :edit, :update, :destroy]
  before_action :require_owner, only: [:edit, :update, :destroy]

  def index
    scope = current_user.admin? ? HelpRequest.all : current_user.help_requests
    scope = scope.where(status: params[:status]) if HelpRequest::STATUSES.include?(params[:status])
    @help_requests = scope.includes(:user, :skill).order(created_at: :desc)
  end

  def show
    unless @help_request.user == current_user || current_user.admin?
      redirect_to help_requests_path, alert: "You can only view your own requests."
    end
  end

  def new
    @help_request = current_user.help_requests.new
  end

  def create
    @help_request = current_user.help_requests.new(request_params)
    if @help_request.save
      redirect_to @help_request, notice: "Your help request is sent to the learning centre."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit; end

  def update
    if @help_request.update(request_params)
      redirect_to @help_request, notice: "Request updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    if @help_request.destroy
      redirect_to help_requests_path, notice: "Request removed."
    else
      @help_request.update(status: "closed")
      redirect_to help_requests_path, notice: "This request has a match, so it was closed instead of deleted."
    end
  end

  private

  def set_request
    @help_request = HelpRequest.find(params[:id])
  end

  def require_owner
    redirect_to help_requests_path, alert: "You can only change your own requests." unless @help_request.user == current_user || current_user.admin?
  end

  def request_params
    params.require(:help_request).permit(:skill_id, :description)
  end
end
