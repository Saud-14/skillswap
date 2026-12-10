class Offer < ApplicationRecord
  LEVELS = %w[Beginner Intermediate Advanced].freeze

  belongs_to :user
  belongs_to :skill
  has_many :matches, dependent: :restrict_with_error

  validates :level, inclusion: { in: LEVELS }
  validates :description, presence: true, length: { minimum: 10, maximum: 500 }
  validates :skill_id, uniqueness: { scope: :user_id, message: "is already offered by you" }

  scope :active, -> { where(active: true) }
  scope :for_skill, ->(skill_id) { skill_id.present? ? where(skill_id: skill_id) : all }
end
