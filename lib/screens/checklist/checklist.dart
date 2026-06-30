import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/text_styles.dart';
import '../../bloc/checklist/checklist_bloc.dart';
import '../../bloc/checklist/checklist_event.dart';
import '../../bloc/checklist/checklist_state.dart';
import '../../widgets/checklist_item.dart';
import '../../widgets/loading_indicator.dart';

class ChecklistScreen extends StatelessWidget {
  const ChecklistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Emergency Checklists'),
      ),
      body: BlocBuilder<ChecklistBloc, ChecklistState>(
        builder: (context, state) {
          if (state is ChecklistLoading) {
            return const LoadingIndicator();
          } else if (state is ChecklistLoaded) {
            return ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: state.checklists.length,
              itemBuilder: (context, index) {
                final checklist = state.checklists[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 16),
                  child: ExpansionTile(
                    title: Text(checklist.title, style: AppTextStyles.subtitle1),
                    subtitle: LinearProgressIndicator(
                      value: checklist.completionPercentage / 100,
                      backgroundColor: Colors.grey[200],
                      valueColor: const AlwaysStoppedAnimation<Color>(AppColors.success),
                    ),
                    trailing: Text(
                      '${checklist.completionPercentage.toStringAsFixed(0)}%',
                      style: AppTextStyles.subtitle2,
                    ),
                    children: checklist.items.map((item) {
                      return ChecklistItemWidget(
                        item: item,
                        onToggle: () {
                          context.read<ChecklistBloc>().add(
                            ToggleChecklistItemEvent(checklist.id, item.id),
                          );
                        },
                      );
                    }).toList(),
                  ),
                );
              },
            );
          } else if (state is ChecklistError) {
            return Center(child: Text(state.message));
          }
          return const SizedBox();
        },
      ),
    );
  }
}