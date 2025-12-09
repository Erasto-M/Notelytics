import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import 'package:notelytics/ui/common/app_colors.dart';
import 'package:notelytics/ui/widgets/stat_card.dart';
import 'package:notelytics/ui/widgets/quick_action_card.dart';
import 'package:notelytics/ui/widgets/section_header.dart';
import 'package:notelytics/ui/widgets/note_card.dart';

import 'home_viewmodel.dart';

class HomeView extends StackedView<HomeViewModel> {
  const HomeView({super.key});

  @override
  Widget builder(BuildContext context, HomeViewModel viewModel, Widget? child) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBackground : AppColors.lightBackground,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: size.width * 0.05),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: size.height * 0.02),
              _buildHeader(context, viewModel, isDark, size),
              SizedBox(height: size.height * 0.03),
              _buildStatsSection(context, viewModel, isDark, size),
              SizedBox(height: size.height * 0.03),
              _buildQuickActions(context, viewModel, isDark, size),
              SizedBox(height: size.height * 0.03),
              _buildRecentNotes(context, viewModel, isDark, size),
              SizedBox(height: size.height * 0.12),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(
    BuildContext context,
    HomeViewModel viewModel,
    bool isDark,
    Size size,
  ) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              viewModel.greeting,
              style: TextStyle(
                fontSize: size.width * 0.04,
                color: isDark ? AppColors.darkFaded : AppColors.lightFaded,
              ),
            ),
            SizedBox(height: size.height * 0.005),
            Text(
              'Welcome Back! 👋',
              style: TextStyle(
                fontSize: size.width * 0.065,
                fontWeight: FontWeight.w700,
                color: isDark ? AppColors.darkHeading : AppColors.lightHeading,
              ),
            ),
          ],
        ),
        Container(
          width: size.width * 0.12,
          height: size.width * 0.12,
          decoration: BoxDecoration(
            color: AppColors.primary.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(
            Icons.person_rounded,
            color: AppColors.primary,
            size: size.width * 0.06,
          ),
        ),
      ],
    );
  }

  Widget _buildStatsSection(
    BuildContext context,
    HomeViewModel viewModel,
    bool isDark,
    Size size,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeader(title: 'Overview'),
        SizedBox(height: size.height * 0.015),
        Row(
          children: [
            Expanded(
              child: StatCard(
                title: 'Total Notes',
                value: viewModel.totalNotes.toString(),
                icon: Icons.note_alt_rounded,
                iconColor: AppColors.primary,
              ),
            ),
            SizedBox(width: size.width * 0.03),
            Expanded(
              child: StatCard(
                title: 'Today',
                value: viewModel.todayNotes.toString(),
                icon: Icons.today_rounded,
                iconColor: Colors.green,
              ),
            ),
          ],
        ),
        SizedBox(height: size.height * 0.015),
        Row(
          children: [
            Expanded(
              child: StatCard(
                title: 'Favorites',
                value: viewModel.favoriteNotes.toString(),
                icon: Icons.star_rounded,
                iconColor: Colors.amber,
              ),
            ),
            SizedBox(width: size.width * 0.03),
            Expanded(
              child: StatCard(
                title: 'AI Generated',
                value: viewModel.aiNotes.toString(),
                icon: Icons.auto_awesome_rounded,
                iconColor: Colors.purple,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildQuickActions(
    BuildContext context,
    HomeViewModel viewModel,
    bool isDark,
    Size size,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeader(title: 'Quick Actions'),
        SizedBox(height: size.height * 0.015),
        Row(
          children: [
            Expanded(
              child: QuickActionCard(
                title: 'New Note',
                subtitle: 'Create manually',
                icon: Icons.edit_note_rounded,
                color: AppColors.primary,
                onTap: viewModel.navigateToAddNotes,
              ),
            ),
            SizedBox(width: size.width * 0.03),
            Expanded(
              child: QuickActionCard(
                title: 'AI Generate',
                subtitle: 'Use AI assistant',
                icon: Icons.auto_awesome_rounded,
                color: Colors.purple,
                onTap: viewModel.navigateToAiNotes,
              ),
            ),
          ],
        ),
        SizedBox(height: size.height * 0.015),
        QuickActionCard(
          title: 'Upload Document',
          subtitle: 'Convert documents to notes',
          icon: Icons.upload_file_rounded,
          color: Colors.teal,
          onTap: viewModel.navigateToUploadDoc,
        ),
      ],
    );
  }

  Widget _buildRecentNotes(
    BuildContext context,
    HomeViewModel viewModel,
    bool isDark,
    Size size,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(
          title: 'Recent Notes',
          actionText: 'See All',
          onActionTap: () {},
        ),
        SizedBox(height: size.height * 0.015),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: size.width * 0.03,
            mainAxisSpacing: size.height * 0.015,
            childAspectRatio: 0.9,
          ),
          itemCount: viewModel.recentNotes.length > 4 
              ? 4 
              : viewModel.recentNotes.length,
          itemBuilder: (context, index) {
            final note = viewModel.recentNotes[index];
            return NoteCard(
              title: note['title'] as String,
              content: note['content'] as String,
              date: note['date'] as String,
              cardColor: Color(note['color'] as int),
              onTap: () => viewModel.openNote(note['id'] as String),
            );
          },
        ),
      ],
    );
  }

  @override
  HomeViewModel viewModelBuilder(BuildContext context) => HomeViewModel();
}
