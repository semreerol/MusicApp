// lib/screens/library_screen.dart
import 'package:flutter/material.dart';

class LibraryScreen extends StatelessWidget {
  const LibraryScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.symmetric(vertical: 16.0),
        children: [
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.0),
            child: Text(
              'Kitaplığın',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(height: 24),
          _buildLibraryItem(
            imageUrl: 'https://picsum.photos/seed/playlist1/100',
            title: 'Beğenilen Şarkılar',
            subtitle: 'Çalma Listesi • 120 şarkı',
          ),
          _buildLibraryItem(
            imageUrl: 'https://picsum.photos/seed/album_liked/100',
            title: 'Sahte Albüm Başlığı',
            subtitle: 'Albüm • Sahte Sanatçı',
          ),
          _buildLibraryItem(
            imageUrl: 'https://picsum.photos/seed/playlist2/100',
            title: 'Haftalık Keşif',
            subtitle: 'Çalma Listesi • Spotify',
          ),
          _buildLibraryItem(
            imageUrl: 'https://picsum.photos/seed/podcast1/100',
            title: 'Sahte Podcast',
            subtitle: 'Podcast • Sunucu Adı',
          ),
        ],
      ),
    );
  }

  Widget _buildLibraryItem({
    required String imageUrl,
    required String title,
    required String subtitle,
  }) {
    return ListTile(
      leading: Image.network(
        imageUrl,
        width: 60,
        height: 60,
        fit: BoxFit.cover,
      ),
      title: Text(
        title,
        style: const TextStyle(fontWeight: FontWeight.w600),
      ),
      subtitle: Text(
        subtitle,
        style: const TextStyle(color: Colors.grey, fontSize: 13),
      ),
      onTap: () {},
    );
  }
}