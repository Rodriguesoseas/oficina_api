class Moto < ApplicationRecord
  belongs_to :cliente
  has_many :ordem_servicos, dependent: :nullify

  validates :marca, :modelo, presence: true
  validates :placa, uniqueness: { allow_blank: true }
end
