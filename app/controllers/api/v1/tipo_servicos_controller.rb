module Api
  module V1
    class TipoServicosController < ApplicationController
      def index
        tipos = TipoServico.ativos
        render json: tipos.map { |t| TipoServicoSerializer.new(t).as_json }
      end
    end
  end
end
