import 'package:disaster_survival_guide/core/constants/disaster_types.dart';
import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/text_styles.dart';
import '../../data/models/disaster_guide_model.dart';

class DisasterCard extends StatelessWidget {
  final DisasterGuideModel guide;
  final VoidCallback onTap;

  const DisasterCard({
    super.key,
    required this.guide,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                _getColorForType().withOpacity(0.1),
                _getColorForType().withOpacity(0.05),
              ],
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                guide.type.icon,
                style: const TextStyle(fontSize: 48),
              ),
              const SizedBox(height: 12),
              Flexible(
                child: Text(
                  guide.type.displayName,
                  style: AppTextStyles.subtitle1.copyWith(
                    color: _getColorForType(),
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              // const SizedBox(height: 2),
              Flexible(
                child: Text(
                  '${guide.beforeSteps.length + guide.duringSteps.length + guide.afterSteps.length} steps',
                  style: AppTextStyles.caption,
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Color _getColorForType() {
    switch (guide.type.toString().split('.').last) {
      case 'earthquake':
        return AppColors.earthquake;
      case 'flood':
        return AppColors.flood;
      case 'fire':
        return AppColors.fire;
      case 'hurricane':
        return AppColors.hurricane;
      case 'tornado':
        return AppColors.tornado;
      case 'tsunami':
        return AppColors.tsunami;
      case 'wildfire':
        return AppColors.wildfire;
      case 'blizzard':
        return AppColors.blizzard;
      case 'heatWave':
        return AppColors.heatWave;
      case 'pandemic':
        return AppColors.pandemic;
      default:
        return AppColors.primary;
    }
  }
}