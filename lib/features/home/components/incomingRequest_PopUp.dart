import 'package:brahmakoshpartners/core/const/assets.dart';
import 'package:brahmakoshpartners/core/const/colours.dart';
import 'package:brahmakoshpartners/core/const/fonts.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class IncomingRequestDialog extends StatelessWidget {
  const IncomingRequestDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Container(
        width: 388.w,
        height: 475.h,
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 24.h),
        decoration: BoxDecoration(
          color: Colours.black0F1729,
          borderRadius: BorderRadius.circular(24),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            /// HEADER CHIP
            Container(
              width: 250.w,
              height: 44.h,
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              decoration: BoxDecoration(
                color: Colours.brown1F171D,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colours.brown432F1B),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.asset(Assets.igVideoIcon, width: 18.w, height: 12.h),
                  8.horizontalSpace,
                  Text(
                    'Incoming video Request',
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontFamily: Fonts.bold,
                      color: Colours.orangeD29F22,
                    ),
                  ),
                ],
              ),
            ),

            20.verticalSpace,

            /// AVATAR
            Container(
              width: 64.w,
              height: 64.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colours.blue1D283A,
                border: Border.all(color: Colours.orangeE3940E, width: 0.4),
              ),
              alignment: Alignment.center,
              child: Text(
                'A',
                style: TextStyle(
                  fontSize: 24.sp,
                  fontFamily: Fonts.bold,
                  color: Colours.orangeE3940E,
                ),
              ),
            ),

            20.verticalSpace,

            /// DETAILS
            Text(
              'Anjali Devi',
              style: TextStyle(
                fontSize: 24.sp,
                fontFamily: Fonts.bold,
                color: Colours.whiteE9EAEC,
              ),
            ),
            6.verticalSpace,
            Text(
              'Topic: Career & Marriage',
              style: TextStyle(
                fontSize: 12.sp,
                color: Colours.grey697C86,
                fontFamily: Fonts.regular,
              ),
            ),

            14.verticalSpace,

            Text(
              'EARNING RATE',
              style: TextStyle(
                fontSize: 12.sp,
                fontFamily: Fonts.bold,
                color: Colours.grey49566C,
              ),
            ),
            8.verticalSpace,
            Text(
              '₹50/min',
              style: TextStyle(
                fontSize: 20.sp,
                fontFamily: Fonts.bold,
                color: Colours.whiteE9EAEC,
              ),
            ),

            20.verticalSpace,

            /// ACTION BUTTONS
            Row(
              children: [
                Expanded(
                  child: SizedBox(
                    height: 95.h,
                    child: FilledButton(
                      style: FilledButton.styleFrom(
                        backgroundColor: Colours.red251B2C,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                          side: const BorderSide(color: Colours.red7F2D36),
                        ),
                      ),
                      onPressed: () => Navigator.pop(context),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.close,
                            color: Colours.redC73C3F,
                            size: 26.sp,
                          ),
                          8.verticalSpace,
                          Text(
                            'Reject',
                            style: TextStyle(
                              color: Colours.redC73C3F,
                              fontSize: 16.sp,
                              fontFamily: Fonts.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                16.horizontalSpace,
                Expanded(
                  child: SizedBox(
                    height: 95.h,
                    child: FilledButton(
                      style: FilledButton.styleFrom(
                        backgroundColor: Colours.green26B100,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                        elevation: 6,
                        shadowColor: Colours.green26B100.withOpacity(0.5),
                      ),
                      onPressed: () => Navigator.pop(context),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.check, color: Colours.white, size: 26.sp),
                          8.verticalSpace,
                          Text(
                            'Accept',
                            style: TextStyle(
                              color: Colours.white,
                              fontSize: 16.sp,
                              fontFamily: Fonts.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
