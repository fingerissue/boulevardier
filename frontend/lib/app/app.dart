import 'package:boulevardier/features/home/home_page.dart';
import 'package:material_ui/material_ui.dart';

class BoulevardierApp extends StatelessWidget {
  const BoulevardierApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Fingerissue",
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const HomePage(),
    );
  }
}