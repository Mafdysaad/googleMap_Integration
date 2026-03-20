import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:google_maps_with_flutter/modle/placesmodle.dart';

class MainMap extends StatefulWidget {
  const MainMap({super.key});

  @override
  State<MainMap> createState() => _MainMapState();
}

class _MainMapState extends State<MainMap> {
  late CameraPosition initialpostion;
  late GoogleMapController googlcontroller;

  @override
  void initState() {
    initialpostion = CameraPosition(
      target: LatLng(25.277511168174918, 55.33717100792155),
      zoom: 20,
    );
    initialMarker();
    super.initState();
  }

  @override
  void dispose() {
    googlcontroller.dispose();
    super.dispose();
  }

  void loadeMapStyle() async {
    var mapstyle = await DefaultAssetBundle.of(
      context,
    ).loadString('assets/map_styles/darkmode.json');
    googlcontroller.setMapStyle(mapstyle);
  }

  Set<Marker> mapMarkers = {};
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        GoogleMap(
          markers: mapMarkers,
          onMapCreated: (controller) {
            googlcontroller = controller;
            loadeMapStyle();
          },
          initialCameraPosition: initialpostion,
        ),
        Positioned(
          left: 16,
          right: 16,
          bottom: 16,
          child: ElevatedButton(
            onPressed: () {
              googlcontroller.animateCamera(
                CameraUpdate.newLatLng(
                  LatLng(25.23218057103768, 55.387354331589115),
                ),
              );
            },
            child: Text('Change camera'),
          ),
        ),
      ],
    );
  }

  void initialMarker() {
    var mylocation = places.map((placesmodle) {
      return Marker(
        markerId: MarkerId(placesmodle.id.toString()),
        position: placesmodle.latlng,
      );
    }).toSet();

    mapMarkers.addAll(mylocation);
  }
}
