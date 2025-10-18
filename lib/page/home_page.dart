import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final songs = [
      {
        'title': 'Trapadelic lobo',
        'artist': 'lilobobeats',
        'likes': '4',
        'image':
            'https://www.shutterstock.com/image-vector/music-note-icon-ideal-audio-260nw-2479950889.jpg',
      },
      {
        'title': 'Different',
        'artist': 'younglowkey',
        'likes': '23',
        'image':
            'https://www.shutterstock.com/image-vector/music-note-icon-ideal-audio-260nw-2479950889.jpg',
      },
      {
        'title': 'Future',
        'artist': 'younglowkey',
        'likes': '8',
        'image':
            'https://www.shutterstock.com/image-vector/music-note-icon-ideal-audio-260nw-2479950889.jpg',
      },
      {
        'title': 'ASAP',
        'artist': 'thaproducer_808',
        'likes': '13',
        'image':
            'https://www.shutterstock.com/image-vector/music-note-icon-ideal-audio-260nw-2479950889.jpg',
      },
      {
        'title': 'Something Sweet...',
        'artist': '6ryan',
        'likes': '7',
        'image':
            'https://www.shutterstock.com/image-vector/music-note-icon-ideal-audio-260nw-2479950889.jpg',
      },
    ];

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color.fromARGB(255, 0, 0, 0),
              Color.fromARGB(255, 174, 166, 194)
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    CircleAvatar(
                      backgroundImage: NetworkImage(
                          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRJnilAhj6jutuuJ8LUvqtsDDjiadjWoVDpjA&s'),
                      radius: 18,
                    ),
                    Text(
                      "Shatha's Songs",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Icon(Icons.add, color: Colors.white),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 8),
                      child: const Text(
                        "My Music",
                        style: TextStyle(
                            color: Colors.white, fontWeight: FontWeight.bold),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 8),
                      child: const Text(
                        "Shared",
                        style: TextStyle(
                            color: Colors.white, fontWeight: FontWeight.bold),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 8),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Text(
                        "Feed",
                        style: TextStyle(
                            color: Color.fromARGB(255, 10, 0, 3),
                            fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 15),
              Expanded(
                child: ListView.builder(
                  itemCount: songs.length,
                  itemBuilder: (context, index) {
                    final song = songs[index];
                    return Container(
                      margin: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 6),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 10),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              CircleAvatar(
                                backgroundImage: NetworkImage(song['image']!),
                                radius: 18,
                              ),
                              const SizedBox(width: 10),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    song['title']!,
                                    style: const TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold),
                                  ),
                                  Text(
                                    song['artist']!,
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              const Icon(Icons.play_arrow,
                                  color: Colors.white, size: 22),
                              const SizedBox(width: 6),
                              const Icon(
                                Icons.whatshot,
                                color: Colors.orangeAccent,
                                size: 20,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                song['likes']!,
                                style: const TextStyle(color: Colors.white),
                              ),
                            ],
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
