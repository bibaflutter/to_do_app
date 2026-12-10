import 'package:hive_flutter/hive_flutter.dart';

class ToDoDataBase {
   // List of todo tasks
  List toDoList = [];

  // reference our box
  final _myBox = Hive.box('mybox');

  // run this method if this is the 1st ever openning the app
  void createInitialData() {
    toDoList = [
      ['Make Tutorial', false],
      ['Do Exercise', false],
    ];
  }

  //load the data
  void loadData() {
    toDoList = _myBox.get('TODOLIST');
  }

  // update the data base
  void updateDataBase() {
    _myBox.put('TODOLIST', toDoList);
  }
}