module Api
  module V1
    class ClientesController < ApplicationController
      def index
        clientes = Cliente.buscar(params[:q].presence || params[:telefone]).order(:nome).limit(50)
        render json: clientes.map { |c| ClienteSerializer.new(c).as_json }
      end

      def show
        cliente = Cliente.includes(:motos).find(params[:id])
        render json: ClienteSerializer.new(cliente).as_json.merge(
          motos: cliente.motos.map { |m| MotoSerializer.new(m).as_json }
        )
      end

      def create
        cliente = Cliente.new(cliente_params)
        if cliente.save
          render json: ClienteSerializer.new(cliente).as_json, status: :created
        else
          render_validation_errors(cliente)
        end
      end

      def update
        cliente = Cliente.find(params[:id])
        if cliente.update(cliente_params)
          render json: ClienteSerializer.new(cliente).as_json
        else
          render_validation_errors(cliente)
        end
      end

      def destroy
        cliente = Cliente.find(params[:id])
        cliente.destroy!
        head :no_content
      end

      private

      def cliente_params
        params.require(:cliente).permit(:nome, :telefone)
      end
    end
  end
end
