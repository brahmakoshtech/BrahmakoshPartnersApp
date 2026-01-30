import 'dart:ui';

import 'package:brahmakoshpartners/core/const/assets.dart';
import 'package:brahmakoshpartners/core/const/colours.dart';
import 'package:brahmakoshpartners/core/const/fonts.dart';
import 'package:brahmakoshpartners/features/home/components/incomingRequest_PopUp.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';

enum HomeStatus { offline, onlineSearching }

class HomeScreen extends StatefulWidget {
  final ValueChanged<HomeStatus>? onStatusChange;
  final ValueChanged<bool>? onDialogVisibilityChanged;
  final bool isDialogOpen;

  const HomeScreen({
    super.key,
    this.onStatusChange,
    this.onDialogVisibilityChanged,
    required this.isDialogOpen,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  HomeStatus _status = HomeStatus.offline;
  bool _isDialogOpen = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GestureDetector(
        behavior: HitTestBehavior.opaque,

        child: Container(
          decoration: BoxDecoration(gradient: Colours.appBackgroundGradient),
          child: SafeArea(
            child: Stack(
              children: [
                // 🔹 BLURRABLE CONTENT (header + center)
                Positioned.fill(
                  child: Stack(
                    children: [
                      Stack(
                        children: [
                          _Header(status: _status),

                          if (_isDialogOpen)
                            Positioned.fill(
                              child: ClipRect(
                                child: BackdropFilter(
                                  filter: ImageFilter.blur(
                                    sigmaX: 2,
                                    sigmaY: 2,
                                  ),
                                  child: Container(
                                    color: Colors.black.withOpacity(0.25),
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),

                      _CenterContent(
                        status: _status,
                        onStatusChange: _changeStatus,
                      ),

                      if (widget.isDialogOpen)
                        Positioned.fill(
                          child: ClipRect(
                            child: BackdropFilter(
                              filter: ImageFilter.blur(sigmaX: 2, sigmaY: 2),
                              child: Container(
                                color: Colors.black.withOpacity(0.25),
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),

                // 🔹 ALWAYS SHARP
                PowerButton(status: _status),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _changeStatus(HomeStatus status) {
    setState(() {
      _status = status;
    });
    widget.onStatusChange?.call(status);

    if (status == HomeStatus.onlineSearching) {
      Future.delayed(const Duration(milliseconds: 1200), () {
        if (!mounted) return;
        _onIncomingRequest();
      });
    }
  }

  void _onIncomingRequest() {
    setState(() => _isDialogOpen = true);
    widget.onDialogVisibilityChanged?.call(true);

    showDialog(
      context: context,
      barrierDismissible: false,
      barrierColor: Colors.black.withOpacity(0.25),
      builder: (_) => const IncomingRequestDialog(),
    ).then((_) {
      setState(() => _isDialogOpen = false);
      widget.onDialogVisibilityChanged?.call(false);
    });
  }
}

class _Header extends StatelessWidget {
  final HomeStatus status;
  const _Header({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(16.w, 24.h, 16.w, 0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          /// LEFT: PROFILE
          Row(
            children: [
              /// AVATAR
              Container(
                height: 44.w,
                width: 44.w,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colours.blue020617,
                  border: Border.all(color: Colours.blue151E30),
                ),
                alignment: Alignment.center,
                child: Icon(
                  Icons.person_outline,
                  size: 22.sp,
                  color: Colours.orangeF4BD2F,
                ),
              ),

              12.w.horizontalSpace,

              /// NAME
              Text(
                'Acharya Vikram',
                style: TextStyle(
                  fontSize: 16.sp,
                  fontFamily: Fonts.bold,
                  color: Colours.white,
                ),
              ),
            ],
          ),

          /// RIGHT: NOTIFICATIONS
          if (status == HomeStatus.offline)
            GestureDetector(
              onTap: () {
                // TODO: open notifications screen
              },
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  Padding(
                    padding: EdgeInsets.only(right: 4),
                    child: Container(
                      height: 40.w,
                      width: 40.w,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colours.blue020617,
                        border: Border.all(color: Colours.blue151E30),
                      ),
                      child: Icon(
                        Icons.notifications_none_outlined,
                        color: Colours.white,
                        size: 22.sp,
                      ),
                    ),
                  ),

                  /// BADGE (optional)
                  Positioned(
                    top: -2,
                    right: 6,
                    child: Container(
                      height: 10.w,
                      width: 10.w,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colours.redFF0000,
                      ),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class PowerButton extends StatelessWidget {
  final HomeStatus status;

  const PowerButton({required this.status});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // LEFT CONTENT
        if (status == HomeStatus.onlineSearching)
          Positioned(
            top: 24.h,
            right: 16.w,
            child: Image.asset(Assets.igPowerImage, width: 34.w, height: 34.w),
          ),
      ],
    );
  }
}

class _CenterContent extends StatelessWidget {
  final HomeStatus status;
  final void Function(HomeStatus) onStatusChange;

  const _CenterContent({required this.status, required this.onStatusChange});

  @override
  Widget build(BuildContext context) {
    switch (status) {
      case HomeStatus.offline:
        return _OfflineCenter(
          onGoOnline: () {
            onStatusChange(HomeStatus.onlineSearching);
          },
        );

      case HomeStatus.onlineSearching:
        return const _OnlineSearchingCenter();
    }
  }
}

class _OfflineCenter extends StatelessWidget {
  final VoidCallback onGoOnline;

  const _OfflineCenter({required this.onGoOnline});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 256.w,
            height: 256.h,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Colours.black10192C,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 14.w,
                    vertical: 6.h,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1D283A),
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(
                      color: const Color(0xFF253144),
                      width: 1,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.white.withOpacity(0.10),
                        blurRadius: 17,
                        spreadRadius: 0,
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 8.w,
                        height: 8.h,
                        decoration: const BoxDecoration(
                          color: Colours.grey637484,
                          shape: BoxShape.circle,
                        ),
                      ),
                      8.horizontalSpace,
                      Text(
                        'You are Offline',
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontFamily: Fonts.bold,
                          color: Colours.grey637484,
                        ),
                      ),
                    ],
                  ),
                ),
                10.verticalSpace,
                Text(
                  'You are offline',
                  style: TextStyle(
                    color: Colours.grey425164,
                    fontFamily: Fonts.regular,
                    fontSize: 16.sp,
                  ),
                ),
              ],
            ),
          ),
          10.verticalSpace,
          _GoOnlineButton(onPressed: onGoOnline),
        ],
      ),
    );
  }
}

// class _OfflineChip extends StatelessWidget {
//   const _OfflineChip();

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 6.h),
//       decoration: BoxDecoration(
//         color: const Color(0xFF1D283A),
//         borderRadius: BorderRadius.circular(18),
//         border: Border.all(color: const Color(0xFF253144), width: 1),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.white.withOpacity(0.10),
//             blurRadius: 17,
//             spreadRadius: 0,
//           ),
//         ],
//       ),
//       child: Row(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Container(
//             width: 8.w,
//             height: 8.h,
//             decoration: const BoxDecoration(
//               color: Colours.grey637484,
//               shape: BoxShape.circle,
//             ),
//           ),
//           8.horizontalSpace,
//           Text(
//             'You are Offline',
//             style: TextStyle(
//               fontSize: 16.sp,
//               fontFamily: Fonts.bold,
//               color: Colours.grey637484,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

class _GoOnlineButton extends StatelessWidget {
  final VoidCallback onPressed;

  const _GoOnlineButton({required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 174.w,
      height: 60.h,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF59B62D),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
        ),
        onPressed: onPressed,
        child: Text(
          'Go Online',
          style: TextStyle(
            fontSize: 20.sp,
            color: Colours.brown2D1E02,
            fontFamily: Fonts.bold,
          ),
        ),
      ),
    );
  }
}

class _OnlineSearchingCenter extends StatelessWidget {
  const _OnlineSearchingCenter();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Stack(
        alignment: Alignment.center,
        children: [
          _SearchRing(size: 380.w, stroke: 1),
          _SearchRing(size: 320.w, stroke: 1),
          _MainSearchCircle(),
        ],
      ),
    );
  }
}

class _SearchRing extends StatelessWidget {
  final double size;
  final double stroke;

