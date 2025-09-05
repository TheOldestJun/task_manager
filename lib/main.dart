import 'package:flutter/material.dart';

void main() {
  runApp(const TaskManagerApp());
}

/// Главный виджет приложения
class TaskManagerApp extends StatelessWidget {
  const TaskManagerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Task Manager',
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.blue),
      home: const HomePage(), // стартовый экран
    );
  }
}

/// Главная страница
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Task Manager")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                // Переход на страницу задач
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const TasksPage()),
                );
              },
              child: const Text("Список задач"),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                // Переход на страницу настроек
                final result = await Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const SettingsPage()),
                );
                if (!context.mounted) return;
                if (result != null) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Выбрана тема: $result')),
                  );
                }
              },
              child: const Text("Настройки"),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: const Icon(Icons.add),
      ),
    );
  }
}

/// Страница списка задач
class TasksPage extends StatelessWidget {
  const TasksPage({super.key});

  @override
  Widget build(BuildContext context) {
    // временный список задач
    final tasks = ["Купить хлеб", "Выучить Flutter", "Сделать ДЗ"];

    return Scaffold(
      appBar: AppBar(title: const Text("Мои задачи")),
      body: Center(
        child: ListView.builder(
          shrinkWrap: true,
          itemCount: tasks.length,
          itemBuilder: (context, index) {
            return Center(
              child: Card(
                elevation: 4,
                margin: const EdgeInsets.symmetric(vertical: 8),
                child: SizedBox(
                  width: 300,
                  child: ListTile(
                    leading: const Icon(Icons.check_box_outline_blank),
                    title: Text(tasks[index]),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              TaskDetailsPage(task: tasks[index]),
                        ),
                      );
                    },
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

/// Страница настроек
class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Настройки")),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            Navigator.pop(context, "dark"); // вернуться назад
          },
          child: const Text("Выбрать тёмную тему"),
        ),
      ),
    );
  }
}

class TaskDetailsPage extends StatelessWidget {
  final String task;

  const TaskDetailsPage({super.key, required this.task});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Детали задачи")),
      body: Center(
        child: Card(
          elevation: 4,
          margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text("Задача: $task", style: const TextStyle(fontSize: 18)),
                SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context); // вернуться назад
                  },
                  child: const Text("Назад"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
