module Api
  module V1
    class MotoSerializer
      include Alba::Resource

      attributes :id, :cliente_id, :marca, :modelo, :placa, :quilometragem, :created_at, :updated_at

      attribute :cliente_nome do |moto|
        moto.cliente&.nome
      end
    end
  end
end
