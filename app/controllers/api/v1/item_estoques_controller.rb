module Api
  module V1
    class ItemEstoquesController < ApplicationController
      def index
        itens = params[:todos] == "true" ? ItemEstoque.order(:categoria, :nome) : ItemEstoque.ativos

        if params[:estoque_baixo] == "true"
          itens = itens.estoque_baixo
        end

        render json: itens.map { |i| ItemEstoqueSerializer.new(i).as_json }
      end

      def show
        item = ItemEstoque.find(params[:id])
        render json: ItemEstoqueSerializer.new(item).as_json
      end

      def create
        item = ItemEstoque.new(item_estoque_params)
        if item.save
          render json: ItemEstoqueSerializer.new(item).as_json, status: :created
        else
          render_validation_errors(item)
        end
      end

      def update
        item = ItemEstoque.find(params[:id])
        if item.update(item_estoque_params)
          render json: ItemEstoqueSerializer.new(item).as_json
        else
          render_validation_errors(item)
        end
      end

      private

      def item_estoque_params
        params.require(:item_estoque).permit(:nome, :categoria, :quantidade, :estoque_minimo, :preco_unitario, :ativo)
      end
    end
  end
end
