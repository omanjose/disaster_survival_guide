import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/text_styles.dart';
import '../data/models/check_list_model.dart';

class ChecklistItemWidget extends StatelessWidget {
  final ChecklistItemModel item;
  final VoidCallback onToggle;

  const ChecklistItemWidget({
    super.key,
    required this.item,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Checkbox(
        value: item.isCompleted,
        onChanged: (_) => onToggle(),
        activeColor: AppColors.success,
      ),
      title: Text(
        item.title,
        style: AppTextStyles.body1.copyWith(
          decoration: item.isCompleted ? TextDecoration.lineThrough : null,
          color: item.isCompleted ? AppColors.textSecondary : AppColors.textPrimary,
        ),
      ),
      subtitle: item.description != null
          ? Text(
        item.description!,
        style: AppTextStyles.caption,
      )
          : null,
      onTap: onToggle,
    );
  }
}