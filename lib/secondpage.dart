import 'package:material_ui/material_ui.dart';
import 'package:flutter/widgets.dart';
import 'package:flutterapp/thirdpage.dart';

class SecoundPage extends StatefulWidget {
  const new({super.key});

  @override
  State<SecoundPage> createState() => _SecoundPageState();
}

class _SecoundPageState extends State<SecoundPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Secound Page"),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Center(child: Column(
        children: [
          Text("Secound Page"),
          btntoMainPage(context),
          btntoThirdPage(context),
          btnBack(context),
        ],
        ),),
    );
  }

  Widget btntoMainPage(BuildContext context) => TextButton(
    onPressed: () => Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => SecoundPage()),
    ),
    child: Text("Go to Main Page"),
  );

  Widget btntoThirdPage(BuildContext context) => TextButton(
    onPressed: () => Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => ThirdPage()),
    ),
    child: Text("Go to Third Page"),
  );

  Widget btnBack(BuildContext context) =>
      TextButton(onPressed: () => Navigator.pop(context), child: Text("Back"));
}