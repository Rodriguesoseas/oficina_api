module Api
  module V1
    class ApplicationController < ActionController::API
      before_action :authenticate_api_token!

      rescue_from ActiveRecord::RecordNotFound, with: :not_found
      rescue_from ActiveRecord::RecordNotDestroyed, with: :record_not_destroyed
      rescue_from ActiveRecord::RecordInvalid, with: :record_invalid
      rescue_from ApiError, with: :api_error
      rescue_from ActionController::ParameterMissing, with: :parameter_missing

      private

      def authenticate_api_token!
        token = request.headers["Authorization"]&.remove(/^Bearer\s+/i)

        if token.blank?
          return render json: { error: { code: "unauthorized", message: "Token não fornecido" } }, status: :unauthorized
        end

        payload = JsonWebToken.decode(token)

        if payload.nil?
          return render json: { error: { code: "unauthorized", message: "Token inválido ou expirado" } }, status: :unauthorized
        end

        @current_user = Mecanico.find_by(id: payload[:mecanico_id])

        if @current_user.nil?
          return render json: { error: { code: "unauthorized", message: "Usuário não encontrado" } }, status: :unauthorized
        end
      end

      def current_user
        @current_user
      end

      def current_user?
        @current_user.present?
      end

      def not_found
        render json: { error: { code: "not_found", message: "Registro não encontrado" } }, status: :not_found
      end

      def api_error(exception)
        render json: {
          error: {
            code: exception.code,
            message: exception.message,
            details: exception.details
          }
        }, status: exception.status
      end

      def parameter_missing(exception)
        render json: {
          error: { code: "parameter_missing", message: exception.message }
        }, status: :bad_request
      end

      def record_not_destroyed(exception)
        Rails.logger.error "Registro não destruído: #{exception.record.errors.full_messages}"
        render json: {
          error: {
            code: "not_destroyed",
            message: "Não foi possível excluir o registro"
          }
        }, status: :unprocessable_entity
      end

      def record_invalid(exception)
        Rails.logger.error "Registro inválido: #{exception.record.errors.full_messages}"
        render json: {
          error: {
            code: "record_invalid",
            message: "Registro inválido"
          }
        }, status: :unprocessable_entity
      end

      def render_validation_errors(record)
        Rails.logger.error "Validação falhou: #{record.errors.full_messages}"
        render json: {
          error: {
            code: "validation_error",
            message: "Dados inválidos"
          }
        }, status: :unprocessable_entity
      end
    end
  end
end
