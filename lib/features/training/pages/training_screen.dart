import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:brahmakoshpartners/core/const/colours.dart';
import 'package:brahmakoshpartners/core/const/fonts.dart';

class TrainingScreen extends StatelessWidget {
  const TrainingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(gradient: Colours.appBackgroundGradient),
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              24.verticalSpace,

              /// TITLE
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Training & Tips',
                      style: TextStyle(
                        fontSize: 24.sp,
                        fontFamily: Fonts.bold,
                        color: Colours.whiteE9EAEC,
                      ),
                    ),
                    Text(
                      'Enhance yours skills',
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontFamily: Fonts.regular,
                        color: Colours.grey697C86,
                      ),
                    ),
                  ],
                ),
              ),

              6.verticalSpace,

              /// SUBTITLE
              16.verticalSpace,

              /// DIVIDER
              Container(
                height: 1,
                width: double.infinity,
                color: Colours.white.withOpacity(0.08),
              ),

              46.verticalSpace,

              /// TRAINING CARD
              _TrainingCard(),
            ],
          ),
        ),
      ),
    );
  }
}

class _TrainingCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Container(
        width: double.infinity,
        height: 200.h,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20.r),
          color: Colours.blue0F172A,
          border: Border.all(color: Colours.blue1D283A),
        ),
        child: Column(
          children: [
            /// THUMBNAIL PLACEHOLDER
            Container(
              height: 130.h,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colours.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
              ),
            ),

            /// CONTENT
            Padding(
              padding: EdgeInsets.fromLTRB(16.w, 14.h, 16.w, 0.h),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  /// TEXT
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Advanced Vastu Tips for 2026',
                          style: TextStyle(
                            fontSize: 14.sp,
                            fontFamily: Fonts.regular,
                            color: Colours.white,
                          ),
                        ),
                        6.verticalSpace,
                        Text(
                          'Professional Development',
                          style: TextStyle(
                            fontSize: 12.sp,
                            fontFamily: Fonts.regular,
                            color: Colours.grey6B788C,
                          ),
                        ),
                      ],
                    ),
                  ),

                  /// WATCH BUTTON
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 14.w,
                      vertical: 6.h,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14.r),
                      border: Border.all(color: Colours.orange956E47),
                    ),
                    child: Text(
                      'Watch',
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontFamily: Fonts.bold,
                        color: Colours.orangeF4BD2F,
                      ),
                    ),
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
