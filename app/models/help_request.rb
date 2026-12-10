class HelpRequest < ApplicationRecord
  STATUSES = %w[open matched closed].freeze

  belongs_to :user
  belongs_to :skill
  has_many :matches, dependent: :restrict_with_error

  validates :description, presence: true, length: { minimum: 10, maximum: 500 }
  validates :status, inclusion: { in: STATUSES }

  scope :open, -> { where(status: "open") }

  # Active offers for the same skill from other students: the matching rule
  def suggested_offers
    Offer.active.where(skill_id: skill_id).where.not(user_id: user_id).includes(:user)
  end
end
