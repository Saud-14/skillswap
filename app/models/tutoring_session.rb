class TutoringSession < ApplicationRecord
  STATUSES = %w[scheduled completed cancelled].freeze

  belongs_to :match

  validates :scheduled_at, presence: true
  validates :duration_minutes, numericality: { only_integer: true, greater_than_or_equal_to: 15, less_than_or_equal_to: 240 }
  validates :location, presence: true
  validates :status, inclusion: { in: STATUSES }
  # Client change (Sprint 2): learners rate completed sessions 1-5
  validates :rating, numericality: { only_integer: true, in: 1..5 }, allow_nil: true
  validate :rating_only_when_completed

  scope :completed, -> { where(status: "completed") }
  scope :upcoming, -> { where(status: "scheduled").where("scheduled_at >= ?", Time.current).order(:scheduled_at) }

  def complete!
    update!(status: "completed")
  end

  def rateable?
    status == "completed" && rating.nil?
  end

  private

  def rating_only_when_completed
    errors.add(:rating, "can only be given after the session is completed") if rating.present? && status != "completed"
  end
end
