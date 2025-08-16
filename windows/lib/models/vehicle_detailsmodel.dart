class VehicleModel{
  final String vehicleType;
  final String vehicleName;
  final String vehicleNumber;
  final String driverName;
  final String vehicleModel;
  final String vehicleCapacity;
  final String vehicleColor;
  final String fuelType;
  final String gearType;
  final String maximumPower;
  final String vehicleFuel;
  final String vehicleMaximumSpeed;
  final String vehicleMph;
  final String isAvailable;

  VehicleModel({
    required this.vehicleType,
    required this.vehicleName,
    required this.vehicleNumber,
    required this.driverName,
    required this.vehicleModel,
    required this.vehicleCapacity,
    required this.vehicleColor,
    required this.fuelType,
    required this.gearType,
    required this.maximumPower,
    required this.vehicleMaximumSpeed,
    required this.vehicleFuel,
    required this.vehicleMph,
    required this.isAvailable
});

  factory VehicleModel.fromMap(Map<String, dynamic>data){
    return VehicleModel(
        vehicleType: data['vehicleType'] ?? '',
        vehicleName: data['vehicleName']?? '',
        vehicleNumber: data['vehicleNumber']?? '',
        driverName: data['driverName']??'',
        vehicleModel: data['vehicleModel']??'',
        vehicleCapacity: data['vehicleCapacity']??'',
        vehicleColor: data['vehicleColor']??'',
        fuelType: data['fuelType']??'',
        gearType: data['gearType']??'',
        maximumPower: data['maximumPower']??'',
        vehicleMaximumSpeed: data['vehicleFuel']??'',
        vehicleFuel: data['vehicleMaximumSpeed']??'',
        vehicleMph: data['vehicleMph']??'',
        isAvailable: data['isAvailable']??"");
  }
}