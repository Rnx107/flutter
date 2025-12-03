import 'dart:async';

class Task{
  String title;
  bool isCompleted;

  Task(this.title) : isCompleted = false;
  void completeTask(){
    isCompleted = true;
  }
}

class todoList{
  List<Task> tasks = [];
  void addTask(String title){
    tasks.add(Task(title));
  }
  void completeTask(int index){
    if(index>=0 && index<tasks.length){
      tasks[index].completeTask();
    }
  }
  Future<void> saveTasksAsync() async { 
    print("Saving...");
    await Future.delayed(const Duration(milliseconds: 200)); 
    print("...Done saving.");
  } 
  void listTasks(){
    for(int i =0;i<tasks.length;i++){
      var t= tasks[i];
      if(t.isCompleted == false){
        print("${t.title} is not completed");
      }else{
        print("${t.title} is  completed");

      }
    }
  }
}
void main() async{
  var manager = todoList();

  manager.addTask("Finish assignment");
  manager.listTasks();
  await manager.saveTasksAsync();
  manager.completeTask(0);
  manager.listTasks();
  manager.addTask("Review Code");
}
