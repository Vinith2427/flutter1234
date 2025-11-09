import 'package:flutter/material.dart';

void main() {
  runApp(const MusicPlayerApp());
}

class MusicPlayerApp extends StatelessWidget {
  const MusicPlayerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AI Music Player',
      debugShowCheckedModeBanner: false,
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
  ];

  Map<String, String>? selectedSong;
  bool isPlaying = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("🎵 AI Music Player"),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            DropdownButtonFormField<Map<String, String>>(
              decoration: InputDecoration(
                labelText: "Select a Song",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                filled: true,
                fillColor: Colors.deepPurple.shade50,
              ),
              items: songs.map((song) {
                return DropdownMenuItem<Map<String, String>>(
                  value: song,
                  child: Text(song["title"]!),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  selectedSong = value;
                  isPlaying = false;
                });
              },
            ),
            const SizedBox(height: 20),
            if (selectedSong != null) ...[
              Center(
                child: Column(
                  children: [
                    Text(
                      selectedSong!["title"]!,
                      style: const TextStyle(
                          fontSize: 22, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      selectedSong!["artist"]!,
                      style: const TextStyle(
                          fontSize: 16, color: Colors.deepPurple),
                    ),
                    const SizedBox(height: 16),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: Image.network(
                        selectedSong!["imageUrl"]!,
                        height: 200,
                        width: 200,
                        fit: BoxFit.cover,
                      ),
                    ),
                    const SizedBox(height: 20),
                    ElevatedButton.icon(
                      onPressed: () {
                        setState(() {
                          isPlaying = !isPlaying;
                        });
                      },
                      icon: Icon(
                        isPlaying ? Icons.pause_circle : Icons.play_circle,
                        size: 28,
                      ),
                      label: Text(isPlaying ? "Pause" : "Play"),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.deepPurple,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 20, vertical: 12),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30)),
                      ),
                    ),
                  ],
                ),
              ),
            ] else
              const Center(
                child: Text(
                  "Select a song to view details 🎶",
                  style: TextStyle(fontSize: 16, color: Colors.grey),
                ),
              )
          ],
        ),
      ),
    );
  }
}
