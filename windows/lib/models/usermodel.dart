class UserModel {
  final String uid;
  final String name;
  final String email;

  // final String mobileNumber;
  final String gender;

  // final String address;

  UserModel({
    required this.uid,
    required this.name,
    required this.email,
    // required this.mobileNumber,
    required this.gender,
    // required this.address,
  });

  factory UserModel.fromMap(Map<String, dynamic> data){
    return UserModel(
      uid: data['uid'] ?? '',
      name: data['name'] ?? '',
      email: data['email'] ?? '',
      // mobileNumber: data['phoneNumber'] ?? '',
      gender: data['gender'] ?? '',
      // address: data['address'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'uid': uid,
      'email': email,
      'gender': gender
    };
  }
}