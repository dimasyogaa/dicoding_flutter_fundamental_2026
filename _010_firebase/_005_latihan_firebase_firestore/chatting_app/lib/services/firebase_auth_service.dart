import 'package:firebase_auth/firebase_auth.dart';

// Kelas FirebaseAuthService bertanggung jawab sebagai perantara (service)
// antara aplikasi dengan SDK Firebase Authentication.
// Kelas ini berisi metode-metode untuk operasi autentikasi seperti Register, Login, dan Logout.
class FirebaseAuthService {
  // Instance dari FirebaseAuth yang digunakan untuk memanggil fungsi-fungsi autentikasi
  final FirebaseAuth _auth;

  // Konstruktor untuk FirebaseAuthService.
  // Menerima parameter opsional auth. Jika tidak diberikan (null), maka akan menggunakan
  // instance default dari FirebaseAuth.instance.
  FirebaseAuthService(
    FirebaseAuth? auth,
  ) : _auth = auth ??= FirebaseAuth.instance;

  // Fungsi untuk mendaftarkan akun baru (Create Account / Register)
  // menggunakan metode Email dan Password.
  Future<UserCredential> createUser(String email, String password) async {
    try {
      // Memanggil fungsi createUserWithEmailAndPassword bawaan Firebase.
      final result = await _auth.createUserWithEmailAndPassword(
        email: email, // Email pengguna
        password: password, // Password pengguna (min 6 karakter biasanya)
      );
      // Jika berhasil, Firebase akan mengembalikan objek UserCredential
      // yang berisi informasi pengguna yang baru dibuat.
      return result;
    } on FirebaseAuthException catch (e) {
      // Menangkap Exception spesifik dari FirebaseAuth
      // dan memetakan kode error menjadi pesan yang mudah dipahami (User Friendly).
      final errorMessage = switch (e.code) {
        "email-already-in-use" => "There already exists an account with the given email address.",
        "invalid-email" => "The email address is not valid.",
        "operation-not-allowed" => "Server error, please try again later.",
        "weak-password" => "The password is not strong enough.",
        _ => "Register failed. Please try again.",
      };
      // Melempar kembali exception dengan pesan yang sudah diterjemahkan
      throw Exception(errorMessage);
    } catch (e) {
      // Menangkap Exception umum lainnya (contoh: tidak ada koneksi internet)
      throw Exception(e);
    }
  }

  // Fungsi untuk masuk (Login / Sign In)
  // menggunakan Email dan Password yang sudah terdaftar.
  Future<UserCredential> signInUser(String email, String password) async {
    try {
      // Memanggil fungsi signInWithEmailAndPassword bawaan Firebase.
      final result = await _auth.signInWithEmailAndPassword(
        email: email, // Email yang dimasukkan
        password: password, // Password yang dimasukkan
      );
      // Mengembalikan response berupa UserCredential jika login berhasil
      return result;
    } on FirebaseAuthException catch (e) {
      // Menangani error dari Firebase dan mengubahnya menjadi pesan user friendly
      final errorMessage = switch (e.code) {
        "invalid-email" => "The email address is not valid.",
        "user-disabled" => "User disabled.",
        "user-not-found" => "No user found with this email.",
        "wrong-password" => "Wrong email/password combination.",
        _ => "Login failed. Please try again.",
      };
      throw Exception(errorMessage);
    } catch (e) {
      throw Exception(e);
    }
  }

  // Fungsi untuk Keluar (Logout / Sign Out) dari akun yang sedang aktif.
  Future<void> signOut() async {
    try {
      // Menghapus sesi akun saat ini di aplikasi lokal (device).
      await _auth.signOut();
    } catch (e) {
      throw Exception("Logout failed. Please try again.");
    }
  }

  //  Fungsi ini bertugas untuk mendapatkan data pengguna yang berhasil melakukan login.
  //  userChanges() adalah sebuah stream yang akan memancarkan data (emit) setiap kali
  //  ada perubahan state autentikasi (seperti token berubah atau baru login).
  //  Method .first digunakan untuk mengambil event/nilai pertama dari stream tersebut.
  Future<User?> userChanges() => _auth.userChanges().first;
}

/**
 * Kita bisa memanfaatkan initializer list untuk mendeklarasikan nilai parameter _auth apabila tidak ada argumen pada FirebaseAuthService. 
 * Dengan begitu, kita dapat memastikan field _auth tidak bernilai null dan akan selalu ada nilainya saat pembuatan objek FirebaseAuthService tidak ada instance FirebaseAuth. 
 */
