// Enum ini digunakan untuk merepresentasikan setiap fase / status
// yang terjadi selama proses Autentikasi Firebase.
enum FirebaseAuthStatus {
  creatingAccount, // Status saat aplikasi sedang proses membuat akun (register) di Firebase
  accountCreated, // Status saat akun baru saja berhasil dibuat (register sukses)
  authenticated, // Status saat user telah berhasil login dan sesi aktif (login sukses)
  authenticating, // Status saat aplikasi sedang melakukan proses pengecekan kredensial (loading login)
  signingOut, // Status saat aplikasi memproses penghapusan sesi user dari server Firebase (loading logout)
  unauthenticated, // Status standar saat user belum memiliki sesi aktif (belum login)
  error; // Status yang menandakan bahwa terdapat kesalahan fungsi (contoh: salah password, koneksi gagal)
}
