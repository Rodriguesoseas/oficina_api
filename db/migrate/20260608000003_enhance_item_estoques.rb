class EnhanceItemEstoques < ActiveRecord::Migration[8.1]
  def change
    add_column :item_estoques, :categoria, :string, null: false, default: "oleo"
    add_column :item_estoques, :preco_unitario, :decimal, precision: 10, scale: 2, null: false, default: 0
    add_column :item_estoques, :ativo, :boolean, null: false, default: true

    add_index :item_estoques, [ :categoria, :ativo ]
  end
end
