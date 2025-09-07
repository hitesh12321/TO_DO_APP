import "package:hive_flutter/hive_flutter.dart";
import 'package:flutter/material.dart';

class ToDoDatabase {
  List toDoList = [];

  // when app is first ever open in phone
  void createInitialApp() {
    toDoList = [
      [false, "Do Study"],
      [false, "BE Consistent"],
    ];
    updateToDOlist();
  }

  late Box _myBox;
  Future<void> initialize() async {
    _myBox = await Hive.openBox("mybox"); // Set the box after it's opened
    if (_myBox.get("TODOLIST") == null) {
      createInitialApp();
    } else {
      loadtodoList();
    }
  }

  void loadtodoList() {
    toDoList = _myBox.get("TODOLIST") ?? [];
  }

  void updateToDOlist() {
    _myBox.put("TODOLIST", toDoList);
  }
}
