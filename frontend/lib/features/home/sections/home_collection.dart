import 'package:boulevardier/core/widgets/hover_tilt.dart';
import 'package:boulevardier/core/widgets/image_placeholder.dart';
import 'package:boulevardier/features/home/widgets/journal_note_card.dart';
import 'package:boulevardier/features/home/widgets/now_card.dart';
import 'package:boulevardier/features/home/widgets/work_card.dart';
import 'package:boulevardier/theme/app_colors.dart';
import 'package:boulevardier/theme/app_spacing.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

class HomeCollection extends StatelessWidget {
  const HomeCollection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: AppSpacing.sectionVertical,
        horizontal: AppSpacing.pageHorizontal,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 7,
            child: HoverTilt(
              angle: -1.0,
              child: WorkCard(
                image: const ImagePlaceholder(),
                title: "Boulevardier",
                description: "Beyond the code, behind the creator. (임시)",
                category: WorkCategory.web,
                year: "2026",
                accentColor: AppColors.blue,
                onPressed: () => context.go("/works"),
              ),
            ),
          ),
          const SizedBox(
            width: 24,
          ),
          Expanded(
            flex: 5,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const NowCard(
                  category: NowCategory.study,
                  title: "인생 심심하다",
                  description: "잉여로운 삶.",
                ),
                const SizedBox(
                  height: 24,
                ),
                JournalNoteCard(
                  title: "The Making of Boulevardier",
                  description: "대애애애애애충 설명하는 글.",
                  onPressed: () => context.go("/journal"),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
