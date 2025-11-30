import 'package:hive/hive.dart';

part 'hive_model.g.dart';

@HiveType(typeId:0)

class HiveModel {

  
  @HiveField(0)
  final String name;

  @HiveField(1)
  final String age;

  HiveModel({
    required this.name,
    required this.age
  });
}