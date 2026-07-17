class AddFieldsToOrdemServicos < ActiveRecord::Migration[8.1]
  def change
    add_column :ordem_servicos, :problema, :text
    add_column :ordem_servicos, :prazo, :datetime
    add_column :ordem_servicos, :mecanico, :string
    add_column :ordem_servicos, :diagnostico, :text
  end
end
