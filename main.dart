import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  await Hive.openBox('namesBox');

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: HomePage());
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController controller = TextEditingController();
  final box = Hive.box('namesBox');

  // CREATE
  void addName() {
    box.add(controller.text);
    controller.clear();
    setState(() {});
  }

  // UPDATE
  void updateName(int index) {
    box.putAt(index, controller.text);
    controller.clear();
    setState(() {});
  }

  // DELETE
  void deleteName(int index) {
    box.deleteAt(index);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Hive CRUD")),
      body: Column(
        children: [
          TextField(
            controller: controller,
            decoration: InputDecoration(labelText: "Enter name"),
          ),

          ElevatedButton(onPressed: addName, child: Text("Add")),

          Expanded(
            child: ListView.builder(
              itemCount: box.length,
              itemBuilder: (context, index) {
                final name = box.getAt(index);

                return ListTile(
                  title: Text(name.toString()),

                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: Icon(Icons.edit),
                        onPressed: () {
                          controller.text = name;
                          updateName(index);
                        },
                      ),
                      IconButton(
                        icon: Icon(Icons.delete),
                        onPressed: () {
                          deleteName(index);
                        },
                      ),
                    ],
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
