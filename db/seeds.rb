# Очистка бази даних
puts "Cleaning database..."
Review.destroy_all
OrderItem.destroy_all
Order.destroy_all
CartItem.destroy_all
Product.destroy_all
Category.destroy_all
User.destroy_all

puts "Creating users..."

# Створення адміністратора
admin = User.create!(
  email: "admin@computershop.ua",
  password: "Admin123",
  password_confirmation: "Admin123",
  full_name: "Адміністратор Системи",
  phone_number: "+380501234567",
  role: :admin
)
# Створення менеджера
manager = User.create!(
email: "manager@computershop.ua",
password: "Manager123",
password_confirmation: "Manager123",
full_name: "Менеджер Магазину",
phone_number: "+380501234568",
role: :manager
)
# Створення тестових клієнтів
client1 = User.create!(
email: "client@example.com",
password: "Client123",
password_confirmation: "Client123",
full_name: "Іван Петренко",
phone_number: "+380501234569"
)
client2 = User.create!(
email: "user@example.com",
password: "User1234",
password_confirmation: "User1234",
full_name: "Марія Коваленко",
phone_number: "+380501234570"
)
puts "Created #{User.count} users"
puts "Creating categories..."
# Головні категорії
processors_cat = Category.create!(name: "Процесори", description: "Центральні процесори для комп'ютерів", position: 1)
gpu_cat = Category.create!(name: "Відеокарти", description: "Графічні процесори", position: 2)
motherboards_cat = Category.create!(name: "Материнські плати", description: "Основні плати для збірки ПК", position: 3)
ram_cat = Category.create!(name: "Оперативна пам'ять", description: "RAM модулі", position: 4)
storage_cat = Category.create!(name: "Накопичувачі", description: "SSD та HDD диски", position: 5)
cases_cat = Category.create!(name: "Корпуси", description: "Корпуси для ПК", position: 6)
psu_cat = Category.create!(name: "Блоки живлення", description: "PSU для комп'ютерів", position: 7)
cooling_cat = Category.create!(name: "Охолодження", description: "Системи охолодження", position: 8)
# Підкатегорії для процесорів
Category.create!(name: "Intel", parent: processors_cat, position: 1)
Category.create!(name: "AMD", parent: processors_cat, position: 2)
# Підкатегорії для відеокарт
Category.create!(name: "NVIDIA", parent: gpu_cat, position: 1)
Category.create!(name: "AMD Radeon", parent: gpu_cat, position: 2)
# Підкатегорії для накопичувачів
Category.create!(name: "SSD", parent: storage_cat, position: 1)
Category.create!(name: "HDD", parent: storage_cat, position: 2)
Category.create!(name: "M.2 NVMe", parent: storage_cat, position: 3)
puts "Created #{Category.count} categories"
puts "Creating products..."
# Процесори
Product.create!([
{
name: "AMD Ryzen 7 5800X",
description: "8-ядерний процесор для ігор та продуктивної роботи",
price: 8999,
stock_quantity: 15,
category: processors_cat,
manufacturer: "AMD",
sku: "CPU-AMD-5800X",
status: :active,
specifications: {
"Ядра": "8",
"Потоки": "16",
"Базова частота": "3.8 GHz",
"Boost частота": "4.7 GHz",
"Сокет": "AM4",
"TDP": "105W"
}
},
{
name: "Intel Core i7-12700K",
description: "12-го покоління процесор Intel з гібридною архітектурою",
price: 11499,
stock_quantity: 10,
category: processors_cat,
manufacturer: "Intel",
sku: "CPU-INTEL-12700K",
status: :active,
specifications: {
"Ядра": "12 (8P+4E)",
"Потоки": "20",
"Базова частота": "3.6 GHz",
"Boost частота": "5.0 GHz",
"Сокет": "LGA1700",
"TDP": "125W"
}
}
])
# Відеокарти
Product.create!([
{
name: "NVIDIA GeForce RTX 4070",
description: "Потужна відеокарта для ігор у 1440p та 4K",
price: 22999,
stock_quantity: 8,
category: gpu_cat,
manufacturer: "NVIDIA",
sku: "GPU-RTX-4070",
status: :active,
specifications: {
"Пам'ять": "12 GB GDDR6X",
"Інтерфейс": "PCIe 4.0",
"Частота GPU": "2475 MHz",
"TDP": "200W",
"Роз'єми": "3x DisplayPort 1.4a, 1x HDMI 2.1"
}
},
{
name: "AMD Radeon RX 7800 XT",
description: "Відеокарта AMD для ігор високої якості",
price: 19999,
stock_quantity: 12,
category: gpu_cat,
manufacturer: "AMD",
sku: "GPU-RX-7800XT",
status: :active,
specifications: {
"Пам'ять": "16 GB GDDR6",
"Інтерфейс": "PCIe 4.0",
"Частота GPU": "2430 MHz",
"TDP": "263W",
"Роз'єми": "2x DisplayPort 2.1, 2x HDMI 2.1"
}
}
])
# Оперативна пам'ять
Product.create!([
{
name: "Corsair Vengeance RGB 32GB (2x16GB) DDR4-3600",
description: "Швидка оперативна пам'ять з RGB підсвічуванням",
price: 3499,
stock_quantity: 25,
category: ram_cat,
manufacturer: "Corsair",
sku: "RAM-CORS-32GB-3600",
status: :active,
specifications: {
"Об'єм": "32 GB (2x16GB)",
"Тип": "DDR4",
"Частота": "3600 MHz",
"Латентність": "CL18",
"RGB": "Так"
}
},
{
name: "G.Skill Trident Z5 32GB (2x16GB) DDR5-6000",
description: "DDR5 пам'ять нового покоління",
price: 4999,
stock_quantity: 18,
category: ram_cat,
manufacturer: "G.Skill",
sku: "RAM-GSKILL-32GB-6000",
status: :active,
specifications: {
"Об'єм": "32 GB (2x16GB)",
"Тип": "DDR5",
"Частота": "6000 MHz",
"Латентність": "CL36",
"RGB": "Так"
}
}
])
# Накопичувачі
Product.create!([
{
name: "Samsung 980 PRO 1TB NVMe SSD",
description: "Швидкий NVMe SSD для системи та ігор",
price: 3299,
stock_quantity: 30,
category: storage_cat,
manufacturer: "Samsung",
sku: "SSD-SAMS-980PRO-1TB",
status: :active,
specifications: {
"Об'єм": "1 TB",
"Інтерфейс": "PCIe 4.0 x4, NVMe 1.3c",
"Форм-фактор": "M.2 2280",
"Читання": "7000 MB/s",
"Запис": "5000 MB/s"
}
},
{
name: "WD Black SN850X 2TB NVMe SSD",
description: "Великий та швидкий SSD для ігор",
price: 5999,
stock_quantity: 20,
category: storage_cat,
manufacturer: "Western Digital",
sku: "SSD-WD-SN850X-2TB",
status: :active,
specifications: {
"Об'єм": "2 TB",
"Інтерфейс": "PCIe 4.0 x4",
"Форм-фактор": "M.2 2280",
"Читання": "7300 MB/s",
"Запис": "6600 MB/s"
}
}
])
# Материнські плати
Product.create!([
{
name: "ASUS ROG Strix B550-F Gaming",
description: "Материнська плата для процесорів AMD Ryzen",
price: 5499,
stock_quantity: 12,
category: motherboards_cat,
manufacturer: "ASUS",
sku: "MB-ASUS-B550F",
status: :active,
specifications: {
"Сокет": "AM4",
"Чіпсет": "AMD B550",
"Форм-фактор": "ATX",
"Слоти RAM": "4x DDR4",
"M.2": "2x",
"PCIe": "2x PCIe 4.0 x16"
}
},
{
name: "MSI MPG Z690 EDGE WIFI",
description: "Материнська плата для Intel 12-го покоління",
price: 7999,
stock_quantity: 8,
category: motherboards_cat,
manufacturer: "MSI",
sku: "MB-MSI-Z690EDGE",
status: :active,
specifications: {
"Сокет": "LGA1700",
"Чіпсет": "Intel Z690",
"Форм-фактор": "ATX",
"Слоти RAM": "4x DDR5",
"M.2": "4x",
"PCIe": "1x PCIe 5.0 x16, 2x PCIe 3.0 x16"
}
}
])
# Блоки живлення
Product.create!([
{
name: "Corsair RM850x 850W 80+ Gold",
description: "Модульний блок живлення високої якості",
price: 4299,
stock_quantity: 15,
category: psu_cat,
manufacturer: "Corsair",
sku: "PSU-CORS-RM850X",
status: :active,
specifications: {
"Потужність": "850W",
"Сертифікація": "80+ Gold",
"Модульність": "Повністю модульний",
"PFC": "Активний",
"Вентилятор": "135mm"
}
},
{
name: "Seasonic Focus GX-750 750W 80+ Gold",
description: "Надійний блок живлення від Seasonic",
price: 3799,
stock_quantity: 18,
category: psu_cat,
manufacturer: "Seasonic",
sku: "PSU-SEAS-GX750",
status: :active,
specifications: {
"Потужність": "750W",
"Сертифікація": "80+ Gold",
"Модульність": "Повністю модульний",
"PFC": "Активний",
"Вентилятор": "120mm"
}
}
])
# Корпуси
Product.create!([
{
name: "NZXT H510 Elite",
description: "Стильний середньобаштовий корпус з вікном",
price: 4599,
stock_quantity: 10,
category: cases_cat,
manufacturer: "NZXT",
sku: "CASE-NZXT-H510E",
status: :active,
specifications: {
"Тип": "Mid Tower",
"Форм-фактор MB": "ATX, Micro-ATX, Mini-ITX",
"Вентилятори": "2x 140mm",
"Місця 3.5\"": "2",
"Місця 2.5\"": "2+2"
}
},
{
name: "Fractal Design Meshify C",
description: "Компактний корпус з чудовим обдувом",
price: 3299,
stock_quantity: 14,
category: cases_cat,
manufacturer: "Fractal Design",
sku: "CASE-FRAC-MESHC",
status: :active,
specifications: {
"Тип": "Mid Tower",
"Форм-фактор MB": "ATX, Micro-ATX, Mini-ITX",
"Вентилятори": "2x 120mm",
"Місця 3.5\"": "2",
"Місця 2.5\"": "3"
}
}
])
# Охолодження
Product.create!([
{
name: "Noctua NH-D15",
description: "Преміум повітряне охолодження CPU",
price: 3599,
stock_quantity: 20,
category: cooling_cat,
manufacturer: "Noctua",
sku: "COOL-NOCT-NHD15",
status: :active,
specifications: {
"Тип": "Повітряне",
"Висота": "165mm",
"Вентилятори": "2x 140mm",
"TDP": "До 250W",
"Сокети": "AM4, AM5, LGA1700, LGA1200"
}
},
{
name: "Corsair iCUE H150i Elite LCD 360mm",
description: "Рідинне охолодження з LCD екраном",
price: 7999,
stock_quantity: 10,
category: cooling_cat,
manufacturer: "Corsair",
sku: "COOL-CORS-H150LCD",
status: :active,
specifications: {
"Тип": "Рідинне (AIO)",
"Розмір радіатора": "360mm",
"Вентилятори": "3x 120mm RGB",
"LCD екран": "Так, 2.1\"",
"Сокети": "AM4, AM5, LGA1700, LGA1200"
}
}
])
puts "Created #{Product.count} products"
puts "Creating sample orders..."
# Створення тестових замовлень
order1 = Order.create!(
user: client1,
status: :delivered,
payment_method: :card,
delivery_method: :courier,
subtotal: 32498,
shipping_cost: 100,
grand_total: 32598,
delivery_address: {
full_name: "Іван Петренко",
phone: "+380501234569",
city: "Київ",
street: "Хрещатик",
building: "15",
apartment: "25",
postal_code: "01001"
}
)
OrderItem.create!([
{
order: order1,
product: Product.find_by(sku: "GPU-RTX-4070"),
quantity: 1,
unit_price: 22999,
snapshot_name: "NVIDIA GeForce RTX 4070"
},
{
order: order1,
product: Product.find_by(sku: "CPU-AMD-5800X"),
quantity: 1,
unit_price: 8999,
snapshot_name: "AMD Ryzen 7 5800X"
}
])
puts "Created #{Order.count} orders with #{OrderItem.count} items"
puts "Creating sample reviews..."
Review.create!([
{
user: client1,
product: Product.find_by(sku: "GPU-RTX-4070"),
rating: 5,
comment: "Чудова відеокарта! Ігри йдуть на ультра налаштуваннях без проблем. Рекомендую!"
},
{
user: client2,
product: Product.find_by(sku: "CPU-AMD-5800X"),
rating: 4,
comment: "Хороший процесор за свою ціну. Продуктивність на високому рівні."
}
])
puts "Created #{Review.count} reviews"
puts "\n" + "="*50
puts "Seeds completed successfully!"
puts "="*50
puts "\nTest accounts:"
puts "Admin: admin@computershop.ua / Admin123"
puts "Manager: manager@computershop.ua / Manager123"
puts "Client: client@example.com / Client123"
puts "User: user@example.com / User1234"
puts "\nCategories: #{Category.count}"
puts "Products: #{Product.count}"
puts "Users: #{User.count}"
puts "Orders: #{Order.count}"
puts "Reviews: #{Review.count}"
puts "="*50
puts "Attaching product images..."

