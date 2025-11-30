import 'package:flutter/material.dart';
import 'package:hive_model_crud/adding.dart';
import 'package:hive_model_crud/function/crud_hive.dart';
import 'package:hive_model_crud/model/hive_model.dart';



class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  @override
  void initState() {
    super.initState();
    getStudents();  // load hive data
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.green,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: ()  {
           Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AddingPage()),
          );
          getStudents(); // refresh after coming back
        },
        child: Icon(Icons.add),
      ),

      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [

            Expanded(
              child: ValueListenableBuilder(
                valueListenable: stdList,
                builder: (context, value, child) {
                  
                  if (value.isEmpty) {
                    return Center(child: Text("No data"));
                  }

                  return ListView.builder(
                    itemCount: value.length,
                    itemBuilder: (context, index) {
                      final data = value[index];

                      return ListTile(
                        title: Text(data.name),
                        subtitle: Text(data.age),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            
                            IconButton(
                              icon: Icon(Icons.delete),
                              onPressed: () {
                                deletestudent(index);
                              },
                            ),

                            IconButton(
                              icon: Icon(Icons.edit),
                              onPressed: () async {
                                _showEdit(context, index, data);
                              },
                            ),
                          ],
                        ),
                      );
                    },
                  );
                },
              ),
            ),

          ],
        ),
      ),
    );
  }

  void _showEdit(context, int index, HiveModel data) {
    final nameCtrl = TextEditingController(text: data.name);
    final ageCtrl = TextEditingController(text: data.age);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Update Student"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: nameCtrl),
            TextField(controller: ageCtrl),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () async {
              final newData = HiveModel(
                name: nameCtrl.text,
                age: ageCtrl.text,
              );

              await updateStudent(index, newData);
              Navigator.pop(context);
            },
            child: Text("UPDATE"),
          ),
        ],
      ),
    );
  }
}
