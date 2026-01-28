import 'package:brahmakoshpartners/core/const/colours.dart';
import 'package:brahmakoshpartners/core/const/fonts.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  int selectedTab = 0;

  final tabs = ['All', 'Video', 'Audio', 'Chat'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF1C1B4F), Color(0xFF050617)],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                16.verticalSpace,

                /// TITLE
                Text(
                  'Consultations',
                  style: TextStyle(
                    fontSize: 24.sp,
                    fontFamily: Fonts.bold,
                    color: Colors.white,
                  ),
                ),

                20.verticalSpace,

                /// FILTER TABS
                Container(
                  height: 48.h,
                  padding: EdgeInsets.all(8.w),
                  decoration: BoxDecoration(
                    color: Colours.blue11172F,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Row(
                    children: List.generate(tabs.length, (index) {
                      final isActive = selectedTab == index;
                      return Expanded(
                        child: GestureDetector(
                          onTap: () {
                            setState(() => selectedTab = index);
                          },
                          child: AnimatedContainer(
                            height: 34.h,
                            duration: const Duration(milliseconds: 200),
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: isActive
                                  ? Colours.orangeF6B537
                                  : Colors.transparent,
                              borderRadius: BorderRadius.circular(8.r),
                            ),
                            child: Text(
                              tabs[index],
                              style: TextStyle(
                                fontSize: 18.sp,
                                fontFamily: Fonts.semiBold,
                                color: isActive
                                    ? Colours.black0E0E0E
                                    : Colours.grey858585,
                              ),
                            ),
                          ),
                        ),
                      );
                    }),
                  ),
                ),

                38.verticalSpace,

                /// LIST
                Expanded(
                  child: ListView(
                    physics: const BouncingScrollPhysics(),
                    children: [
                      ConsultationTile(
                        name: 'Rahul Sharma',
                        time: 'Today, 10:30 AM',
                        duration: '15 min',
                        amount: '+₹750',
                        rate: '₹50',
                        icon: Icons.videocam_rounded,
                        iconBg: const Color(0xFF6B3FA0),
                      ),
                      ConsultationTile(
                        name: 'Priya Singh',
                        time: 'Today, 9:15 AM',
                        duration: '10 min',
                        amount: '+₹450',
                        rate: '₹45',
                        icon: Icons.call_rounded,
                        iconBg: const Color(0xFF355C9A),
                      ),
                      ConsultationTile(
                        name: 'Amit Verma',
                        time: 'Yesterday',
                        duration: '22 min',
                        amount: '+₹660',
                        rate: '₹30',
                        icon: Icons.chat_rounded,
                        iconBg: const Color(0xFF6A3E2E),
                      ),
                      ConsultationTile(
                        name: 'Sneha Gupta',
                        time: 'Yesterday',
                        duration: '05 min',
                        amount: '+₹250',
                        rate: '₹50',
                        icon: Icons.videocam_rounded,
                        iconBg: const Color(0xFF5A2C91),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class ConsultationTile extends StatelessWidget {
  final String name;
  final String time;
  final String duration;
  final String amount;
  final String rate;
  final IconData icon;
  final Color iconBg;

  const ConsultationTile({
    super.key,
    required this.name,
    required this.time,
    required this.duration,
    required this.amount,
    required this.rate,
    required this.icon,
    required this.iconBg,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 16.h),
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colours.blue0F172A,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: Colours.blue1D283A),
      ),
      child: Row(
        children: [
          /// ICON
          Container(
            width: 44.w,
            height: 44.w,
            decoration: BoxDecoration(color: iconBg, shape: BoxShape.circle),
            child: Icon(icon, color: Colors.white, size: 22.sp),
          ),

          14.horizontalSpace,

          /// DETAILS
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontFamily: Fonts.bold,
                    color: Colours.white,
                  ),
                ),
                4.verticalSpace,
                Text(
                  '$time · $duration',
                  style: TextStyle(
                    fontSize: 12.sp,
                    fontFamily: Fonts.regular,
                    color: Colours.grey46566A,
                  ),
                ),
              ],
            ),
          ),

          /// AMOUNT
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                amount,
                style: TextStyle(
                  fontSize: 14.sp,
                  fontFamily: Fonts.bold,
                  color: Colours.orangeD79E25,
                ),
              ),
              4.verticalSpace,
              Text(
                'Rate: $rate',
                style: TextStyle(
                  fontSize: 14.sp,
                  fontFamily: Fonts.regular,
                  color: Colours.grey344153,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
