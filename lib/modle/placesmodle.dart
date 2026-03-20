import 'package:google_maps_flutter/google_maps_flutter.dart';

class Placesmodle {
  final int id;
  final String name;
  final LatLng latlng;

  Placesmodle({required this.id, required this.name, required this.latlng});
}

List<Placesmodle> places = [
  Placesmodle(
    id: 1,
    name: 'السكن',
    latlng: LatLng(25.277390019852298, 55.336941101148504),
  ),
  Placesmodle(
    id: 2,
    name: 'ابو بكر',
    latlng: LatLng(25.2713779374272, 55.332436565151944),
  ),
  Placesmodle(
    id: 3,
    name: 'ابو هيل',
    latlng: LatLng(25.274609223962308, 55.34733618421748),
  ),
];
