class Users < ActiveRecord::Migration[8.0]
  def change
    # テーブル名は他のアプリと衝突しないよう cs4_users にしています
    create_table :users do |t|
      t.string :uid, null: false
      t.string :pass, null: false
      t.timestamps
    end

    add_index :users, :uid, unique: true
  end
end
