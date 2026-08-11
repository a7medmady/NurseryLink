import 'package:nurserylink/core/features/admin/domain/entities/admin.dart';

class AdminModel extends Admin {
  AdminModel({ 
    required super.id, 
    required super.name,
    required super.email,
    required super.createdAt,
    
    });

  factory AdminModel.fromJson(Map<String, dynamic> json) {
    return AdminModel(
      name: json['name'],
      email: json['email'], 
      id: json['adminId'], 
      createdAt: json['createdAt'],
    );
  }
}
