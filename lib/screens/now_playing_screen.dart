// lib/screens/now_playing_screen.dart
import 'package:flutter/material.dart';

class NowPlayingScreen extends StatelessWidget {
  const NowPlayingScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[900],
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.keyboard_arrow_down, size: 30),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: const Text('Sahte Albüm Başlığı', style: TextStyle(fontSize: 14)),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.more_vert),
            onPressed: () {},
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12.0),
              child: Image.network(
                'https://picsum.photos/seed/now_playing/600',
                fit: BoxFit.cover,
                width: MediaQuery.of(context).size.width * 0.8,
                height: MediaQuery.of(context).size.width * 0.8,
              ),
            ),
            Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Sahte Şarkı Adı',
                            style: Theme.of(context).textTheme.headlineSmall,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Sahte Sanatçı',
                            style: TextStyle(
                              fontSize: 18,
                              color: Colors.grey[400],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Icon(Icons.favorite_border, size: 30),
                  ],
                ),
                const SizedBox(height: 20),
                _buildSeekBar(),
              ],
            ),
            _buildPlaybackControls(),
            _buildExtraControls(),
          ],
        ),
      ),
    );
  }

  Widget _buildSeekBar() {
    return Column(
      children: [
        Slider(
          value: 0.3,
          onChanged: (value) {},
          activeColor: Colors.white,
          inactiveColor: Colors.grey[700],
        ),
        const Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('1:02', style: TextStyle(color: Colors.grey)),
            Text('3:45', style: TextStyle(color: Colors.grey)),
          ],
        ),
      ],
    );
  }

  Widget _buildPlaybackControls() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        Icon(Icons.shuffle, color: Colors.grey[400], size: 28),
        const Icon(Icons.skip_previous, size: 40),
        Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
          ),
          child: const Padding(
            padding: EdgeInsets.all(16.0),
            child: Icon(Icons.pause, color: Colors.black, size: 40),
          ),
        ),
        const Icon(Icons.skip_next, size: 40),
        Icon(Icons.repeat, color: Colors.grey[400], size: 28),
      ],
    );
  }

  Widget _buildExtraControls() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Icon(Icons.speaker_group_outlined, color: Colors.grey[400]),
        Icon(Icons.share_outlined, color: Colors.grey[400]),
      ],
    );
  }
}