  const _SearchRing({required this.size, required this.stroke});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: Colours.green26B100.withOpacity(0.4),
          width: stroke,
        ),
      ),
    );
  }
}

class _MainSearchCircle extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 256.w,
      height: 256.w,
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.center,
        children: [
          // MAIN CIRCLE
          Container(
            width: 256.w,
            height: 256.w,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colours.blue1B1940,
              border: Border.all(color: Colours.green26B100, width: 6),
            ),
          ),

          // CENTER CONTENT
          Padding(
            padding: EdgeInsets.only(bottom: 32.h),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _OnlineChip(),
                18.verticalSpace,
                Text(
                  'You are visible to',
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontFamily: Fonts.medium,
                    color: Colours.white,
                  ),
                ),
                Text(
                  'Users',
                  style: TextStyle(
                    fontSize: 20.sp,
                    fontFamily: Fonts.bold,
                    color: Colours.white,
                  ),
                ),
              ],
            ),
          ),

          // DOTS (ON TOP, VISIBLE)
          Positioned(
            bottom: 70.h, // keep inside the circle
            child: const _SearchingDots(),
          ),
        ],
      ),
    );
  }
}

class _OnlineChip extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 120.w,
      height: 34.h,
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 4.h),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colours.green26B100),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 8.w,
            height: 8.w,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Colours.green26B100,
            ),
          ),
          8.horizontalSpace,
          Text(
            'Online',
            style: TextStyle(
              fontSize: 16.sp,
              fontFamily: Fonts.bold,
              color: Colours.green26B100,
            ),
          ),
        ],
      ),
    );
  }
}

class _SearchingDots extends StatelessWidget {
  const _SearchingDots();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 110.w,
      height: 28.h,
      child: Transform.scale(
        scaleX: 0.8, // reduce spacing illusion
        scaleY: 0.8,
        child: Lottie.asset(
          Assets.icLoadingLottie,
          fit: BoxFit.cover,

          // COMMENT THIS OUT TEMPORARILY IF STILL INVISIBLE
          delegates: LottieDelegates(
            values: [
              ValueDelegate.color(const ['**'], value: Colours.orangeDE8E0C),
            ],
          ),
        ),
      ),
    );
  }
}
