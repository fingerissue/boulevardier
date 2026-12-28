import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class SiteHeader extends StatelessWidget {
  const SiteHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        TextButton(
          onPressed: () {
            context.go("/");
          },
          child: const Text("Home"),
        ),
        TextButton(
          onPressed: () {
            context.go("/about");
          },
          child: const Text("About"),
        ),
        TextButton(
          onPressed: () {
            context.go("/works");
          },
          child: const Text("Works"),
        ),
        TextButton(
          onPressed: () {
            context.go("/journal");
          },
          child: const Text("Journal"),
        ),
      ],
    );
  }
}
