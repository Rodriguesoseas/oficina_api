module Api
  module V1
    class ItemEstoqueSerializer
      include Alba::Resource

      attributes :id, :nome, :categoria, :quantidade, :estoque_minimo, :preco_unitario, :ativo

      attribute :estoque_baixo do |item|
        item.estoque_baixo?
      end
    end
  end
end
