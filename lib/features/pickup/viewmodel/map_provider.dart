import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:http/http.dart' as http;
import 'package:uber_clone/constants/strings.dart';

enum MapFlowState { confirmPickup, previewRoute, confirmRide }

class MapProvider extends ChangeNotifier {
  GoogleMapController? _controller;

  static const String _apiKey = "AIzaSyBBA-BitR43qcfr9C6KH8ekjTfyBwFmQ4g";

  /// Locations
  LatLng pickup = const LatLng(12.9716, 77.5946);
  LatLng drop = const LatLng(12.9640, 77.5990);

  /// Camera
  LatLng cameraCenter = const LatLng(12.9716, 77.5946);

  /// Flow
  MapFlowState flowState = MapFlowState.confirmPickup;

  /// Ride list state
  bool showAllRides = false;

  /// Map objects
  Set<Marker> markers = {};
  Set<Polyline> polylines = {};

  /// Icons
  BitmapDescriptor? pickupIcon;
  BitmapDescriptor? dropIcon;

  // ---------------- MAP ----------------

  Future<void> onMapCreated(GoogleMapController controller) async {
    _controller = controller;
    await _setMapStyle();
    await _loadMarkerIcons();
    notifyListeners();
  }

  Future<void> _setMapStyle() async {
    await _controller?.setMapStyle(
      jsonEncode([
        {
          "featureType": "all",
          "stylers": [
            {"saturation": -100},
            {"lightness": 30},
          ],
        },
      ]),
    );
  }

  Future<void> _loadMarkerIcons() async {
    pickupIcon = await BitmapDescriptor.fromAssetImage(
      const ImageConfiguration(size: Size(72,72)),
      AssetPath.pickupLocationIc,
    );

    dropIcon = await BitmapDescriptor.fromAssetImage(
      const ImageConfiguration(size: Size(72,72)),
      AssetPath.locationPinIc,
    );
  }

  // ---------------- CAMERA ----------------

  void onCameraMove(CameraPosition position) {
    cameraCenter = position.target;
  }

  void onCameraIdle() {
    if (flowState == MapFlowState.confirmPickup) {
      pickup = cameraCenter;
      notifyListeners();
    }
  }

  // ---------------- FLOW ----------------

  Future<void> confirmPickupLocation() async {
    flowState = MapFlowState.previewRoute;
    showAllRides = false;

    markers = {
      Marker(
        markerId: const MarkerId('pickup'),
        position: pickup,
        icon: pickupIcon ?? BitmapDescriptor.defaultMarker,
        anchor: const Offset(0.5, 1),
      ),
      Marker(
        markerId: const MarkerId('drop'),
        position: drop,
        icon: dropIcon ?? BitmapDescriptor.defaultMarker,
        anchor: const Offset(0.5, 1),
      ),
    };

    await _drawRoute();
    _fitCameraToRoute();
    notifyListeners();
  }

  void toggleRideList() {
    showAllRides = !showAllRides;
    notifyListeners();
  }

  void confirmRide() {
    flowState = MapFlowState.confirmRide;
    notifyListeners();
  }

  // ---------------- ROUTE ----------------

  Future<void> _drawRoute() async {
    final url =
        'https://maps.googleapis.com/maps/api/directions/json'
        '?origin=${pickup.latitude},${pickup.longitude}'
        '&destination=${drop.latitude},${drop.longitude}'
        '&mode=driving'
        '&key=$_apiKey';

    final response = await http.get(Uri.parse(url));
    final data = json.decode(response.body);

    final encoded = data['routes'][0]['overview_polyline']['points'];
    final points = _decodePolyline(encoded);

    polylines = {
      Polyline(
        polylineId: const PolylineId('route'),
        points: points,
        color: Colors.black,
        width: 5,
      ),
    };
  }

  void _fitCameraToRoute() {
    final bounds = LatLngBounds(
      southwest: LatLng(
        pickup.latitude < drop.latitude ? pickup.latitude : drop.latitude,
        pickup.longitude < drop.longitude ? pickup.longitude : drop.longitude,
      ),
      northeast: LatLng(
        pickup.latitude > drop.latitude ? pickup.latitude : drop.latitude,
        pickup.longitude > drop.longitude ? pickup.longitude : drop.longitude,
      ),
    );

    _controller?.animateCamera(CameraUpdate.newLatLngBounds(bounds, 140));
  }

  // ---------------- POLYLINE ----------------

  List<LatLng> _decodePolyline(String encoded) {
    List<LatLng> poly = [];
    int index = 0, lat = 0, lng = 0;

    while (index < encoded.length) {
      int b, shift = 0, result = 0;
      do {
        b = encoded.codeUnitAt(index++) - 63;
        result |= (b & 0x1f) << shift;
        shift += 5;
      } while (b >= 0x20);
      lat += (result & 1) != 0 ? ~(result >> 1) : (result >> 1);

      shift = 0;
      result = 0;
      do {
        b = encoded.codeUnitAt(index++) - 63;
        result |= (b & 0x1f) << shift;
        shift += 5;
      } while (b >= 0x20);
      lng += (result & 1) != 0 ? ~(result >> 1) : (result >> 1);

      poly.add(LatLng(lat / 1E5, lng / 1E5));
    }
    return poly;
  }
}
