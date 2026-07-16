module Api
  module V1
    class MotosController < ApplicationController
      def show
        moto = Moto.includes(:cliente).find(params[:id])
        render json: MotoSerializer.new(moto).as_json.merge(
          historico_resumo: moto.ordem_servicos.includes(:tipo_servico).recentes.limit(5).map { |os| resumo_os(os) }
        )
      end

      def create
        moto = Moto.new(moto_params)
        if moto.save
          render json: MotoSerializer.new(moto).as_json, status: :created
        else
          render_validation_errors(moto)
        end
      end

      private

      def moto_params
        params.require(:moto).permit(:cliente_id, :marca, :modelo, :placa, :quilometragem)
      end

      def resumo_os(os)
        {
          id: os.id,
          tipo_servico: os.tipo_servico&.nome,
          valor_total: os.valor_total,
          created_at: os.created_at
        }
      end
    end
  end
end
