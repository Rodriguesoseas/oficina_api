require "test_helper"

class ClienteTest < ActiveSupport::TestCase
  test "valida presença de nome e telefone" do
    cliente = Cliente.new
    assert_not cliente.valid?
    assert_includes cliente.errors[:nome], "can't be blank"
    assert_includes cliente.errors[:telefone], "can't be blank"
  end

  test "normaliza telefone removendo caracteres não numéricos" do
    cliente = Cliente.create!(nome: "Teste", telefone: "(11) 99999-7777")
    assert_equal "11999997777", cliente.telefone
  end

  test "telefone deve ser único" do
    cliente = Cliente.new(nome: "Outro", telefone: clientes(:joao).telefone)
    assert_not cliente.valid?
    assert_includes cliente.errors[:telefone], "has already been taken"
  end

  test "busca por nome ou telefone" do
    resultados = Cliente.buscar("João")
    assert_includes resultados, clientes(:joao)
  end
end
