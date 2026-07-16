class TipoServico < ApplicationRecord
  has_many :ordem_servicos, dependent: :restrict_with_error

  validates :nome, presence: true
  validates :valor_mao_obra_padrao, numericality: { greater_than_or_equal_to: 0 }

  scope :ativos, -> { where(ativo: true).order(:ordem, :nome) }
end
