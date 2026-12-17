
import 'package:material_ui/material_ui.dart';
import 'package:flutterapp/secondpage.dart';

class ThirdPage extends StatefulWidget {
  const ThirdPage({super.key});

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
            btntoMainPage(context),
            btntoSecoundPage(context),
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
      MaterialPageRoute(builder: (context) => const SecoundPage()),
    ).then((_) => print("Back from page 2 to page 3")),
    child: Text("Go to Secound Page"),
  );

  Widget btnBack(BuildContext context) =>
      TextButton(onPressed: () => Navigator.pop(context), child: Text("Back"));
}
