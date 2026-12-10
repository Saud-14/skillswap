class OffersController < ApplicationController
  before_action :set_offer, only: [:show, :edit, :update, :destroy]
  before_action :require_owner, only: [:edit, :update, :destroy]

  def index
    @skills = Skill.alphabetical
    @offers = Offer.active.for_skill(params[:skill_id]).includes(:user, :skill).order(created_at: :desc)
  end

  def show; end

  def new
    @offer = current_user.offers.new
  end

  def create
    @offer = current_user.offers.new(offer_params)
    if @offer.save
      redirect_to @offer, notice: "Your skill offer is posted."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit; end

  def update
    if @offer.update(offer_params)
      redirect_to @offer, notice: "Offer updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    if @offer.destroy
      redirect_to offers_path, notice: "Offer removed."
    else
      @offer.update(active: false)
      redirect_to offers_path, notice: "This offer has matches, so it was hidden instead of deleted."
    end
  end

  private

  def set_offer
    @offer = Offer.find(params[:id])
  end

  def require_owner
    redirect_to offers_path, alert: "You can only change your own offers." unless @offer.user == current_user || current_user.admin?
  end

  def offer_params
    params.require(:offer).permit(:skill_id, :level, :description, :availability, :active)
  end
end
