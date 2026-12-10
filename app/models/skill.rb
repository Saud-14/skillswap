class Skill < ApplicationRecord
  CATEGORIES = ["Programming", "Mathematics", "Languages", "Design", "Science", "Other"].freeze

  has_many :offers, dependent: :restrict_with_error
  has_many :help_requests, dependent: :restrict_with_error

  validates :name, presence: true, uniqueness: { case_sensitive: false }
  validates :category, inclusion: { in: CATEGORIES }

  scope :alphabetical, -> { order(:name) }
end
