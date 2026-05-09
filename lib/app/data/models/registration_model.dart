// data/models/registration_model.dart

class RegistrationModel {
  final String namaLengkap;
  final String noHp;
  final String tanggalLahir;
  final String alamat;
  final String jenisKelamin;
  final String paketId;
  final String paketNama;
  final double paketHarga;
  final String? faceImageBase64;
  final String? googleUid;
  final String? email;

  RegistrationModel({
    required this.namaLengkap,
    required this.noHp,
    required this.tanggalLahir,
    required this.alamat,
    required this.jenisKelamin,
    required this.paketId,
    required this.paketNama,
    required this.paketHarga,
    this.faceImageBase64,
    this.googleUid,
    this.email,
  });

  Map<String, dynamic> toJson() => {
    'nama_lengkap': namaLengkap,
    'no_hp': noHp,
    'tanggal_lahir': tanggalLahir,
    'alamat': alamat,
    'jenis_kelamin': jenisKelamin,
    'paket_id': paketId,
    'paket_nama': paketNama,
    'paket_harga': paketHarga,
    'face_image': faceImageBase64,
    'google_uid': googleUid,
    'email': email,
    'status': 'pending_payment', // menunggu konfirmasi pembayaran cash
  };
}
