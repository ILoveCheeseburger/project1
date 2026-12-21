import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../map_style.dart';

class MapScreen extends StatelessWidget {
  const MapScreen({super.key});

  static const _korea = CameraPosition(target: LatLng(36.5, 127.8), zoom: 7);

  @override
  Widget build(BuildContext context) {
    return const GoogleMap(initialCameraPosition: _korea, style: grayMapStyle);
  }
}
