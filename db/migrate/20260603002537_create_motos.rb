class CreateMotos < ActiveRecord::Migration[8.1]
  def change
    create_table :motos do |t|
      t.string :marca
      t.string :modelo
      t.string :placa
      t.references :cliente, null: false, foreign_key: true

      t.timestamps
    end
  end
end
