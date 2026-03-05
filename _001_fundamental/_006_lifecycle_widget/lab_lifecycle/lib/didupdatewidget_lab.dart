import 'package:flutter/material.dart';

class LabDidUpdateWidgetPage extends StatefulWidget {
  const LabDidUpdateWidgetPage({super.key});

  @override
  State<LabDidUpdateWidgetPage> createState() => _LabDidUpdateWidgetPageState();
}

class _LabDidUpdateWidgetPageState extends State<LabDidUpdateWidgetPage> {
  String labelFromParent = "Halo";

  void gantiLabel() {
    setState(() {
      labelFromParent = (labelFromParent == "Halo") ? "Selamat Datang" : "Halo";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("LAB didUpdateWidget()")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Parent mengirim data ke Child:",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text("labelFromParent = \"$labelFromParent\""),
            const SizedBox(height: 16),

            // Child menerima props `label`
            ChildBox(label: labelFromParent),

            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: gantiLabel,
              child: const Text("Ganti Teks (Parent)"),
            ),
          ],
        ),
      ),
    );
  }
}

class ChildBox extends StatefulWidget {
  final String label;

  const ChildBox({super.key, required this.label});

  @override
  State<ChildBox> createState() => _ChildBoxState();
}

class _ChildBoxState extends State<ChildBox> {
  final List<String> history = [];

  @override
  void initState() {
    super.initState();
    history.add("initState: label awal = \"${widget.label}\"");
  }

  @override
  void didUpdateWidget(covariant ChildBox oldWidget) {
    super.didUpdateWidget(oldWidget);

    // Ini inti lab: cek apakah props dari parent berubah
    if (oldWidget.label != widget.label) {
      history.add(
        "didUpdateWidget: \"${oldWidget.label}\" -> \"${widget.label}\"",
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      width: double.infinity,
      decoration: BoxDecoration(
        border: Border.all(),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "ChildBox (StatefulWidget)",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text("widget.label sekarang = \"${widget.label}\""),
          const SizedBox(height: 12),
          const Text("Riwayat (history):"),
          const SizedBox(height: 6),
          ...history.map((e) => Text("• $e")),
        ],
      ),
    );
  }
}