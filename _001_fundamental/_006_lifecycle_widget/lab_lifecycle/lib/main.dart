// File: main.dart
import 'package:flutter/material.dart';
import 'didupdatewidget_lab.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Widget Lifecycle Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.blue,
      ),
      home: const LifecycleDemo(),
    );
  }
}

class LifecycleDemo extends StatefulWidget {
  const LifecycleDemo({super.key});

  @override
  State<LifecycleDemo> createState() => _LifecycleDemoState();
}

class _LifecycleDemoState extends State<LifecycleDemo> {
  // Daftar untuk menyimpan log lifecycle
  final List<String> _lifecycleLog = [];

  // Counter untuk menunjukkan perubahan state
  int _counter = 0;

  // Status untuk widget child
  bool _showChild = true;
  String _childMessage = "Widget Child Aktif";

  // Scroll controller untuk log
  final ScrollController _logScrollController = ScrollController();

  // Variabel untuk demo didUpdateWidget
  int _childUpdateCounter = 0;
  Color _childColor = Colors.blue;

  // ========= Lifecycle =========

  @override
  void initState() {
    super.initState();
    _addLog("✅ initState() - Widget dibuat dan siap digunakan");

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _scrollLogToBottom();
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _addLog("🔗 didChangeDependencies() - Dependency berubah");
  }

  @override
  void reassemble() {
    super.reassemble();
    _addLog("🔄 reassemble() - Hot reload dijalankan!");
  }

  @override
  void didUpdateWidget(covariant LifecycleDemo oldWidget) {
    super.didUpdateWidget(oldWidget);
    _addLog("🔄 didUpdateWidget() - Widget parent diperbarui dengan widget baru");

    if (oldWidget.key != widget.key) {
      _addLog("   ↳ Widget key berubah");
    }
  }

  @override
  void deactivate() {
    _addLog("🚧 deactivate() - Widget akan dihapus dari tree widget");
    _addLog("   ↳ Widget masih bisa dikembalikan ke tree dalam sesi ini");
    super.deactivate();
  }

  @override
  void dispose() {
    // Jangan panggil setState/_addLog di dispose (bisa error).
    _logScrollController.dispose();
    super.dispose();
  }

  // ========= UI =========

  @override
  Widget build(BuildContext context) {
    // ⚠️ Jangan _addLog di sini. build bisa kepanggil berkali-kali.

    return Scaffold(
      appBar: AppBar(
        title: const Text("📱 Widget Lifecycle Demo"),
        actions: [
          IconButton(
            tooltip: 'Buka Lab didUpdateWidget',
            icon: const Icon(Icons.science_outlined),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const LabDidUpdateWidgetPage(),
                ),
              );
            },
          ),
        ],
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isSmallScreen = constraints.maxWidth < 600;
            final isMediumScreen =
                constraints.maxWidth >= 600 && constraints.maxWidth < 1200;

            // Tinggi log dibuat “fix” agar stabil + tidak overflow
            final screenH = MediaQuery.of(context).size.height;
            final logHeight = isSmallScreen
                ? (screenH * 0.38).clamp(260.0, 360.0)
                : (screenH * 0.42).clamp(340.0, 520.0);

