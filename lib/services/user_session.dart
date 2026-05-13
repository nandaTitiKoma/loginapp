// lib/services/user_session.dart
// Langkah 2: Manajemen Sesi (User Session)
// Pola Singleton: satu brankas untuk seluruh aplikasi

class UserSession {
  // Private constructor - tidak bisa dibuat instance baru dari luar
  UserSession._internal();

  // Satu-satunya instance (Singleton Vault)
  static final UserSession _instance = UserSession._internal();

  // Factory constructor - selalu kembalikan instance yang sama
  factory UserSession() => _instance;

  // Data user yang disimpan dari API
  String? token;
  String? refreshToken;
  int? id;
  String? username;
  String? email;
  String? firstName;
  String? lastName;
  String? gender;
  String? image;
  String? phone;
  String? birthDate;
  String? address;
  String? city;
  String? company;
  String? role;

  // Simpan data setelah login berhasil
  void saveSession(Map<String, dynamic> data) {
    token = data['accessToken'] ?? data['token'];
    refreshToken = data['refreshToken'];
    id = data['id'];
    username = data['username'];
    email = data['email'];
    firstName = data['firstName'];
    lastName = data['lastName'];
    gender = data['gender'];
    image = data['image'];

    // Data tambahan (jika ada di response)
    phone = data['phone'];
    birthDate = data['birthDate'];

    final addressData = data['address'];
    if (addressData != null) {
      address = addressData['address'];
      city = addressData['city'];
    }

    final companyData = data['company'];
    if (companyData != null) {
      company = companyData['name'];
      role = companyData['title'];
    }
  }

  // Cek apakah user sudah login
  bool get isLoggedIn => token != null;

  // Nama lengkap
  String get fullName => '${firstName ?? ''} ${lastName ?? ''}'.trim();

  // Hapus semua data (Logout)
  void clearSession() {
    token = null;
    refreshToken = null;
    id = null;
    username = null;
    email = null;
    firstName = null;
    lastName = null;
    gender = null;
    image = null;
    phone = null;
    birthDate = null;
    address = null;
    city = null;
    company = null;
    role = null;
  }
}
