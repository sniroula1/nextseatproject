// import 'dart:async';
//
// import 'package:flutter/material.dart';
// import 'package:flutter_polyline_points/flutter_polyline_points.dart';
// import 'package:google_maps_flutter/google_maps_flutter.dart';
// import 'package:location/location.dart';
//
// class LocationHomepage extends StatefulWidget {
//   const LocationHomepage({super.key});
//
//   @override
//   State<LocationHomepage> createState() => _LocationHomepageState();
// }
//
// class _LocationHomepageState extends State<LocationHomepage> {
//   ///completer to get and use GoogleMapController once the map is created
//   final Completer<GoogleMapController> _controller = Completer();
//
//   LocationData? _currentLocation;///will hold the current location of the user
//   final Location _location = Location();///location object to interact with GPS
//
//   ///textfield controllers for destination latitude and longitude
//   final TextEditingController _latController = TextEditingController();
//   final TextEditingController _lngController = TextEditingController();
//
//   ///Markers and polyline data to display on map
//   final Set<Marker> _markers = {};
//   final List<LatLng> _polylineCoordinates =[];
//   final Set<Polyline> _polylines={};
//
//   ///google maps api key
//   static const String _googleAPIKey = 'AIzaSyA6mbx8h7m9uQoVkAfvfDnNpi5pAypbkbg';
//
//   @override
//   void initState() {
//     // TODO: implement initState
//     super.initState();
//
//   }
//
//   ///function to request location permission and get user location
//   Future<void> _fetchCurrentLocation() async{
//     final hasPermission = await _location.requestPermission();
//     if(hasPermission == PermissionStatus.granted){
//       final locationData = await _location.getLocation();
//       setState(() {
//         _currentLocation = locationData;
//         ///adding markers to users current location
//         _markers.add(
//           Marker(
//               markerId: const MarkerId('current'),
//             position: LatLng(locationData.latitude!, locationData.longitude!),
//             infoWindow: InfoWindow(title: 'You are here'),
//           ),
//         );
//       });
//       ///Move camera to user location
//       final controller = await _controller.future;
//       controller.animateCamera(CameraUpdate.newLatLngZoom(LatLng(locationData.latitude!, locationData.longitude!), 14));
//     }
//   }
//
//   ///function to draw polyline from current location to destination
//   Future<void> _drawPolylineToDestination() async{
//     if(_currentLocation==null) return;
//
//     ///get user input destination coordinates
//     final double? desLat = double.tryParse(_latController.text);
//     final double? desLng = double.tryParse(_lngController.text);
//
//     if(desLat==null || desLng==null){
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('Invalid destination coordinates'))
//       );
//       return;
//     }
//
//     ///get polyline points between current location and destination
//     final PolylinePoints polylinePoints = PolylinePoints();
//
//     //
//     PolylineResult result = await polylinePoints.getRouteBetweenCoordinates(_googleAPIKey,
//         PointLatLng(_currentLocation!.latitude!, _currentLocation!.longitude!), // origin
//       PointLatLng(desLat, desLng), // destination
//       travelMode: TravelMode.driving, // optional
//     );
//     print(result.points);
//
//     ///if API returned to the route points
//     if(result.points.isNotEmpty){
//       _polylineCoordinates.clear();
//       for(var point in result.points){
//         _polylineCoordinates.add(LatLng(point.latitude, point.longitude));
//       }
//
//       ///clear previous polyline and draw a new one
//       _polylines.clear();
//       _polylines.add(
//         Polyline(
//             polylineId: PolylineId('route'),
//           points: _polylineCoordinates,
//           width: 5,
//           color: Colors.blue,
//         )
//       );
//       ///Add markers to the destination
//       setState(() {
//         _markers.add(
//           Marker(
//               markerId: MarkerId('destination'),
//             position: LatLng(desLat, desLng),
//             infoWindow: InfoWindow(title: 'Destination'),
//           )
//         );
//       });
//
//     }
//
//   }
//
//
//   @override
//   Widget build(BuildContext context) {
//
//     //create a full screen map page and get current user location and a marker
//     //then on top of map add 2 textfields to accept lat and lng for destination location and then
//     //draw a polyline from current user location to the given destination
//     return Scaffold(
//       body: Stack(
//         children: [
//           _currentLocation == null
//           // If location not yet available
//               ? Center(child: Text('Loading...')):
//            GoogleMap(
//               initialCameraPosition: CameraPosition(
//                   target: LatLng(_currentLocation!.latitude!, _currentLocation!.longitude!),
//                   zoom: 14
//               ),
//             onMapCreated: (controller)=>
//                 _controller.complete(controller),///store controller
//             markers: _markers,///show all markers
//             polylines: _polylines,///show polyline route
//             myLocationEnabled: true,
//             myLocationButtonEnabled: true,
//           ),
//
//           ///Input fields and send button positioned above map
//           Positioned(
//             top: 40,
//             left: 10,
//             right: 10,
//             child: Card(
//               elevation: 8,
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(12),
//               ),
//               child: Padding(
//                   padding: EdgeInsets.all(8),
//                 child: Row(
//                   children: [
//                     ///Latitude input
//                     Expanded(
//                       child: TextField(
//                         controller: _latController,
//                         keyboardType: TextInputType.number,
//                         decoration: InputDecoration(
//                           labelText: 'Latitude',
//                           border: OutlineInputBorder(),
//                         ),
//                       ),
//                     ),
//                     SizedBox(width: 8,),
//                     ///Longitude input
//                     Expanded(
//                       child: TextField(
//                         controller: _lngController,
//                         keyboardType: TextInputType.number,
//                         decoration: InputDecoration(
//                           labelText: 'Longitude',
//                           border: OutlineInputBorder(),
//                         ),
//                       ),
//                     ),
//                     ///Button to trigger route drawing
//                     IconButton(
//                         onPressed:_drawPolylineToDestination,
//                         icon: Icon(Icons.add))
//                   ],
//                 ),
//               ),
//             ),
//           )
//
//         ],
//       ),
//
//     );
//   }
// }
