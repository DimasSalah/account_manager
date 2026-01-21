// lib/features/account/data/models/account_model.dart
import 'package:equatable/equatable.dart';
import 'package:hive/hive.dart';

part 'account_model.g.dart';

@HiveType(typeId: 1)
class AccountModel extends Equatable {
  @HiveField(0)
  final String id;
  
  @HiveField(1)
  final String belmId;
  
  @HiveField(2)
  final String name;
  
  @HiveField(3)
  final String email;
  
  @HiveField(4)
  final String password;
  
  @HiveField(5)
  final int success;

  const AccountModel({
    required this.id,
    required this.belmId,
    required this.name,
    required this.email,
    required this.password,
    required this.success,
  });

  @override
  List<Object?> get props => [id, belmId, name, email, password, success];

  AccountModel copyWith({
    String? id,
    String? belmId,
    String? name,
    String? email,
    String? password,
    int? success,
  }) {
    return AccountModel(
      id: id ?? this.id,
      belmId: belmId ?? this.belmId,
      name: name ?? this.name,
      email: email ?? this.email,
      password: password ?? this.password,
      success: success ?? this.success,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'belmId': belmId,
      'name': name,
      'email': email,
      'password': password,
      'success': success,
    };
  }

  factory AccountModel.fromJson(Map<String, dynamic> json) {
    return AccountModel(
      id: json['id'] as String,
      belmId: json['belmId'] as String,
      name: json['name'] as String,
      email: json['email'] as String,
      password: json['password'] as String,
      success: json['success'] as int,
    );
  }
}