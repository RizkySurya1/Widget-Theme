import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  ThemeMode _themeMode = ThemeMode.system;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Aplikasi Form Mahasiswa',
      debugShowCheckedModeBanner: false,
      themeMode: _themeMode,
      theme: ThemeData(
        colorSchemeSeed: Colors.blue,
        brightness: Brightness.light,
        useMaterial3: true,
        fontFamily: 'Poppins'
      ),
      darkTheme: ThemeData(
        colorSchemeSeed: Colors.deepPurpleAccent,
        brightness: Brightness.dark,
        useMaterial3: true,
        fontFamily: 'Poppins',
      ),
      home: HomePage(
        onThemeChange: (mode) => setState(() => _themeMode = mode),
      ),
    );
  }
}

class HomePage extends StatefulWidget {
  final ValueChanged<ThemeMode> onThemeChange;
  const HomePage({super.key, required this.onThemeChange});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _phone = TextEditingController();

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _phone.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Form Data Mahasiswa 📚"),
        centerTitle: true,
        actions: [
          PopupMenuButton<ThemeMode>(
            icon: const Icon(Icons.brightness_medium),
            tooltip: 'Ubah Tema',
            onSelected: widget.onThemeChange,
            itemBuilder: (context) => const [
              PopupMenuItem(value: ThemeMode.system, child: Text("Sistem Default")),
              PopupMenuItem(value: ThemeMode.light, child: Text("Mode Terang")),
              PopupMenuItem(value: ThemeMode.dark, child: Text("Mode Gelap")),
            ],
          ),
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              theme.primary.withOpacity(0.1),
              theme.secondary.withOpacity(0.05),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              const SizedBox(height: 20),
              Hero(
                tag: 'logo',
                child: Icon(Icons.bubble_chart, size: 80, color: theme.primary),
              ),
              const SizedBox(height: 20),
              Text(
                "Form Data Mahasiswa",
                style: Theme.of(context)
                    .textTheme
                    .headlineSmall
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 30),

              Card(
                elevation: 8,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      TextField(
                        controller: _name,
                        decoration: const InputDecoration(
                          prefixIcon: Icon(Icons.person_outline),
                          labelText: "Nama Lengkap",
                          hintText: "Masukkan nama lengkap Anda",
                          border: OutlineInputBorder(),
                        ),
                        onChanged: (_) => setState(() {}),
                      ),
                      const SizedBox(height: 15),
                      TextField(
                        controller: _email,
                        keyboardType: TextInputType.emailAddress,
                        decoration: const InputDecoration(
                          prefixIcon: Icon(Icons.email_outlined),
                          labelText: "Email",
                          hintText: "contoh@student.ac.id",
                          border: OutlineInputBorder(),
                        ),
                        onChanged: (_) => setState(() {}),
                      ),
                      const SizedBox(height: 15),
                      TextField(
                        controller: _phone,
                        keyboardType: TextInputType.phone,
                        decoration: const InputDecoration(
                          prefixIcon: Icon(Icons.phone_outlined),
                          labelText: "Nomor Telepon",
                          hintText: "Masukkan nomor telepon aktif",
                          border: OutlineInputBorder(),
                        ),
                        onChanged: (_) => setState(() {}),
                      ),
                      const SizedBox(height: 25),
                      ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: theme.primary,
                          foregroundColor: theme.onPrimary,
                          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        onPressed: () {
                          showDialog(
                            context: context,
                            builder: (_) => AlertDialog(
                            title: const Text("Data Mahasiswa"),
                            content: Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text("Data yang Anda masukkan:"),
                                const SizedBox(height: 10),
                                Text("Nama Lengkap : ${_name.text}"),
                                Text("Email        : ${_email.text}"),
                                Text("No. Telepon  : ${_phone.text}"),
                                const SizedBox(height: 10),
                                const Text("Silakan periksa kembali data Anda.",
                                    style: TextStyle(fontStyle: FontStyle.italic)),
                              ],
                            ),
                              actions: [
                                TextButton(
                                  onPressed: () => Navigator.pop(context),
                                  child: const Text("Tutup"),
                                )
                              ],
                            ),
                          );
                        },
                        icon: const Icon(Icons.check_circle_outline),
                        label: const Text("Simpan & Tampilkan"),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 30),
              AnimatedContainer(
                duration: const Duration(milliseconds: 400),
                curve: Curves.easeOutCubic,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: theme.surfaceVariant.withOpacity(0.5),
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: theme.shadow.withOpacity(0.2),
                      blurRadius: 12,
                      offset: const Offset(0, 6),
                    )
                  ],
                ),
                child: Column(
                  children: [
                    const Text("Preview Data Mahasiswa:",
                        style: TextStyle(fontWeight: FontWeight.bold)),
                    const SizedBox(height: 10),
                    Text("Nama     : ${_name.text.isEmpty ? '(belum diisi)' : _name.text}"),
                    Text("Email    : ${_email.text.isEmpty ? '(belum diisi)' : _email.text}"),
                    Text("Telepon  : ${_phone.text.isEmpty ? '(belum diisi)' : _phone.text}"),
                  ],
                ),
              ),

              const SizedBox(height: 40),
              OutlinedButton.icon(
                icon: const Icon(Icons.school_outlined),
                label: const Text("Informasi Aplikasi"),
                style: OutlinedButton.styleFrom(
                  side: BorderSide(color: theme.primary, width: 2),
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const AboutPage()),
                  );
                },
              ),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Tentang Aplikasi"),
        centerTitle: true,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [theme.primaryContainer, theme.surface],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: Hero(
            tag: 'logo',
            child: Card(
              elevation: 10,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
              margin: const EdgeInsets.all(30),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: const [
                    Icon(Icons.bubble_chart, size: 80, color: Colors.teal),
                    SizedBox(height: 16),
                    Text(
                      "Tentang Aplikasi",
                      style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 12),
                    Text(
                      "Tugas Widget & Theme\n"
                      "Mata Kuliah: Pemrograman Mobile 2\n"
                      "Semester: 5\n\n"
                      "Fitur Aplikasi:\n"
                      "• Form input data mahasiswa\n"
                      "• Tema gelap/terang\n"
                      "• Validasi input sederhana\n\n",
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
