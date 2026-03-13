// Enum ini digunakan sebagai tempat penyimpanan "Nama Unik" (uniqueName) dan "Nama Tugas" (taskName).
// Tujuannya agar nama tugas kita konsisten, rapi, dan menghindari saltik (typo) saat memanggilnya berulang kali.
enum MyWorkmanager {
  // oneOff digunakan untuk tugas yang hanya dijalankan SATU KALI saja.
  oneOff("task-identifier", "task-identifier"),
  
  // periodic digunakan untuk tugas yang dijalankan BERULANG-ULANG (misalnya setiap 15 menit).
  periodic("com.yogadimas.notificationPracticeApp", "com.yogadimas.notificationPracticeApp");

  final String uniqueName;
  final String taskName;

  const MyWorkmanager(this.uniqueName, this.taskName);
}
