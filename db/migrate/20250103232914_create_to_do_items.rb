class CreateToDoItems < ActiveRecord::Migration[8.0]
  def change
    create_table :to_do_items do |t|
      t.string :title, null: false
      t.boolean :completed, default: false
      t.references :user, null: false, foreign_key: true

      t.timestamps
    end
  end
end
