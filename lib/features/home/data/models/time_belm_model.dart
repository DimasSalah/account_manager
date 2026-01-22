import 'package:equatable/equatable.dart';
import 'package:hive/hive.dart';

part 'time_belm_model.g.dart';

@HiveType(typeId: 2)
class TimeBelmModel extends Equatable {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String belmId;

  @HiveField(2)
  final DateTime time;

  const TimeBelmModel({
    required this.id,
    required this.belmId,
    required this.time,
  });

  @override
  List<Object?> get props => [id, belmId, time];

  TimeBelmModel copyWith({String? id, String? belmId, DateTime? time}) {
    return TimeBelmModel(
      id: id ?? this.id,
      belmId: belmId ?? this.belmId,
      time: time ?? this.time,
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'belmId': belmId, 'time': time.toIso8601String()};
  }

  factory TimeBelmModel.fromJson(Map<String, dynamic> json) {
    return TimeBelmModel(id: json['id'] as String, belmId: json['belmId'] as String, time: DateTime.parse(json['time'] as String));
  }
}