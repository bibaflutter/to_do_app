import 'package:material_ui/material_ui.dart';
import 'package:to_do_app/components/dialog_box.dart';
import 'package:to_do_app/components/todo_tile.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:to_do_app/data/data_base.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  // referense the hive box
  final _myBox = Hive.box('mybox');
  ToDoDataBase db = ToDoDataBase();

  @override
  void initState() {
    // if this is the first time ever opening the app, then create default data
    if(_myBox.get('TODOLIST') == null) {
      db.createInitialData();
    } else {
      //there already exists the data
      db.loadData();
    }
    super.initState();
  }

  // a controller of text editing (where is a data)
  final _controller = TextEditingController();

  // checkbox was tapped
  void checkBoxChanged(bool? value, int index) {
    setState(() {
      db.toDoList[index][1] = !db.toDoList[index][1];
      _controller.clear();
    });
    db.updateDataBase();
  }

  // save task
  void saveNewTask() {
    setState(() {
      db.toDoList.add([_controller.text, false]);
    });
    Navigator.of(context).pop();
      db.updateDataBase();
  }

  // create a new task
  void createNewTask() {
    showDialog(
      context: context, 
      builder:(context) {
        return DialogBox(
          controller: _controller, 
          onSaved: saveNewTask,
          onCancel: () => Navigator.pop(context),
        );
      }
    );
  }

  // delete task
  void deleteTask(int index) {
    setState(() {
      db.toDoList.removeAt(index);
    });
    db.updateDataBase();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.yellow[200],
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.yellow[300],
        title: Text(
          'TO DO',
          style: TextStyle(
            color: Colors.black,
          ),
        ),
        elevation: 0,
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.yellow,
        onPressed: createNewTask,
        child: Icon(
          Icons.add,
          color: Colors.black,
        ),
      ),
      body: ListView.builder(
        itemCount: db.toDoList.length,
        itemBuilder: (context, index) {
          return TodoTile(
            taskName: db.toDoList[index][0], 
            taskCompleted: db.toDoList[index][1], 
            onChanged:(value) => checkBoxChanged(value, index),
            deleteFunction: (context) => deleteTask(index),
          );
        }
      ),
    );
  }
}