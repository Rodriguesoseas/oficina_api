module Api
  module V1
    class OrdemServicoSerializer
      include Alba::Resource

      attributes :id, :cliente_id, :moto_id, :tipo_servico_id, :status,
                 :valor_pecas, :valor_mao_obra, :valor_total, :quilometragem,
                 :observacao, :avulso_nome, :avulso_telefone, :avulso_moto_descricao,
                 :problema, :diagnostico, :prazo, :mecanico,
                 :created_at, :updated_at

      attribute :avulso do |os|
        os.avulso?
      end

      attribute :cliente_nome do |os|
        os.cliente&.nome
      end

      attribute :cliente_telefone do |os|
        os.cliente&.telefone
      end

      attribute :moto_descricao do |os|
        moto = os.moto
        moto ? "#{moto.marca} #{moto.modelo} (#{moto.placa})" : nil
      end

      attribute :moto_placa do |os|
        os.moto&.placa
      end

      attribute :mecanico_id do |os|
        os.mecanico_id
      end

      attribute :mecanico_nome do |os|
        os.mecanico&.nome
      end

      one :cliente, resource: ClienteSerializer, if: proc { |os| os.cliente.present? }
      one :moto, resource: MotoSerializer, if: proc { |os| os.moto.present? }
      many :item_ordem_servicos, resource: ItemOrdemServicoSerializer
    end
  end
end
