import 'dart:async';
import 'dart:convert';
import 'dart:math';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_polyline_points/flutter_polyline_points.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:location/location.dart' as loc;
import 'package:newseat/common/widgets/stripe_payment.dart';
import 'package:uuid/uuid.dart';
import 'package:http/http.dart' as http;

class MapPage extends StatefulWidget {
  const MapPage({super.key});

  @override
  State<MapPage> createState() => _MapPageState();
}

class _MapPageState extends State<MapPage> {
  loc.Location _locationController = loc.Location();
  LatLng? _currentPosition;
  // LatLng? _originLatLng;
  // LatLng? _destinationLatLng;
  final FocusNode _originFocusNode = FocusNode();
  final FocusNode _destinationFocusNode = FocusNode();
  static const String _googleMapsAPIKey =
      "AIzaSyA6mbx8h7m9uQoVkAfvfDnNpi5pAypbkbg";
  final String token = const Uuid().v4();
  final Completer<GoogleMapController> _mapController = Completer();
  Map<PolylineId, Polyline> polylines = {};
  //Set<Marker> markers = {};
  final TextEditingController _originController = TextEditingController();
  final TextEditingController _destinationController = TextEditingController();
  List<dynamic> listOfSourceLocation = [];
  List<dynamic> listOfDestinationLocation = [];

  // String _selectedVehicle = 'bike';
  // int _selectedFareAmount = 0;

  @override
  void initState() {
    super.initState();
    // _originController.addListener(_onSourceChange);
    // _destinationController.addListener(_onDestinationChange);
    //getLocationUpdates();
  }

  // _onSourceChange() => _placeSuggestionForSource(_originController.text);
  // _onDestinationChange() =>
  //     _placeSuggestionsForDestination(_destinationController.text);

  //for calculating distance between two coordinates
  // double _coordinatesDistance(
  //   double lat1,
  //   double lon1,
  //   double lat2,
  //   double lon2,
  // ) {
  //   double p = 0.017453292519943295;
  //   final a =
  //       0.5 -
  //       cos((lat2 - lat1) * p) / 2 +
  //       cos(lat1 * p) * cos(lat2 * p) * (1 - cos((lon2 - lon1) * p)) / 2;
  //   return 1274 * asin(sqrt(a));
  // }
  //
  // //calculate coordinates of source and destination
  // double calculateDistance(List<LatLng> points) {
  //   double totalDistance = 0.0;
  //   for (int i = 0; i < points.length - 1; i++)
  //     totalDistance += _coordinatesDistance(
  //       points[i].latitude,
  //       points[i].longitude,
  //       points[i + 1].latitude,
  //       points[i + 1].longitude,
  //     );
  //   return totalDistance;
  // }

