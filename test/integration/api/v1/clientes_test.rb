require "test_helper"

class Api::V1::ClientesTest < ActionDispatch::IntegrationTest
  setup do
    @headers = { "Authorization" => "Bearer dev-token", "Content-Type" => "application/json" }
  end

  test "GET /api/v1/clientes busca por nome" do
    get "/api/v1/clientes?q=#{CGI.escape("João")}", headers: @headers
    assert_response :success
    json = JSON.parse(response.body)
    assert json.any? { |c| c["nome"].include?("João") }
  end

  test "POST /api/v1/clientes cria cliente" do
    post "/api/v1/clientes",
      params: { cliente: { nome: "Pedro", telefone: "11966665555" } }.to_json,
      headers: @headers

    assert_response :created
    assert_equal "Pedro", JSON.parse(response.body)["nome"]
  end
end
