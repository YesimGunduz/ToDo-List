import 'package:flutter/material.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: 'To Do List', home: Iskele());
  }
}

class Iskele extends StatelessWidget {
  const Iskele({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Shopping  List')),
      body: AnaEkran(),
    );
  }
}

class AnaEkran extends StatefulWidget {
  const AnaEkran({super.key});

  @override
  State<AnaEkran> createState() => _AnaEkranState();
}

class _AnaEkranState extends State<AnaEkran> {
  TextEditingController t1 = TextEditingController();
  List shoppingList = [];

  elementAdd() {
    setState(() {
      shoppingList.add(t1.text);
      t1.clear();
    });
  }

  elementRemove() {
    setState(() {
      shoppingList.remove(t1.text);
      t1.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(50),
      padding: EdgeInsets.all(20),
      child: Center(
        child: Column(
          children: <Widget>[
            Flexible(
              child: ListView.builder(
                itemCount: shoppingList.length,
                itemBuilder: (context, index) =>
                    ListTile(title: Text(shoppingList[index]),subtitle: Text("Shopping Material"),),
              ),
            ),
            TextField(controller: t1),
            SizedBox(height: 20),
            ElevatedButton(onPressed: elementAdd, child: Text('Add')),
            SizedBox(height: 20),
            ElevatedButton(onPressed: elementRemove, child: Text('Remove')),
          ],
        ),
      ),
    );
  }
}