  void _showRouteInputBottomSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        // Use StatefulBuilder to get a local setState that rebuilds only the bottom sheet UI
        return StatefulBuilder(
          builder: (BuildContext context, StateSetter setModalState) {
            // Override your listener functions to call setModalState as well

            void onOriginChange() async {
              final input = _originController.text;
              if (input.isEmpty) {
                if (mounted) {
                  // setModalState(() => listOfSourceLocation.clear());
                }
                return;
              }
              try {
                String request =
                    'https://maps.googleapis.com/maps/api/place/autocomplete/json?input=$input&key=$_googleMapsAPIKey&sessiontoken=$token';
                var response = await http.get(Uri.parse(request));
                var data = json.decode(response.body);
                if (response.statusCode == 200) {
                  setModalState(
                    () => listOfSourceLocation = data['predictions'],
                  );
                }
              } catch (e) {
                if (kDebugMode) print(e.toString());
              }
            }

            void onDestinationChange() async {
              final input = _destinationController.text;
              if (input.isEmpty) {
                setModalState(() => listOfDestinationLocation.clear());
                return;
              }
              try {
                String request =
                    'https://maps.googleapis.com/maps/api/place/autocomplete/json?input=$input&key=$_googleMapsAPIKey&sessiontoken=$token';
                var response = await http.get(Uri.parse(request));
                var data = json.decode(response.body);
                if (response.statusCode == 200) {
                  setModalState(
                    () => listOfDestinationLocation = data['predictions'],
                  );
                }
              } catch (e) {
                if (kDebugMode) print(e.toString());
              }
            }

            // Assign new listeners to the controllers here
            // _originController.removeListener(_onSourceChange);
            // _destinationController.removeListener(_onDestinationChange);
            // _originController.addListener(onOriginChange);
            // _destinationController.addListener(onDestinationChange);

            return Padding(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).viewInsets.bottom,
                left: 16,
                right: 16,
                top: 16,
              ),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 40,
                      height: 5,
                      margin: const EdgeInsets.only(bottom: 12),
                      decoration: BoxDecoration(
                        color: Colors.grey[400],
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(color: Colors.black26, blurRadius: 6),
                        ],
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          _buildTextFieldWithSuggestions(
                            focusNode: _originFocusNode,
                            controller: _originController,
                            hintText: "Enter your location",
                            suggestions: listOfSourceLocation,
                            onSuggestionTap: (value) {
                              _originController.text = value;
                              setModalState(() => listOfSourceLocation.clear());
                              _originFocusNode.unfocus();
                            },
                          ),
                          const SizedBox(height: 8),
                          _buildTextFieldWithSuggestions(
                            focusNode: _destinationFocusNode,
                            controller: _destinationController,
                            hintText: "Enter destination",
                            suggestions: listOfDestinationLocation,
                            onSuggestionTap: (value) {
                              _destinationController.text = value;
                              print(
                                "THe value of destination controller is ${_destinationController.text}",
                              );
                              setModalState(
                                () => listOfDestinationLocation.clear(),
                              );
                              _destinationFocusNode.unfocus();
                            },
                          ),
                          const SizedBox(height: 10),
                          ElevatedButton(
                            onPressed: () {
                             // _searchAndDrawPolyline();

                              Navigator.pop(context);
                            },
                            child: const Text("Show Route"),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  // void _placeSuggestionForSource(String input) async {
  //   if (input.isEmpty) {
  //     if (mounted) {
  //       setState(() => listOfSourceLocation = []);
  //     }
  //     return;
  //   }
  //   try {
  //     String request =
  //         'https://maps.googleapis.com/maps/api/place/autocomplete/json?input=$input&key=$_googleMapsAPIKey&sessiontoken=$token';
  //     var response = await http.get(Uri.parse(request));
  //     var data = json.decode(response.body);
  //     if (response.statusCode == 200) {
  //       if (mounted) {
  //         setState(() => listOfSourceLocation = data['predictions']);
  //       }
  //     }
  //   } catch (e) {
  //     if (kDebugMode) print(e.toString());
  //   }
  // }
  //
  // void _placeSuggestionsForDestination(String input) async {
  //   if (input.isEmpty) {
  //     if (mounted) {
  //       setState(() => listOfDestinationLocation = []);
  //     }
  //     return;
  //   }
  //   try {
  //     String request =
  //         'https://maps.googleapis.com/maps/api/place/autocomplete/json?input=$input&key=$_googleMapsAPIKey&sessiontoken=$token';
  //     var response = await http.get(Uri.parse(request));
  //     var data = json.decode(response.body);
  //     if (response.statusCode == 200) {
  //       if (mounted) {
  //         setState(() => listOfDestinationLocation = data['predictions']);
  //       }
  //     }
  //   } catch (e) {
  //     if (kDebugMode) print(e.toString());
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:
          _currentPosition == null
              ? const Center(child: Text('Loading...'))
              : Stack(
                children: [
                  GoogleMap(
                    onMapCreated:
                        (controller) => _mapController.complete(controller),
                    initialCameraPosition: CameraPosition(
                      target: _currentPosition!,
                      zoom: 15,
                    ),
                    myLocationEnabled: true,
                   // markers: markers,
                    polylines: Set<Polyline>.of(polylines.values),
                  ),
                  Positioned(
                    bottom: 20,
                    left: 20,
                    right: 20,
                    child: ElevatedButton.icon(
                      onPressed: _showRouteInputBottomSheet,
                      icon: const Icon(Icons.place),
                      label: const Text("Find Places"),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        backgroundColor: Colors.green,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
    );
  }

  Future<void> _cameraToPosition(LatLng userPosition) async {
    final controller = await _mapController.future;
    await controller.animateCamera(
      CameraUpdate.newCameraPosition(
        CameraPosition(target: userPosition, zoom: 13),
      ),
    );
  }

  // Future<void> getLocationUpdates() async {
  //   bool serviceEnabled = await _locationController.serviceEnabled();
  //   if (!serviceEnabled) {
  //     serviceEnabled = await _locationController.requestService();
  //     if (!serviceEnabled) return;
  //   }
  //
  //   loc.PermissionStatus permissionGranted =
  //       await _locationController.hasPermission();
  //   if (permissionGranted == loc.PermissionStatus.denied) {
  //     permissionGranted = await _locationController.requestPermission();
  //     if (permissionGranted != loc.PermissionStatus.granted) return;
  //   }
  //
  //   _locationController.onLocationChanged.listen((
  //     loc.LocationData currentLocation,
  //   ) {
  //     if (currentLocation.latitude != null &&
  //         currentLocation.longitude != null) {
  //       if (mounted) {
  //         setState(() {
  //           _currentPosition = LatLng(
  //             currentLocation.latitude!,
  //             currentLocation.longitude!,
  //           );
  //           _cameraToPosition(_currentPosition!);
  //         });
  //       }
  //     }
  //   });
  // }

  // Future<LatLng?> _getLatLngFromAddress(String address) async {
  //   try {
  //     final url = Uri.parse(
  //       'https://maps.googleapis.com/maps/api/geocode/json?address=${Uri.encodeComponent(address)}&key=$_googleMapsAPIKey',
  //     );
  //     final response = await http.get(url);
  //     final data = json.decode(response.body);
  //
  //     if (data['status'] == 'OK' && data['results'].isNotEmpty) {
  //       final location = data['results'][0]['geometry']['location'];
  //       return LatLng(location['lat'], location['lng']);
  //     }
  //   } catch (e) {
  //     if (kDebugMode) print('Geocoding error: $e');
  //   }
  //   return null;
  // }

  // Future<List<LatLng>> _getCustomPolylinePoints(
  //   LatLng origin,
  //   LatLng destination,
  // ) async {
  //   List<LatLng> polylineCoordinates = [];
  //   PolylinePoints polylinePoints = PolylinePoints();
  //   PolylineResult result = await polylinePoints.getRouteBetweenCoordinates(
  //     googleApiKey: _googleMapsAPIKey,
  //     request: PolylineRequest(
  //       origin: PointLatLng(origin.latitude, origin.longitude),
  //       destination: PointLatLng(destination.latitude, destination.longitude),
  //       mode: TravelMode.driving,
  //     ),
  //   );
  //
  //   if (result.points.isNotEmpty) {
  //     for (var point in result.points) {
  //       polylineCoordinates.add(LatLng(point.latitude, point.longitude));
  //     }
  //   } else {
  //     if (kDebugMode) print(result.errorMessage);
  //   }
  //   return polylineCoordinates;
  // }

  // Future<void> _searchAndDrawPolyline() async {
  //   print("print 0");
  //
  //   final origin = _originController.text.trim();
  //   final destination = _destinationController.text.trim();
  //
  //   if (origin.isEmpty || destination.isEmpty) {
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       const SnackBar(
  //         content: Text('Please enter both origin and destination'),
  //       ),
  //     );
  //     return;
  //   }
  //
  //   _originLatLng = await _getLatLngFromAddress(origin);
  //   _destinationLatLng = await _getLatLngFromAddress(destination);
  //
  //   if (_originLatLng == null || _destinationLatLng == null) {
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       const SnackBar(
  //         content: Text('Could not find location for input address'),
  //       ),
  //     );
  //     return;
  //   }
  //
  //   print("print 1");

    // final coordinates = await _getCustomPolylinePoints(
    //   _originLatLng!,
    //   _destinationLatLng!,
    // );
 //   generatePolylineFromPoint(coordinates);

    // double distanceInKm = calculateDistance(coordinates);
    // int bikePrice = (distanceInKm * 5).round();
    // int carPrice = (distanceInKm * 7).round();
    //
    // showModalBottomSheet(
    //   context: context,
    //   isScrollControlled: true,
    //   backgroundColor: Colors.white,
    //   shape: const RoundedRectangleBorder(
    //     borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    //   ),
    //   builder: (context) {
    //     // Move local state inside StatefulBuilder
    //     String selectedVehicle = _selectedVehicle;
    //     int selectedFareAmount = bikePrice;
    //
    //     return StatefulBuilder(
    //       builder: (context, setBottomSheetState) {
    //         return Padding(
    //           padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
    //           child: Column(
    //             mainAxisSize: MainAxisSize.min,
    //             children: [
    //               Container(
    //                 width: 40,
    //                 height: 5,
    //                 margin: const EdgeInsets.only(bottom: 12),
    //                 decoration: BoxDecoration(
    //                   color: Colors.grey[300],
    //                   borderRadius: BorderRadius.circular(10),
    //                 ),
    //               ),
    //               const Text(
    //                 'Trip Summary',
    //                 style: TextStyle(
    //                   fontSize: 20,
    //                   fontWeight: FontWeight.bold,
    //                   color: Colors.black87,
    //                 ),
    //               ),
    //               const SizedBox(height: 24),
    //
    //               Row(
    //                 children: [
    //                   const Icon(
    //                     Icons.pin_drop_rounded,
    //                     color: Colors.blue,
    //                     size: 28,
    //                   ),
    //                   const SizedBox(width: 12),
    //                   Text(
    //                     "Distance: ${distanceInKm.toStringAsFixed(2)} km",
    //                     style: const TextStyle(fontSize: 16),
    //                   ),
    //                 ],
    //               ),
    //               const SizedBox(height: 16),
    //
    //               /// --- Radio Buttons ---
    //               RadioListTile<String>(
    //                 title: Text("Bike Fare: Rs. $bikePrice"),
    //                 value: 'bike',
    //                 groupValue: selectedVehicle,
    //                 onChanged: (value) {
    //                   setBottomSheetState(() {
    //                     selectedVehicle = value!;
    //                     selectedFareAmount = bikePrice;
    //                   });
    //                 },
    //                 secondary: const Icon(
    //                   Icons.two_wheeler,
    //                   color: Colors.green,
    //                 ),
    //               ),
    //               RadioListTile<String>(
    //                 title: Text("Car Fare: Rs. $carPrice"),
    //                 value: 'car',
    //                 groupValue: selectedVehicle,
    //                 onChanged: (value) {
    //                   if (mounted) {
    //                     setBottomSheetState(() {
    //                     selectedVehicle = value!;
    //                     selectedFareAmount = carPrice;
    //                   });
    //                   }
    //                 },
    //                 secondary: const Icon(
    //                   Icons.directions_car,
    //                   color: Colors.orange,
    //                 ),
    //               ),
    //
    //               const SizedBox(height: 28),
    //
    //               SizedBox(
    //                 width: double.infinity,
    //                 child: ElevatedButton.icon(
    //                   onPressed: () {
    //                     Navigator.pop(context);
    //
    //                     if (mounted) {
    //                       setState(() {
    //                       _selectedVehicle = selectedVehicle;
    //                       _selectedFareAmount = selectedFareAmount;
    //                     });
    //                     }
    //
    //                     _showStripePaymentSheet(_selectedFareAmount);
    //                   },
    //                   icon: const Icon(Icons.payment),
    //                   label: Text("Pay Rs. $selectedFareAmount"),
    //                   style: ElevatedButton.styleFrom(
    //                     backgroundColor: Colors.green,
    //                     padding: const EdgeInsets.symmetric(vertical: 14),
    //                     shape: RoundedRectangleBorder(
    //                       borderRadius: BorderRadius.circular(12),
    //                     ),
    //                   ),
    //                 ),
    //               ),
    //             ],
    //           ),
    //         );
    //       },
    //     );
    //   },
    // );

    // if (mounted) {
    //   setState(() {
    //     markers.clear();
    //
    //     markers.add(
    //       Marker(
    //         markerId: const MarkerId('origin'),
    //         position: _originLatLng!,
    //         infoWindow: const InfoWindow(title: 'Origin'),
    //       ),
    //     );

        // markers.add(
        //   Marker(
        //     markerId: const MarkerId('destination'),
        //     position: _destinationLatLng!,
        //     infoWindow: const InfoWindow(title: 'Destination'),
        //   ),
        // );

        // for (int i = 0; i < 5; i++) {
        //   double offsetLat =
        //       _destinationLatLng!.latitude +
        //       0.0001 * (i - 2); // spread vertically
        //   double offsetLng =
        //       _destinationLatLng!.longitude +
        //       0.0001 * (i % 2 == 0 ? -1 : 1); // left/right

        //   markers.add(
        //     Marker(
        //       markerId: MarkerId('car_icon_$i'),
        //       position: LatLng(offsetLat, offsetLng),
        //       icon: BitmapDescriptor.defaultMarkerWithHue(
        //         BitmapDescriptor.hueRed,
        //       ),
        //       infoWindow: InfoWindow(title: 'Car ${i + 1}'),
        //     ),
        //   );
        // }

    //     if (_currentPosition != null) {
    //       markers.add(
    //         Marker(
    //           markerId: const MarkerId('currentLocation'),
    //           position: _currentPosition!,
    //           icon: BitmapDescriptor.defaultMarkerWithHue(
    //             BitmapDescriptor.hueBlue,
    //           ),
    //           infoWindow: const InfoWindow(title: 'Current Location'),
    //         ),
    //       );
    //     }
    //   });
    // }

    // _originController.clear();
    // _destinationController.clear();
  //  _cameraToPosition(_originLatLng!);
 // }

//   void _showStripePaymentSheet(int amount) {
//    // print("Making payment of Rs. $amount for $_selectedVehicle");
//     StripeService.instance.makePayment(amount);
//   }
//
//   void generatePolylineFromPoint(List<LatLng> polylineCoordinates) {
//     PolylineId id = const PolylineId('poly');
//     Polyline polyline = Polyline(
//       polylineId: id,
//       color: Colors.blue,
//       points: polylineCoordinates,
//       width: 8,
//     );
//     if (mounted) {
//       setState(() => polylines[id] = polyline);
//     }
//   }
//
  Widget _buildTextFieldWithSuggestions({
    required TextEditingController controller,
    required String hintText,
    required List<dynamic> suggestions,
    required Function(String) onSuggestionTap,
    required FocusNode focusNode,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Card(
          elevation: 4,
          color: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 4),
            child: TextField(
              focusNode: focusNode,
              controller: controller,
              decoration: InputDecoration(
                hintText: hintText,
                border: InputBorder.none,
              ),
            ),
          ),
        ),
        if (suggestions.isNotEmpty)
          SizedBox(
            height: 150,
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: suggestions.length,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text(suggestions[index]['description']),
                  onTap:
                      () => onSuggestionTap(suggestions[index]['description']),
                );
              },
            ),
          ),
      ],
    );
  }
}
