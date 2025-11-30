import 'package:flutter/material.dart';
import 'package:hive_model_crud/function/crud_hive.dart';
import 'package:hive_model_crud/model/hive_model.dart';



class AddingPage extends StatefulWidget {
  const AddingPage({super.key});

  @override
  State<AddingPage> createState() => _AddingPageState();
}

class _AddingPageState extends State<AddingPage> {

  TextEditingController username =TextEditingController();
  TextEditingController age =TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.amber,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          TextField(
            controller: username,
            decoration: InputDecoration(
              border: OutlineInputBorder(),
              labelText: "name",
            ),
          ),
          SizedBox(height: 20,),
           TextField(
            controller: age,
            decoration: InputDecoration(
              border: OutlineInputBorder(),
              labelText: "age"

            ),
           ),
           SizedBox(height: 20,),
           ElevatedButton(onPressed: (){
            final valaue = HiveModel(name: username.text, age: age.text);
            addstudent(valaue);
            Navigator.pop(context);
            getStudents();
           }, child: Text("add"))
        ],
      ),
    );
  }
}