            return Padding(
              padding: EdgeInsets.symmetric(
                horizontal: isSmallScreen ? 12.0 : 20.0,
                vertical: isSmallScreen ? 8.0 : 12.0,
              ),

              // ✅ FIX OVERFLOW: pakai ListView supaya konten bisa scroll
              child: ListView(
                children: [
                  // Bagian penjelasan lifecycle
                  Card(
                    color: Colors.blueAccent,
                    elevation: 3,
                    child: Padding(
                      padding: EdgeInsets.all(isSmallScreen ? 12.0 : 16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(Icons.info_outline,
                                  color: Colors.white,
                                  size: isSmallScreen ? 20 : 24),
                              SizedBox(width: isSmallScreen ? 8 : 12),
                              Flexible(
                                child: Text(
                                  "📚 Lifecycle Widget Lengkap",
                                  style: TextStyle(
                                    fontSize: isSmallScreen ? 18 : 20,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: isSmallScreen ? 6 : 8),
                          Text(
                            "Semua lifecycle methods akan ditampilkan di log:",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: isSmallScreen ? 13 : 14,
                            ),
                          ),
                          SizedBox(height: isSmallScreen ? 6 : 8),

                          if (isSmallScreen) ...[
                            _buildLifecycleItemMobile("1. constructor → initState"),
                            _buildLifecycleItemMobile("2. didChangeDependencies"),
                            _buildLifecycleItemMobile("3. reassemble (hot reload)"),
                            _buildLifecycleItemMobile("4. build (membuat UI)"),
                            _buildLifecycleItemMobile("5. didUpdateWidget"),
                            _buildLifecycleItemMobile("6. deactivate"),
                            _buildLifecycleItemMobile("7. dispose"),
                          ] else ...[
                            Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      _buildLifecycleItem(
                                          "1. constructor → initState",
                                          Colors.green),
                                      _buildLifecycleItem(
                                          "3. reassemble (hot reload)",
                                          Colors.orange),
                                      _buildLifecycleItem(
                                          "5. didUpdateWidget", Colors.purple),
                                      _buildLifecycleItem("7. dispose", Colors.red),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 16),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      _buildLifecycleItem(
                                          "2. didChangeDependencies", Colors.blue),
                                      _buildLifecycleItem(
                                          "4. build (membuat UI)", Colors.amber),
                                      _buildLifecycleItem(
                                          "6. deactivate", Colors.red[300]!),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),

                  SizedBox(height: isSmallScreen ? 12 : 16),

                  // Demo interaktif
                  Card(
                    color: Colors.green[50],
                    elevation: 3,
                    child: Padding(
                      padding: EdgeInsets.all(isSmallScreen ? 12.0 : 16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(Icons.touch_app,
                                  color: Colors.green[800],
                                  size: isSmallScreen ? 20 : 24),
                              SizedBox(width: isSmallScreen ? 8 : 12),
                              Text(
                                "🔄 Demo Interaktif Lengkap",
                                style: TextStyle(
                                  fontSize: isSmallScreen ? 16 : 18,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.green[900],
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: isSmallScreen ? 8 : 12),

                          // Counter
                          Container(
                            padding: EdgeInsets.all(isSmallScreen ? 10 : 12),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(color: Colors.green[100]!),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "Counter: ",
                                  style: TextStyle(
                                    fontSize: isSmallScreen ? 14 : 16,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                Container(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: isSmallScreen ? 12 : 16,
                                    vertical: isSmallScreen ? 6 : 8,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.blue[50],
                                    borderRadius: BorderRadius.circular(20),
                                    border: Border.all(color: Colors.blue),
                                  ),
                                  child: Text(
                                    "$_counter",
                                    style: TextStyle(
                                      fontSize: isSmallScreen ? 18 : 24,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.blue[800],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),

                          SizedBox(height: isSmallScreen ? 10 : 12),

                          // Status child
                          Container(
                            padding: EdgeInsets.all(isSmallScreen ? 10 : 12),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                color: _showChild
                                    ? Colors.green[100]!
                                    : Colors.red[100]!,
                              ),
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  _showChild
                                      ? Icons.check_circle
                                      : Icons.remove_circle,
                                  color:
                                      _showChild ? Colors.green : Colors.red,
                                  size: isSmallScreen ? 18 : 20,
                                ),
                                SizedBox(width: isSmallScreen ? 8 : 12),
                                Expanded(
                                  child: Text(
                                    "Status: $_childMessage",
                                    style: TextStyle(
                                      fontSize: isSmallScreen ? 14 : 16,
                                      color: _showChild
                                          ? Colors.green[800]
                                          : Colors.red[800],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),

                          SizedBox(height: isSmallScreen ? 10 : 12),

                          if (_showChild) ...[
                            Container(
                              padding: EdgeInsets.all(isSmallScreen ? 10 : 12),
                              decoration: BoxDecoration(
                                color: _childColor.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(color: _childColor),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Icon(Icons.child_care,
                                          color: _childColor,
                                          size: isSmallScreen ? 18 : 20),
                                      SizedBox(width: isSmallScreen ? 8 : 12),
                                      Text(
                                        "Child Widget Demo",
                                        style: TextStyle(
                                          fontSize: isSmallScreen ? 15 : 17,
                                          fontWeight: FontWeight.bold,
                                          color: _childColor,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    "Update Counter: $_childUpdateCounter",
                                    style: TextStyle(
                                      fontSize: isSmallScreen ? 14 : 16,
                                      color: Colors.grey[800],
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    "Widget ini akan menunjukkan:",
                                    style: TextStyle(
                                      fontSize: isSmallScreen ? 12 : 14,
                                      color: Colors.grey[600],
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  _smallHintRow(isSmallScreen,
                                      "didUpdateWidget saat diubah"),
                                  _smallHintRow(isSmallScreen,
                                      "deactivate & dispose saat dihapus"),
                                ],
                              ),
                            ),
                            SizedBox(height: isSmallScreen ? 10 : 12),
                          ],

                          SizedBox(height: isSmallScreen ? 12 : 16),

                          // tombol aksi
                          if (isSmallScreen)
                            _buildButtonsColumn()
                          else if (isMediumScreen)
                            _buildButtonsRow(wrap: true)
                          else
                            _buildButtonsRow(wrap: false),

                          SizedBox(height: isSmallScreen ? 8 : 12),

                          Text(
                            "Demo Lifecycle Khusus:",
                            style: TextStyle(
                              fontSize: isSmallScreen ? 14 : 15,
                              fontWeight: FontWeight.w600,
                              color: Colors.green[800],
                            ),
                          ),
                          const SizedBox(height: 8),

                          if (isSmallScreen)
                            _buildSpecialButtonsColumn()
                          else
                            _buildSpecialButtonsRow(),
                        ],
                      ),
                    ),
                  ),

                  SizedBox(height: isSmallScreen ? 12 : 16),

                  // Info lifecycle
                  Container(
                    padding: EdgeInsets.all(isSmallScreen ? 12 : 16),
                    decoration: BoxDecoration(
                      color: Colors.purple[50],
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.purple[100]!),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(Icons.lightbulb_outline,
                                color: Colors.purple,
                                size: isSmallScreen ? 18 : 20),
                            SizedBox(width: isSmallScreen ? 8 : 12),
                            Text(
                              "💡 Pelajari Lifecycle Ini:",
                              style: TextStyle(
                                fontSize: isSmallScreen ? 16 : 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.purple[800],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 8,
                          runSpacing: 6,
                          children: [
                            _buildLifecycleChip("didUpdateWidget", Colors.purple),
                            _buildLifecycleChip("deactivate", Colors.orange),
                            _buildLifecycleChip("dispose", Colors.red),
                            _buildLifecycleChip("reassemble", Colors.blue),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          "• didUpdateWidget: Terjadi saat widget diperbarui dengan widget baru\n"
                          "• deactivate: Terjadi saat widget akan dihapus dari tree\n"
                          "• dispose: Terjadi saat widget dihancurkan permanen (bersihkan resource)\n"
                          "• reassemble: Terjadi saat hot reload (development mode)",
                          style: TextStyle(
                            fontSize: isSmallScreen ? 12 : 13,
                            color: Colors.grey[700],
                          ),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: isSmallScreen ? 12 : 16),

                  // ✅ LOG: dibuat fixed height supaya stabil + tidak overflow
                  SizedBox(
                    height: logHeight,
                    child: Card(
                      color: Colors.grey[50],
                      elevation: 3,
                      child: Padding(
                        padding: EdgeInsets.all(isSmallScreen ? 12.0 : 16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Icon(Icons.list_alt,
                                    color: Colors.grey[800],
                                    size: isSmallScreen ? 20 : 24),
                                SizedBox(width: isSmallScreen ? 8 : 12),
                                Text(
                                  "📝 Log Lifecycle Lengkap",
                                  style: TextStyle(
                                    fontSize: isSmallScreen ? 16 : 18,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.grey[900],
                                  ),
                                ),
                                const Spacer(),
                                OutlinedButton.icon(
                                  icon: Icon(Icons.clear_all,
                                      size: isSmallScreen ? 14 : 16),
                                  label: Text(
                                    isSmallScreen ? "Clear" : "Bersihkan Log",
                                    style: TextStyle(
                                        fontSize: isSmallScreen ? 12 : 14),
                                  ),
                                  onPressed: _clearLog,
                                ),
                              ],
                            ),
                            SizedBox(height: isSmallScreen ? 8 : 12),
                            Container(
                              padding: EdgeInsets.all(isSmallScreen ? 6 : 8),
                              decoration: BoxDecoration(
                                color: Colors.blue[50],
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Row(
                                children: [
                                  Icon(Icons.history,
                                      size: isSmallScreen ? 14 : 16,
                                      color: Colors.blue),
                                  const SizedBox(width: 6),
                                  Text(
                                    "Total Log: ${_lifecycleLog.length}",
                                    style: TextStyle(
                                      fontSize: isSmallScreen ? 12 : 14,
                                      color: Colors.blue[800],
                                    ),
                                  ),
                                  const SizedBox(width: 16),
                                  Icon(Icons.lightbulb,
                                      size: isSmallScreen ? 14 : 16,
                                      color: Colors.orange),
                                  const SizedBox(width: 6),
                                  Expanded(
                                    child: Text(
                                      "Hot Reload untuk lihat reassemble!",
                                      style: TextStyle(
                                        fontSize: isSmallScreen ? 12 : 14,
                                        color: Colors.orange[800],
                                      ),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(height: isSmallScreen ? 8 : 12),
                            Expanded(
                              child: Container(
                                padding: EdgeInsets.all(isSmallScreen ? 8 : 10),
                                decoration: BoxDecoration(
                                  color: Colors.black87,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: _lifecycleLog.isEmpty
                                    ? Center(
                                        child: Text(
                                          "Log akan muncul di sini...",
                                          style: TextStyle(
                                            color: Colors.grey[400],
                                            fontSize: isSmallScreen ? 14 : 16,
                                          ),
                                        ),
                                      )
                                    : ListView.builder(
                                        controller: _logScrollController,
                                        itemCount: _lifecycleLog.length,
                                        itemBuilder: (context, index) {
                                          final log = _lifecycleLog[index];
                                          final isNewest =
                                              index == _lifecycleLog.length - 1;

                                          return Container(
                                            padding: EdgeInsets.symmetric(
                                              vertical: isSmallScreen ? 4 : 6,
                                              horizontal: isSmallScreen ? 8 : 10,
                                            ),
                                            margin: const EdgeInsets.only(bottom: 4),
                                            decoration: BoxDecoration(
                                              color: isNewest
                                                  ? Colors.blue.withOpacity(0.15)
                                                  : Colors.transparent,
                                              borderRadius:
                                                  BorderRadius.circular(4),
                                              border: isNewest
                                                  ? Border.all(
                                                      color: Colors.blue
                                                          .withOpacity(0.3),
                                                    )
                                                  : null,
                                            ),
                                            child: Text(
                                              log,
                                              style: TextStyle(
                                                color: _getLogColor(log),
                                                fontSize: isSmallScreen ? 12 : 14,
                                                fontFamily: 'monospace',
                                                height: 1.3,
                                              ),
                                            ),
                                          );
                                        },
                                      ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  // ruang supaya tidak ketutup FAB
                  SizedBox(height: isSmallScreen ? 110 : 130),
                ],
              ),
            );
          },
        ),
      ),

      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          FloatingActionButton(
            onPressed: _triggerHotReloadInfo,
            heroTag: 'hotreload',
            mini: true,
            backgroundColor: Colors.orange,
            foregroundColor: Colors.white,
            tooltip: 'Info Hot Reload',
            child: const Icon(Icons.refresh),
          ),
          const SizedBox(height: 10),
          FloatingActionButton.extended(
            onPressed: _resetDemo,
            icon: const Icon(Icons.restart_alt),
            label: const Text("Reset Demo"),
            backgroundColor: Colors.red,
            foregroundColor: Colors.white,
          ),
        ],
      ),
    );
  }

  Widget _smallHintRow(bool isSmall, String text) {
    return Row(
      children: [
        Icon(Icons.arrow_right, size: 12, color: Colors.grey[600]),
        const SizedBox(width: 4),
        Expanded(
          child: Text(
            text,
            style: TextStyle(
              fontSize: isSmall ? 11 : 12,
              color: Colors.grey[600],
            ),
          ),
        ),
      ],
    );
  }

  // ========= Helper UI =========

  Widget _buildLifecycleItemMobile(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 8,
            height: 8,
            margin: const EdgeInsets.only(top: 6, right: 8),
            decoration: const BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
          ),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(color: Colors.white, fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLifecycleItem(String text, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 10,
            height: 10,
            margin: const EdgeInsets.only(top: 6, right: 10),
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
            ),
          ),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(color: Colors.white, fontSize: 13),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLifecycleChip(String text, Color color) {
    return Chip(
      label: Text(
        text,
        style: const TextStyle(fontSize: 12, color: Colors.white),
      ),
      backgroundColor: color,
      visualDensity: VisualDensity.compact,
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
    );
  }

  // ========= Button layouts =========

  Widget _buildButtonsColumn() {
    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            icon: const Icon(Icons.add, size: 18),
            label: const Text("Tambah Counter"),
            onPressed: _incrementCounter,
          ),
        ),
        const SizedBox(height: 8),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            icon: Icon(_showChild ? Icons.visibility_off : Icons.visibility,
                size: 18),
            label: Text(_showChild ? "Sembunyikan Child" : "Tampilkan Child"),
            onPressed: _toggleChild,
            style: ElevatedButton.styleFrom(
              backgroundColor: _showChild ? Colors.orange : Colors.green,
              foregroundColor: Colors.white,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildButtonsRow({bool wrap = false}) {
    if (wrap) {
      return Wrap(
        spacing: 12,
        runSpacing: 12,
        alignment: WrapAlignment.center,
        children: [
          ElevatedButton.icon(
            icon: const Icon(Icons.add, size: 18),
            label: const Text("Tambah Counter"),
            onPressed: _incrementCounter,
          ),
          ElevatedButton.icon(
            icon: Icon(_showChild ? Icons.visibility_off : Icons.visibility,
                size: 18),
            label: Text(_showChild ? "Sembunyikan Child" : "Tampilkan Child"),
            onPressed: _toggleChild,
            style: ElevatedButton.styleFrom(
              backgroundColor: _showChild ? Colors.orange : Colors.green,
              foregroundColor: Colors.white,
            ),
          ),
        ],
      );
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        ElevatedButton.icon(
          icon: const Icon(Icons.add, size: 20),
          label: const Text("Tambah Counter"),
          onPressed: _incrementCounter,
        ),
        ElevatedButton.icon(
          icon:
              Icon(_showChild ? Icons.visibility_off : Icons.visibility, size: 20),
          label: Text(_showChild ? "Sembunyikan Child" : "Tampilkan Child"),
          onPressed: _toggleChild,
          style: ElevatedButton.styleFrom(
            backgroundColor: _showChild ? Colors.orange : Colors.green,
            foregroundColor: Colors.white,
          ),
        ),
      ],
    );
  }

  Widget _buildSpecialButtonsColumn() {
    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          child: OutlinedButton.icon(
            icon: const Icon(Icons.update, size: 18, color: Colors.purple),
            label: const Text("Update Child Widget",
                style: TextStyle(color: Colors.purple)),
            onPressed: _updateChildWidget,
          ),
        ),
        const SizedBox(height: 8),
        SizedBox(
          width: double.infinity,
          child: OutlinedButton.icon(
            icon: const Icon(Icons.delete_outline, size: 18, color: Colors.red),
            label: const Text("Hapus & Buat Ulang Child",
                style: TextStyle(color: Colors.red)),
            onPressed: _recreateChild,
          ),
        ),
      ],
    );
  }

  Widget _buildSpecialButtonsRow() {
    return Row(
      children: [
        Expanded(
          child: OutlinedButton.icon(
            icon: const Icon(Icons.update, size: 18, color: Colors.purple),
            label: const Text("Update Child Widget",
                style: TextStyle(color: Colors.purple)),
            onPressed: _updateChildWidget,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: OutlinedButton.icon(
            icon: const Icon(Icons.delete_outline, size: 18, color: Colors.red),
            label: const Text("Hapus & Buat Ulang",
                style: TextStyle(color: Colors.red)),
            onPressed: _recreateChild,
          ),
        ),
      ],
    );
  }

  // ========= Logging =========

  void _scrollLogToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      if (_logScrollController.hasClients) {
        _logScrollController.animateTo(
          _logScrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOut,
        );
      }
    });
  }

  void _addLog(String message) {
    if (!mounted) return;

    final now = DateTime.now();
    final ts =
        "${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}:${now.second.toString().padLeft(2, '0')}";

    setState(() {
      _lifecycleLog.add("$ts - $message");
    });

    _scrollLogToBottom();
  }

  Color _getLogColor(String log) {
    if (log.contains("initState")) return Colors.green[300]!;
    if (log.contains("didChangeDependencies")) return Colors.blue[300]!;
    if (log.contains("reassemble")) return Colors.orange[300]!;
    if (log.contains("build")) return Colors.amber[300]!;
    if (log.contains("didUpdateWidget")) return Colors.purple[300]!;
    if (log.contains("deactivate")) return Colors.red[300]!;
    if (log.contains("dispose")) return Colors.red;
    if (log.contains("➕")) return Colors.green[300]!;
    if (log.contains("👶") || log.contains("👋")) return Colors.cyan[300]!;
    if (log.contains("🧹")) return Colors.yellow[300]!;
    if (log.contains("🔄 Demo direset")) return Colors.pink[300]!;
    if (log.contains("Update Child")) return Colors.purple[300]!;
    if (log.contains("Hapus & Buat Ulang")) return Colors.red[300]!;
    if (log.contains("Hot Reload")) return Colors.orange[300]!;
    return Colors.white;
  }

  // ========= Actions =========

  void _incrementCounter() {
    setState(() => _counter++);
    _addLog("➕ Counter ditambah menjadi $_counter");
  }

  void _toggleChild() {
    if (_showChild) {
      setState(() {
        _showChild = false;
        _childMessage = "Widget Child Disembunyikan";
      });

      _addLog("👋 Child widget akan disembunyikan (akan trigger deactivate & dispose)");
      _addLog("[Child] 🚧 deactivate() - Child dihapus dari tree");
      _addLog("[Child] 🗑️ dispose() - Child dihancurkan");
    } else {
      setState(() {
        _showChild = true;
        _childMessage = "Widget Child Aktif";
        _childUpdateCounter = 0;
        _childColor = Colors.blue;
      });

      _addLog("👶 Child widget ditampilkan kembali (initState & build child baru)");
      _addLog("[Child] ✅ initState() - Child widget dibuat");
      _addLog("[Child] 🔨 build() - Child widget dibangun");
    }
  }

  void _updateChildWidget() {
    if (!_showChild) {
      _addLog("⚠️ Child widget tidak aktif. Tampilkan dulu child widget!");
      return;
    }

    setState(() {
      _childUpdateCounter++;
      final colors = [
        Colors.blue,
        Colors.green,
        Colors.orange,
        Colors.purple,
        Colors.red
      ];
      _childColor = colors[_childUpdateCounter % colors.length];
    });

    _addLog("🔄 Child widget diperbarui (didUpdateWidget akan dipanggil)");
    _addLog("[Child] 🔄 didUpdateWidget() - Counter berubah menjadi $_childUpdateCounter");
    _addLog("[Child] 🔨 build() - Child widget dibangun ulang");
  }

  void _recreateChild() {
    if (_showChild) {
      _addLog("🗑️ Menghapus child widget...");
      _addLog("[Child] 🚧 deactivate() - Child dihapus dari tree");
      _addLog("[Child] 🗑️ dispose() - Child dihancurkan");

      Future.delayed(const Duration(milliseconds: 300), () {
        if (!mounted) return;
        setState(() {
          _showChild = true;
          _childMessage = "Widget Child Aktif";
          _childUpdateCounter = 0;
          _childColor = Colors.blue;
        });

        _addLog("👶 Membuat ulang child widget...");
        _addLog("[Child] ✅ initState() - Child widget dibuat ulang");
        _addLog("[Child] 🔨 build() - Child widget dibangun ulang");
      });
    } else {
      setState(() {
        _showChild = true;
        _childMessage = "Widget Child Aktif";
        _childUpdateCounter = 0;
        _childColor = Colors.blue;
      });

      _addLog("👶 Membuat child widget baru...");
      _addLog("[Child] ✅ initState() - Child widget dibuat");
      _addLog("[Child] 🔨 build() - Child widget dibangun");
    }
  }

  void _clearLog() {
    setState(() => _lifecycleLog.clear());
    _addLog("🧹 Log dibersihkan");
  }

  void _resetDemo() {
    setState(() {
      _counter = 0;
      _showChild = true;
      _childMessage = "Widget Child Aktif";
      _childUpdateCounter = 0;
      _childColor = Colors.blue;
      _lifecycleLog.clear();
    });

    _addLog("🔄 Demo direset ke kondisi awal");
    _addLog("✅ initState() - Widget dibuat dan siap digunakan");
    _addLog("🔗 didChangeDependencies() - Dependency berubah");
  }

  void _triggerHotReloadInfo() {
    _addLog("💡 Tips: Hot Reload (Cmd+S / Ctrl+S) untuk lihat reassemble()!");
    _addLog("   ↳ reassemble() hanya dipanggil di development mode");
  }
}
