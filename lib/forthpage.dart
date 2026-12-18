import 'package:material_ui/material_ui.dart';

class ForthPage extends StatefulWidget {
  final num telephonenumber;
  ForthPage({super.key, required this.telephonenumber});

  @override
  State<ForthPage> createState() => _ForthPageState();
}

class _ForthPageState extends State<ForthPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Forth Page"),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Center(
        child: Column(
          children: [
            Text('telephone_number: ${widget.telephonenumber}'),
            btnBack(context)
          ],
        ),
      ),
    );
  }

  Widget btnBack(BuildContext context) => TextButton(
    onPressed: () => Navigator.pop(context),
    child: Text("Go Back")
  );
}
