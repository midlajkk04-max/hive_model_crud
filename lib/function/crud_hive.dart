import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

import 'package:hive_model_crud/model/hive_model.dart';


ValueNotifier<List<HiveModel>> stdList = ValueNotifier([]);

Future<void>addstudent(HiveModel value)async{
final std= await Hive.openBox<HiveModel>("myBox");
std.add(value);
getStudents();
}

Future<void>getStudents()async{
  final std = await Hive.openBox<HiveModel>('myBox');
  stdList.value.clear();
  stdList.value.addAll(std.values);
  stdList.notifyListeners();
}

Future <void>deletestudent(int index)async{
  final std =await Hive.openBox<HiveModel>("myBox");
  await std.deleteAt(index);
  getStudents();
  
}
Future<void> updateStudent(int index, HiveModel newValue) async {
  final std = await Hive.openBox<HiveModel>("myBox");
  await std.putAt(index, newValue);
  getStudents();  
}
