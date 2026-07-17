class OrdemServico < ApplicationRecord
  belongs_to :cliente, optional: true
  belongs_to :moto, optional: true
  belongs_to :tipo_servico, optional: true
  belongs_to :mecanico, optional: true
  has_many :item_ordem_servicos, dependent: :destroy
  accepts_nested_attributes_for :item_ordem_servicos, allow_destroy: true

  STATUSES = %w[aberta finalizada].freeze

  validates :status, inclusion: { in: STATUSES }
  validates :valor_mao_obra, :valor_pecas, :valor_total, numericality: { greater_than_or_equal_to: 0 }

  scope :recentes, -> { order(created_at: :desc) }

  def calcular_totais!
    self.valor_pecas = item_ordem_servicos.sum(:subtotal)
    self.valor_total = valor_pecas + (valor_mao_obra || 0)
  end

  def avulso?
    cliente_id.nil?
  end
end
