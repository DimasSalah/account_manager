// lib/features/belm/data/models/belm_model.dart
import 'package:equatable/equatable.dart';
import 'package:hive/hive.dart';
import 'time_belm_model.dart';

part 'belm_model.g.dart';

@HiveType(typeId: 0)
class BelmModel extends Equatable {
  @HiveField(0)
  final String id;
  
  @HiveField(1)
  final String name;

  @HiveField(2)
  final List<TimeBelmModel> timeBelmModel;

  const BelmModel({
    required this.id,
    required this.name,
    this.timeBelmModel = const [],
  });

  @override
  List<Object?> get props => [id, name, timeBelmModel];

  BelmModel copyWith({
    String? id,
    String? name,
    List<TimeBelmModel>? timeBelmModel,
  }) {
    return BelmModel(
      id: id ?? this.id,
      name: name ?? this.name,
      timeBelmModel: timeBelmModel ?? this.timeBelmModel,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'timeBelmModel': timeBelmModel.map((e) => e.toJson()).toList(),
    };
  }

  factory BelmModel.fromJson(Map<String, dynamic> json) {
    return BelmModel(
      id: json['id'] as String,
      name: json['name'] as String,
      timeBelmModel: (json['timeBelmModel'] as List<dynamic>?)
          ?.map((e) => TimeBelmModel.fromJson(e as Map<String, dynamic>))
          .toList() ?? [],
    );
  }
}


