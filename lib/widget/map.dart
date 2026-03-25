import 'package:flutter/material.dart';

import 'package:google_maps_flutter/google_maps_flutter.dart';

import 'package:google_maps_with_flutter/modle/placesmodle.dart';
import 'package:google_maps_with_flutter/utils/locationServices/locationservice.dart';
import 'package:location/location.dart';

class MainMap extends StatefulWidget {
  const MainMap({super.key});

  @override
  State<MainMap> createState() => _MainMapState();
}

class _MainMapState extends State<MainMap> {
  late CameraPosition initialpostion;
  GoogleMapController? googlcontroller;
  late Locationservice locationservices;
  bool isfirstCall = true;

  @override
  void initState() {
    locationservices = Locationservice();
    initialpostion = CameraPosition(
      target: LatLng(25.259899576241615, 55.356725876225106),
      zoom: 1,
    );

    initialMarker();
    initialpolylines();
    initialpolyGons();
    initialcircles();
    updatepostion();

    super.initState();
  }

  @override
  void dispose() {
    googlcontroller!.dispose();
    super.dispose();
  }

  // Load Map Style From Assets as Json file
  void loadeMapStyle() async {
    var mapstyle = await DefaultAssetBundle.of(
      context,
    ).loadString('assets/map_styles/darkmode.json');
    googlcontroller!.setMapStyle(mapstyle);
  }

  Set<Marker> mapMarkers = {};
  Set<Polyline> polyLine = {};
  Set<Polygon> polyGons = {};
  Set<Circle> circles = {};
  Location location = Location();
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        GoogleMap(
          circles: circles,
          polygons: polyGons,
          polylines: polyLine,
          markers: mapMarkers, // add marker to the map
          onMapCreated: (controller) {
            googlcontroller = controller; // initial googlemapcontroller
            loadeMapStyle(); //to change map style frome outside tools like https://mapstyle.withgoogle.com/
          },
          initialCameraPosition: initialpostion,
        ),
        Positioned(
          left: 16,
          right: 16,
          bottom: 16,
          child: ElevatedButton(
            onPressed: () {
              location.onLocationChanged.listen((latlanpostion) {});
              googlcontroller!.animateCamera(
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
  //------------------- UI Modifications ------------//

  void initialMarker() async {
    BitmapDescriptor customMarkIcon = await BitmapDescriptor.asset(
      ImageConfiguration(size: Size(70, 70)),
      'assets/images/pin.png',
    ); // load custom icon from assets
    var mylocation = places.map((placesmodle) {
      return Marker(
        infoWindow: InfoWindow(
          title: placesmodle.name,
        ), // title will show when user klick on it
        markerId: MarkerId(placesmodle.id.toString()), // marker Id
        icon: customMarkIcon, //change icon
        position: placesmodle.latlng, // marker position
      );
    }).toSet();

    mapMarkers.addAll(mylocation);
    setState(() {});
  }

  void initialpolylines() {
    var polyline1 = Polyline(
      zIndex: 0, // the lower index will draw first
      polylineId: PolylineId('1'),
      color: Colors.red,
      endCap: Cap.roundCap, // to draw the end of line
      startCap: Cap.roundCap, // to draw the start of line
      geodesic:
          false, // لو عندنا نقطتين المسافه  كبيره بينهم يظهر الخط با curve  علشان يبان واقعي اكثر
      points: [
        LatLng(25.29205988292672, 55.32695710918987),
        LatLng(25.26184038279289, 55.335013534504355),
        LatLng(25.269935629700775, 55.37096906229674),
      ],
      patterns: [PatternItem.dash(2)], // to change the shape of line
    );
    var polyline3 = Polyline(
      zIndex: 2,
      polylineId: PolylineId('3'),
      color: Colors.blue,
      endCap: Cap.roundCap, // to draw the end of line
      startCap: Cap.roundCap, // to draw the start of line
      geodesic:
          false, // لو عندنا نقطتين المسافه  كبيره بينهم يظهر الخط با curve  علشان يبان واقعي اكثر
      points: [
        LatLng(25.281416211186954, 55.33343673620862),
        LatLng(25.261861684697177, 55.347160819619795),
      ],
      patterns: [PatternItem.dot], // to change the shape of line
    );
    var polyline2 = Polyline(
      width: 10,
      polylineId: PolylineId('2'),
      color: Colors.green,
      endCap: Cap.roundCap, // to draw the end of line
      startCap: Cap.roundCap, // to draw the start of line
      geodesic:
          true, // لو عندنا نقطتين المسافه  كبيره بينهم يظهر الخط با curve  علشان يبان واقعي اكثر
      points: [
        LatLng(25.50019649054288, 55.183173797858075),
        LatLng(61.29061772472493, 44.46679862594101),
      ],
      patterns: [PatternItem.dash(.5)], // to change the shape of line
    );
    polyLine.add(polyline1);
    polyLine.add(polyline3);
    polyLine.add(polyline2);
  }

  void initialpolyGons() {
    var polygon = Polygon(
      polygonId: PolygonId('1'),
      points: [
        LatLng(25.301001194885632, 55.338502681323334),
        LatLng(25.288920856049458, 55.359079284867924),
        LatLng(25.2579897055218, 55.336899309618566),
        LatLng(25.2506182294798, 55.331287508651855),
        LatLng(25.26487740171085, 55.30937476201995),
        LatLng(25.269106495220132, 55.29307381635476),
        LatLng(25.284209197672446, 55.316189091765246),
      ],
      fillColor: const Color.fromARGB(79, 0, 0, 0),
      strokeWidth: 0,
      holes: [
        // drawing shape inside shape without colore --> not fill this shape
        [
          LatLng(25.28410467421408, 55.338271486063135),
          LatLng(25.275994746512666, 55.347744218822115),
          LatLng(25.27098272243149, 55.33041113334824),
          LatLng(25.27918410860061, 55.326984825754565),
        ],
      ],
    );
    polyGons.add(polygon);
  }

  void initialcircles() {
    var lulu_market = Circle(
      circleId: CircleId('lulu market'),
      center: LatLng(25.280938197311386, 55.41050387280317),
      radius: 1000,
      fillColor: const Color.fromARGB(183, 0, 0, 0),
      strokeWidth: 0,
    );
    circles.add(lulu_market);
  }
  //-------------------------------------------------//

  Future<void> updatepostion() async {
    await locationservices.checkAndRequestLocationService();
    bool permission = await locationservices
        .checkAndRequestLocationPermission();
    if (permission) {
      locationservices.getRealTimeLocation((postionLatlang) {
        addMarker(LatLng(postionLatlang.latitude!, postionLatlang.longitude!));
        setCameraPosition(postionLatlang);
      });
    } else {
      //show dialog
    }
  }

  void setCameraPosition(LocationData locationdata) {
    if (isfirstCall) {
      CameraPosition newCamerposition = CameraPosition(
        target: LatLng(locationdata.latitude!, locationdata.longitude!),
        zoom: 17,
      );
      googlcontroller?.animateCamera(
        CameraUpdate.newCameraPosition(newCamerposition),
      );
      isfirstCall = false;
    } else {
      googlcontroller?.animateCamera(
        CameraUpdate.newLatLng(
          LatLng(locationdata.latitude!, locationdata.longitude!),
        ),
      );
    }
  }

  void addMarker(LatLng latlng) {
    var locationmarker = Marker(
      markerId: MarkerId('Location_Marker'),
      position: latlng,
    );
    mapMarkers.add(locationmarker);
    setState(() {});
  }
}