ryzen7 = Product.find_by(sku: "CPU-AMD-5800X")
ryzen7.images.attach(
  io: File.open(Rails.root.join("db/seeds/images/ryzen7.png")),
  filename: "ryzen7.png"
)

corei7 = Product.find_by(sku: "CPU-INTEL-12700K")
corei7.images.attach(
  io: File.open(Rails.root.join("db/seeds/images/corei7.png")),
  filename: "corei7.png"
)

rtx4070 = Product.find_by(sku: "GPU-RTX-4070")
rtx4070.images.attach(
  io: File.open(Rails.root.join("db/seeds/images/rtx4070.png")),
  filename: "rtx4070.png"
)

radeon = Product.find_by(sku: "GPU-RX-7800XT")
radeon.images.attach(
  io: File.open(Rails.root.join("db/seeds/images/radeon.png")),
  filename: "radeon.png"
)

corsair = Product.find_by(sku: "RAM-CORS-32GB-3600")
corsair.images.attach(
  io: File.open(Rails.root.join("db/seeds/images/corsair.png")),
  filename: "corsair.png"
)

gskill = Product.find_by(sku: "RAM-GSKILL-32GB-6000")
gskill.images.attach(
  io: File.open(Rails.root.join("db/seeds/images/gskill.png")),
  filename: "gskill.png"
)

