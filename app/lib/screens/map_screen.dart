import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:go_router/go_router.dart';

import '../map_style.dart';
import '../data/fake_photos.dart';

class MapScreen extends StatelessWidget {
  const MapScreen({super.key});

  static const _korea = CameraPosition(target: LatLng(36.5, 127.8), zoom: 7);

  @override
  Widget build(BuildContext context) {
    final markers = fakePhotos.map((photo) {
      return Marker(
        markerId: MarkerId('${photo.id}'),
        position: LatLng(photo.lat, photo.lng),
        infoWindow: InfoWindow(
          title: photo.placeName,
          snippet: '눌러서 보기',
          onTap: () => context.push('/photo/${photo.id}'),
        ),
      );
    }).toSet();

    return GoogleMap(
      initialCameraPosition: _korea,
      style: grayMapStyle,
      markers: markers,
    );
  }
}
