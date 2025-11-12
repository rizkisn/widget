import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: WidgetExample(),
    );
  }
}

class WidgetExample extends StatefulWidget {
  const WidgetExample({super.key});

  @override
  State<WidgetExample> createState() => _WidgetExampleState();
}

class _WidgetExampleState extends State<WidgetExample> {
  // Variabel untuk menyimpan data
  final TextEditingController _nameController = TextEditingController();
  bool _isChecked = false;
  String _gender = 'Laki-laki';
  String _prodi = 'Pemeliharaan Komputer dan Jaringan';
  DateTime? _selectedDate;

  // Fungsi untuk menampilkan DatePicker
  Future<void> _pickDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  // Fungsi untuk menampilkan AlertDialog
  void _showAlert(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Data Tersimpan'),
          content: Text(
            'Nama: ${_nameController.text}\n'
            'Jenis Kelamin: $_gender\n'
            'Program Studi: $_prodi\n'
            'Setuju: ${_isChecked ? "Ya" : "Tidak"}\n'
            'Tanggal Lahir: ${_selectedDate != null ? _selectedDate.toString().split(" ")[0] : "Belum dipilih"}',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Tutup'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Praktikum Widget Flutter'),
        backgroundColor: Colors.teal,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            // TextField
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'Nama',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),

            // Radio Button
            const Text(
              'Jenis Kelamin:',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            ListTile(
              title: const Text('Laki-laki'),
              leading: Radio(
                value: 'Laki-laki',
                groupValue: _gender,
                onChanged: (value) {
                  setState(() {
                    _gender = value!;
                  });
                },
              ),
            ),
            ListTile(
              title: const Text('Perempuan'),
              leading: Radio(
                value: 'Perempuan',
                groupValue: _gender,
                onChanged: (value) {
                  setState(() {
                    _gender = value!;
                  });
                },
              ),
            ),
            const SizedBox(height: 16),

            const Text(
              'Program Studi:',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            ListTile(
              title: const Text('Pemeliharaan Komputer & Jaringan'),
              leading: Radio(
                value: 'PKJ',
                groupValue: _prodi,
                onChanged: (value) {
                  setState(() {
                    _prodi = value!;
                  });
                },
              ),
            ),
            ListTile(
              title: const Text('Pemeliharaan Kendaraan Ringan'),
              leading: Radio(
                value: 'PKR',
                groupValue: _prodi,
                onChanged: (value) {
                  setState(() {
                    _prodi = value!;
                  });
                },
              ),
            ),
            ListTile(
              title: const Text('Tata Laksana Studio'),
              leading: Radio(
                value: 'TSP',
                groupValue: _prodi,
                onChanged: (value) {
                  setState(() {
                    _prodi = value!;
                  });
                },
              ),
            ),

            // Checkbox
            CheckboxListTile(
              title: const Text('Saya setuju dengan ketentuan di AKN Pacitan'),
              value: _isChecked,
              onChanged: (bool? value) {
                setState(() {
                  _isChecked = value ?? false;
                });
              },
            ),
            const SizedBox(height: 16),

            // DatePicker
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  _selectedDate == null
                      ? 'Belum memilih tanggal'
                      : 'Tanggal: ${_selectedDate!.toString().split(" ")[0]}',
                ),
                ElevatedButton(
                  onPressed: () => _pickDate(context),
                  child: const Text('Pilih Tanggal'),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Button untuk menampilkan Alert
            ElevatedButton.icon(
              icon: const Icon(Icons.save),
              label: const Text('Simpan'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.teal,
                padding: const EdgeInsets.symmetric(vertical: 12),
              ),
              onPressed: () => _showAlert(context),
            ),
          ],
        ),
      ),
    );
  }
}