samsung_nvme = Product.find_by(sku: "SSD-SAMS-980PRO-1TB")
samsung_nvme.images.attach(
  io: File.open(Rails.root.join("db/seeds/images/samsung_nvme.png")),
  filename: "samsung_nvme.png"
)

wd_nvme = Product.find_by(sku: "SSD-WD-SN850X-2TB")
wd_nvme.images.attach(
  io: File.open(Rails.root.join("db/seeds/images/wd_nvme.png")),
  filename: "wd_nvme.png"
)

asusrog = Product.find_by(sku: "MB-ASUS-B550F")
asusrog.images.attach(
  io: File.open(Rails.root.join("db/seeds/images/asusrog.png")),
  filename: "asusrog.png"
)

msi = Product.find_by(sku: "MB-MSI-Z690EDGE")
msi.images.attach(
  io: File.open(Rails.root.join("db/seeds/images/msi.png")),
  filename: "msi.png"
)

corsairrm850x = Product.find_by(sku: "PSU-CORS-RM850X")
corsairrm850x.images.attach(
  io: File.open(Rails.root.join("db/seeds/images/corsairrm850x.png")),
  filename: "corsairrm850x.png"
)

seasonic = Product.find_by(sku: "PSU-SEAS-GX750")
seasonic.images.attach(
  io: File.open(Rails.root.join("db/seeds/images/seasonic.png")),
  filename: "seasonic.png"
)

nzxt = Product.find_by(sku: "CASE-NZXT-H510E")
nzxt.images.attach(
  io: File.open(Rails.root.join("db/seeds/images/nzxt.png")),
  filename: "nzxt.png"
)

fractal = Product.find_by(sku: "CASE-FRAC-MESHC")
fractal.images.attach(
  io: File.open(Rails.root.join("db/seeds/images/fractal.png")),
  filename: "fractal.png"
)

nochtua = Product.find_by(sku: "COOL-NOCT-NHD15")
nochtua.images.attach(
  io: File.open(Rails.root.join("db/seeds/images/nochtua.png")),
  filename: "nochtua.png"
)

corsairh150i = Product.find_by(sku: "COOL-CORS-H150LCD")
corsairh150i.images.attach(
  io: File.open(Rails.root.join("db/seeds/images/corsairh150i.png")),
  filename: "corsairh150i.png"
)

puts "Images attached!"
