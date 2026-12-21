import 'package:flutter/material.dart';

import '../models/sky_photo.dart';

class PhotoDetailScreen extends StatelessWidget {
  const PhotoDetailScreen({super.key, required this.photo});

  final SkyPhoto photo;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(photo.placeName)),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.network(photo.imageUrl),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text('${photo.author} · ${photo.placeName}'),
          ),
        ],
      ),
    );
  }
}

class PhotoNotFoundScreen extends StatelessWidget {
  const PhotoNotFoundScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: const Center(child: Text('사진을 찾을 수 없어요')),
    );
  }
}
