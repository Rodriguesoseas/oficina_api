module Api
  module V1
    class ClienteSerializer
      include Alba::Resource

      attributes :id, :nome, :telefone, :created_at, :updated_at
    end
  end
end
