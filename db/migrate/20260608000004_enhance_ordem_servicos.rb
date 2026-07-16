class EnhanceOrdemServicos < ActiveRecord::Migration[8.1]
  def up
    change_column_null :ordem_servicos, :cliente_id, true
    change_column_null :ordem_servicos, :moto_id, true

    add_reference :ordem_servicos, :tipo_servico, null: true, foreign_key: true
    add_column :ordem_servicos, :valor_pecas, :decimal, precision: 10, scale: 2, null: false, default: 0
    add_column :ordem_servicos, :valor_mao_obra, :decimal, precision: 10, scale: 2, null: false, default: 0
    add_column :ordem_servicos, :valor_total, :decimal, precision: 10, scale: 2, null: false, default: 0
    add_column :ordem_servicos, :quilometragem, :integer
    add_column :ordem_servicos, :avulso_nome, :string
    add_column :ordem_servicos, :avulso_telefone, :string
    add_column :ordem_servicos, :avulso_moto_descricao, :string

    execute <<~SQL.squish
      UPDATE ordem_servicos SET valor_total = COALESCE(valor, 0) WHERE valor IS NOT NULL
    SQL

    remove_column :ordem_servicos, :valor

    change_column_default :ordem_servicos, :status, "concluido"
    execute <<~SQL.squish
      UPDATE ordem_servicos SET status = 'concluido' WHERE status IS NULL OR status = 'MyString'
    SQL

    add_index :ordem_servicos, [ :moto_id, :created_at ]
    add_index :ordem_servicos, [ :cliente_id, :created_at ]
  end

  def down
    add_column :ordem_servicos, :valor, :decimal
    execute <<~SQL.squish
      UPDATE ordem_servicos SET valor = valor_total
    SQL

    remove_index :ordem_servicos, [ :cliente_id, :created_at ]
    remove_index :ordem_servicos, [ :moto_id, :created_at ]
    remove_column :ordem_servicos, :avulso_moto_descricao
    remove_column :ordem_servicos, :avulso_telefone
    remove_column :ordem_servicos, :avulso_nome
    remove_column :ordem_servicos, :quilometragem
    remove_column :ordem_servicos, :valor_total
    remove_column :ordem_servicos, :valor_mao_obra
    remove_column :ordem_servicos, :valor_pecas
    remove_reference :ordem_servicos, :tipo_servico, foreign_key: true
    change_column_null :ordem_servicos, :moto_id, false
    change_column_null :ordem_servicos, :cliente_id, false
  end
end
