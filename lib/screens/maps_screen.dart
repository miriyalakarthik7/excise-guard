import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class MapsScreen extends StatefulWidget {
  const MapsScreen({super.key});

  @override
  State<MapsScreen> createState() => _MapsScreenState();
}

class _MapsScreenState extends State<MapsScreen> {
  static const LatLng _center = LatLng(16.5062, 80.6480); // Vijayawada/Amaravati area
  final Set<Marker> _markers = {};

  @override
  void initState() {
    super.initState();
    _addMockMarkers();
  }

  void _addMockMarkers() {
    setState(() {
      _markers.add(
        const Marker(
          markerId: MarkerId('shop1'),
          position: LatLng(16.5062, 80.6480),
          infoWindow: InfoWindow(title: 'Licensed Alcohol Shop #1'),
        ),
      );
      _markers.add(
        const Marker(
          markerId: MarkerId('shop2'),
          position: LatLng(16.5162, 80.6580),
          infoWindow: InfoWindow(title: 'Licensed Alcohol Shop #2'),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.liveMaps),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Colors.black,
      ),
      body: GoogleMap(
        initialCameraPosition: const CameraPosition(
          target: _center,
          zoom: 14.0,
        ),
        markers: _markers,
        myLocationEnabled: true,
        compassEnabled: true,
      ),
    );
  }
}
