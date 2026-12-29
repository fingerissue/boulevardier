import 'package:boulevardier/core/layout/site_footer.dart';
import 'package:boulevardier/core/layout/site_header.dart';
import 'package:material_ui/material_ui.dart';

class SiteLayout extends StatelessWidget {
  final Widget child;

  const SiteLayout({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: constraints.maxHeight,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const SiteHeader(),
                  ConstrainedBox(
                    constraints: const BoxConstraints(
                      maxWidth: 1280,
                    ),
                    child: child,
                  ),
                  const SiteFooter(),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
