module Api
  module V1
    class MecanicoSerializer
      include Alba::Resource

      attributes :id, :nome, :email, :role, :created_at, :updated_at
    end
  end
end
