class User < ApplicationRecord
  ROLES = %w[student admin].freeze

  has_secure_password

  has_many :offers, dependent: :destroy
  has_many :help_requests, dependent: :destroy
  has_many :matches_made, class_name: "Match", foreign_key: :matched_by_id, dependent: :nullify

  before_validation { self.email = email.to_s.strip.downcase }

  validates :name, presence: true, length: { maximum: 80 }
  validates :email, presence: true, uniqueness: true, format: { with: URI::MailTo::EMAIL_REGEXP }
  validates :role, inclusion: { in: ROLES }
  validates :password, length: { minimum: 6 }, allow_nil: true

  def admin?
    role == "admin"
  end

  # Matches where this user is the tutor (owner of the offer)
  def tutor_matches
    Match.joins(:offer).where(offers: { user_id: id })
  end

  # Matches where this user is the learner (owner of the request)
  def learner_matches
    Match.joins(:help_request).where(help_requests: { user_id: id })
  end

  def all_matches
    Match.where(id: tutor_matches.select(:id)).or(Match.where(id: learner_matches.select(:id)))
  end
end
