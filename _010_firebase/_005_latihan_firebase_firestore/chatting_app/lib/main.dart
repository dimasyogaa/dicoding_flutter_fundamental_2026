import 'package:chatting_app/provider/firebase_auth_provider.dart';
import 'package:chatting_app/provider/shared_preference_provider.dart';
import 'package:chatting_app/screens/chat_screen.dart';
import 'package:chatting_app/screens/login_screen.dart';
import 'package:chatting_app/screens/register_screen.dart';
import 'package:chatting_app/services/firebase_auth_service.dart';
import 'package:chatting_app/services/firebase_firestore_service.dart';
import 'package:chatting_app/services/shared_preferences_service.dart';
import 'package:chatting_app/static/screen_route.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:chatting_app/firebase_options.dart';

void main() async {
  // Memastikan bahwa framework Flutter telah terinisialisasi
  // sebelum melakukan operasi asynchronous seperti inisialisasi Firebase.
  WidgetsFlutterBinding.ensureInitialized();
  
  // Mengambil instance dari SharedPreferences secara asynchronous.
  // SharedPreferences digunakan untuk menyimpan data sederhana seperti status login.
  final pref = await SharedPreferences.getInstance();

  // Inisialisasi Firebase berdasarkan platform saat ini (Android/iOS/Web).
  // Menggunakan konfigurasi yang ada pada file firebase_options.dart.
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // Mengambil instance dari FirebaseAuth untuk mengatur proses autentikasi (login/register).
  final firebaseAuth = FirebaseAuth.instance;

  // Mengambil instance dari FirebaseFirestore untuk mengatur proses penyimpanan data chat.
  // FirebaseFirestore digunakan untuk operasi CRUD (Create, Read, Update, Delete) pada database Firestore.
  final firebaseFirestore = FirebaseFirestore.instance;

  // Menjalankan aplikasi dengan MultiProvider agar state management
  // dapat digunakan di seluruh widget dalam aplikasi.
  runApp(MultiProvider(
    providers: [
      // Mendaftarkan service untuk shared preferences.
      Provider(
        create: (context) => SharedPreferencesService(pref),
      ),
      // Mendaftarkan provider yang menggunakan shared preference service
      // untuk mendeteksi apakah pengguna sudah login atau belum secara reactive.
      ChangeNotifierProvider(
        create: (context) => SharedPreferenceProvider(
          context.read<SharedPreferencesService>(),
        ),
      ),
      // Mendaftarkan service Firebase Authentication.
      Provider(
        create: (context) => FirebaseAuthService(
          firebaseAuth,
        ),
      ),
      // Mendaftarkan provider (state management) untuk Firebase Authentication,
      // yang akan menjembatani antara UI dan service Firebase Auth.
      ChangeNotifierProvider(
        create: (context) => FirebaseAuthProvider(
          context.read<FirebaseAuthService>(),
        ),
      ),
      // Mendaftarkan service Firebase Firestore agar bisa diakses di seluruh widget.
      // Menggunakan Provider biasa (bukan ChangeNotifierProvider) karena
      // FirebaseFirestoreService tidak mengelola state.
      // Data real-time dari Firestore dikelola langsung melalui Stream di UI (StreamProvider).
      Provider(
        create: (context) => FirebaseFirestoreService(
          firebaseFirestore,
        ),
      ),
    ],
    child: const MyApp(), // Widget utama aplikasi.
  ));
}

// Widget utama (root) dari aplikasi
class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // MaterialApp menyediakan kerangka desain bawaan Material UI
    return MaterialApp(
      title: 'Chatting App', // Judul dari aplikasi di latar belakang
      theme: ThemeData(
        // Pengaturan skema warna tema secara keseluruhan dengan warna utama deepPurple
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        // Menggunakan desain dari Material 3
        useMaterial3: true,
      ),
      // Menentukan rute (halaman) tampilan yang pertama kali di render, yakni halaman Login
      initialRoute: ScreenRoute.login.name,
      // Mendefinisikan map antara nama rute dengan widget yang akan ditampilkan (Screen/Halaman)
      routes: {
        ScreenRoute.login.name: (context) => const LoginScreen(),
        ScreenRoute.register.name: (context) => const RegisterScreen(),
        ScreenRoute.chat.name: (context) => const ChatScreen(),
      },
    );
  }
}
