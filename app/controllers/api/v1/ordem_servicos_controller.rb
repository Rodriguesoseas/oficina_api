module Api
  module V1
    class OrdemServicosController < ApplicationController
      wrap_parameters :ordem_servico, include: [ :cliente_id, :moto_id, :problema, :diagnostico, :prazo, :mecanico, :observacao, :item_ordem_servicos_attributes ], only: [ :create, :update ]

      def show
        ordem = OrdemServico.includes(:cliente, :moto, :tipo_servico, item_ordem_servicos: :item_estoque).find(params[:id])
        render json: OrdemServicoSerializer.new(ordem).as_json
      end

      def create
        ordem = OrdemServico.new(ordem_params)
        ordem.mecanico_id = current_user.id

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

        unless current_user.admin?
          ordens = ordens.where(mecanico_id: current_user.id)
        end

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

      def destroy
        ordem = OrdemServico.find(params[:id])
        ordem.destroy!
        head :no_content
      end

      def rapido
        ordem = OrdemServico.new(
          cliente_id: params[:cliente_id],
          moto_id: params[:moto_id],
          tipo_servico_id: params[:tipo_servico_id],
          valor_mao_obra: params[:valor_mao_obra] || 0,
          quilometragem: params[:quilometragem],
          observacao: params[:observacao],
          status: "aberta",
          avulso_nome: params.dig(:avulso, :nome),
          avulso_telefone: params.dig(:avulso, :telefone),
          avulso_moto_descricao: params.dig(:avulso, :moto_descricao),
          mecanico_id: current_user.id
        )

        (params[:itens] || []).each do |item|
          ordem.item_ordem_servicos.build(
            item_estoque_id: item[:item_estoque_id],
            quantidade: item[:quantidade]
          )
        end

        if ordem.save
          render json: OrdemServicoSerializer.new(ordem).as_json, status: :created
        else
          render_validation_errors(ordem)
        end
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

        unless current_user.admin?
          ordens = ordens.where(mecanico_id: current_user.id)
        end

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
