class AddUniqueIndexToClientesTelefone < ActiveRecord::Migration[8.1]
  def change
    add_index :clientes, :telefone, unique: true
    add_index :clientes, :nome
  end
end
