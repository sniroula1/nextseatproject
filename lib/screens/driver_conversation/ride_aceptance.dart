import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class RideRequestPage extends StatelessWidget {
  const RideRequestPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Static data for now
    final orderId = "12345";
    final rideType = "Bike";
    final pickupAddress = "Kathmandu, Nepal";
    final earning = 250;
    final packageMinutes = 30;
    final pickupLatLng = const LatLng(27.7172, 85.3240);

    return Scaffold(
      appBar: AppBar(title: const Text("Ride Request")),
      body: Column(
        children: [
          // Top section with order info and small map
          Stack(
            children: [
              Container(
                height: 180,
                decoration: BoxDecoration(
                  color: Colors.black87,
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                ),
              ),
              Positioned.fill(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Order $orderId",
                      style: const TextStyle(
                          color: Colors.yellow, fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      "$rideType Hire",
                      style: const TextStyle(color: Colors.white70),
                    ),
                    const SizedBox(height: 10),
                    Container(
                      height: 100,
                      width: 100,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(50),
                        border: Border.all(color: Colors.green, width: 4),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(50),
                        child: GoogleMap(
                          initialCameraPosition: CameraPosition(
                            target: pickupLatLng,
                            zoom: 15,
                          ),
                          markers: {
                            Marker(
                              markerId: const MarkerId("pickup"),
                              position: pickupLatLng,
                            )
                          },
                          zoomControlsEnabled: false,
                          scrollGesturesEnabled: false,
                          tiltGesturesEnabled: false,
                          rotateGesturesEnabled: false,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Positioned(
                right: 8,
                top: 8,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                  onPressed: () {
                    // Reject ride
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Ride Rejected")),
                    );
                  },
                  child: const Text("Reject Ride"),
                ),
              )
            ],
          ),
          // Bottom section with order details
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(bottom: Radius.circular(16)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text(
                    "Order Details",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.currency_rupee, color: Colors.green),
                          const SizedBox(width: 4),
                          Text("Earn upto: ₹$earning"),
                        ],
                      ),
                      Row(
                        children: [
                          const Icon(Icons.access_time, color: Colors.green),
                          const SizedBox(width: 4),
                          Text("Package: $packageMinutes mins"),
                        ],
                      )
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(Icons.location_on, color: Colors.green),
                      const SizedBox(width: 8),
                      Expanded(child: Text("Your Pickup Location\n$pickupAddress")),
                    ],
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.yellow[700],
                      foregroundColor: Colors.black,
                    ),
                    onPressed: () {
                      // Accept ride
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("Ride Accepted")),
                      );
                    },
                    child: const Text("ACCEPT RIDE"),
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
