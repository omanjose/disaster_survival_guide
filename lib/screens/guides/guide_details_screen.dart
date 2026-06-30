import 'package:disaster_survival_guide/core/constants/disaster_types.dart';
import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/text_styles.dart';
import '../../../data/models/disaster_guide_model.dart';

class GuideDetailScreen extends StatelessWidget {
  final DisasterGuideModel guide;

  const GuideDetailScreen({super.key, required this.guide});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(guide.title),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(32),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [_getColorForType(guide.type), _getColorForType(guide.type).withOpacity(0.7)],
                ),
              ),
              child: Column(
                children: [
                  Text(
                    guide.type.icon,
                    style: const TextStyle(fontSize: 80),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    guide.title,
                    style: AppTextStyles.heading2.copyWith(color: Colors.white),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    guide.description,
                    style: const TextStyle(color: Colors.white70, fontSize: 14),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildSection('Before the Disaster', guide.beforeSteps, Icons.warning_amber),
                  const SizedBox(height: 24),
                  _buildSection('During the Disaster', guide.duringSteps, Icons.emergency),
                  const SizedBox(height: 24),
                  _buildSection('After the Disaster', guide.afterSteps, Icons.health_and_safety),
                  const SizedBox(height: 24),
                  _buildSection('Essential Supplies', guide.supplies, Icons.inventory_2),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSection(String title, List<String> items, IconData icon) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, color: AppColors.primary),
            const SizedBox(width: 8),
            Text(title, style: AppTextStyles.heading3),
          ],
        ),
        const SizedBox(height: 12),
        ...items.map((item) => Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Padding(
                padding: EdgeInsets.only(top: 6),
                child: Icon(Icons.check_circle, size: 20, color: AppColors.success),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(item, style: AppTextStyles.body1),
              ),
            ],
          ),
        )),
      ],
    );
  }

  Color _getColorForType(type) {
    switch (type.toString().split('.').last) {
      case 'earthquake': return AppColors.earthquake;
      case 'flood': return AppColors.flood;
      case 'fire': return AppColors.fire;
      case 'hurricane': return AppColors.hurricane;
      default: return AppColors.primary;
    }
  }
}
