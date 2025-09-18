import 'package:equatable/equatable.dart';

class UserModel extends Equatable {
  final String firstName;
  final String lastName;
  final String imageUrl;
  final String phone;
  final String email;
  final String gender;
  final String dob;
  final String city;
  final String country;

  const UserModel({
    required this.firstName,
    required this.lastName,
    required this.imageUrl,
    required this.phone,
    required this.email,
    required this.gender,
    required this.dob,
    required this.city,
    required this.country,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      firstName: json['name']['first'] ?? '',
      lastName: json['name']['last'] ?? '',
      imageUrl: json['picture']['large'] ?? '',
      phone: json['phone'] ?? '',
      email: json['email'] ?? '',
      gender: json['gender'] ?? '',
      dob: json['dob']['date'] ?? '',
      city: json['location']['city'] ?? '',
      country: json['location']['country'] ?? '',
    );
  }

  String get fullName => '$firstName $lastName';

  @override
  List<Object?> get props =>
      [firstName, lastName, imageUrl, phone, email, gender, dob, city, country];
}
