class Match < ApplicationRecord
  STATUSES = %w[active completed cancelled].freeze

  belongs_to :help_request
  belongs_to :offer
  belongs_to :matched_by, class_name: "User"
  has_many :tutoring_sessions, dependent: :destroy

  validates :status, inclusion: { in: STATUSES }
  validate :same_skill
  validate :not_self_match

  after_create { help_request.update!(status: "matched") }

  def tutor = offer.user
  def learner = help_request.user
  def skill = offer.skill

  def participant?(user)
    user.present? && (tutor == user || learner == user)
  end

  private

  def same_skill
    return unless offer && help_request
    errors.add(:offer, "must be for the same skill as the request") if offer.skill_id != help_request.skill_id
  end

  def not_self_match
    return unless offer && help_request
    errors.add(:offer, "cannot belong to the student who asked for help") if offer.user_id == help_request.user_id
  end
end
