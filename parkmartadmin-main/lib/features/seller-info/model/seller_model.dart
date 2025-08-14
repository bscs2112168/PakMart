import 'dart:convert';

class Seller {
  String? id;
  String name;
  String email;
  String phoneNo;
  String cnic;
  String residentialAddress;
  String storeName;

  // Constructor
  Seller({
    this.id,
    required this.name,
    required this.email,
    required this.phoneNo,
    required this.cnic,
    required this.residentialAddress,
    required this.storeName,
  });

  factory Seller.fromJson(Map<String, dynamic> json) {
    return Seller(
      id: json['_id'] ?? '',
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      phoneNo: json['phoneNo'] ?? '',
      cnic: json['CNIC'] ?? '',
      residentialAddress:
          json['residentialAdress'] ??
          '', // Note: API has typo "residentialAdress"
      storeName: json['storeName'] ?? '',
    );
  }

  // Method to convert Seller to JSON
  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'name': name,
      'email': email,
      'phoneNo': phoneNo,
      'CNIC': cnic,
      'residentialAdress': residentialAddress,
      'storeName': storeName,
    };
  }

  Map<String, dynamic> toJsonWithPassword(String password) {
    return {
      '_id': id,
      'name': name,
      'email': email,
      "password": password,
      'phoneNo': phoneNo,
      'CNIC': cnic,
      'residentialAdress': residentialAddress,
      'storeName': storeName,
    };
  }
}
