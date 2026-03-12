class ChangeASkuDetailFields < ActiveRecord::Migration[8.0]
  def change
    change_table :a_sku_details do |t|
      # Remove old fields
      t.remove :net_capacity, :unit_dimensions, :packaging_dimensions, :voltage_frequency, :temp_range
      
      # Add new LED fields
      t.string :model
      t.string :pixel_pitch
      t.string :module_size
      t.string :scan_method
      t.string :cabinet_size
      t.string :cabinet_weight
      t.string :brightness
    end
  end
end
