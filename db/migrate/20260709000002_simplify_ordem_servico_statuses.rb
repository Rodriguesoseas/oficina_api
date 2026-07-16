class SimplifyOrdemServicoStatuses < ActiveRecord::Migration[8.1]
  def up
    execute <<~SQL.squish
      UPDATE ordem_servicos SET status = 'aberta' WHERE status = 'em_andamento'
    SQL

    execute <<~SQL.squish
      UPDATE ordem_servicos SET status = 'finalizada' WHERE status = 'cancelada'
    SQL

    add_check_constraint :ordem_servicos, "status IN ('aberta', 'finalizada')", name: 'ordem_servicos_status_check'
  end

  def down
    remove_check_constraint :ordem_servicos, name: 'ordem_servicos_status_check'
  end
end
