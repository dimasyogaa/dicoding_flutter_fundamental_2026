import 'package:chatting_app/model/profile.dart';
import 'package:chatting_app/services/firebase_auth_service.dart';
import 'package:chatting_app/static/firebase_auth_status.dart';
import 'package:flutter/material.dart';

import '../static/firebase_auth_status.dart';

// FirebaseAuthProvider bertindak sebagai state management utama untuk urusan autentikasi.
// Dengan ChangeNotifier, setiap perubahan state (contoh: sedang memuat, eror, sukses)
// akan di-broadcast (dikirimkan) ke UI (widget) yang memantaunya lewat notifyListeners().
class FirebaseAuthProvider extends ChangeNotifier {
  // Mengambil dependensi FirebaseAuthService yang bertugas mengelola API Firebase Asli
  final FirebaseAuthService _service;

  // Konstruktor meminta instance _service untuk dimasukkan
  FirebaseAuthProvider(this._service);

  // Menyimpan pesan yang nantinya bisa berupa pesan sukses atau pesan error
  String? _message;
  // Menyimpan model profil pengguna yang saat ini sedang login
  Profile? _profile;
  // Status bawaan (default) saat awal adalah unauthenticated (belum login)
  FirebaseAuthStatus _authStatus = FirebaseAuthStatus.unauthenticated;

  // Getter file: agar variabel (field) bisa diakses dari luar kelas tanpa diubah langsung (Read Only)
  Profile? get profile => _profile;
  String? get message => _message;
  FirebaseAuthStatus get authStatus => _authStatus;

  // Fungsi untuk membuat akun baru (Register)
  Future createAccount(String email, String password) async {
    try {
      // Mengubah state menjadi 'creatingAccount' (mungkin untuk memunculkan indikator loading)
      _authStatus = FirebaseAuthStatus.creatingAccount;
      notifyListeners(); // Memberi tahu UI agar merender ulang dengan status terbaru

      // Memanggil method service yang berkomunikasi langsung dengan Firebase
      await _service.createUser(email, password);

      // Jika berhasil melewati baris atas (tidak ada lemparan error), 
      // set status menjadi berhasil dibuat
      _authStatus = FirebaseAuthStatus.accountCreated;
      _message = "Create account is success";
    } catch (e) {
      // Jika error (misal: password lemah), tangkap error dan set pesan di layar UI
      _message = e.toString();
      _authStatus = FirebaseAuthStatus.error;
    }
    // Update lagi ke UI (untuk menghapus layar loading atau menampilkan pesan)
    notifyListeners();
  }

  // Fungsi untuk proses signIn (Login)
  Future signInUser(String email, String password) async {
    try {
      // Merubah status menjadi 'authenticating' untuk menampilkan loading di UI
      _authStatus = FirebaseAuthStatus.authenticating;
      notifyListeners(); // Render ulang UI

      // Proses pengiriman data ke Firebase auth lewat class service
      final result = await _service.signInUser(email, password);

      // result.user membawa data bawaan (seperti email, photoUrl) yang diberikan oleh firebase
      // kemudian kita simpan di model kustom -> _profile
      _profile = Profile(
        name: result.user?.displayName,
        email: result.user?.email,
        photoUrl: result.user?.photoURL,
      );

      // Set status menjadi 'authenticated' (sukses login)
      _authStatus = FirebaseAuthStatus.authenticated;
      _message = "Sign in is success";
    } catch (e) {
      // Pengecekan jika terjadi fail saat sign in (contoh: wrong password dll)
      _message = e.toString();
      _authStatus = FirebaseAuthStatus.error;
    }
    // Update ke UI agar memproses navigasi berdasarkan status login / pesan error
    notifyListeners();
  }

  // Fungsi untuk proses signOut (Logout)
  Future signOutUser() async {
    try {
      // Merubah status ke 'signingOut' (loading logout)
      _authStatus = FirebaseAuthStatus.signingOut;
      notifyListeners(); // Memancing render indikator saat keluar

      // Memanggil fungsi keluat dari FirebaseAuth
      await _service.signOut();

      // Set ulang status menjadi unauthenticated dan menampilkan pesan
      _authStatus = FirebaseAuthStatus.unauthenticated;
      _message = "Sign out is success";
    } catch (e) {
      // Tangkap Exception jika ada rintangan waktu log out
      _message = e.toString();
      _authStatus = FirebaseAuthStatus.error;
    }
    notifyListeners(); // Update UI
  }

  // Update profil yang sedang ada di objek ini dengan mengambil data langsung dari service Firebase
  Future updateProfile() async {
    final user = await _service.userChanges();
    _profile = Profile(
      name: user?.displayName,
      email: user?.email,
      photoUrl: user?.photoURL,
    );
    notifyListeners();
  }
}
