class CreateCustomFields < ActiveRecord::Migration[7.2]
  def change
    create_table :custom_fields do |t|
      t.references :client, null: false, foreign_key: true
      t.string :label       # Display name
      t.string :name        # Unique database key
      t.string :field_type  # number, freeform, or enum
      t.json :field_options # List of options for enum fields
      t.timestamps
    end

    add_index :custom_fields, [:client_id, :name], unique: true
  end
end
