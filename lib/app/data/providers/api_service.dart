import 'dart:convert';
import 'package:http/http.dart' as http;
// import 'package:get/get.dart';

class ApiService {
  // Ganti dengan URL backend kamu
  static const String baseUrl = 'https://your-api.com/api';

  // ─── CEK STATUS MEMBER ────────────────────────────────────
  // GET /members/{googleUid}
  // Response: { is_member: bool, membership: {...} | null }
  static Future<Map<String, dynamic>?> checkMemberStatus(
      String googleUid) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/members/$googleUid'),
        headers: {'Content-Type': 'application/json'},
      );
      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  // ─── DAFTAR MEMBER BARU ───────────────────────────────────
  // POST /members/register
  // Body: { nama_lengkap, no_hp, tanggal_lahir, alamat,
  //         jenis_kelamin, paket_id, face_image (base64),
  //         google_uid, email, status }
  // Response: { success: bool, member_id: string, message: string }
  static Future<Map<String, dynamic>?> registerMember(
      Map<String, dynamic> data) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/members/register'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(data),
      );
      if (response.statusCode == 201) {
        return jsonDecode(response.body);
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  // ─── FACE RECOGNITION ─────────────────────────────────────
  // POST /face/register
  // Body: { member_id: string, face_image: base64 string }
  // Response: { success: bool, face_id: string, message: string }
  static Future<Map<String, dynamic>?> registerFace({
    required String memberId,
    required String faceImageBase64,
  }) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/face/register'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'member_id': memberId,
          'face_image': faceImageBase64,
        }),
      );
      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      }
      return null;
    } catch (e) {
      return null;
    }
  }
}

// ─── STRUKTUR DATABASE POSTGRESQL ─────────────────────────
// 
// Tabel: members
// ┌─────────────────┬──────────────┬──────────────────────────┐
// │ Column          │ Type         │ Description              │
// ├─────────────────┼──────────────┼──────────────────────────┤
// │ id              │ UUID PK      │ Primary key              │
// │ google_uid      │ VARCHAR      │ UID dari Google Auth     │
// │ email           │ VARCHAR      │ Email Google             │
// │ nama_lengkap    │ VARCHAR      │ Nama lengkap             │
// │ no_hp           │ VARCHAR      │ No handphone             │
// │ tanggal_lahir   │ DATE         │ Tanggal lahir            │
// │ alamat          │ TEXT         │ Alamat                   │
// │ jenis_kelamin   │ VARCHAR      │ L / P                    │
// │ paket_id        │ VARCHAR      │ ID paket yang dipilih    │
// │ status          │ VARCHAR      │ pending_payment / active │
// │ face_id         │ VARCHAR NULL │ ID dari face recognition │
// │ tanggal_daftar  │ TIMESTAMP    │ Waktu pendaftaran        │
// │ tanggal_aktif   │ TIMESTAMP    │ Waktu diaktifkan admin   │
// │ membership_mulai│ DATE NULL    │ Tanggal mulai membership │
// │ membership_akhir│ DATE NULL    │ Tanggal akhir membership │
// └─────────────────┴──────────────┴──────────────────────────┘
//
// Tabel: packages
// ┌─────────────┬──────────────┬──────────────────┐
// │ Column      │ Type         │ Description      │
// ├─────────────┼──────────────┼──────────────────┤
// │ id          │ UUID PK      │ Primary key      │
// │ nama        │ VARCHAR      │ Nama paket       │
// │ tipe        │ VARCHAR      │ daily/monthly/y  │
// │ harga       │ DECIMAL      │ Harga paket      │
// │ durasi_hari │ INTEGER      │ Durasi dalam hari│
// │ benefits    │ JSONB        │ List benefit     │
// └─────────────┴──────────────┴──────────────────┘