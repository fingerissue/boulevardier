import 'package:boulevardier/core/layout/site_layout.dart';
import 'package:flutter/widgets.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const SiteLayout(
      child: Text(
        "HOME",
        style: TextStyle(
          fontFamily: "BricolageGrotesque",
          fontWeight: FontWeight(700),
        ),
      ),
    );
  }
}
