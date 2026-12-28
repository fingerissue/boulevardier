import 'package:boulevardier/app/router.dart';
import 'package:material_ui/material_ui.dart';

class BoulevardierApp extends StatelessWidget {
  const BoulevardierApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: appRouter,
      title: "Fingerissue",
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
    );
  }
}
