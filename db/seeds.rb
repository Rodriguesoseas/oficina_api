tipos_servico = [
  { nome: "Troca de óleo", valor_mao_obra_padrao: 50.00, ordem: 1 },
  { nome: "Revisão", valor_mao_obra_padrao: 120.00, ordem: 2 },
  { nome: "Freio", valor_mao_obra_padrao: 80.00, ordem: 3 },
  { nome: "Relação", valor_mao_obra_padrao: 150.00, ordem: 4 },
  { nome: "Pneu", valor_mao_obra_padrao: 40.00, ordem: 5 },
  { nome: "Elétrica", valor_mao_obra_padrao: 90.00, ordem: 6 },
  { nome: "Outros", valor_mao_obra_padrao: 60.00, ordem: 7 }
]

tipos_servico.each do |attrs|
  TipoServico.find_or_create_by!(nome: attrs[:nome]) do |tipo|
    tipo.valor_mao_obra_padrao = attrs[:valor_mao_obra_padrao]
    tipo.ordem = attrs[:ordem]
    tipo.ativo = true
  end
end

itens_estoque = [
  { nome: "Óleo 1L", categoria: "oleo", quantidade: 20, estoque_minimo: 5, preco_unitario: 45.00 },
  { nome: "Filtro de óleo", categoria: "filtro", quantidade: 15, estoque_minimo: 5, preco_unitario: 18.00 },
  { nome: "Pastilha dianteira", categoria: "pastilha", quantidade: 8, estoque_minimo: 3, preco_unitario: 65.00 },
  { nome: "Lona de freio", categoria: "lona", quantidade: 10, estoque_minimo: 4, preco_unitario: 35.00 },
  { nome: "Kit relação", categoria: "relacao", quantidade: 5, estoque_minimo: 2, preco_unitario: 180.00 },
  { nome: "Pneu 100/80-17", categoria: "pneu", quantidade: 6, estoque_minimo: 2, preco_unitario: 220.00 },
  { nome: "Cabo de embreagem", categoria: "cabos", quantidade: 4, estoque_minimo: 2, preco_unitario: 25.00 },
  { nome: "Vela NGK", categoria: "velas", quantidade: 12, estoque_minimo: 4, preco_unitario: 22.00 },
  { nome: "Bateria 5Ah", categoria: "bateria", quantidade: 3, estoque_minimo: 1, preco_unitario: 150.00 }
]

itens_estoque.each do |attrs|
  ItemEstoque.find_or_create_by!(nome: attrs[:nome]) do |item|
    item.categoria = attrs[:categoria]
    item.quantidade = attrs[:quantidade]
    item.estoque_minimo = attrs[:estoque_minimo]
    item.preco_unitario = attrs[:preco_unitario]
    item.ativo = true
  end
end

admin = Mecanico.find_or_create_by!(email: "a2mmotos@gmail.com") do |m|
  m.nome = "Admin"
  m.password = "a2mmotos"
  m.role = "admin"
end

puts "Admin criado: #{admin.email} (#{admin.role})"
