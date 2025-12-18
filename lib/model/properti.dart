// models/property.dart

class Property {
  int id;
  String judul;
  String deskripsi;
  double harga;
  String alamat;

  Property(
      {required this.id,
      required this.judul,
      required this.deskripsi,
      required this.harga,
      required this.alamat});

  factory Property.fromJson(Map<String, dynamic> json) {
    return Property(
      id: json['id'],
      judul: json['judul'],
      deskripsi: json['deskripsi'],
      harga: json['harga'].toDouble(),
      alamat: json['alamat'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'judul': judul,
      'deskripsi': deskripsi,
      'harga': harga,
      'alamat': alamat,
    };
  }
}
