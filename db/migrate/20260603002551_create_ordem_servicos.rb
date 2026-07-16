class CreateOrdemServicos < ActiveRecord::Migration[8.1]
  def change
    create_table :ordem_servicos do |t|
      t.references :cliente, null: false, foreign_key: true
      t.references :moto, null: false, foreign_key: true
      t.string :status
      t.decimal :valor
      t.text :observacao

      t.timestamps
    end
  end
end
