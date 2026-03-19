import 'package:chatting_app/provider/firebase_auth_provider.dart';
import 'package:chatting_app/provider/shared_preference_provider.dart';
import 'package:chatting_app/static/firebase_auth_status.dart';
import 'package:chatting_app/static/screen_route.dart';
import 'package:chatting_app/widgets/textfield_obsecure_widget.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Hero widget digunakan untuk membuat animasi transisi antar halaman (screen)
            Hero(
              tag: 'chatting-app',
              child: Text(
                'Chatting App',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
            ),
            const SizedBox(height: 24.0),
            TextField(
              controller: _emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: 'Email',
              ),
            ),
            const SizedBox(height: 8.0),
            TextFieldObscure(
              controller: _passwordController,
              hintText: 'Password',
            ),
            const SizedBox(height: 24.0),
            // Consumer digunakan untuk memantau perubahan state pada FirebaseAuthProvider.
            // Saat status autentikasi berubah, blok ini akan dirender ulang tanpa merender seluruh halaman.
            Consumer<FirebaseAuthProvider>(
              builder: (context, value, child) {
                // switch expression dart terbaru untuk kemudahan pengecekan status
                return switch (value.authStatus) {
                  // Jika status sedang memuat autentikasi, tampilkan loading (CircularProgressIndicator)
                  FirebaseAuthStatus.authenticating => const Center(
                      child: CircularProgressIndicator(),
                    ),
                  // Default (jika tidak sedang memuat), tampilkan tombol Login
                  _ => FilledButton(
                      onPressed: () => _tapToLogin(),
                      child: const Text('Login'),
                    ),
                };
              },
            ),
            const SizedBox.square(dimension: 16),
            GestureDetector(
              child: const Text(
                'Does not have an account yet? Register here',
                textAlign: TextAlign.center,
              ),
              onTap: () => _goToRegister(),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void initState() {
    super.initState();

    final navigator = Navigator.of(context);
    final isLogin = context.read<SharedPreferenceProvider>().isLogin;

    // microtask digunakan agar pengecekan login dijalankan setelah frame (build) pertama selesai,
    // menghindari error pemanggilan provider saat inisialisasi awal.
    Future.microtask(() {
      if (isLogin) {
        // Jika status user di memori internal adalah 'sudah login', 
        // langsung arahkan ke halaman utama (ChatScreen) dan hapus LoginScreen dari history.
        navigator.pushReplacementNamed(
          ScreenRoute.chat.name,
        );
      }
    });
  }

  void _tapToLogin() async {
    final email = _emailController.text;
    final password = _passwordController.text;
    if (email.isNotEmpty && password.isNotEmpty) {
      final sharedPreferenceProvider = context.read<SharedPreferenceProvider>();
      final firebaseAuthProvider = context.read<FirebaseAuthProvider>();
      final navigator = Navigator.of(context);
      final scaffoldMessenger = ScaffoldMessenger.of(context);

      // Memanggil method signInUser API milik Provider untuk memproses masuk ke server Firebase
      await firebaseAuthProvider.signInUser(email, password);
      
      // Mengecek ulang status autentikasi sesudah attempt signInUser
      switch (firebaseAuthProvider.authStatus) {
        case FirebaseAuthStatus.authenticated:
          // Jika sukses, ubah state SharedPreference menjadi true untuk menyimpan token / bendera login user secara lokal.
          await sharedPreferenceProvider.login();
          // Melakukan transisi ke layar tampilan Chat (ChatScreen) dan menghilangkan history login (Replacement)
          navigator.pushReplacementNamed(
            ScreenRoute.chat.name,
          );
        case _:
          // Jika error (status lainnya), tampilkan pesan kesalahan melalui SnackBar sesuai dengan respon Firebase
          scaffoldMessenger.showSnackBar(SnackBar(
            content: Text(firebaseAuthProvider.message ?? ""),
          ));
      }
    } else {
      const message = "Fill the email and password correctly";

      final scaffoldMessenger = ScaffoldMessenger.of(context);
      scaffoldMessenger.showSnackBar(const SnackBar(
        content: Text(message),
      ));
    }
  }

  void _goToRegister() async {
    Navigator.pushNamed(
      context,
      ScreenRoute.register.name,
    );
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }
}
