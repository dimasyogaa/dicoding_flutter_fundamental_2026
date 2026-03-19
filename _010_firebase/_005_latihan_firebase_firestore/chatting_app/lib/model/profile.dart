// Model Profile merepresentasikan data profil pengguna yang sedang login.
// Data ini diisi setelah proses autentikasi berhasil (dari FirebaseAuth User).
// Digunakan untuk menampilkan informasi pengguna dan
// membandingkan email pengirim pada pesan chat.
class Profile {
  // Nama tampilan pengguna (displayName dari Firebase Auth).
  // Nullable karena pengguna mungkin belum mengatur nama tampilan.
  final String? name;

  // Alamat email pengguna yang digunakan untuk login.
  // Nullable jika data belum tersedia.
  final String? email;

  // URL foto profil pengguna (photoURL dari Firebase Auth).
  // Nullable karena pengguna mungkin belum mengatur foto profil.
  final String? photoUrl;

  // Constructor dengan named parameter yang semuanya opsional (nullable).
  Profile({
    this.name,
    this.email,
    this.photoUrl,
  });
}
