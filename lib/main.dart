import 'package:flutter/material.dart';
import 'pages/home_page.dart';
import 'pages/add_page.dart';
import 'pages/gallery_page.dart';

void main() => runApp(const PersonalJournal());

class PersonalJournal extends StatefulWidget {
  const PersonalJournal({Key? key}) : super(key: key);

  @override
  State<PersonalJournal> createState() => _PersonalJournalState();
}

class _PersonalJournalState extends State<PersonalJournal> {
  int index = 0;
  final pages = const [HomePage(), AddPage(), GalleryPage()];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Personal Journal',
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Personal Journal'),
          actions: [
            PopupMenuButton<String>(
              onSelected: (v) => ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text('Menu: $v'))),
              itemBuilder: (context) => const [
                PopupMenuItem(
                  value: 'Tentang',
                  child: Text('Tentang Aplikasi'),
                ),
              ],
            ),
          ],
        ),
        body: AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          child: pages[index],
        ),
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: index,
          onTap: (i) => setState(() => index = i),
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
            BottomNavigationBarItem(icon: Icon(Icons.add), label: 'Tambah'),
            BottomNavigationBarItem(icon: Icon(Icons.photo), label: 'Galeri'),
          ],
        ),
      ),
    );
  }
}
