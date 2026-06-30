import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/text_styles.dart';
import '../../bloc/auth/auth_bloc.dart';
import '../../bloc/auth/auth_event.dart';
import '../../bloc/auth/auth_state.dart';
import '../../bloc/guide/guide_bloc.dart';
import '../../bloc/guide/guide_state.dart';
import '../../bloc/checklist/checklist_bloc.dart';
import '../../bloc/checklist/checklist_state.dart';
import '../../widgets/disaster_card.dart';
import '../../widgets/stat_card.dart';
import '../auth/login.dart';
import '../guides/guide_details_screen.dart';


class HomeTab extends StatelessWidget {
  const HomeTab();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Disaster Survival Guide'),
        actions: [
          BlocBuilder<AuthBloc, AuthState>(
            builder: (context, state) {
              return PopupMenuButton(
                icon: const Icon(Icons.more_vert),
                itemBuilder: (context) => [
                  PopupMenuItem(
                    child: ListTile(
                      leading: const Icon(Icons.person),
                      title: Text(
                        state is Authenticated ? state.user.name : 'Profile',
                        style: const TextStyle(fontSize: 14),
                      ),
                      contentPadding: EdgeInsets.zero,
                    ),
                  ),
                  PopupMenuItem(
                    child: ListTile(
                      leading: const Icon(Icons.logout, color: AppColors.error),
                      title: const Text('Logout', style: TextStyle(color: AppColors.error)),
                      contentPadding: EdgeInsets.zero,
                      onTap: () {
                        Navigator.pop(context);
                        context.read<AuthBloc>().add(LogoutEvent());
                        Navigator.of(context).pushAndRemoveUntil(
                          MaterialPageRoute(builder: (_) => const LoginScreen()),
                              (route) => false,
                        );
                      },
                    ),
                  ),
                ],
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [AppColors.primary, AppColors.primaryDark],
                ),
              ),
              child: BlocBuilder<AuthBloc, AuthState>(
                builder: (context, state) {
                  final name = state is Authenticated ? state.user.name : 'User';
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Welcome, $name',
                        style: AppTextStyles.heading2.copyWith(color: Colors.white),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Stay prepared, stay safe',
                        style: TextStyle(color: Colors.white70, fontSize: 16),
                      ),
                    ],
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Quick Stats', style: AppTextStyles.heading3),
                  const SizedBox(height: 16),
                  BlocBuilder<GuideBloc, GuideState>(
                    builder: (context, guideState) {
                      return BlocBuilder<ChecklistBloc, ChecklistState>(
                        builder: (context, checklistState) {
                          int guidesCount = 0;
                          int checklistsCount = 0;
                          double completionRate = 0;

                          if (guideState is GuideLoaded) {
                            guidesCount = guideState.guides.length;
                          }

                          if (checklistState is ChecklistLoaded) {
                            checklistsCount = checklistState.checklists.length;
                            if (checklistsCount > 0) {
                              final totalCompletion = checklistState.checklists
                                  .map((c) => c.completionPercentage)
                                  .reduce((a, b) => a + b);
                              completionRate = totalCompletion / checklistsCount;
                            }
                          }

                          return Row(
                            children: [
                              Expanded(
                                child: StatCard(
                                  title: 'Guides',
                                  value: guidesCount.toString(),
                                  icon: Icons.book,
                                  color: AppColors.primary,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: StatCard(
                                  title: 'Checklists',
                                  value: checklistsCount.toString(),
                                  icon: Icons.checklist,
                                  color: AppColors.secondary,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: StatCard(
                                  title: 'Ready',
                                  value: '${completionRate.toStringAsFixed(0)}%',
                                  icon: Icons.check_circle,
                                  color: AppColors.success,
                                ),
                              ),
                            ],
                          );
                        },
                      );
                    },
                  ),
                  const SizedBox(height: 24),
                  const Text('Disaster Guides', style: AppTextStyles.heading3),
                  const SizedBox(height: 16),
                  BlocBuilder<GuideBloc, GuideState>(
                    builder: (context, state) {
                      if (state is GuideLoading) {
                        return const Center(child: CircularProgressIndicator());
                      } else if (state is GuideLoaded) {
                        return GridView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: 12,
                            mainAxisSpacing: 12,
                            childAspectRatio: 1.1,
                          ),
                          itemCount: state.guides.take(4).length,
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
                        return Center(child: Text(state.message));
                      }
                      return const SizedBox();
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
