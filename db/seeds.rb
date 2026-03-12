# Clear existing data except Users
Sku.destroy_all
Category.destroy_all
ASkuDetail.destroy_all
BSkuDetail.destroy_all
CSkuDetail.destroy_all

def create_skus(category, skus_data)
  skus_data.each do |data|
    s = Sku.new(
      name: data[:sku],
      category: category,
      status: 'active',
      visible: true
    )
    s.skuable = ASkuDetail.new(
      model: data[:model],
      pixel_pitch: data[:pixel_pitch],
      module_size: data[:module_size],
      scan_method: data[:scan_method],
      cabinet_size: data[:cabinet_size],
      cabinet_weight: data[:cabinet_weight],
      brightness: data[:brightness],
      standard_features: data[:features]
    )
    s.save!
  end
end

# 3 LED Categories (A Class)
cat_processor = Category.create!(name: 'LED Video Processor', category_kind: 'a')
cat_control = Category.create!(name: 'LED Control Card', category_kind: 'a')
cat_modules = Category.create!(name: 'LED Modules', category_kind: 'a')

puts "Created 3 categories"

# 10 SKU in total (4 + 3 + 3)

# Category 1: LED Video Processor (4 SKU)
create_skus(cat_processor, [
  { 
    sku: 'VX16s', model: 'VX16s', pixel_pitch: 'N/A', module_size: 'N/A', scan_method: 'N/A', 
    cabinet_size: '482.6 × 372.0 × 88.1 mm', cabinet_weight: '6.5 kg', brightness: 'N/A', 
    features: "All-in-one controller, 16 Ethernet ports, 10.4 million pixels." 
  },
  { 
    sku: 'N9', model: 'N9', pixel_pitch: 'N/A', module_size: 'N/A', scan_method: 'N/A', 
    cabinet_size: '482.6 × 355.0 × 132.5 mm', cabinet_weight: '9.5 kg', brightness: 'N/A', 
    features: "Seamless switcher, Multi-screen management, 4K input." 
  },
  { 
    sku: 'VX4S-N', model: 'VX4S-N', pixel_pitch: 'N/A', module_size: 'N/A', scan_method: 'N/A', 
    cabinet_size: '482.6 × 250.0 × 45.0 mm', cabinet_weight: '2.55 kg', brightness: 'N/A', 
    features: "Professional LED display controller with excellent image quality." 
  },
  { 
    sku: 'VX6s', model: 'VX6s', pixel_pitch: 'N/A', module_size: 'N/A', scan_method: 'N/A', 
    cabinet_size: '482.6 × 372.0 × 45.0 mm', cabinet_weight: '3.5 kg', brightness: 'N/A', 
    features: "7 Ethernet ports, support for up to 3.9 million pixels." 
  }
])

# Category 2: LED Control Card (3 SKU)
create_skus(cat_control, [
  { 
    sku: 'MCTRL300', model: 'MCTRL300', pixel_pitch: 'N/A', module_size: 'N/A', scan_method: 'N/A', 
    cabinet_size: '204 × 160 × 48 mm', cabinet_weight: '1.0 kg', brightness: 'N/A', 
    features: "Standard controller, 1.3 million pixels, USB interface." 
  },
  { 
    sku: 'Taurus T6', model: 'T6', pixel_pitch: 'N/A', module_size: 'N/A', scan_method: 'N/A', 
    cabinet_size: '278.5 × 139.5 × 45.0 mm', cabinet_weight: '1.3 kg', brightness: 'N/A', 
    features: "Multimedia player, Dual-mode, PC-free playback." 
  },
  { 
    sku: 'DH7512', model: 'DH7512', pixel_pitch: 'N/A', module_size: 'N/A', scan_method: 'N/A', 
    cabinet_size: '145.6 × 91.5 × 18 mm', cabinet_weight: '0.1 kg', brightness: 'N/A', 
    features: "Universal receiving card, support for 512x512 pixels." 
  }
])

# Category 3: LED Modules (3 SKU)
create_skus(cat_modules, [
  { 
    sku: 'P2.5 Indoor', model: 'P2.5-I', pixel_pitch: '2.5 mm', module_size: '320 × 160 mm', 
    scan_method: '1/32 Scan', cabinet_size: '640 × 480 mm', cabinet_weight: '7.5 kg', brightness: '800 cd/m²', 
    features: "High refresh rate, wide viewing angle." 
  },
  { 
    sku: 'P3.91 Outdoor', model: 'P3.91-O', pixel_pitch: '3.91 mm', module_size: '250 × 250 mm', 
    scan_method: '1/16 Scan', cabinet_size: '500 × 500 mm', cabinet_weight: '8.5 kg', brightness: '5500 cd/m²', 
    features: "IP65 Waterproof, high brightness." 
  },
  { 
    sku: 'P1.875 Fine Pitch', model: 'P1.875-FP', pixel_pitch: '1.875 mm', module_size: '240 × 120 mm', 
    scan_method: '1/32 Scan', cabinet_size: '480 × 480 mm', cabinet_weight: '6.0 kg', brightness: '600 cd/m²', 
    features: "Golden ratio 16:9 cabinet design, UHD resolution." 
  }
])

puts "Created 10 SKU products"
