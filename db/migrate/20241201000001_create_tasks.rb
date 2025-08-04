class CreateTasks < ActiveRecord::Migration[8.0]
  def change
    create_table :tasks do |t|
      t.string :title, null: false
      t.text :description, null: false
      t.boolean :completed, default: false

      t.timestamps
    end

    add_index :tasks, :completed
    add_index :tasks, :created_at
  end
end
