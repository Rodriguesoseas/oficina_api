module Api
  module V1
    class ItemOrdemServicoSerializer
      include Alba::Resource

      attributes :id, :item_estoque_id, :quantidade, :preco_unitario, :subtotal

      one :item_estoque, resource: ItemEstoqueSerializer
    end
  end
end
