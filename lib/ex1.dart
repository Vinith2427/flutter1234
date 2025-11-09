import 'package:flutter/material.dart';

void main() {
  runApp(const MusicPlayerApp());
}

class MusicPlayerApp extends StatelessWidget {
  const MusicPlayerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Music Player',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const MusicHomePage(),
    );
  }
}

class MusicHomePage extends StatelessWidget {
  const MusicHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("🎵 Music Player"),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: ListView(
        padding: const EdgeInsets.all(12.0),
        children: [
          songCard(
            context,
            title: "Blinding Lights",
            artist: "The Weeknd",
            imageUrl:
                "https://upload.wikimedia.org/wikipedia/en/e/e6/The_Weeknd_-_Blinding_Lights.png",
          ),
          songCard(
            context,
            title: "Shape of You",
            artist: "Ed Sheeran",
            imageUrl:
                "C:\Users\vinit\Downloads\OIP.jpeg",
          ),
          songCard(
            context,
            title: "Stay",
            artist: "The Kid LAROI & Justin Bieber",
            imageUrl:
                "https://upload.wikimedia.org/wikipedia/en/6/6e/The_Kid_Laroi_and_Justin_Bieber_-_Stay.png",
          ),
        ],
      ),
    );
  }

  Widget songCard(BuildContext context,
      {required String title,
      required String artist,
      required String imageUrl}) {
    return Card(
      color: Colors.deepPurple.shade50,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.network(imageUrl,
                  height: 80, width: 80, fit: BoxFit.cover),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      style: const TextStyle(
                          fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  Text(artist,
                      style: const TextStyle(
                          fontSize: 14, color: Colors.deepPurple)),
                  const SizedBox(height: 8),
                  ElevatedButton.icon(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => NowPlayingScreen(
                            songTitle: title,
                            artistName: artist,
                            imageUrl: imageUrl,
                          ),
                        ),
                      );
                    },
                    icon: const Icon(Icons.play_arrow),
                    label: const Text("Play"),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}

class NowPlayingScreen extends StatelessWidget {
  final String songTitle;
  final String artistName;
  final String imageUrl;

  const NowPlayingScreen({
    super.key,
    required this.songTitle,
    required this.artistName,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Now Playing"),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child:
                  Image.network(imageUrl, height: 250, width: 250, fit: BoxFit.cover),
            ),
            const SizedBox(height: 20),
            Text(songTitle,
                style:
                    const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 6),
            Text(artistName,
                style: const TextStyle(fontSize: 16, color: Colors.grey)),
            const SizedBox(height: 30),
            const Icon(Icons.music_note, size: 40, color: Colors.deepPurple),
            const SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Icon(Icons.skip_previous, size: 40, color: Colors.deepPurple),
                SizedBox(width: 30),
                Icon(Icons.play_circle_fill,
                    size: 60, color: Colors.deepPurple),
                SizedBox(width: 30),
                Icon(Icons.skip_next, size: 40, color: Colors.deepPurple),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
