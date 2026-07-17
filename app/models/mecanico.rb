class Mecanico < ApplicationRecord
  has_secure_password

  validates :nome, presence: true
  validates :email, presence: true, uniqueness: true
  validates :role, presence: true, inclusion: { in: %w[admin mecanico] }

  scope :ativos, -> { where(ativo: true) }

  def admin?
    role == "admin"
  end

  def mecanico?
    role == "mecanico"
  end
end
