# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.1].define(version: 2026_07_17_000002) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "clientes", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "nome"
    t.string "telefone"
    t.datetime "updated_at", null: false
    t.index ["nome"], name: "index_clientes_on_nome"
    t.index ["telefone"], name: "index_clientes_on_telefone", unique: true
  end

  create_table "item_estoques", force: :cascade do |t|
    t.boolean "ativo", default: true, null: false
    t.string "categoria", default: "oleo", null: false
    t.datetime "created_at", null: false
    t.integer "estoque_minimo"
    t.string "nome"
    t.decimal "preco_unitario", precision: 10, scale: 2, default: "0.0", null: false
    t.integer "quantidade"
    t.datetime "updated_at", null: false
    t.index ["categoria", "ativo"], name: "index_item_estoques_on_categoria_and_ativo"
  end

  create_table "item_ordem_servicos", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.bigint "item_estoque_id", null: false
    t.bigint "ordem_servico_id", null: false
    t.decimal "preco_unitario", precision: 10, scale: 2, null: false
    t.integer "quantidade", default: 1, null: false
    t.decimal "subtotal", precision: 10, scale: 2, null: false
    t.datetime "updated_at", null: false
    t.index ["item_estoque_id"], name: "index_item_ordem_servicos_on_item_estoque_id"
    t.index ["ordem_servico_id"], name: "index_item_ordem_servicos_on_ordem_servico_id"
  end

  create_table "mecanicos", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "email", null: false
    t.string "nome", null: false
    t.string "password_digest", null: false
    t.string "role", default: "mecanico", null: false
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_mecanicos_on_email", unique: true
  end

  create_table "motos", force: :cascade do |t|
    t.bigint "cliente_id", null: false
    t.datetime "created_at", null: false
    t.string "marca"
    t.string "modelo"
    t.string "placa"
    t.integer "quilometragem"
    t.datetime "updated_at", null: false
    t.index ["cliente_id"], name: "index_motos_on_cliente_id"
    t.index ["placa"], name: "index_motos_on_placa", unique: true, where: "((placa IS NOT NULL) AND ((placa)::text <> ''::text))"
  end

  create_table "ordem_servicos", force: :cascade do |t|
    t.string "avulso_moto_descricao"
    t.string "avulso_nome"
    t.string "avulso_telefone"
    t.bigint "cliente_id"
    t.datetime "created_at", null: false
    t.text "diagnostico"
    t.string "mecanico"
    t.bigint "mecanico_id"
    t.bigint "moto_id"
    t.text "observacao"
    t.datetime "prazo"
    t.text "problema"
    t.integer "quilometragem"
    t.string "status", default: "aberta"
    t.bigint "tipo_servico_id"
    t.datetime "updated_at", null: false
    t.decimal "valor_mao_obra", precision: 10, scale: 2, default: "0.0", null: false
    t.decimal "valor_pecas", precision: 10, scale: 2, default: "0.0", null: false
    t.decimal "valor_total", precision: 10, scale: 2, default: "0.0", null: false
    t.index ["cliente_id", "created_at"], name: "index_ordem_servicos_on_cliente_id_and_created_at"
    t.index ["cliente_id"], name: "index_ordem_servicos_on_cliente_id"
    t.index ["mecanico_id"], name: "index_ordem_servicos_on_mecanico_id"
    t.index ["moto_id", "created_at"], name: "index_ordem_servicos_on_moto_id_and_created_at"
    t.index ["moto_id"], name: "index_ordem_servicos_on_moto_id"
    t.index ["tipo_servico_id"], name: "index_ordem_servicos_on_tipo_servico_id"
    t.check_constraint "status::text = ANY (ARRAY['aberta'::character varying, 'finalizada'::character varying]::text[])", name: "ordem_servicos_status_check"
  end

  create_table "tipo_servicos", force: :cascade do |t|
    t.boolean "ativo", default: true, null: false
    t.datetime "created_at", null: false
    t.string "nome", null: false
    t.integer "ordem", default: 0, null: false
    t.datetime "updated_at", null: false
    t.decimal "valor_mao_obra_padrao", precision: 10, scale: 2, default: "0.0", null: false
    t.index ["ativo", "ordem"], name: "index_tipo_servicos_on_ativo_and_ordem"
  end

  add_foreign_key "item_ordem_servicos", "item_estoques"
  add_foreign_key "item_ordem_servicos", "ordem_servicos"
  add_foreign_key "motos", "clientes"
  add_foreign_key "ordem_servicos", "clientes"
  add_foreign_key "ordem_servicos", "mecanicos"
  add_foreign_key "ordem_servicos", "motos"
  add_foreign_key "ordem_servicos", "tipo_servicos"
end
