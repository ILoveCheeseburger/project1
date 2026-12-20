import 'package:flutter/material.dart';

import '../data/fake_photos.dart';

class FeedScreen extends StatelessWidget {
  const FeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView.builder(
        itemCount: fakePhotos.length,
        itemBuilder: (context, index) {
          final photo = fakePhotos[index];
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.network(photo.imageUrl),
              Padding(
                padding: const EdgeInsets.all(12),
                child: Text('${photo.placeName} · ${photo.author}'),
              ),
            ],
          );
        },
      ),
    );
  }
}
