class CreateSosReports < ActiveRecord::Migration[7.1]
  def change
    create_table :sos_reports do |t|
      t.float :latitude, null: false
      t.float :longitude, null: false
      t.string :status, null: false, default: "active"

      t.timestamps
    end
  end
end
