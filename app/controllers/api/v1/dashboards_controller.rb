module Api
  module V1
    class DashboardsController < ApplicationController
      def show
        hoje = Date.current
        ordens_scope = current_user.admin? ? OrdemServico.all : OrdemServico.where(mecanico_id: current_user.id)

        render json: {
          motos_na_oficina: ordens_scope.where(status: "aberta").count,
          entregas_hoje: ordens_scope.where(status: "finalizada", updated_at: hoje.all_day).count,
          itens_estoque_baixo: ItemEstoque.ativos.estoque_baixo.count,
          faturamento_dia: ordens_scope.where(created_at: hoje.all_day).sum(:valor_total).to_f,
          ultimas_os: ordens_scope.includes(:cliente, :moto).recentes.limit(5).map { |os|
            OrdemServicoSerializer.new(os).as_json
          }
        }
      end
    end
  end
end
