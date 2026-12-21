import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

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
          return InkWell(
            onTap: () => context.push('/photo/${photo.id}'),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image.network(photo.imageUrl),
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: Text('${photo.placeName} · ${photo.author}'),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
