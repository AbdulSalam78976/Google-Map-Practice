import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geolocator/geolocator.dart';
import 'package:permission_handler/permission_handler.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final Completer<GoogleMapController> _controller =
      Completer<GoogleMapController>();

  GoogleMapController? _mapController;

  LatLng _initialPosition = const LatLng(
    33.6844,
    73.0479,
  ); // Default (Islamabad)

  final List<Marker> _markerlist = <Marker>[
    Marker(
      markerId: MarkerId('1'),
      position: LatLng(33.6844, 73.0479), // Islamabad
      infoWindow: InfoWindow(title: "Islamabad"),
    ),
    Marker(
      markerId: MarkerId('2'),
      position: LatLng(24.8607, 67.0011), // Karachi
      infoWindow: InfoWindow(title: "Karachi"),
    ),
    Marker(
      markerId: MarkerId('3'),
      position: LatLng(31.5497, 74.3436), // Lahore
      infoWindow: InfoWindow(title: "Lahore"),
    ),
    Marker(
      markerId: MarkerId('4'),
      position: LatLng(34.0151, 71.5249), // Peshawar
      infoWindow: InfoWindow(title: "Peshawar"),
    ),
    Marker(
      markerId: MarkerId('5'),
      position: LatLng(30.1575, 71.5249), // Multan
      infoWindow: InfoWindow(title: "Multan"),
    ),
    Marker(
      markerId: MarkerId('6'),
      position: LatLng(25.3960, 68.3578), // Hyderabad
      infoWindow: InfoWindow(title: "Hyderabad"),
    ),
    Marker(
      markerId: MarkerId('7'),
      position: LatLng(33.5651, 73.0169), // Rawalpindi
      infoWindow: InfoWindow(title: "Rawalpindi"),
    ),
    Marker(
      markerId: MarkerId('8'),
      position: LatLng(35.8818, 74.4646), // Gilgit
      infoWindow: InfoWindow(title: "Gilgit"),
    ),
    Marker(
      markerId: MarkerId('9'),
      position: LatLng(27.7253, 68.8182), // Sukkur
      infoWindow: InfoWindow(title: "Sukkur"),
    ),
    Marker(
      markerId: MarkerId('10'),
      position: LatLng(32.1617, 74.1883), // Sialkot
      infoWindow: InfoWindow(title: "Sialkot"),
    ),
  ];

  Future<void> _getCurrentLocation() async {
    var permission = await Permission.location.request();
    if (permission != PermissionStatus.granted) return;

    Position position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );

    LatLng currentLatLng = LatLng(position.latitude, position.longitude);

    setState(() {
      _initialPosition = currentLatLng;

      // Add marker for current location
      _markerlist.removeWhere((m) => m.markerId.value == 'current');
      _markerlist.add(
        Marker(
          markerId: MarkerId('current'),
          position: currentLatLng,
          infoWindow: InfoWindow(title: "You are here"),
          icon: BitmapDescriptor.defaultMarkerWithHue(
            BitmapDescriptor.hueAzure,
          ),
        ),
      );
    });

    _mapController?.animateCamera(
      CameraUpdate.newLatLngZoom(currentLatLng, 14),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Google Map")),
      body: GoogleMap(
        markers: Set<Marker>.of(_markerlist),
        rotateGesturesEnabled: true,
        scrollGesturesEnabled: true,
        tiltGesturesEnabled: true,
        compassEnabled: true,
        mapType: MapType.normal,
        myLocationButtonEnabled: true,
        myLocationEnabled: true,
        trafficEnabled: true,
        zoomGesturesEnabled: true,
        initialCameraPosition: CameraPosition(
          target: _initialPosition,
          zoom: 14,
        ),
        onMapCreated: (GoogleMapController controller) {
          _controller.complete(controller);
          _mapController = controller; // Important!
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _getCurrentLocation,
        child: Icon(Icons.my_location),
      ),
    );
  }
}
