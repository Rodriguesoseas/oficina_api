class FixOrdemServicoStatusDefault < ActiveRecord::Migration[8.1]
  def up
    # Atualiza registros existentes com status "concluido" para "finalizada"
    execute <<~SQL.squish
      UPDATE ordem_servicos SET status = 'finalizada' WHERE status = 'concluido'
    SQL

    # Altera o default da coluna status para "aberta" (mais adequado para novas OS)
    change_column_default :ordem_servicos, :status, "aberta"
  end

  def down
    change_column_default :ordem_servicos, :status, "concluido"
  end
end
