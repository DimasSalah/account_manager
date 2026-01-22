import 'package:equatable/equatable.dart';
import 'package:hive/hive.dart';

part 'account_success_model.g.dart';

@HiveType(typeId: 3)

class AccountSuccessModel extends Equatable {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String belmId;

  @HiveField(2)
  final String accountId;

  @HiveField(3)
  final String date;

  @HiveField(5)
  final bool success;

  const AccountSuccessModel({
    required this.id,
    required this.belmId,
    required this.accountId,
    required this.date,
    required this.success,
  });
  
  @override
  List<Object?> get props => [id, belmId, accountId, date, success];
}