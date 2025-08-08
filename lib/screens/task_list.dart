import 'package:flutter/material.dart';
import 'package:todo_list/widgets/task_item.dart';
import '../models/task_model.dart';

class TaskList extends StatefulWidget {
  TaskList({super.key, required this.title});
  //  int _counter = 0;
  final String title;
  List<Task> tasks = [
    Task(title: "Create Discord Account", time: "10:00 AM", isDone: false),
    Task(title: "Check Email", time: "11:00 AM", isDone: true),
  ];

  @override
  State<TaskList> createState() => _TaskListState();
}

class _TaskListState extends State<TaskList> {
  DateTime? selectedDate;

  /*void _incrementCounter() {
    setState(() {
      widget._counter++;
    });
  }*/

  void _addTaskDialog() {
    String newTaskTitle = '', newTaskTime = '';

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Add New Task"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              decoration: InputDecoration(labelText: "Task Title"),
              onChanged: (value) => newTaskTitle = value,
            ),
            TextField(
              decoration: InputDecoration(labelText: "Time"),
              onChanged: (value) => newTaskTime = value,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text("Cancel"),
          ),
          TextButton(
            onPressed: () {
              if (newTaskTitle.isNotEmpty && newTaskTime.isNotEmpty) {
                setState(() {
                  widget.tasks.add(
                    Task(title: newTaskTitle, time: newTaskTime),
                  );
                });
                Navigator.pop(context);
              }
            },
            child: Text("Add"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Row(
          children: [
            Text("To do List ", style: TextStyle(fontWeight: FontWeight.bold)),
            Icon(Icons.check_box, color: Colors.green),
          ],
        ),
        actions: [
          Row(
            children: [
              Text(
                selectedDate != null
                    ? "${selectedDate!.day}-${selectedDate!.month}-${selectedDate!.year}"
                    : "Pick a date",
              ),
              SizedBox(width: 8),
              IconButton(
                onPressed: () async {
                  DateTime? pickedDate = await showDatePicker(
                    context: context,
                    initialDate: DateTime.now(),
                    firstDate: DateTime(2000),
                    lastDate: DateTime(2101),
                  );
                  if (pickedDate != null) {
                    setState(() {
                      selectedDate = pickedDate;
                    });
                  }
                },
                icon: Icon(Icons.calendar_today_outlined),
              ),
            ],
          ),
        ],
      ),

      body: widget.tasks.isEmpty
          ? Center(
              child: Text("No tasks for now ", style: TextStyle(fontSize: 18)),
            )
          : ListView.builder(
              itemCount: widget.tasks.length,
              itemBuilder: (context, index) {
                final task = widget.tasks[index];
                return TaskItem(
                  task: task,
                  onChanged: (value) {
                    setState(() {
                      task.isDone = value!;
                    });
                  },
                  onDelete: () {
                    showDialog(
                      context: context,
                      builder: (_) => AlertDialog(
                        title: Text(
                          "Delete!",
                          style: TextStyle(color: Colors.red),
                        ),
                        content: Text(
                          "Are you sure you want to delete this task?",
                        ),
                        actions: [
                          TextButton(
                            child: Text("Cancel"),
                            onPressed: () => Navigator.pop(context),
                          ),
                          TextButton(
                            child: Text(
                              "Yes",
                              style: TextStyle(color: Colors.red),
                            ),
                            onPressed: () {
                              setState(() {
                                widget.tasks.removeAt(index);
                              });
                              Navigator.pop(context);
                            },
                          ),
                        ],
                      ),
                    );
                  },
                );
              },
            ),

      floatingActionButton: FloatingActionButton(
        onPressed: _addTaskDialog,
        tooltip: 'New Task',
        child: const Icon(Icons.add),
      ),
    );
  }
}
