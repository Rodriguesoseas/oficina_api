class AddQuilometragemToMotos < ActiveRecord::Migration[8.1]
  def change
    add_column :motos, :quilometragem, :integer
    add_index :motos, :placa, unique: true, where: "placa IS NOT NULL AND placa != ''"
  end
end
