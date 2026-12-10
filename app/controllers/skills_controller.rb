class SkillsController < ApplicationController
  before_action :require_admin, except: [:index]
  before_action :set_skill, only: [:edit, :update, :destroy]

  def index
    @skills = Skill.alphabetical.left_joins(:offers).group(:id).select("skills.*, COUNT(offers.id) AS offers_count")
  end

  def new
    @skill = Skill.new
  end

  def create
    @skill = Skill.new(skill_params)
    if @skill.save
      redirect_to skills_path, notice: "Skill added."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit; end

  def update
    if @skill.update(skill_params)
      redirect_to skills_path, notice: "Skill updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    if @skill.destroy
      redirect_to skills_path, notice: "Skill removed."
    else
      redirect_to skills_path, alert: "This skill is in use and cannot be removed."
    end
  end

  private

  def set_skill
    @skill = Skill.find(params[:id])
  end

  def skill_params
    params.require(:skill).permit(:name, :category)
  end
end
