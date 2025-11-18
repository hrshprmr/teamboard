class CreateProjects < ActiveRecord::Migration[8.1]
  def change
    create_table :projects do |t|
      t.string :title
      t.string :description
      t.references :tenant, null: false, foreign_key: true
      t.string :created_id

      t.timestamps
    end
  end
end
