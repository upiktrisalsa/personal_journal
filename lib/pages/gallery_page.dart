import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import '../models/journal_entry.dart';

class GalleryPage extends StatefulWidget {
  const GalleryPage({Key? key}) : super(key: key);

  @override
  State<GalleryPage> createState() => _GalleryPageState();
}

class _GalleryPageState extends State<GalleryPage> {
  List<JournalEntry> entries = [];

  @override
  void initState() {
    super.initState();
    _loadImages();
  }

  Future<void> _loadImages() async {
    final dir = await getApplicationDocumentsDirectory();
    final file = File('${dir.path}/entries.json');
    if (await file.exists()) {
      final data = jsonDecode(await file.readAsString()) as List;
      setState(() {
        entries = data
            .map((e) => JournalEntry.fromJson(e))
            .where((e) => e.imagePath != null)
            .toList();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: entries.isEmpty
          ? const Center(child: Text('Belum ada foto'))
          : GridView.builder(
              padding: const EdgeInsets.all(10),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 4,
                mainAxisSpacing: 4,
              ),
              itemCount: entries.length,
              itemBuilder: (context, i) =>
                  Image.file(File(entries[i].imagePath!), fit: BoxFit.cover),
            ),
    );
  }
}
