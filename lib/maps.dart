import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:location/location.dart';

void main() {
  runApp(MyMaps());
}

class MyMaps extends StatelessWidget {
  const MyMaps({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Google Map Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueAccent),
        useMaterial3: true,
      ),
      home: MapsHome(),
    );
  }
}

class MapsHome extends StatefulWidget {
  const MapsHome({super.key});

  @override
  State<MapsHome> createState() => _MapsHomeState();
}

class _MapsHomeState extends State<MapsHome> {
  static const LatLng _pCNUPlex = LatLng(36.3688, 127.3468);
  static const LatLng _pCNUGate = LatLng(36.3628, 127.3448);

  List<Marker> myMarker = [];
  final Location _locationController = Location();
  LatLng? _currentP = null;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getLocationUpdates();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GoogleMap(
        initialCameraPosition: const CameraPosition(
          target: _pCNUPlex,
          zoom: 15,
        ),
        markers: {
          const Marker(
            markerId: MarkerId("_pCNUPlex"),
            icon: BitmapDescriptor.defaultMarker,
            position: _MapsHomeState._pCNUPlex,
          ),
          const Marker(
            markerId: MarkerId("_pCNUGate"),
            icon: BitmapDescriptor.defaultMarker,
            position: _MapsHomeState._pCNUGate,
          ),
        }.union(Set.from(myMarker)),
        onTap: _handelTap,
      ),
    );
  }

  void _handelTap(LatLng tappedPoint) {
    print(tappedPoint);
    setState(() {
      myMarker = [];
      myMarker.add(
        Marker(
          markerId: MarkerId(tappedPoint.toString()),
          position: tappedPoint,
        ),
      );
    });
  }

  Future<void> getLocationUpdates() async {
    bool _serviceEnalbed;
    PermissionStatus _permissionGranted;

    _serviceEnalbed = await _locationController.serviceEnabled();
    if (_serviceEnalbed) {
      _serviceEnalbed = await _locationController.requestService();
    } else {
      return;
    }

    _permissionGranted = await _locationController.hasPermission();
    if (_permissionGranted == PermissionStatus.denied) {
      _permissionGranted = await _locationController.requestPermission();
      if (_permissionGranted != PermissionStatus.granted) {
        return;
      }
    }

    _locationController.onLocationChanged.listen((
      LocationData currentLocation,
    ) {
      if (currentLocation.latitude != null &&
          currentLocation.longitude != null) {
        setState(() {
          _currentP = LatLng(
            currentLocation.latitude!,
            currentLocation.longitude!,
          );
          print(_currentP);
        });
      }
    });
  }
}
