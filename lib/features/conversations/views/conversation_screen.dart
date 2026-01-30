import 'package:brahmakoshpartners/core/const/routes.dart';
import 'package:brahmakoshpartners/core/routes/app_pages.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:brahmakoshpartners/core/const/colours.dart';
import 'package:brahmakoshpartners/core/const/fonts.dart';
import 'package:get/get_core/get_core.dart';
import 'package:get/route_manager.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  int selectedTab = 0;

  final tabs = ['All', 'New', 'Unread', 'Completed'];

  final List<_ChatItem> allChats = [
    _ChatItem(
      name: 'Rahul Sharma',
      lastMessage: 'Can you check my career prospects?',
      time: '10:30 AM',
      unreadCount: 2,
      isNew: true,
      isCompleted: false,
    ),
    _ChatItem(
      name: 'Priya Singh',
      lastMessage: 'Thank you for the guidance 🙏',
      time: '9:15 AM',
      unreadCount: 0,
      isNew: false,
      isCompleted: true,
    ),
    _ChatItem(
      name: 'Amit Verma',
      lastMessage: 'When should I start my business?',
      time: 'Yesterday',
      unreadCount: 3,
      isNew: false,
      isCompleted: false,
    ),
    _ChatItem(
      name: 'Sneha Gupta',
      lastMessage: 'Okay understood',
      time: 'Yesterday',
      unreadCount: 0,
      isNew: false,
      isCompleted: true,
    ),
  ];

  List<_ChatItem> get filteredChats {
    switch (selectedTab) {
      case 1: // New
        return allChats.where((c) => c.isNew).toList();
      case 2: // Unread
        return allChats.where((c) => c.unreadCount > 0).toList();
      case 3: // Completed
        return allChats.where((c) => c.isCompleted).toList();
      case 0:
      default:
        return allChats;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: Colours.appBackgroundGradient,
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
                  'Conversation',
                  style: TextStyle(
                    fontSize: 24.sp,
                    fontFamily: Fonts.bold,
                    color: Colours.white,
                  ),
                ),

                20.verticalSpace,

                /// FILTER TABS
                _ChatTabs(
                  tabs: tabs,
                  selectedIndex: selectedTab,
                  onChanged: (i) => setState(() => selectedTab = i),
                ),

                24.verticalSpace,

                /// CHAT LIST
                Expanded(
                  child: ListView.builder(
                    physics: const BouncingScrollPhysics(),
                    itemCount: filteredChats.length,
                    itemBuilder: (context, index) {
                      return ChatTile(chat: filteredChats[index]);
                    },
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

class ChatTile extends StatelessWidget {
  final _ChatItem chat;

  const ChatTile({super.key, required this.chat});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Get.toNamed(AppPages.chatScreen);
      },
      child: Container(
        margin: EdgeInsets.only(bottom: 12.h),
        padding: EdgeInsets.all(14.w),
        decoration: BoxDecoration(
          color: Colours.blue0F172A,
          borderRadius: BorderRadius.circular(14.r),
          border: Border.all(color: Colours.blue1D283A),
        ),
        child: Row(
          children: [
            /// AVATAR
            Container(
              height: 44.w,
              width: 44.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colours.blue1D283A,
              ),
              alignment: Alignment.center,
              child: Text(
                chat.name[0],
                style: TextStyle(
                  fontFamily: Fonts.bold,
                  fontSize: 16.sp,
                  color: Colours.orangeF4BD2F,
                ),
              ),
            ),

            12.w.horizontalSpace,

            /// MESSAGE INFO
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    chat.name,
                    style: TextStyle(
                      fontFamily: Fonts.semiBold,
                      fontSize: 14.sp,
                      color: Colours.white,
                    ),
                  ),
                  4.h.verticalSpace,
                  Text(
                    chat.lastMessage,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontFamily: Fonts.regular,
                      fontSize: 13.sp,
                      color: Colours.grey75879A,
                    ),
                  ),
                ],
              ),
            ),

            /// TIME + BADGE
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  chat.time,
                  style: TextStyle(fontSize: 12.sp, color: Colours.grey697C86),
                ),
                6.h.verticalSpace,
                if (chat.unreadCount > 0)
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 6.w,
                      vertical: 2.h,
                    ),
                    decoration: BoxDecoration(
                      color: Colours.orangeFF9F07,
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                    child: Text(
                      chat.unreadCount.toString(),
                      style: TextStyle(
                        fontSize: 11.sp,
                        fontFamily: Fonts.bold,
                        color: Colours.black0E0E0E,
                      ),
                    ),
                  )
                else if (chat.isCompleted)
                  Text(
                    'Completed',
                    style: TextStyle(
                      fontSize: 11.sp,
                      fontFamily: Fonts.medium,
                      color: Colours.grey697C86,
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

class _ChatTabs extends StatelessWidget {
  final List<String> tabs;
  final int selectedIndex;
  final ValueChanged<int> onChanged;

  const _ChatTabs({
    required this.tabs,
    required this.selectedIndex,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 44.h,
      padding: EdgeInsets.all(6.w),
      decoration: BoxDecoration(
        color: Colours.blue11172F,
        borderRadius: BorderRadius.circular(14.r),
      ),
      child: Row(
        children: List.generate(tabs.length, (index) {
          final isActive = selectedIndex == index;
          return Expanded(
            child: GestureDetector(
              onTap: () => onChanged(index),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: isActive ? Colours.orangeF6B537 : Colors.transparent,
                  borderRadius: BorderRadius.circular(10.r),
                ),
                child: Text(
                  tabs[index],
                  style: TextStyle(
                    fontFamily: Fonts.semiBold,
                    fontSize: 14.sp,
                    color: isActive ? Colours.black0E0E0E : Colours.grey858585,
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}

class _ChatItem {
  final String name;
  final String lastMessage;
  final String time;
  final int unreadCount;
  final bool isNew;
  final bool isCompleted;

  _ChatItem({
    required this.name,
    required this.lastMessage,
    required this.time,
    required this.unreadCount,
    required this.isNew,
    required this.isCompleted,
  });
}
