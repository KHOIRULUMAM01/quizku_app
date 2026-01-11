class Category {
  final String id;
  final String name;
  final String description;
  final DateTime? createdAt;

  // 1. Constructor Utama
  Category({
    required this.id,
    required this.name,
    required this.description,
    this.createdAt,
  });

  // 2. Factory Constructor (Dari Firebase ke Aplikasi)
  // Digunakan saat mengubah data mentah (Map) dari Firebase menjadi object Category
  factory Category.fromMap(String id, Map<String, dynamic> map) {
    return Category(
      id: id,
      name: map['name'] ?? "", // Jika null, ganti string kosong
      description: map['description'] ?? "",
      createdAt: map['createdAt']?.toDate(),
    );
  }

  // 3. Method toMap (Dari Aplikasi ke Firebase)
  // Digunakan saat kita ingin menyimpan data baru ke database
  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'description': description,
      'createdAt': createdAt ?? DateTime.now(),
    };
  }

  // 4. Method copyWith (Untuk Edit Data)
  // Digunakan untuk membuat salinan object dengan mengganti beberapa data saja
  Category copyWith({String? name, String? description}) {
    return Category(
      id: id,
      name: name ?? this.name,
      description: description ?? this.description,
      createdAt: createdAt,
    );
  }
}
