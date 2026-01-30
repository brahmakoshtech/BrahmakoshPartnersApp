import 'package:brahmakoshpartners/core/routes/app_pages.dart';
import 'package:brahmakoshpartners/core/services/current_user.dart';
import 'package:brahmakoshpartners/features/auth/controller/auth_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:brahmakoshpartners/core/const/colours.dart';
import 'package:brahmakoshpartners/core/const/fonts.dart';

import 'package:get/get.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: Colours.appBackgroundGradient,
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                16.h.verticalSpace,

                _ProfileHeader(
                  onEditTap: () {
                    // TODO: Navigate to edit profile
                  },
                ),

                24.h.verticalSpace,

                _InfoCard(
                  title: 'Professional Info',
                  children: const [
                    _InfoRow(
                      icon: Icons.work_outline,
                      label: 'Experience',
                      value: '12 Years',
                    ),
                    _InfoRow(
                      icon: Icons.language,
                      label: 'Languages',
                      value: 'Hindi, English',
                    ),
                    _InfoRow(
                      icon: Icons.currency_rupee,
                      label: 'Rate',
                      value: '₹50 / min',
                    ),
                  ],
                ),
                16.h.verticalSpace,

                _EditProfileCard(
                  onTap: () {
                    // Get.toNamed(AppPages.trainingScreen);
                  },
                ),
                8.h.verticalSpace,

                _GoToTrainingCard(
                  onTap: () {
                    Get.toNamed(AppPages.trainingScreen);
                  },
                ),

                16.h.verticalSpace,

                _InfoCard(
                  title: 'Expertise',
                  children: const [
                    _TagChip(label: 'Vedic Astrology'),
                    _TagChip(label: 'Numerology'),
                    _TagChip(label: 'Vastu'),
                    _TagChip(label: 'Face Reading'),
                  ],
                ),

                16.h.verticalSpace,

                _InfoCard(
                  title: 'About',
                  children: [
                    Text(
                      'Experienced spiritual consultant helping people with clarity in career, marriage, and life decisions.',
                      style: TextStyle(
                        fontSize: 13.sp,
                        fontFamily: Fonts.regular,
                        color: Colours.grey75879A,
                      ),
                    ),
                  ],
                ),

                24.h.verticalSpace,

                _ActionRow(
                  icon: Icons.privacy_tip_outlined,
                  label: 'Privacy Policy',
                ),
                _ActionRow(
                  onTap: () {
                    if (Get.find<AuthController>().signOut()) {
                      Get.offAllNamed(AppPages.loginScreen);
                    }
                  },
                  icon: Icons.logout,
                  label: 'Log Out',
                  color: Colours.redFF0000,
                ),

                24.h.verticalSpace,
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ProfileHeader extends StatelessWidget {
  final VoidCallback onEditTap;

  const _ProfileHeader({required this.onEditTap});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          height: 72.w,
          width: 72.w,
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(
              colors: [Colours.orangeF6B537, Colours.orangeD29F22],
            ),
          ),
          alignment: Alignment.center,
          child: Text(
            CurrentUser().userName?[0] ?? "A",
            style: TextStyle(
              fontFamily: Fonts.bold,
              fontSize: 28.sp,
              color: Colours.black0F1729,
            ),
          ),
        ),

        16.w.horizontalSpace,

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      CurrentUser().userName ?? "No Name",
                      style: TextStyle(
                        fontFamily: Fonts.bold,
                        fontSize: 18.sp,
                        color: Colours.white,
                      ),
                    ),
                  ),

                  GestureDetector(
                    onTap: onEditTap,
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 10.w,
                        vertical: 4.h,
                      ),
                      decoration: BoxDecoration(
                        color: Colours.blue1D283A,
                        borderRadius: BorderRadius.circular(12.r),
                        border: Border.all(color: Colours.orangeDE8E0C),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.edit,
                            size: 14.sp,
                            color: Colours.orangeF4BD2F,
                          ),
                          4.w.horizontalSpace,
                          Text(
                            'Edit',
                            style: TextStyle(
                              fontFamily: Fonts.medium,
                              fontSize: 12.sp,
                              color: Colours.orangeF4BD2F,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),

              6.h.verticalSpace,

              Row(
                children: [
                  Icon(Icons.star, size: 14.sp, color: Colours.orangeDE8E0C),
                  4.w.horizontalSpace,
                  Text(
                    '4.8 · 1200 Consultations',
                    style: TextStyle(
                      fontSize: 13.sp,
                      color: Colours.grey75879A,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _EditProfileCard extends StatelessWidget {
  final VoidCallback onTap;

  const _EditProfileCard({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(16.r),
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(16.w),
        decoration: BoxDecoration(
          color: Colours.blue020617,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(color: Colours.blue151E30),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            /// ICON
            Container(
              height: 44.w,
              width: 44.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colours.blue1D283A,
              ),
              child: Icon(
                Icons.edit_outlined,
                size: 22.sp,
                color: Colours.orangeF4BD2F,
              ),
            ),

            14.w.horizontalSpace,

            /// TEXT
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Edit Profile',
                    style: TextStyle(
                      fontFamily: Fonts.semiBold,
                      fontSize: 15.sp,
                      color: Colours.white,
                    ),
                  ),
                  6.h.verticalSpace,
                  Text(
                    'Update personal and professional details',
                    style: TextStyle(
                      fontFamily: Fonts.regular,
                      fontSize: 13.sp,
                      color: Colours.grey75879A,
                    ),
                  ),
                ],
              ),
            ),

            /// ARROW
            Icon(Icons.chevron_right, size: 22.sp, color: Colours.grey697C86),
          ],
        ),
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  final String title;
  final List<Widget> children;

  const _InfoCard({required this.title, required this.children});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colours.blue020617,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: Colours.blue151E30),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontFamily: Fonts.semiBold,
              fontSize: 15.sp,
              color: Colours.white,
            ),
          ),
          12.h.verticalSpace,
          Wrap(spacing: 12.w, runSpacing: 12.h, children: children),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 18.sp, color: Colours.orangeDE8E0C),
        8.w.horizontalSpace,
        Text(
          '$label: ',
          style: TextStyle(color: Colours.grey697C86, fontSize: 13.sp),
        ),
        Text(
          value,
          style: TextStyle(color: Colours.white, fontSize: 13.sp),
        ),
      ],
    );
  }
}

