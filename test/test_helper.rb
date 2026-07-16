ENV["RAILS_ENV"] ||= "test"
require_relative "../config/environment"
require "rails/test_help"

ActiveRecord.verify_foreign_keys_for_fixtures = false

# PostgreSQL sem superuser: DELETE por tabela quebra FKs; TRUNCATE CASCADE + inserts ordenados.
module FixtureTruncatePatch
  def insert_fixtures_set(fixture_set, tables_to_delete = [])
    if tables_to_delete.any?
      quoted = tables_to_delete.map { |table| quote_table_name(table) }.join(", ")
      execute("TRUNCATE TABLE #{quoted} RESTART IDENTITY CASCADE")
    end

    fixture_inserts = build_fixture_statements(fixture_set)
    transaction(requires_new: true) do
      execute_batch(fixture_inserts, "Fixtures Load")
    end
  end
end
ActiveRecord::ConnectionAdapters::DatabaseStatements.prepend(FixtureTruncatePatch)

module ActiveSupport
  class TestCase
    parallelize(workers: :number_of_processors)

    FIXTURE_LOAD_ORDER = %w[
      clientes
      tipo_servicos
      item_estoques
      motos
      ordem_servicos
      item_ordem_servicos
    ].freeze

    class << self
      def fixtures(*fixture_set_names)
        if fixture_set_names.first == :all
          super
        else
          names = fixture_set_names.flatten.map(&:to_s)
          super(*names)
          self.fixture_table_names = names
        end
      end
    end

    fixtures(*FIXTURE_LOAD_ORDER)
  end
end
