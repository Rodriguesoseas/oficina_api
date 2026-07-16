require "test_helper"

class OrdemServicoTest < ActiveSupport::TestCase
  test "calcula totais a partir dos itens" do
    os = ordem_servicos(:joao_oleo)
    os.calcular_totais!
    assert_equal 63.00, os.valor_pecas.to_f
    assert_equal 113.00, os.valor_total.to_f
  end

  test "identifica atendimento avulso" do
    assert ordem_servicos(:avulso).avulso?
    assert_not ordem_servicos(:joao_oleo).avulso?
  end
end
