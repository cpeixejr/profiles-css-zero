class CreateDevelopersTechnologies < ActiveRecord::Migration[8.0]
  def change
    create_table :developers_technologies, id: false do |t|
      t.references :developer, null: false, foreign_key: true
      t.references :technology, null: false, foreign_key: true
    end

    add_index :developers_technologies, [ :developer_id, :technology_id ],
              unique: true, name: 'index_developers_technologies_unique'
  end
end
