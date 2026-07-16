module Api
  module V1
    class OrdemServicosController < ApplicationController
      wrap_parameters :ordem_servico, include: [:cliente_id, :moto_id, :problema, :diagnostico, :prazo, :mecanico, :observacao, :item_ordem_servicos_attributes]

      def show
        ordem = OrdemServico.includes(:cliente, :moto, :tipo_servico, item_ordem_servicos: :item_estoque).find(params[:id])
        render json: OrdemServicoSerializer.new(ordem).as_json
      end

      def create
        ordem = OrdemServico.new(ordem_params)

        if ordem.save
          render json: OrdemServicoSerializer.new(ordem).as_json, status: :created
        else
          render_validation_errors(ordem)
        end
      end

      def update
        ordem = OrdemServico.find(params[:id])
        if ordem.update(ordem_params)
          render json: OrdemServicoSerializer.new(ordem).as_json
        else
          render_validation_errors(ordem)
        end
      end

      def recentes
        ordens = OrdemServico.includes(:cliente, :moto, :tipo_servico, item_ordem_servicos: :item_estoque)

        if params[:status].present?
          ordens = ordens.where(status: params[:status])
        end

        if params[:q].present?
          q = "%#{params[:q]}%"
          ordens = ordens
            .left_joins(:cliente)
            .where("clientes.nome ILIKE ? OR CAST(ordem_servicos.id AS TEXT) LIKE ?", q, q)
        end

        ordens = ordens.recentes.limit(20)
        render json: ordens.map { |os| OrdemServicoSerializer.new(os).as_json }
      end

      def status
        ordem = OrdemServico.find(params[:id])
        novo_status = params[:status]

        unless %w[aberta finalizada].include?(novo_status)
          return render json: { error: "Status inválido" }, status: :unprocessable_entity
        end

        ordem.update!(status: novo_status)
        render json: OrdemServicoSerializer.new(ordem).as_json
      end

      def prazos
        ordens = OrdemServico.where.not(prazo: nil)
          .includes(:cliente, :moto)
          .order(:prazo)
          .limit(100)
        render json: ordens.map { |os|
          {
            id: os.id,
            titulo: os.cliente&.nome || "OS ##{os.id}",
            tipo: "entrega",
            data_inicio: os.prazo,
            descricao: os.moto ? "#{os.moto.marca} #{os.moto.modelo} (#{os.moto.placa})" : nil,
            status: os.status
          }
        }
      end

      private

      def ordem_params
        params.require(:ordem_servico).permit(
          :cliente_id, :moto_id, :problema, :diagnostico,
          :prazo, :mecanico, :observacao,
          item_ordem_servicos_attributes: [
            :id, :item_estoque_id, :quantidade, :_destroy
          ]
        )
      end
    end
  end
end