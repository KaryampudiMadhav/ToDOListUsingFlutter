// ignore: file_names
// ignore: file_names
import 'package:flutter/material.dart';
import 'package:single_codebase/utils/dialog_box.dart';
import 'package:single_codebase/utils/todoutil.dart';

class ToDOHome extends StatefulWidget {
  const ToDOHome({super.key});

  @override
  State<ToDOHome> createState() => _ToDOHomeState();
}

class _ToDOHomeState extends State<ToDOHome> {
  final _controller = TextEditingController();
  List todo = [
    ["WakeUp", false],
    ["Bath ", false],
    ["Do Pooja", false],
  ];
  void checkBoxChanged(int index, bool? value) {
    setState(() {
      todo[index][1] = !todo[index][1];
    });
  }

  void createNewTask() {
    showDialog(
      context: context,
      builder: (context) {
        return DialogBox(
          controller: _controller,
          onSave: () {
            setState(() {
              todo.add([_controller.text, false]);
              _controller.clear();
            });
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
    setState(() {
      todo.remove(todo[index]);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.yellow[200],
      appBar: AppBar(title: Text("TODO"), elevation: 0),
      floatingActionButton: FloatingActionButton(
        onPressed: createNewTask,
        child: Icon(Icons.add),
      ),
      body: ListView.builder(
        itemCount: todo.length,
        itemBuilder: (context, index) {
          return ToDoTile(
            taskName: todo[index][0],
            taskCompleted: todo[index][1],
            onChanged: (value) => checkBoxChanged(index, value),
            onDelete: (context) => deleteContext(index),
          );
        },
      ),
    );
  }
}
