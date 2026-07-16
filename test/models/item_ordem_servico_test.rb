require "test_helper"

class ItemOrdemServicoTest < ActiveSupport::TestCase
  test "calcula subtotal automaticamente" do
    item = ItemOrdemServico.new(
      ordem_servico: ordem_servicos(:avulso),
      item_estoque: item_estoques(:oleo),
      quantidade: 2,
      preco_unitario: 45.00
    )
    item.valid?
    assert_equal 90.00, item.subtotal.to_f
  end
end
