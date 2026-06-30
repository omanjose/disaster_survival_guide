import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/text_styles.dart';
import '../../bloc/guide/guide_bloc.dart';
import '../../bloc/guide/guide_state.dart';
import '../../widgets/disaster_card.dart';
import '../../widgets/loading_indicator.dart';
import '../guides/guide_details_screen.dart';


class GuidesListScreen extends StatelessWidget {
  const GuidesListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Disaster Guides'),
      ),
      body: BlocBuilder<GuideBloc, GuideState>(
        builder: (context, state) {
          if (state is GuideLoading) {
            return const LoadingIndicator();
          } else if (state is GuideLoaded) {
            return GridView.builder(
              padding: const EdgeInsets.all(16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 1.0,
              ),
              itemCount: state.guides.length,
              itemBuilder: (context, index) {
                final guide = state.guides[index];
                return DisasterCard(
                  guide: guide,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => GuideDetailScreen(guide: guide),
                      ),
                    );
                  },
                );
              },
            );
          } else if (state is GuideError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error_outline, size: 64, color: AppColors.error),
                  const SizedBox(height: 16),
                  Text(state.message, style: AppTextStyles.body1),
                ],
              ),
            );
          }
          return const SizedBox();
        },
      ),
    );
  }
}