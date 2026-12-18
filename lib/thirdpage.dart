
import 'package:material_ui/material_ui.dart';
import 'package:flutterapp/secondpage.dart';
import 'package:flutterapp/forthpage.dart';

class ThirdPage extends StatefulWidget {
  //const ThirdPage({super.key});
  final int num;
  final String text;
  final bool boolean;

  ThirdPage({
    super.key,
    required this.num,
    required this.text,
    required this.boolean
  });

  @override
  State<ThirdPage> createState() => _ThirdPageState();
}

class _ThirdPageState extends State<ThirdPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Third Page"),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Center(
        child: Column(
          children: [
            Text("Third Page"),
            SizedBox(height: 24),
            Text('''
            num: ${widget.num},
            text: ${widget.text},
            boolean: ${widget.boolean}
            '''),
            SizedBox(height: 24),
            btntoMainPage(context),
            btntoSecoundPage(context),
            btntoForthPage(context),
            btnBack(context),
          ],
        ),
      ),
    );
  }

  Widget btntoMainPage(BuildContext context) => TextButton(
    onPressed: () => Navigator.popUntil(context, (route) => route.isFirst),
    child: Text("Go to Main Page"),
  );

  Widget btntoSecoundPage(BuildContext context) => TextButton(
    onPressed: () => Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => SecoundPage(studentid: 6767001)),
    ).then((_) => print("Back from page 2 to page 3")),
    child: Text("Go to Secound Page"),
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
