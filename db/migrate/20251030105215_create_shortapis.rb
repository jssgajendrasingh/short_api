class CreateShortapis < ActiveRecord::Migration[7.2]
  def change
    create_table :shortapis do |t|
      t.string :original_url
      t.string :short_url

      t.timestamps
    end
  end
end
