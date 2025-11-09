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
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      debugShowCheckedModeBanner: false,
      home: const MusicHomePage(),
    );
  }
}

// 1️⃣ Widget Class
class MusicHomePage extends StatefulWidget {
  const MusicHomePage({super.key});

  @override
  State<MusicHomePage> createState() => _MusicHomePageState();
}

// 2️⃣ State Class
class _MusicHomePageState extends State<MusicHomePage> {
  final _formKey = GlobalKey<FormState>();

  String _selectedSong = "Blinding Lights";
  double _volume = 50;
  bool _isPlaying = false;
  String _status = "";

  // Song list
  final List<Map<String, String>> _songOptions = [
    {
      "title": "Blinding Lights",
      "artist": "The Weeknd",
      "albumArt":
          "https://upload.wikimedia.org/wikipedia/en/e/e6/The_Weeknd_-_Blinding_Lights.png"
    },
    {
      "title": "Shape of You",
      "artist": "Ed Sheeran",
      "albumArt":
          "https://upload.wikimedia.org/wikipedia/en/4/45/Shape_Of_You_%28Official_Single_Cover%29_by_Ed_Sheeran.png"
    },
    {
      "title": "Stay",
      "artist": "The Kid LAROI & Justin Bieber",
      "albumArt":
          "https://upload.wikimedia.org/wikipedia/en/6/6e/The_Kid_Laroi_and_Justin_Bieber_-_Stay.png"
    },
    {
      "title": "Perfect",
      "artist": "Ed Sheeran",
      "albumArt":
          "https://upload.wikimedia.org/wikipedia/en/6/63/Ed_Sheeran_Perfect_Single_cover.jpg"
    },
  ];

  void _togglePlayPause() {
    setState(() {
      _isPlaying = !_isPlaying;
      _status = _isPlaying
          ? "🎶 Now Playing: $_selectedSong"
          : "⏸️ Playback Paused";
    });
  }

  @override
  Widget build(BuildContext context) {
    final selectedSong = _songOptions.firstWhere(
      (song) => song["title"] == _selectedSong,
      orElse: () => _songOptions.first,
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text("🎵 AI Music Player"),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: MusicPlayerUI(
        formKey: _formKey,
        selectedSong: _selectedSong,
        songOptions: _songOptions,
        onSongChanged: (value) {
          setState(() {
            _selectedSong = value ?? "Blinding Lights";
            _isPlaying = false;
            _status = "";
          });
        },
        onPlayPause: _togglePlayPause,
        volume: _volume,
        onVolumeChanged: (value) {
          setState(() {
            _volume = value;
          });
        },
        isPlaying: _isPlaying,
        status: _status,
        selectedSongData: selectedSong,
      ),
    );
  }
}

// 3️⃣ UI Widget
class MusicPlayerUI extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final String selectedSong;
  final List<Map<String, String>> songOptions;
  final Function(String?) onSongChanged;
  final Function() onPlayPause;
  final double volume;
  final Function(double) onVolumeChanged;
  final bool isPlaying;
  final String status;
  final Map<String, String> selectedSongData;

  const MusicPlayerUI({
    super.key,
    required this.formKey,
    required this.selectedSong,
    required this.songOptions,
    required this.onSongChanged,
    required this.onPlayPause,
    required this.volume,
    required this.onVolumeChanged,
    required this.isPlaying,
    required this.status,
    required this.selectedSongData,
  });

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // 🎶 Dropdown
            DropdownButtonFormField<String>(
              value: selectedSong,
              items: songOptions
                  .map((s) => DropdownMenuItem(
                        value: s["title"],
                        child: Text(s["title"]!),
                      ))
                  .toList(),
              onChanged: onSongChanged,
              decoration: const InputDecoration(
                labelText: "Select Song",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 25),

            // 🎨 Album Art
            ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: Image.network(
                selectedSongData["albumArt"]!,
                height: 220,
                width: 220,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 15),

            // 🎤 Song Details
            Text(
              selectedSongData["title"]!,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            Text(
              selectedSongData["artist"]!,
              style: const TextStyle(fontSize: 16, color: Colors.deepPurple),
            ),
            const SizedBox(height: 25),

            // 🔊 Volume Control
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Icon(Icons.volume_down),
                Expanded(
                  child: Slider(
                    value: volume,
                    min: 0,
                    max: 100,
                    activeColor: Colors.deepPurple,
                    onChanged: onVolumeChanged,
                  ),
                ),
                const Icon(Icons.volume_up),
              ],
            ),
            const SizedBox(height: 20),

            // ▶️ Play / Pause Button
            Center(
              child: ElevatedButton.icon(
                onPressed: onPlayPause,
                icon: Icon(isPlaying ? Icons.pause : Icons.play_arrow),
                label: Text(isPlaying ? "Pause" : "Play"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  foregroundColor: Colors.white,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 32, vertical: 14),
                  textStyle: const TextStyle(fontSize: 18),
                ),
              ),
            ),
            const SizedBox(height: 25),

            // 📢 Status
            Text(
              status,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.deepPurple,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
