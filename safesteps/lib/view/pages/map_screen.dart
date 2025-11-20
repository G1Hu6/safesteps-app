
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:safesteps/model/place_location_model.dart';

class MapScreen extends StatefulWidget {
  const MapScreen(
      {super.key,
      this.location = const PlaceLocation(
          address: '', latitude: 37.422, longitude: -122.084),
      this.isSelecting = true});

  final PlaceLocation location;
  final bool isSelecting;
  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  late MapController _mapController;
  LatLng? _pickedPosition;
  @override
  void initState() {
    super.initState();
    _mapController = MapController();
  }

  @override
  void dispose() {
    super.dispose();
    _mapController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title:
              Text(widget.isSelecting ? 'Pick Your Location' : 'Your Location'),
          actions: [
            if (widget.isSelecting)
              IconButton(
                  onPressed: () {
                    Navigator.of(context).pop(_pickedPosition);
                  },
                  icon: const Icon(Icons.save))
          ],
        ),
        body: FlutterMap(
          mapController: _mapController,
          options: MapOptions(
            initialCenter:
                LatLng(widget.location.latitude, widget.location.longitude),
            onTap: widget.isSelecting
                ? (tapPos, latlng) {
                    setState(() {
                      _pickedPosition = latlng;
                    });
                  }
                : null,
          ),
          children: [
            TileLayer(
              urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
              userAgentPackageName: 'com.example.app',
            ),
            MarkerLayer(
              markers: (widget.isSelecting && _pickedPosition == null)
                  ? []
                  : [
                      Marker(
                        width: 100.0,
                        height: 100.0,
                        point: _pickedPosition ??
                            LatLng(widget.location.latitude,
                                widget.location.longitude),
                        child: const Icon(
                          Icons.location_on,
                          color: Colors.red,
                          size: 35.0,
                        ),
                      )
                    ],
            )
          ],
        ));
  }
}
