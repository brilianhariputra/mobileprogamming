class Item {
  final int id;
  final String nama;
  final String deskripsi;

  const Item({
    required this.id,
    required this.nama,
    required this.deskripsi,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'nama': nama,
        'deskripsi': deskripsi,
      };

  factory Item.fromMap(Map<String, dynamic> map) => Item(
        id: map['id'] as int,
        nama: map['nama'] as String,
        deskripsi: map['deskripsi'] as String,
      );
}