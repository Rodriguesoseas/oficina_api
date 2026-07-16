class CreateTipoServicos < ActiveRecord::Migration[8.1]
  def change
    create_table :tipo_servicos do |t|
      t.string :nome, null: false
      t.decimal :valor_mao_obra_padrao, precision: 10, scale: 2, null: false, default: 0
      t.boolean :ativo, null: false, default: true
      t.integer :ordem, null: false, default: 0

      t.timestamps
    end

    add_index :tipo_servicos, [ :ativo, :ordem ]
  end
end
