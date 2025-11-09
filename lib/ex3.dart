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
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MusicHomePage(),
    );
  }
}

class MusicHomePage extends StatefulWidget {
  const MusicHomePage({super.key});

  @override
  State<MusicHomePage> createState() => _MusicHomePageState();
}

class _MusicHomePageState extends State<MusicHomePage> {
  final List<Map<String, String>> songs = [
    {
      "title": "Blinding Lights",
      "artist": "The Weeknd",
      "imageUrl":
          "https://upload.wikimedia.org/wikipedia/en/e/e6/The_Weeknd_-_Blinding_Lights.png"
    },
    {
      "title": "Shape of You",
      "artist": "Ed Sheeran",
      "imageUrl":
          "https://upload.wikimedia.org/wikipedia/en/4/45/Shape_Of_You_%28Official_Single_Cover%29_by_Ed_Sheeran.png"
    },
    {
      "title": "Stay",
      "artist": "The Kid LAROI & Justin Bieber",
      "imageUrl":
          "https://upload.wikimedia.org/wikipedia/en/6/6e/The_Kid_Laroi_and_Justin_Bieber_-_Stay.png"
    },
    {
      "title": "Perfect",
      "artist": "Ed Sheeran",
      "imageUrl":
          "https://upload.wikimedia.org/wikipedia/en/6/63/Ed_Sheeran_Perfect_Single_cover.jpg"
    },
    {
      "title": "Levitating",
      "artist": "Dua Lipa",
      "imageUrl":
          "https://upload.wikimedia.org/wikipedia/en/1/1d/Dua_Lipa_-_Levitating.png"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("🎵 My Music Player"),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: ListView.builder(
        itemCount: songs.length,
        itemBuilder: (context, index) {
          final song = songs[index];
          return Column(
            children: [
              GestureDetector(
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text("🎶 Now playing: ${song["title"]}"),
                      duration: const Duration(seconds: 2),
                    ),
                  );
                },
                onLongPress: () {
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: const Text("Song Info"),
                      content: Text(
                          "Title: ${song["title"]}\nArtist: ${song["artist"]}"),
                      actions: [
                        TextButton(
                          child: const Text("OK"),
                          onPressed: () => Navigator.pop(context),
                        ),
                      ],
                    ),
                  );
                },
                child: ListTile(
                  leading: CircleAvatar(
                    radius: 28,
                    backgroundImage: NetworkImage(song["imageUrl"]!),
                  ),
                  title: Text(
                    song["title"]!,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  subtitle: Text(song["artist"]!),
                  trailing: const Icon(Icons.play_arrow, color: Colors.deepPurple),
                ),
              ),
              const Divider(),
            ],
          );
        },
      ),
    );
  }
}
