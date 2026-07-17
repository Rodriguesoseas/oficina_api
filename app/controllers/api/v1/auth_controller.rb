module Api
  module V1
    class AuthController < ApplicationController
      skip_before_action :authenticate_api_token!, only: [ :status, :setup, :login ]

      def status
        render json: { admin_exists: Mecanico.exists?(role: "admin") }
      end

      def setup
        if Mecanico.exists?(role: "admin")
          return render json: { error: { code: "forbidden", message: "Admin já existe" } }, status: :forbidden
        end

        mecanico = Mecanico.new(
          nome: params[:nome],
          email: params[:email],
          password: params[:password],
          password_confirmation: params[:password],
          role: "admin"
        )

        if mecanico.save
          token = JsonWebToken.encode(mecanico_id: mecanico.id, role: mecanico.role)
          render json: {
            token: token,
            mecanico: MecanicoSerializer.new(mecanico).as_json
          }, status: :created
        else
          render_validation_errors(mecanico)
        end
      end

      def login
        mecanico = Mecanico.find_by(email: params[:email])

        if mecanico&.authenticate(params[:password])
          token = JsonWebToken.encode(mecanico_id: mecanico.id, role: mecanico.role)
          render json: {
            token: token,
            mecanico: MecanicoSerializer.new(mecanico).as_json
          }
        else
          render json: { error: { code: "unauthorized", message: "Email ou senha inválidos" } }, status: :unauthorized
        end
      end

      def me
        render json: { mecanico: MecanicoSerializer.new(current_user).as_json }
      end
    end
  end
end
