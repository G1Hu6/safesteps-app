import 'dart:convert';

import 'package:safesteps/model/place_location_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:latlong2/latlong.dart';
import 'package:location/location.dart';
import 'package:http/http.dart' as http;
import 'package:safesteps/view/pages/map_screen.dart';

class LocationInput extends ConsumerStatefulWidget {
  final Function(PlaceLocation location) onSelectedLocation;
  const LocationInput({super.key, required this.onSelectedLocation});

  @override
  ConsumerState<LocationInput> createState() => _LocationInputState();
}

class _LocationInputState extends ConsumerState<LocationInput> {
  PlaceLocation? _selectedLocation;
  bool _isGettingLocation = false;

  void pickLocationManually() async {
    final pickedLocation =
        await Navigator.of(context).push<LatLng>(MaterialPageRoute(
      builder: (context) => const MapScreen(),
    ));

    if (pickedLocation == null) {
      return;
    }
    _saveLocation(pickedLocation.latitude, pickedLocation.longitude);
  }

  Future<void> _saveLocation(double lat, double log) async {
    final address = await _getOlaMapsData(lat, log);
    setState(() {
      _isGettingLocation = false;
      _selectedLocation =
          PlaceLocation(address: address, latitude: lat, longitude: log);
    });

    widget.onSelectedLocation(_selectedLocation!);
  }

  void _getCurrentLocation() async {
    Location location = Location();

    bool serviceEnabled;
    PermissionStatus permissionGranted;
    LocationData locationData;

    serviceEnabled = await location.serviceEnabled();
    if (!serviceEnabled) {
      serviceEnabled = await location.requestService();
      if (!serviceEnabled) {
        return;
      }
    }

    permissionGranted = await location.hasPermission();
    if (permissionGranted == PermissionStatus.denied) {
      permissionGranted = await location.requestPermission();
      if (permissionGranted != PermissionStatus.granted) {
        return;
      }
    }

    setState(() {
      _isGettingLocation = true;
    });
    locationData = await location.getLocation();
    final lat = locationData.latitude;
    final log = locationData.longitude;
    if (lat == null || log == null) {
      return; // Error Messege...
    }
    _saveLocation(lat, log);
  }

  String get locationImage {
    if (_selectedLocation == null) {
      return '';
    }
    final lat = _selectedLocation!.latitude;
    final log = _selectedLocation!.longitude;
    return 'https://api.olamaps.io/tiles/v1/styles/default-light-standard/static/$log,$lat,${15}/${600}x${300}.png?marker=$log,$lat|red|scale:1.2&api_key=2BkMz5CrTmUHYRKGuZNX5PHeQOo7glgC9sVjYzAZ';
  }

  Future<String> _getOlaMapsData(double latitude, double longitude) async {
    const apiKey = '2BkMz5CrTmUHYRKGuZNX5PHeQOo7glgC9sVjYzAZ';
    final url =
        'https://api.olamaps.io/places/v1/reverse-geocode?latlng=$latitude,$longitude&api_key=$apiKey';
    Uri uri = Uri.parse(url);
    final response = await http.get(uri);
    final resData = json.decode(response.body);
    String address = resData['results'][0]["formatted_address"];

    return address;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: double.infinity,
          height: 170,
          alignment: Alignment.center,
          decoration: BoxDecoration(
              image: (_selectedLocation != null)
                  ? DecorationImage(image: NetworkImage(locationImage))
                  : null,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                  width: 2,
                  color:
                      Theme.of(context).colorScheme.primary.withOpacity(0.6))),
          child: (_isGettingLocation)
              ? const CircularProgressIndicator()
              : Text(
                  (_selectedLocation == null) ? 'No location selected' : '',
                  textAlign: TextAlign.center,
                ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            TextButton.icon(
              onPressed: _getCurrentLocation,
              label: const Text(
                'Current Location',
                style: TextStyle(fontSize: 14),
              ),
              icon: Icon(Icons.location_on,
                  color: Theme.of(context).colorScheme.primary),
            ),
            TextButton.icon(
              onPressed: pickLocationManually,
              label: const Text(
                'Select Manually',
                style: TextStyle(fontSize: 14),
              ),
              icon: Icon(Icons.map_rounded,
                  color: Theme.of(context).colorScheme.primary),
            ),
          ],
        )
      ],
    );
  }
}
