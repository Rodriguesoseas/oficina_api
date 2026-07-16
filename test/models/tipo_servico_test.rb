require "test_helper"

class TipoServicoTest < ActiveSupport::TestCase
  test "valida presença de nome" do
    tipo = TipoServico.new(valor_mao_obra_padrao: 50)
    assert_not tipo.valid?
    assert_includes tipo.errors[:nome], "can't be blank"
  end

  test "scope ativos ordena por ordem" do
    tipos = TipoServico.ativos
    assert_equal tipos.first, tipo_servicos(:troca_oleo)
  end
end
