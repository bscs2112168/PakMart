class UserModel {
  final String? id;
  final String? username;
  final String? email;
  final String? password;
  final String? address;
  final String? imgURL;

  UserModel({
    this.id,
    this.username,
    this.email,
    this.password,
    this.address,
    this.imgURL,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['_id'] as String?,
      username: json['username'] as String?,
      email: json['email'] as String?,
      password: json['password'] as String?,
      address: json['address'] as String?,
      imgURL: json['imgURL'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'username': username,
      'email': email,
      'password': password,
      'address': address,
      'imgURL': imgURL,
    };
  }
}
