class CreateMecanicos < ActiveRecord::Migration[8.1]
  def change
    create_table :mecanicos do |t|
      t.string :nome, null: false
      t.string :email, null: false
      t.string :password_digest, null: false
      t.string :role, null: false, default: "mecanico"

      t.timestamps
    end

    add_index :mecanicos, :email, unique: true
  end
end
