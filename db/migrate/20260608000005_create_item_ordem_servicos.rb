class CreateItemOrdemServicos < ActiveRecord::Migration[8.1]
  def change
    create_table :item_ordem_servicos do |t|
      t.references :ordem_servico, null: false, foreign_key: true
      t.references :item_estoque, null: false, foreign_key: true
      t.integer :quantidade, null: false, default: 1
      t.decimal :preco_unitario, precision: 10, scale: 2, null: false
      t.decimal :subtotal, precision: 10, scale: 2, null: false

      t.timestamps
    end
  end
end
