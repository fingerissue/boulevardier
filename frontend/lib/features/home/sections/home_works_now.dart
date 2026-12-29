import 'package:boulevardier/features/home/widgets/now_card.dart';
import 'package:boulevardier/features/home/widgets/work_card.dart';
import 'package:boulevardier/theme/app_colors.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class HomeWorksNow extends StatelessWidget {
  const HomeWorksNow({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 48),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 2,
            child: WorkCard(
              image: Container(
                color: AppColors.surface,
                child: const Center(
                  child: Icon(
                    Icons.image_outlined,
                    size: 48,
                    color: AppColors.ink,
                  ),
                ),
              ),
              title: "Boulevardier",
              description: "Beyond the code, behind the creator. (임시)",
              category: WorkCategory.web,
              year: "2026",
              accentColor: AppColors.blue,
              onPressed: () => context.go("/works"),
            ),
          ),
          const SizedBox(
            width: 24,
          ),
          const Expanded(
            flex: 1,
            child: NowCard(
              category: NowCategory.study,
              title: "인생 심심하다",
              description: "잉여로운 삶.",
            ),
          ),
        ],
      ),
    );
  }
}
