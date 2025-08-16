class DriverModel{
  final String uid;
  final String driverName;
  final String residentalAddress;
  final String emergencyContactNumber;
  final String citizenshipNumber;

  DriverModel({
    required this.uid,
    required this.driverName,
    required this.residentalAddress,
    required this.emergencyContactNumber,
    required this.citizenshipNumber,
});
  factory DriverModel.fromMap(Map<String, dynamic>data){
    return DriverModel(
    uid: data['uid']??'',
    driverName:data['driverName']?? '' ,
  residentalAddress: data['residentalAddress']??'',
  emergencyContactNumber: data['emergencyContactNumber']??'',
  citizenshipNumber: data['citizenshipNumber']??'',
  );
  }
}