import 'package:flutter/material.dart';
import 'package:google_maps_with_flutter/widget/map.dart';

void main() {
  runApp(const Test_Map());
}

class Test_Map extends StatelessWidget {
  const Test_Map({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: MainMap());
  }
}
