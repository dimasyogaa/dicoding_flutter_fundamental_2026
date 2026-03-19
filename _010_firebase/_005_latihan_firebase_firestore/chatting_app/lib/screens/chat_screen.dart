import 'package:chatting_app/provider/firebase_auth_provider.dart';
import 'package:chatting_app/provider/shared_preference_provider.dart';
import 'package:chatting_app/static/firebase_auth_status.dart';
import 'package:chatting_app/static/screen_route.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final _contentController = TextEditingController();
  final _padding = const EdgeInsets.symmetric(vertical: 4, horizontal: 8);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Chat Room'),
        actions: [
          // Consumer untuk memantau status 'signingOut' (apakah saat ini sedang proses logout)
          Consumer<FirebaseAuthProvider>(
            builder: (context, value, child) {
              return switch (value.authStatus) {
                // Tampilkan loading berputar jika statusnya sedang mencoba keluar akun
                FirebaseAuthStatus.signingOut => const Center(
                    child: CircularProgressIndicator(),
                  ),
                // Jika idle, tampilkan tombol close (Logout)
                _ => IconButton(
                    icon: const Icon(Icons.close),
                    tooltip: 'Logout',
                    onPressed: () => _tapToSignOut(),
                  ),
              };
            },
          ),
        ],
      ),
      body: Padding(
        padding: _padding,
        child: Column(
          children: [
            const Expanded(
              child: Placeholder(),
            ),
            const SizedBox(height: 8),
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(
                  child: TextField(
                    controller: _contentController,
                    keyboardType: TextInputType.multiline,
                    minLines: 1,
                    maxLines: 4,
                    decoration: InputDecoration(
                      contentPadding: _padding,
                      border: const OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 4),
                DecoratedBox(
                  decoration: ShapeDecoration(
                    color: Theme.of(context).colorScheme.primary,
                    shape: const CircleBorder(),
                  ),
                  child: IconButton(
                    icon: const Icon(Icons.send),
                    color: Theme.of(context).colorScheme.onPrimary,
                    onPressed: () => _sendMessage(),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _tapToSignOut() async {
    final sharedPreferenceProvider = context.read<SharedPreferenceProvider>();
    final firebaseAuthProvider = context.read<FirebaseAuthProvider>();
    final navigator = Navigator.of(context);
    final scaffoldMessenger = ScaffoldMessenger.of(context);

    // Memanggil API Provider untuk meminta Firebase memutuskan sesi saat ini
    await firebaseAuthProvider.signOutUser().then((value) async {
      // Jika instruksi Firebase SDK SignOut selesai, maka hapus file token lokal di device
      await sharedPreferenceProvider.logout();
      // Kemudian paksa pindah layar ke layar Login dan hancurkan routing ChatScreen
      navigator.pushReplacementNamed(
        ScreenRoute.login.name,
      );
    }).whenComplete(() {
      // Ditampilkan apapun hasil eksekusi (berhasil / gagal)
      // Untuk memberi pop up notifikasi di bagian bawah layar HP
      scaffoldMessenger.showSnackBar(SnackBar(
        content: Text(firebaseAuthProvider.message ?? ""),
      ));
    });
  }

  void _sendMessage() async {}
}
