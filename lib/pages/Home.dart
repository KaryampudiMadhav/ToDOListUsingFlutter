// ignore: file_names
// ignore: file_names
import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:single_codebase/data/data_base.dart';
import 'package:single_codebase/utils/dialog_box.dart';
import 'package:single_codebase/utils/todoutil.dart';

class ToDOHome extends StatefulWidget {
  const ToDOHome({super.key});

  @override
  State<ToDOHome> createState() => _ToDOHomeState();
}

class _ToDOHomeState extends State<ToDOHome> {
  final _controller = TextEditingController();
  late Box _myBox;
  late TodoDatabase db;
  bool isLoading = true; // track if data is loaded

  @override
  void initState() {
    super.initState();
    _myBox = Hive.box("rams-box");
    db = TodoDatabase();

    // Load data safely
    if (_myBox.get("TODO") == null) {
      db.createInitialData();
    } else {
      db.loadData();
    }

    // After loading data, update the UI
    setState(() {
      isLoading = false;
    });
  }

  void checkBoxChanged(int index, bool? value) {
    if (index < db.todo.length) {
      setState(() {
        db.todo[index][1] = !db.todo[index][1];
      });
      db.updateDataBase();
    }
  }

  void createNewTask() {
    showDialog(
      context: context,
      builder: (context) {
        return DialogBox(
          controller: _controller,
          onSave: () {
            if (_controller.text.isNotEmpty) {
              setState(() {
                db.todo.add([_controller.text, false]);
                _controller.clear();
              });
              db.updateDataBase();
            }
            Navigator.of(context).pop();
          },
          onCancel: () {
            _controller.clear();
            Navigator.of(context).pop();
          },
        );
      },
    );
  }

  void deleteContext(int index) {
    if (index < db.todo.length) {
      setState(() {
        db.todo.removeAt(index);
      });
      db.updateDataBase();
    }
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return Scaffold(
        backgroundColor: Colors.yellow[200],
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      backgroundColor: Colors.yellow[200],
      appBar: AppBar(title: Text("TODO"), elevation: 0),
      floatingActionButton: FloatingActionButton(
        onPressed: createNewTask,
        child: Icon(Icons.add),
      ),
      body: db.todo.isEmpty
          ? Center(
              child: Text(
                "No tasks yet",
                style: TextStyle(fontSize: 18, color: Colors.black54),
              ),
            )
          : ListView.builder(
              itemCount: db.todo.length,
              itemBuilder: (context, index) {
                final task = db.todo[index];
                return ToDoTile(
                  taskName: task[0],
                  taskCompleted: task[1],
                  onChanged: (value) => checkBoxChanged(index, value),
                  onDelete: (context) => deleteContext(index),
                );
              },
            ),
    );
  }
}
