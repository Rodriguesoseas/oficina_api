class AddMecanicoToOrdemServicos < ActiveRecord::Migration[8.1]
  def change
    add_reference :ordem_servicos, :mecanico, foreign_key: true
  end
end
