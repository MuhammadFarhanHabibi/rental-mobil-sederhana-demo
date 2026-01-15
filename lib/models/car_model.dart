class Car {
  int? id;
  String name;
  String brand;
  int price;
  String? imagePath;
  // Tambahan Field Baru
  String transmisi;
  String bahanBakar;
  int kursi;
  int hasAc; // 1 untuk ada AC, 0 untuk tidak ada

  Car({
    this.id,
    required this.name,
    required this.brand,
    required this.price,
    this.imagePath,
    this.transmisi = "Manual",
    this.bahanBakar = "Bensin",
    this.kursi = 5,
    this.hasAc = 1,
  });

  factory Car.fromMap(Map<String, dynamic> map) => Car(
        id: map['id'],
        name: map['name'],
        brand: map['brand'],
        price: map['price'],
        imagePath: map['imagePath'],
        // Ambil data dari Map, gunakan nilai default jika null
        transmisi: map['transmisi'] ?? "Manual",
        bahanBakar: map['bahanBakar'] ?? "Bensin",
        kursi: map['kursi'] ?? 5,
        hasAc: map['hasAc'] ?? 1,
      );

  Map<String, dynamic> toMap() => {
        'id': id,
        'name': name,
        'brand': brand,
        'price': price,
        'imagePath': imagePath,
        'transmisi': transmisi,
        'bahanBakar': bahanBakar,
        'kursi': kursi,
        'hasAc': hasAc,
      };
}