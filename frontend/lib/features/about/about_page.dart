import 'package:boulevardier/core/layout/site_layout.dart';
import 'package:flutter/widgets.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const SiteLayout(child: Text("About"));
  }
}
