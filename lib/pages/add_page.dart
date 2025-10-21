import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import '../models/journal_entry.dart';

class AddPage extends StatefulWidget {
  const AddPage({Key? key}) : super(key: key);

  @override
  State<AddPage> createState() => _AddPageState();
}

class _AddPageState extends State<AddPage> {
  final titleCtrl = TextEditingController();
  final descCtrl = TextEditingController();
  String? imagePath;
  DateTime? selectedDate;
  final picker = ImagePicker();

  Future<void> _saveEntry() async {
    if (titleCtrl.text.isEmpty || descCtrl.text.isEmpty || selectedDate == null)
      return;

    final entry = JournalEntry(
      title: titleCtrl.text,
      description: descCtrl.text,
      date: selectedDate.toString().split(' ')[0],
      imagePath: imagePath,
    );

    final dir = await getApplicationDocumentsDirectory();
    final file = File('${dir.path}/entries.json');
    List<JournalEntry> entries = [];

    if (await file.exists()) {
      final data = jsonDecode(await file.readAsString()) as List;
      entries = data.map((e) => JournalEntry.fromJson(e)).toList();
    }

    entries.add(entry);
    await file.writeAsString(
      jsonEncode(entries.map((e) => e.toJson()).toList()),
    );

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Catatan disimpan!')));
    titleCtrl.clear();
    descCtrl.clear();
    setState(() {
      imagePath = null;
      selectedDate = null;
    });
  }

  Future<void> _pickDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2023),
      lastDate: DateTime(2030),
    );
    if (date != null) setState(() => selectedDate = date);
  }

  Future<void> _pickImage() async {
    final img = await picker.pickImage(source: ImageSource.gallery);
    if (img != null) setState(() => imagePath = img.path);
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: titleCtrl,
              decoration: const InputDecoration(labelText: 'Judul'),
            ),
            TextField(
              controller: descCtrl,
              decoration: const InputDecoration(labelText: 'Deskripsi'),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                ElevatedButton(
                  onPressed: _pickDate,
                  child: const Text('Pilih Tanggal'),
                ),
                const SizedBox(width: 10),
                if (selectedDate != null)
                  Text(selectedDate.toString().split(' ')[0]),
              ],
            ),
            Row(
              children: [
                ElevatedButton(
                  onPressed: _pickImage,
                  child: const Text('Pilih Foto'),
                ),
                const SizedBox(width: 10),
                if (imagePath != null)
                  const Icon(Icons.check, color: Colors.green),
              ],
            ),
            const Spacer(),
            Center(
              child: ElevatedButton.icon(
                onPressed: _saveEntry,
                icon: const Icon(Icons.save),
                label: const Text('Simpan Catatan'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