class _ModeChip extends StatelessWidget {
  final IconData icon;
  final String label;

  const _ModeChip({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Chip(
      backgroundColor: Colours.blue1D283A,
      avatar: Icon(icon, size: 16.sp, color: Colours.orangeFF9F07),
      label: Text(
        label,
        style: TextStyle(fontSize: 12.sp, color: Colours.white),
      ),
    );
  }
}

class _TagChip extends StatelessWidget {
  final String label;
  const _TagChip({required this.label});

  @override
  Widget build(BuildContext context) {
    return Chip(
      backgroundColor: Colours.grey494949,
      label: Text(
        label,
        style: TextStyle(fontSize: 12.sp, color: Colours.white),
      ),
    );
  }
}

class _ActionRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color? color;
  final Function()? onTap;

  const _ActionRow({
    required this.icon,
    required this.label,
    this.color,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      contentPadding: EdgeInsets.zero,
      leading: Icon(icon, color: color ?? Colours.grey75879A),
      title: Text(
        label,
        style: TextStyle(
          fontSize: 15.sp,
          fontFamily: Fonts.medium,
          color: color ?? Colours.white,
        ),
      ),
      trailing: const Icon(Icons.chevron_right),
    );
  }
}

class _GoToTrainingCard extends StatelessWidget {
  final VoidCallback onTap;

  const _GoToTrainingCard({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(16.r),
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(16.w),
        decoration: BoxDecoration(
          color: Colours.blue020617,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(color: Colours.blue151E30),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            /// ICON
            Container(
              height: 44.w,
              width: 44.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colours.blue1D283A,
                border: Border.all(color: Colours.orangeDE8E0C),
              ),
              child: Icon(
                Icons.school_outlined,
                size: 22.sp,
                color: Colours.orangeF4BD2F,
              ),
            ),

            14.w.horizontalSpace,

            /// TEXT
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Training & Tips',
                    style: TextStyle(
                      fontFamily: Fonts.semiBold,
                      fontSize: 15.sp,
                      color: Colours.white,
                    ),
                  ),
                  6.h.verticalSpace,
                  Text(
                    'Improve your skills and increase earnings',
                    style: TextStyle(
                      fontFamily: Fonts.regular,
                      fontSize: 13.sp,
                      color: Colours.grey75879A,
                    ),
                  ),
                ],
              ),
            ),

            /// ARROW
            Icon(Icons.chevron_right, color: Colours.grey697C86, size: 22.sp),
          ],
        ),
      ),
    );
  }
}
