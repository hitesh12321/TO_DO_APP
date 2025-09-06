import 'package:flutter/material.dart';

import 'package:hive_to_do/ultd/DialogBox.dart';
import 'package:hive_to_do/ultd/UIHelper.dart';
import "package:hive_flutter/hive_flutter.dart";
import 'package:hive_to_do/ultd/dataBase.dart';

// ignore: camel_case_types"
class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  final TextEditingController controller = TextEditingController();
  String task = "";

  final db = ToDoDatabase();
  late Box _myBox;

  // on Change Tick method
  void onChangetick(bool? value, int index) {
    setState(() {
      db.toDoList[index][0] = !db.toDoList[index][0];
    });
    db.updateToDOlist();
  }

  @override
  void initState() {
    initializeHive();
    super.initState();
  }

  Future initializeHive() async {
    _myBox = await Hive.openBox("mybox");
    db.initialize(_myBox);

    if (_myBox.get("TODOLIST") == null) {
      db.createeInitialApp();
    } else {
      db.loadtodoList();
      setState(() {});
    }
  }

  void confirm(BuildContext context, int index) {
    showDialog(
      context: context,
      builder: (BuildContext context) => AlertDialog(
        icon: Icon(Icons.delete_outline),
        content: Text("ARE YOU SURE YOU WANT TO DELETE THIS TASK?"),
        actions: [
          TextButton(
            onPressed: () {
              setState(() {
                db.toDoList.removeAt(index);
                Navigator.pop(context);
                db.updateToDOlist();
              });
            },
            child: Text('CONFIRM DELETE'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: Text("CANCEL"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("TO DO APP"),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.primary,
      ),
      body: db.toDoList.isEmpty
          ? const Center(child: CircularProgressIndicator()) // ✅ Loading state
          : ListView.builder(
              itemBuilder: (context, index) {
                return customCheckBoxLIstTile(
                  onPressedDelete: (context) => confirm(context, index),
                  controller: controller,
                  taskDone: db.toDoList[index][0],
                  onChanged: (taskDone) => onChangetick(taskDone, index),
                  taskName: db.toDoList[index][1],
                );
              },
              itemCount: db.toDoList.length,
            ),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),
        onPressed: () {
          onFloatingButton(controller, context);
        },
      ),
    );
  }

  void onFloatingButton(
    TextEditingController controller,
    BuildContext context,
  ) {
    Showd.showDialogBox(context, () {
      setState(() {
        db.toDoList.add([false, controller.text]);
        db.updateToDOlist();
      });
      Navigator.pop(context);
    }, controller);
  }
}
