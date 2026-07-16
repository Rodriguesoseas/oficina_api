require "test_helper"

class MotoTest < ActiveSupport::TestCase
  test "valida presença de marca e modelo" do
    moto = Moto.new(cliente: clientes(:joao))
    assert_not moto.valid?
    assert_includes moto.errors[:marca], "can't be blank"
    assert_includes moto.errors[:modelo], "can't be blank"
  end

  test "placa deve ser única quando informada" do
    moto = Moto.new(
      cliente: clientes(:maria),
      marca: "Honda",
      modelo: "Biz",
      placa: motos(:cg160).placa
    )
    assert_not moto.valid?
    assert_includes moto.errors[:placa], "has already been taken"
  end
end
