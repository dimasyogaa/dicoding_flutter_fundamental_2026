import 'package:chatting_app/provider/firebase_auth_provider.dart';
import 'package:chatting_app/static/firebase_auth_status.dart';
import 'package:chatting_app/widgets/textfield_obsecure_widget.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({Key? key}) : super(key: key);

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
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
            // Hero widget untuk transisi animasi logo aplikasi
            Hero(
              tag: 'chatting-app',
              child: Text(
                'Chatting App',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
            ),
            const SizedBox(height: 24.0),
            Text(
              'Create your account',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8.0),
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
            // Memonitor FirebaseAuthProvider untuk merubah tampilan register button
            // menjadi loading jika aplikasi memproses pendaftaran ke server Firebase.
            Consumer<FirebaseAuthProvider>(
              builder: (context, value, child) {
                return switch (value.authStatus) {
                  FirebaseAuthStatus.creatingAccount => const Center(
                      child: CircularProgressIndicator(), // Loading bulat 
                    ),
                  _ => FilledButton(
                      onPressed: () => _tapToRegister(), // Menjalankan fungsi pendaftaran saat diklik
                      child: const Text('Register'),
                    ),
                };
              },
            ),
            const SizedBox.square(dimension: 16),
            GestureDetector(
              child: const Text(
                'Already have an account? Login',
                textAlign: TextAlign.center,
              ),
              onTap: () => _goToLogin(),
            ),
          ],
        ),
      ),
    );
  }

  void _tapToRegister() async {
    // Mengambil teks dari inputan user
    final email = _emailController.text;
    final password = _passwordController.text;
    if (email.isNotEmpty && password.isNotEmpty) {
      final firebaseAuthProvider = context.read<FirebaseAuthProvider>();
      final navigator = Navigator.of(context);
      final scaffoldMessenger = ScaffoldMessenger.of(context);

      // Memanggil Provider untuk membuat akun ke server Firebase
      await firebaseAuthProvider.createAccount(email, password);
      
      // Mengecek status sesudah pemanggilan API createAccount
      switch (firebaseAuthProvider.authStatus) {
        // Jika pembuatan akun berhasil
        case FirebaseAuthStatus.accountCreated:
          // Menutup halaman register dan kembali ke halaman login (LoginScreen ada di backstack)
          navigator.pop();
        case _:
          // Jika terjadi kegagalan (seperti email tidak valid, password lemah),
          // tampilkan pesan error dari object message di layar lewat SnackBar.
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

  void _goToLogin() {
    Navigator.pop(context);
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }
}
