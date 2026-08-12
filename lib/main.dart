import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'To-Do List',
      theme: ThemeData(primarySwatch: Colors.teal, useMaterial3: true),
      home: const TodoHomePage(),
    );
  }
}

class TodoHomePage extends StatefulWidget {
  const TodoHomePage({super.key});

  @override
  State<TodoHomePage> createState() => _TodoHomePageState();
}

// เก็บข้อมูลแต่ละงานไว้ในคลาสเล็กๆ
class Task {
  String title;
  bool isDone;

  Task({required this.title, this.isDone = false});
}

class _TodoHomePageState extends State<TodoHomePage> {
  // ลิสต์เก็บงานทั้งหมด เริ่มต้นมีตัวอย่างไว้ 2 อัน
  final List<Task> _tasks = [
    Task(title: 'เรียน Flutter พื้นฐาน'),
    Task(title: 'สร้างแอปแรก'),
  ];

  final TextEditingController _controller = TextEditingController();

  // ฟังก์ชันเพิ่มงานใหม่
  void _addTask() {
    final text = _controller.text.trim();
    if (text.isEmpty) return;

    setState(() {
      _tasks.add(Task(title: text));
      _controller.clear();
    });
  }

  // ฟังก์ชันติ๊กว่างานเสร็จหรือยัง
  void _toggleTask(int index) {
    setState(() {
      _tasks[index].isDone = !_tasks[index].isDone;
    });
  }

  // ฟังก์ชันลบงาน
  void _deleteTask(int index) {
    setState(() {
      _tasks.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('รายการสิ่งที่ต้องทำ'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // ช่องกรอกงานใหม่
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration(
                      hintText: 'พิมพ์งานที่ต้องทำ...',
                      border: OutlineInputBorder(),
                    ),
                    onSubmitted: (_) => _addTask(),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: _addTask,
                  child: const Icon(Icons.add),
                ),
              ],
            ),
          ),
          // รายการงานทั้งหมด
          Expanded(
            child: _tasks.isEmpty
                ? const Center(child: Text('ยังไม่มีงานเลย เพิ่มดูสิ!'))
                : ListView.builder(
                    itemCount: _tasks.length,
                    itemBuilder: (context, index) {
                      final task = _tasks[index];
                      return ListTile(
                        leading: Checkbox(
                          value: task.isDone,
                          onChanged: (_) => _toggleTask(index),
                        ),
                        title: Text(
                          task.title,
                          style: TextStyle(
                            decoration: task.isDone
                                ? TextDecoration.lineThrough
                                : TextDecoration.none,
                            color: task.isDone ? Colors.grey : Colors.black,
                          ),
                        ),
                        trailing: IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () => _deleteTask(index),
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
