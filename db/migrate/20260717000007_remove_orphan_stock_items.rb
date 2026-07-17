class RemoveOrphanStockItems < ActiveRecord::Migration[8.1]
  def up
    ItemEstoque.where(ativo: false)
               .where.missing(:item_ordem_servicos)
               .destroy_all
  end

  def down
  end
end
