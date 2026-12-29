import 'package:boulevardier/features/home/widgets/now_card.dart';
import 'package:boulevardier/features/home/widgets/work_card.dart';
import 'package:boulevardier/theme/app_colors.dart';
import 'package:boulevardier/theme/app_typography.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class HomeWorksNow extends StatelessWidget {
  const HomeWorksNow({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 48),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "Works & Now.",
                style: AppTypography.heading,
              ),
              TextButton(
                onPressed: () => context.go("/works"),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      "All works",
                      style: AppTypography.label,
                    ),
                    SizedBox(
                      width: 8,
                    ),
                    Icon(
                      Icons.arrow_forward,
                      size: 16,
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Row(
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
                  description: "임시 설명",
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
        ],
      ),
    );
  }
}
