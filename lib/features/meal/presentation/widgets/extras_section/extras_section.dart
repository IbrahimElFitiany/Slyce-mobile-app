import 'package:flutter/widgets.dart';
import 'package:slyce/features/meal/domain/models/detailed_meal.dart';
import 'package:slyce/features/meal/presentation/widgets/extras_section/extra_item.dart';
import 'package:slyce/shared/app_colors.dart';

class ExtrasSection extends StatelessWidget {

  final List<ExtraOption> allExtras;
  final Set<ExtraOption> selectedExtras;
  final void Function(ExtraOption extra) onToggleExtra;  

  const new({
    super.key, 
    required this.allExtras,
    required this.selectedExtras,
    required this.onToggleExtra,
  });

  @override
  Widget build(BuildContext context) {
    
    if (allExtras.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 5,
      children: [
        const Text(
          "Add Extras",
          style: TextStyle(
            fontSize: 19,
            letterSpacing: -0.15,
            fontWeight: FontWeight.w700,
            color: AppColors.charcoal,
          ),
        ),
        Column(
          spacing: 12,
          children: allExtras.map((extra) {
            return ExtraItem(
              extraOption: extra,
              isSelected: selectedExtras.contains(extra),
              onTap: () => onToggleExtra(extra),
            );
          }).toList(),
        ),
      ],
    );
  }
}