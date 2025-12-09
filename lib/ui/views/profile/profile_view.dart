import 'package:flutter/material.dart';
import 'package:notelytics/ui/common/enums.dart';
import 'package:sizer/sizer.dart';
import 'package:stacked/stacked.dart';
import 'package:notelytics/ui/common/app_colors.dart';

import 'profile_viewmodel.dart';

class ProfileView extends StackedView<ProfileViewModel> {
  const ProfileView({super.key});

  @override
  Widget builder(
      BuildContext context, ProfileViewModel viewModel, Widget? child) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor:
          isDark ? AppColors.darkBackground : AppColors.lightBackground,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: size.width * 0.05),
          child: Column(
            children: [
              SizedBox(height: size.height * 0.02),
              _buildHeader(context, viewModel, isDark, size),
              SizedBox(height: size.height * 0.03),
              _buildProfileCard(context, viewModel, isDark, size),
              SizedBox(height: size.height * 0.025),
              _buildStatsRow(context, viewModel, isDark, size),
              SizedBox(height: size.height * 0.03),
              _buildSettingsSection(context, viewModel, isDark, size),
              SizedBox(height: size.height * 0.025),
              _buildAboutSection(context, viewModel, isDark, size),
              SizedBox(height: size.height * 0.025),
              _buildLogoutButton(context, viewModel, isDark, size),
              SizedBox(height: size.height * 0.12),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(
    BuildContext context,
    ProfileViewModel viewModel,
    bool isDark,
    Size size,
  ) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'Profile',
          style: TextStyle(
            fontSize: size.width * 0.07,
            fontWeight: FontWeight.w700,
            color: isDark ? AppColors.darkHeading : AppColors.lightHeading,
          ),
        ),
        Container(
          padding: EdgeInsets.all(size.width * 0.025),
          decoration: BoxDecoration(
            color: AppColors.primary.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            Icons.settings_rounded,
            color: AppColors.primary,
            size: size.width * 0.055,
          ),
        ),
      ],
    );
  }

  Widget _buildProfileCard(
    BuildContext context,
    ProfileViewModel viewModel,
    bool isDark,
    Size size,
  ) {
    return Container(
      padding: EdgeInsets.all(size.width * 0.05),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColors.primary,
            AppColors.primaryDark,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: size.width * 0.18,
            height: size.width * 0.18,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              shape: BoxShape.circle,
            ),
            child: viewModel.userPhotoUrl != null
                ? ClipOval(
                    child: Image.network(
                      viewModel.userPhotoUrl!,
                      fit: BoxFit.cover,
                    ),
                  )
                : Icon(
                    Icons.person_rounded,
                    color: Colors.white,
                    size: size.width * 0.1,
                  ),
          ),
          SizedBox(width: size.width * 0.04),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  viewModel.userName,
                  style: TextStyle(
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: size.height * 0.005),
                Text(
                  viewModel.userEmail,
                  style: TextStyle(
                    fontSize: 12.sp,
                    color:
                        const Color.fromARGB(255, 174, 69, 69).withOpacity(0.8),
                  ),
                ),
                SizedBox(height: size.height * 0.005),
                Text(
                  'Member since ${viewModel.memberSince}',
                  style: TextStyle(
                    fontSize: size.width * 0.03,
                    color: Colors.white.withOpacity(0.6),
                  ),
                ),
              ],
            ),
          ),
          GestureDetector(
            onTap: viewModel.editProfile,
            child: Container(
              padding: EdgeInsets.all(size.width * 0.025),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                Icons.edit_rounded,
                color: Colors.white,
                size: size.width * 0.05,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsRow(
    BuildContext context,
    ProfileViewModel viewModel,
    bool isDark,
    Size size,
  ) {
    return Row(
      children: [
        _buildStatItem(
          context,
          isDark,
          size,
          icon: Icons.note_alt_rounded,
          value: viewModel.totalNotes.toString(),
          label: 'Notes',
          color: AppColors.primary,
        ),
        SizedBox(width: size.width * 0.03),
        _buildStatItem(
          context,
          isDark,
          size,
          icon: Icons.star_rounded,
          value: viewModel.totalFavorites.toString(),
          label: 'Favorites',
          color: Colors.amber,
        ),
        SizedBox(width: size.width * 0.03),
        _buildStatItem(
          context,
          isDark,
          size,
          icon: Icons.auto_awesome_rounded,
          value: viewModel.aiGeneratedNotes.toString(),
          label: 'AI Notes',
          color: Colors.purple,
        ),
      ],
    );
  }

  Widget _buildStatItem(
    BuildContext context,
    bool isDark,
    Size size, {
    required IconData icon,
    required String value,
    required String label,
    required Color color,
  }) {
    return Expanded(
      child: Container(
        padding: EdgeInsets.symmetric(vertical: size.height * 0.02),
        decoration: BoxDecoration(
          color: isDark ? AppColors.darkSurface : AppColors.lightSurface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isDark ? AppColors.darkDivider : AppColors.lightDivider,
          ),
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: size.width * 0.06),
            SizedBox(height: size.height * 0.008),
            Text(
              value,
              style: TextStyle(
                fontSize: size.width * 0.05,
                fontWeight: FontWeight.w700,
                color: isDark ? AppColors.darkHeading : AppColors.lightHeading,
              ),
            ),
            Text(
              label,
              style: TextStyle(
                fontSize: size.width * 0.03,
                color: isDark ? AppColors.darkFaded : AppColors.lightFaded,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSettingsSection(
    BuildContext context,
    ProfileViewModel viewModel,
    bool isDark,
    Size size,
  ) {
    return Container(
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : AppColors.lightSurface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDark ? AppColors.darkDivider : AppColors.lightDivider,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.all(size.width * 0.04),
            child: Text(
              'Settings',
              style: TextStyle(
                fontSize: size.width * 0.04,
                fontWeight: FontWeight.w600,
                color: isDark ? AppColors.darkHeading : AppColors.lightHeading,
              ),
            ),
          ),
          _buildSettingsTile(
            context,
            isDark,
            size,
            icon: Icons.notifications_rounded,
            title: 'Notifications',
            trailing: Switch(
              value: viewModel.notificationsEnabled,
              onChanged: viewModel.toggleNotifications,
              activeColor: AppColors.primary,
            ),
          ),
          _buildDivider(isDark, size),
          _buildSettingsTile(
            context,
            isDark,
            size,
            icon: Icons.cloud_sync_rounded,
            title: 'Cloud Sync',
            trailing: Switch(
              value: viewModel.cloudSyncEnabled,
              onChanged: viewModel.toggleCloudSync,
              activeColor: AppColors.primary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAboutSection(
    BuildContext context,
    ProfileViewModel viewModel,
    bool isDark,
    Size size,
  ) {
    return Container(
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : AppColors.lightSurface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDark ? AppColors.darkDivider : AppColors.lightDivider,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.all(size.width * 0.04),
            child: Text(
              'About',
              style: TextStyle(
                fontSize: size.width * 0.04,
                fontWeight: FontWeight.w600,
                color: isDark ? AppColors.darkHeading : AppColors.lightHeading,
              ),
            ),
          ),
          _buildSettingsTile(
            context,
            isDark,
            size,
            icon: Icons.help_outline_rounded,
            title: 'Help & Support',
            onTap: viewModel.openHelp,
          ),
          _buildDivider(isDark, size),
          _buildSettingsTile(
            context,
            isDark,
            size,
            icon: Icons.privacy_tip_outlined,
            title: 'Privacy Policy',
            onTap: viewModel.openPrivacyPolicy,
          ),
          _buildDivider(isDark, size),
          _buildSettingsTile(
            context,
            isDark,
            size,
            icon: Icons.description_outlined,
            title: 'Terms of Service',
            onTap: viewModel.openTermsOfService,
          ),
          _buildDivider(isDark, size),
          _buildSettingsTile(
            context,
            isDark,
            size,
            icon: Icons.star_outline_rounded,
            title: 'Rate the App',
            onTap: viewModel.rateApp,
          ),
        ],
      ),
    );
  }

  Widget _buildSettingsTile(
    BuildContext context,
    bool isDark,
    Size size, {
    required IconData icon,
    required String title,
    Widget? trailing,
    VoidCallback? onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: size.width * 0.04,
          vertical: size.height * 0.018,
        ),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(size.width * 0.025),
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                icon,
                color: AppColors.primary,
                size: size.width * 0.05,
              ),
            ),
            SizedBox(width: size.width * 0.035),
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  fontSize: size.width * 0.038,
                  color: isDark ? AppColors.darkBody : AppColors.lightBody,
                ),
              ),
            ),
            trailing ??
                Icon(
                  Icons.chevron_right_rounded,
                  color: isDark ? AppColors.darkFaded : AppColors.lightFaded,
                  size: size.width * 0.055,
                ),
          ],
        ),
      ),
    );
  }

  Widget _buildDivider(bool isDark, Size size) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: size.width * 0.04),
      child: Divider(
        height: 1,
        color: isDark ? AppColors.darkDivider : AppColors.lightDivider,
      ),
    );
  }

  Widget _buildLogoutButton(
    BuildContext context,
    ProfileViewModel viewModel,
    bool isDark,
    Size size,
  ) {
    return GestureDetector(
      onTap: viewModel.logout,
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(vertical: size.height * 0.018),
        decoration: BoxDecoration(
          color: Colors.red.withOpacity(0.1),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: Colors.red.withOpacity(0.3),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.logout_rounded,
              color: Colors.red,
              size: size.width * 0.05,
            ),
            SizedBox(width: size.width * 0.02),
            viewModel.status == Status.busy
                ? const CircularProgressIndicator(
                    valueColor: AlwaysStoppedAnimation<Color>(Colors.red),
                  )
                : Text(
                    'Log Out',
                    style: TextStyle(
                      fontSize: size.width * 0.04,
                      fontWeight: FontWeight.w600,
                      color: Colors.red,
                    ),
                  ),
          ],
        ),
      ),
    );
  }

  @override
  ProfileViewModel viewModelBuilder(BuildContext context) => ProfileViewModel();
}
