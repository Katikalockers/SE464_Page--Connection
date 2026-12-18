import 'package:material_ui/material_ui.dart';
import 'package:flutter/widgets.dart';
import 'package:flutterapp/thirdpage.dart';
import 'package:flutterapp/forthpage.dart';

class SecoundPage extends StatefulWidget {
  //const new({super.key});
  final int studentid;
  SecoundPage({super.key, required this.studentid});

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
            SizedBox(height: 24),
            Text('Student: ${widget.studentid}'),
            SizedBox(height: 24),
          btntoMainPage(context),
          btntoThirdPage(context),
          btntoForthPage(context),
          btnBack(context),
        ],
      ),),
    );
  }

  Widget btntoMainPage(BuildContext context) => TextButton(
    onPressed: () => Navigator.popUntil(context, (route) => route.isFirst),
    child: Text("Go to Main Page"),
  );

  Widget btntoThirdPage(BuildContext context) => TextButton(
    onPressed: () => Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => ThirdPage(num: 0, text:'from main page', boolean: true,)),
    ),
    child: Text("Go to Third Page"),
  );

  Widget btntoForthPage(BuildContext context) => TextButton(
    onPressed: () => Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => ForthPage(telephonenumber: 1234567890)),
    ),
    child: Text("Go to Forth Page"),
  );

  Widget btnBack(BuildContext context) =>
      TextButton(onPressed: () => Navigator.pop(context), child: Text("Back"));
}