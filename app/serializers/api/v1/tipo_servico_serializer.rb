module Api
  module V1
    class TipoServicoSerializer
      include Alba::Resource

      attributes :id, :nome, :valor_mao_obra_padrao, :ativo, :ordem
    end
  end
end
