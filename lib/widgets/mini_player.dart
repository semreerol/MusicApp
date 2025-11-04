// lib/widgets/mini_player.dart
import 'package:flutter/material.dart';
import '../screens/now_playing_screen.dart'; // YÖNLENDİRME İÇİN GEREKLİ

class MiniPlayer extends StatelessWidget {
  const MiniPlayer({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          PageRouteBuilder(
            pageBuilder: (context, animation, secondaryAnimation) =>
                const NowPlayingScreen(),
            transitionsBuilder: (context, animation, secondaryAnimation, child) {
              const begin = Offset(0.0, 1.0);
              const end = Offset.zero;
              const curve = Curves.ease;
              var tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
              
              return SlideTransition(
                position: animation.drive(tween),
                child: child,
              );
            },
          ),
        );
      },
      child: Container(
        height: 60,
        color: Colors.grey[900],
        padding: const EdgeInsets.symmetric(horizontal: 10.0),
        child: Row(
          children: [
            Image.network(
              'https://picsum.photos/seed/spotify/100',
              width: 40,
              height: 40,
              fit: BoxFit.cover,
            ),
            const SizedBox(width: 10),
            const Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Sahte Şarkı Adı',
                  style: TextStyle(color: Colors.white, fontSize: 14),
                ),
                Text(
                  'Sahte Sanatçı',
                  style: TextStyle(color: Colors.grey, fontSize: 12),
                ),
              ],
            ),
            const Spacer(),
            const Icon(Icons.favorite_border, color: Colors.white),
            const SizedBox(width: 15),
            const Icon(Icons.play_arrow, color: Colors.white, size: 30),
          ],
        ),
      ),
    );
  }
}