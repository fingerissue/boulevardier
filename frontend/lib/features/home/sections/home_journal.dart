import 'package:boulevardier/core/widgets/image_placeholder.dart';
import 'package:boulevardier/features/home/widgets/journal_card.dart';
import 'package:boulevardier/theme/app_spacing.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class HomeJournal extends StatelessWidget {
  const HomeJournal({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: AppSpacing.sectionVertical,
        horizontal: AppSpacing.pageHorizontal,
      ),
      child: JournalCard(
        image: const ImagePlaceholder(),
        title: "The Making of Boulevardier",
        description: "대애애애애애충 설명하는 글.",
        onPressed: () => context.go("/journal"),
      ),
    );
  }
}
