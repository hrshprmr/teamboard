class CreateTasks < ActiveRecord::Migration[8.1]
  def change
    create_table :tasks do |t|
      t.string :title
      t.string :description
      t.references :tenant, null: false, foreign_key: true
      t.references :project, null: false, foreign_key: true
      t.integer :assignee_id

      t.timestamps
    end
  end
end
