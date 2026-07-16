class ItemEstoque < ApplicationRecord
  CATEGORIAS = %w[oleo filtro pastilha lona relacao pneu cabos velas bateria].freeze

  has_many :item_ordem_servicos, dependent: :restrict_with_error

  validates :nome, presence: true
  validates :categoria, inclusion: { in: CATEGORIAS }
  validates :quantidade, :estoque_minimo, numericality: { only_integer: true, greater_than_or_equal_to: 0 }
  validates :preco_unitario, numericality: { greater_than_or_equal_to: 0 }

  scope :ativos, -> { where(ativo: true).order(:categoria, :nome) }
  scope :estoque_baixo, -> { where("quantidade <= estoque_minimo") }

  def estoque_baixo?
    quantidade <= estoque_minimo
  end
end
