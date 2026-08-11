import 'package:nurserylink/core/features/auth/domain/entities/uer.dart';

class UserModel extends User {
  UserModel({required super.name, required super.role, required super.token});


  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      name: json['name'],
      role: json['role'],
      token: json['token'],
    );
  }
}
