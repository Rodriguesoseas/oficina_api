require "test_helper"

class ItemEstoqueTest < ActiveSupport::TestCase
  test "valida categoria permitida" do
    item = ItemEstoque.new(nome: "Teste", categoria: "invalida", quantidade: 1, estoque_minimo: 0, preco_unitario: 10)
    assert_not item.valid?
    assert_includes item.errors[:categoria], "is not included in the list"
  end

  test "detecta estoque baixo" do
    assert item_estoques(:pastilha).estoque_baixo?
    assert_not item_estoques(:oleo).estoque_baixo?
  end
end
