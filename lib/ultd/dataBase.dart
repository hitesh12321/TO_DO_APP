import "package:hive_flutter/hive_flutter.dart";

class ToDoDatabase {
  List toDoList = [];

  late Box _myBox;
  void initialize(Box box) {
    _myBox = box; // Set the box after it's opened
  }

  // when app is first ever open in phone
  void createeInitialApp() {
    toDoList = [
      [false, "Do Study"],
      [false, "BE Consistent"],
    ];
    updateToDOlist();
  }

  void loadtodoList() {
    toDoList = _myBox.get("TODOLIST") ?? [];
  }

  void updateToDOlist() {
    _myBox.put("TODOLIST", toDoList);
  }
}
