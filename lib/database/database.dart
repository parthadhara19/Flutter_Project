
import 'package:hive_flutter/hive_flutter.dart';



class TodoDataBase{
  List<List<dynamic>> todoList = [];


  final _myBox=Hive.box("mybox");


  void createData(){

  todoList = [
    ["TODO 1", false],
  ];

  }


void loadData(){
  todoList=_myBox.get("TODOLIST")?? [];

}
void updateDataBase(){
  _myBox.put("TODOLIST", todoList);
}


}