class CreateDevelopers < ActiveRecord::Migration[8.0]
  def change
    create_table :developers do |t|
      t.references :user, null: false, foreign_key: true
      t.string :name
      t.string :title
      t.string :location
      t.text :bio
      t.boolean :available
      t.boolean :featured
      t.decimal :hourly_rate
      t.integer :experience_years
      t.string :github_url
      t.string :linkedin_url
      t.string :portfolio_url
      t.string :phone

      t.timestamps
    end
  end
end
