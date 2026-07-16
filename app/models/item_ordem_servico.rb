class ItemOrdemServico < ApplicationRecord
  belongs_to :ordem_servico
  belongs_to :item_estoque

  validates :quantidade, numericality: { only_integer: true, greater_than: 0 }
  validates :preco_unitario, :subtotal, numericality: { greater_than_or_equal_to: 0 }

  before_validation :copiar_preco_do_estoque
  before_validation :calcular_subtotal
  before_create :debitar_estoque
  after_save :recalcular_totais_os
  after_destroy :estornar_estoque, :recalcular_totais_os

  private

  def copiar_preco_do_estoque
    self.preco_unitario ||= item_estoque.preco_unitario
  end

  def debitar_estoque
    item_estoque.decrement!(:quantidade, quantidade)
  end

  def estornar_estoque
    item_estoque.increment!(:quantidade, quantidade)
  end

  def calcular_subtotal
    return if quantidade.blank? || preco_unitario.blank?

    self.subtotal = quantidade * preco_unitario
  end

  def recalcular_totais_os
    ordem_servico.calcular_totais!
    ordem_servico.save!
  end
end
