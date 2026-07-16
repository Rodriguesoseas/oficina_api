class CreateItemEstoques < ActiveRecord::Migration[8.1]
  def change
    create_table :item_estoques do |t|
      t.string :nome
      t.integer :quantidade
      t.integer :estoque_minimo

      t.timestamps
    end
  end
end
