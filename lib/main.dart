import 'package:material_ui/material_ui.dart';

import 'foodMenu.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Peerakan',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: const MyHomePage(title: 'MENU-4'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int number = 0;

  /*void _incrementCounter() {
    setState(() {
      number++;
    });
  }
  */

  List<foodMenu> menu = [
    foodMenu("กระเพราะหมูสับไข่ดาว", "55"),
    foodMenu("ข้าวปั้นโอนิกิริ", "49"),
    foodMenu("ข้าวผัด", "60"),
    foodMenu("ไข่ลูกเขย", "89"),
    foodMenu("หมูผัดพริกแกง", "80"),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,

        title: Text(widget.title),
      ),
      body: Center(
        child: ListView.builder(
          itemCount: menu.length,
          itemBuilder: (BuildContext context, int index) {
            foodMenu food = menu[index];
            return ListTile(
              leading: Icon(Icons.food_bank),
              title: Text(
                "เมนูที่ ${index + 1}",
                style: TextStyle(fontSize: 21, color: Colors.blue),
              ),
              subtitle: Text(
                food.name + " ราคา " + food.price + " บาท",
                style: TextStyle(fontSize: 18, color: Colors.grey),
              ),
            );
          },
        ),
      ),
    );
  }

  List<Widget> getData(int countList) {
    List<Widget> data = [];
    data.add(
      const Text(
        'กดปุ่ม จำนวนกี่ครั้งแล้ว ',
        style: TextStyle(fontSize: 30, color: Colors.red),
      ),
    );
    data.add(
      Text('$number', style: TextStyle(fontSize: 40, color: Colors.red)),
    );

    for (int i = 1; i <= countList; i++) {
      var menu = ListTile(
        title: Text(
          "เมนูที่ $i",
          style: TextStyle(fontSize: 24, color: Colors.blue),
        ),
        subtitle: Text("รายละเอียดขอเมนูที่ $i คือ "),
      );

      data.add(menu);
    }
    return data;
  }
}
