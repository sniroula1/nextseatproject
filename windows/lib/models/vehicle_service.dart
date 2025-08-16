import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:newseat/models/driver_model.dart';
import 'package:newseat/models/vehicle_detailsmodel.dart';



class VehicleService {
  Future<VehicleModel?> getVehicleDetails(String uid) async {
    try {
      DocumentSnapshot documentSnapshot = await FirebaseFirestore.instance
          .collection('vehicle_details')
          .doc(uid)
          .get();

      if (documentSnapshot.exists) {
        return VehicleModel.fromMap(
            documentSnapshot.data() as Map<String, dynamic>);
      } else {
        return null; // No vehicle found
      }
    } catch (e) {
      print("Error getting vehicle details: $e");
      return null;
    }
  }
}
