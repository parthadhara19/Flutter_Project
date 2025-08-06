import 'package:flutter/material.dart';
import 'package:myapp/utils/dialog_box.dart';
import 'package:myapp/utils/todo_item.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:myapp/database/database.dart';

// Adjust this import if TodoItem is in another file

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final _controller = TextEditingController();

  final _myBox = Hive.box("mybox");
  TodoDataBase db = TodoDataBase();

  @override
  void initState() {
    if (_myBox.get("TODOLIST") == null) {
      db.createData();
      db.updateDataBase(); // Add this line to save initial data
    } else {
      db.loadData();
    }
    super.initState();
  }

  void deleteTask(int index) {
    setState(() {
      db.todoList.removeAt(index);
    });
    db.updateDataBase();
  }
  //List<List<dynamic>> todoList = [];
  //   ["TODO 1", false],
  //   ["TODO 2", false],
  //   ["TODO 3", false],
  //   ["TODO 4", false],
  //   ["TODO 5", false],
  //   ["TODO 6", false],
  // ];

  void checkBoxChanged(bool? value, int index) {
    setState(() {
      db.todoList[index][1] = !db.todoList[index][1];
    });
    db.updateDataBase();
  }

  void saveNewTask() {
    setState(() {
      db.todoList.add([_controller.text, false]);
      _controller.clear();

      Navigator.of(context).pop();
    });
    db.updateDataBase();
  }

  void createNewTask() {
    showDialog(
      context: context,
      builder: (context) {
        return DialogBox(
          controller: _controller,
          onSave: saveNewTask,
          onCancel: () => Navigator.of(context).pop(),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.deepPurple[200],
      appBar: AppBar(
        title: const Text("ToDo", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.deepPurple[400],
        elevation: 10,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: createNewTask,
        backgroundColor: Colors.deepPurple[400],
        child: const Icon(Icons.add, color: Colors.white),
      ),
   body: ListView.builder(
  itemCount: db.todoList.length,
  itemBuilder: (context, index) {
    return TodoItem(
      taskCompleted: db.todoList[index][1],  // ✅ Fixed
      taskName: db.todoList[index][0],       // ✅ Fixed
      onChanged: (value) => checkBoxChanged(value, index),
      deleteFunction: (context) => deleteTask(index), // ✅ Fixed
    );
  },
),

    );
  }
}
