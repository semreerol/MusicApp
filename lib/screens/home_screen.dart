// lib/screens/home_screen.dart
import 'package:flutter/material.dart';
import 'album_detail_screen.dart'; // YÖNLENDİRME İÇİN GEREKLİ

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.only(top: kToolbarHeight, bottom: 20),
      children: [
        _buildSectionTitle('Yakında Çalınanlar'),
        _buildHorizontalList(context), // context'i iletiyoruz
        _buildSectionTitle('Senin İçin Hazırlandı'),
        _buildHorizontalList(context), // context'i iletiyoruz
        _buildSectionTitle('Popüler Listeler'),
        _buildHorizontalList(context), // context'i iletiyoruz
      ],
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10.0),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildHorizontalList(BuildContext context) {
    return Container(
      height: 180,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        itemCount: 8,
        itemBuilder: (context, index) {
          return _buildAlbumCard(context, index); // context'i iletiyoruz
        },
      ),
    );
  }

  Widget _buildAlbumCard(BuildContext context, int index) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const AlbumDetailScreen(),
          ),
        );
      },
      child: Container(
        width: 140,
        margin: const EdgeInsets.only(right: 15.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(
              'https://picsum.photos/seed/album$index/200',
              width: 140,
              height: 140,
              fit: BoxFit.cover,
            ),
            const SizedBox(height: 8),
            const Text(
              'Sahte Albüm Başlığı',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}