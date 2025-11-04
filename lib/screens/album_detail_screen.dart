// lib/screens/album_detail_screen.dart
import 'package:flutter/material.dart';

class AlbumDetailScreen extends StatelessWidget {
  const AlbumDetailScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          _buildAppBar(),
          _buildTrackList(),
        ],
      ),
    );
  }

  Widget _buildAppBar() {
    return SliverAppBar(
      expandedHeight: 300.0,
      pinned: true,
      floating: true,
      elevation: 0,
      backgroundColor: Colors.grey[900],
      flexibleSpace: FlexibleSpaceBar(
        centerTitle: true,
        title: const Text(
          'Sahte Albüm Başlığı',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        background: Image.network(
          'https://picsum.photos/seed/album_detail/600',
          fit: BoxFit.cover,
        ),
      ),
    );
  }

  Widget _buildTrackList() {
    return SliverList(
      delegate: SliverChildBuilderDelegate(
        (BuildContext context, int index) {
          return ListTile(
            leading: Text(
              '${index + 1}',
              style: const TextStyle(color: Colors.grey, fontSize: 16),
            ),
            title: const Text(
              'Sahte Şarkı Adı',
              style: TextStyle(fontWeight: FontWeight.w500),
            ),
            subtitle: const Text('Sahte Sanatçı'),
            trailing: const Icon(Icons.more_vert, color: Colors.grey),
            onTap: () {},
          );
        },
        childCount: 15,
      ),
    );
  }
}