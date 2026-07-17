module Api
  module V1
    module Admin
      class MecanicosController < ApplicationController
        before_action :ensure_admin!

        def index
          mecanicos = Mecanico.order(:nome)
          render json: mecanicos.map { |m| MecanicoSerializer.new(m).as_json }
        end

        def create
          mecanico = Mecanico.new(
            nome: params[:nome],
            email: params[:email],
            password: params[:password],
            password_confirmation: params[:password],
            role: "mecanico"
          )

          if mecanico.save
            render json: MecanicoSerializer.new(mecanico).as_json, status: :created
          else
            render_validation_errors(mecanico)
          end
        end

        private

        def ensure_admin!
          unless current_user.admin?
            render json: { error: { code: "forbidden", message: "Apenas administradores podem gerenciar mecânicos" } }, status: :forbidden
          end
        end
      end
    end
  end
end
