import 'package:hive/hive.dart';

class TodoDatabase {
  List todo = [];
  final _myBox = Hive.box("rams-box");

  void createInitialData() {
    todo = [
      ["Wake Up In Morning", false],
      ["Do Bathing", false],
      ["Do Pooja", false],
      ["Eat BreakFast", false],
    ];
  }

  void loadData() {
    todo = _myBox.get("TODO");
  }

  void updateDataBase() {
    _myBox.put("TODO", todo);
  }
}
