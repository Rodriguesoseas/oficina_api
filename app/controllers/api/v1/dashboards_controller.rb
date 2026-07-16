module Api
  module V1
    class DashboardsController < ApplicationController
      def show
        hoje = Date.current
        render json: {
          motos_na_oficina: OrdemServico.where(status: 'aberta').count,
          # NOTA: usa updated_at como proxy de "finalizada_em". Se a OS for reaberta e finalizada de novo no mesmo dia, conta em dobro.
          entregas_hoje: OrdemServico.where(status: 'finalizada', updated_at: hoje.all_day).count,
          itens_estoque_baixo: ItemEstoque.estoque_baixo.count,
          faturamento_dia: OrdemServico.where(created_at: hoje.all_day).sum(:valor_total).to_f,
          ultimas_os: OrdemServico.includes(:cliente, :moto).recentes.limit(5).map { |os|
            OrdemServicoSerializer.new(os).as_json
          }
        }
      end
    end
  end
end
