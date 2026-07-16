class Cliente < ApplicationRecord
  has_many :motos, dependent: :destroy
  has_many :ordem_servicos, dependent: :nullify

  before_validation :normalizar_telefone

  validates :nome, presence: true
  validates :telefone, presence: true, uniqueness: true

  scope :buscar, ->(termo) {
    return all if termo.blank?

    termo_normalizado = termo.to_s.gsub(/\D/, "")
    if termo_normalizado.present?
      where("telefone LIKE ? OR nome ILIKE ?", "%#{termo_normalizado}%", "%#{termo}%")
    else
      where("nome ILIKE ?", "%#{termo}%")
    end
  }

  private

  def normalizar_telefone
    self.telefone = telefone.to_s.gsub(/\D/, "") if telefone.present?
  end
end
