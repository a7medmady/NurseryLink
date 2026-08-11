import 'package:nurserylink/core/features/admin/domain/entities/parent.dart';

class ParentModel extends Parent {
  ParentModel({
    required super.id,
    required super.name,
    required super.password,
    required super.email,
  });

  factory ParentModel.fromJson(Map<String, dynamic> json) => ParentModel(
        id: json['id'],
        name: json['name'],
        password: json['password'],
        email: json['email'],
      );
}
