class CreateTechnologies < ActiveRecord::Migration[8.0]
  def change
    create_table :technologies do |t|
      t.string :name
      t.string :slug
      t.text :description
      t.string :color
      t.string :icon

      t.timestamps
    end
  end
end
