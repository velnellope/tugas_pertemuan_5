import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Form Profile Sederhana',
      theme: ThemeData(
        primarySwatch: Colors.pink,
      ),
      home: const FormProfilePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class FormProfilePage extends StatefulWidget {
  const FormProfilePage({super.key});

  @override
  State<FormProfilePage> createState() => _FormProfilePageState();
}

class _FormProfilePageState extends State<FormProfilePage> {
  final TextEditingController namaController = TextEditingController();

  String? jenisKelamin;
  bool hobiOlahraga = false;
  bool hobiMusik = false;
  bool hobiMembaca = false;
  bool hobiBersepeda = false;
  bool setuju = false;

  void _submitForm() {
    String nama = namaController.text;
    String jk = jenisKelamin ?? "Belum dipilih";

    List<String> hobi = [];
    if (hobiOlahraga) hobi.add("Olahraga");
    if (hobiMusik) hobi.add("Musik");
    if (hobiMembaca) hobi.add("Membaca");
    if (hobiBersepeda) hobi.add("Bersepeda");

    String syarat = setuju ? "Ya" : "Tidak";

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Data Profil"),
        content: Text(
          "Nama: $nama\n"
              "Jenis Kelamin: $jk\n"
              "Hobi: ${hobi.isNotEmpty ? hobi.join(', ') : 'Tidak ada'}\n"
              "Menyetujui S&K: $syarat",
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Tutup"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Form Profile Sederhana"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            // Nama Lengkap
            TextField(
              controller: namaController,
              decoration: const InputDecoration(
                labelText: "Nama Lengkap",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),

            // Jenis Kelamin
            const Text("Jenis Kelamin:", style: TextStyle(fontWeight: FontWeight.bold)),
            RadioListTile<String>(
              title: const Text("Laki-laki"),
              value: "Laki-laki",
              groupValue: jenisKelamin,
              onChanged: (value) {
                setState(() => jenisKelamin = value);
              },
            ),
            RadioListTile<String>(
              title: const Text("Perempuan"),
              value: "Perempuan",
              groupValue: jenisKelamin,
              onChanged: (value) {
                setState(() => jenisKelamin = value);
              },
            ),
            const SizedBox(height: 16),

            // Hobi
            const Text("Hobi:", style: TextStyle(fontWeight: FontWeight.bold)),
            CheckboxListTile(
              title: const Text("Olahraga"),
              value: hobiOlahraga,
              onChanged: (val) => setState(() => hobiOlahraga = val!),
            ),
            CheckboxListTile(
              title: const Text("Musik"),
              value: hobiMusik,
              onChanged: (val) => setState(() => hobiMusik = val!),
            ),
            CheckboxListTile(
              title: const Text("Membaca"),
              value: hobiMembaca,
              onChanged: (val) => setState(() => hobiMembaca = val!),
            ),
            CheckboxListTile(
              title: const Text("Bersepeda"),
              value: hobiBersepeda,
              onChanged: (val) => setState(() => hobiBersepeda = val!),
            ),
            const SizedBox(height: 16),

            // Switch S&K
            SwitchListTile(
              title: const Text("Saya menyetujui Syarat dan Ketentuan"),
              value: setuju,
              onChanged: (val) => setState(() => setuju = val),
            ),
            const SizedBox(height: 16),

            // Tombol Submit
            ElevatedButton(
              onPressed: setuju ? _submitForm : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.pink,
                foregroundColor: Colors.white,
              ),
              child: const Text("Submit"),
            ),
          ],
        ),
      ),
    );
  }
}
