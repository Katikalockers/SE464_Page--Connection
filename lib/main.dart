import 'package:material_ui/material_ui.dart';
import 'package:flutterapp/secondpage.dart';
import 'package:flutterapp/thirdpage.dart';
import 'package:flutterapp/forthpage.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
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
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        
        title: Text(widget.title),
      ),
      body: Center(child: Column(children: [Text('Main Page'),
      btntoSecoundPage(context),
      btntoThirdPage(context),
      btntoForthPage(context),
      ],),),
    );
  }

  Widget btntoSecoundPage(BuildContext context) => TextButton(
    onPressed: () => Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => SecoundPage(studentid: 6767001)),
    ).then((_)=>print("Back from page 2 to Main page")),
    child: Text("Go to Secound Page"),
  );
  
  Widget btntoThirdPage(BuildContext context) => TextButton(
    onPressed: () => Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => ThirdPage(num: 0, text: 'from main page', boolean: true,)),
    ).then((_)=>print("Back from Page 3 to Main page")),
    child: Text("Go to Third Page"),
  );

  Widget btntoForthPage(BuildContext context) => TextButton(
    onPressed: () => Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => ForthPage(telephonenumber: 1234567890)),
    ).then((_)=>print("Back from Page 4 to Main page")),
    child: Text("Go to Forth Page"),
  );
}
