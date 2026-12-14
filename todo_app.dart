import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: TodoApp(),
  ));
}

class Todo {
  String title;
  bool isCompleted;

  Todo(this.title, {this.isCompleted = false});
}

class TodoApp extends StatefulWidget {
  const TodoApp({super.key});

  @override
  State<TodoApp> createState() => _TodoAppState();
}

class _TodoAppState extends State<TodoApp> {
  final List<Todo> tasks = [];
  final TextEditingController controller = TextEditingController();

  void addTask() {
    String text = controller.text.trim();

    if (text.isNotEmpty) {
      setState(() {
        tasks.add(Todo(text));
      });
      controller.clear();
    }
  }

  void deleteTask(int index) {
    setState(() {
      tasks.removeAt(index);
    });
  }

  void toggleTask(int index, bool value) {
    setState(() {
      tasks[index].isCompleted = value;
    });
  }

  @override
  Widget build(BuildContext context) {
    int remainingTasks =
        tasks.where((task) => !task.isCompleted).length;

    return Scaffold(
      appBar: AppBar(
        title: Text('To-Do List ($remainingTasks left)'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),

      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(15),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: controller,
                    decoration: const InputDecoration(
                      hintText: 'Enter a new task',
                      border: OutlineInputBorder(),
                    ),
                    onSubmitted: (_) => addTask(),
                  ),
                ),

                IconButton(
                  onPressed: addTask,
                  icon: const Icon(Icons.add_circle),
                  color: Colors.blue,
                  iconSize: 35,
                ),
              ],
            ),
          ),

          Expanded(
            child: tasks.isEmpty
                ? const Center(
                    child: Text(
                      'No tasks yet! Add your first task.',
                      style: TextStyle(fontSize: 18),
                    ),
                  )
                : ListView.builder(
                    itemCount: tasks.length,
                    itemBuilder: (context, index) {
                      return Dismissible(
                        key: ObjectKey(tasks[index]),
                        onDismissed: (_) => deleteTask(index),
                        background: Container(
                          color: Colors.red,
                          alignment: Alignment.centerRight,
                          padding: const EdgeInsets.all(15),
                          child: const Icon(
                            Icons.delete,
                            color: Colors.white,
                          ),
                        ),

                        child: CheckboxListTile(
                          title: Text(
                            tasks[index].title,
                            style: TextStyle(
                              decoration:
                                  tasks[index].isCompleted
                                      ? TextDecoration.lineThrough
                                      : null,
                            ),
                          ),

                          value: tasks[index].isCompleted,

                          onChanged: (value) {
                            toggleTask(index, value ?? false);
                          },
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
