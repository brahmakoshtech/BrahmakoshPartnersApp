import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:brahmakoshpartners/core/const/colours.dart';
import 'package:brahmakoshpartners/core/const/fonts.dart';

class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final dummyChat = [
      {'text': 'Hello Acharya ji 🙏', 'isMe': false},
      {'text': 'Namaste, how can I help you?', 'isMe': true},
      {'text': 'I want guidance about my career.', 'isMe': false},
      {'text': 'Sure, tell me your age and profession.', 'isMe': true},
      {'text': 'I am 27, working in IT.', 'isMe': false},
    ];

    return Scaffold(
      backgroundColor: Colours.blue020617,
      appBar: AppBar(
        backgroundColor: Colours.blue020617,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colours.white),
          onPressed: () => Navigator.pop(context),
        ),
        titleSpacing: 0,
        title: Row(
          children: [
            /// PROFILE PIC
            Container(
              height: 36.w,
              width: 36.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: const LinearGradient(
                  colors: [Colours.orangeF6B537, Colours.orangeD29F22],
                ),
              ),
              alignment: Alignment.center,
              child: Text(
                'R',
                style: TextStyle(
                  fontFamily: Fonts.bold,
                  fontSize: 16.sp,
                  color: Colours.black0F1729,
                ),
              ),
            ),

            10.w.horizontalSpace,

            /// NAME
            Text(
              'Rahul Sharma',
              style: TextStyle(
                fontFamily: Fonts.semiBold,
                fontSize: 16.sp,
                color: Colours.white,
              ),
            ),
          ],
        ),

        /// RIGHT: EARNING + RATE
        actions: [
          Padding(
            padding: EdgeInsets.only(right: 12.w),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  '+₹250',
                  style: TextStyle(
                    fontFamily: Fonts.bold,
                    fontSize: 14.sp,
                    color: Colours.orangeFF9F07,
                  ),
                ),
                Text(
                  '₹50 / min',
                  style: TextStyle(
                    fontFamily: Fonts.regular,
                    fontSize: 11.sp,
                    color: Colours.grey75879A,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),

      body: Column(
        children: [
          /// CHAT LIST
          Expanded(
            child: ListView.builder(
              reverse: true,
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
              itemCount: dummyChat.length,
              itemBuilder: (context, index) {
                final item =
                    dummyChat[dummyChat.length - 1 - index];

                return _ChatBubble(
                  text: item['text'] as String,
                  isMe: item['isMe'] as bool,
                );
              },
            ),
          ),

          /// INPUT BAR
          Padding(
            padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 16.h),
            child: Container(
              padding: EdgeInsets.only(left: 16.w),
              decoration: BoxDecoration(
                color: Colours.blue1D283A,
                borderRadius: BorderRadius.circular(28.r),
                border: Border.all(color: Colours.blue151E30),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      maxLines: null,
                      style: TextStyle(
                        fontFamily: Fonts.regular,
                        fontSize: 14.sp,
                        color: Colours.white,
                      ),
                      decoration: InputDecoration(
                        hintText: 'Type your message...',
                        hintStyle: TextStyle(
                          color: Colours.grey75879A,
                          fontSize: 14.sp,
                        ),
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                  Container(
                    margin: EdgeInsets.all(6.w),
                    height: 42.w,
                    width: 42.w,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colours.orangeFF9F07,
                    ),
                    child: Icon(
                      Icons.send_rounded,
                      color: Colours.black0F1729,
                      size: 20.sp,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
class _ChatBubble extends StatelessWidget {
  final String text;
  final bool isMe;

  const _ChatBubble({
    required this.text,
    required this.isMe,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.72,
        ),
        margin: EdgeInsets.only(
          bottom: 12.h,
          left: isMe ? 48.w : 0,
          right: isMe ? 0 : 48.w,
        ),
        padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.h),
        decoration: BoxDecoration(
          color: isMe
              ? Colours.orangeFF9F07
              : Colours.blue1D283A,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(16.r),
            topRight: Radius.circular(16.r),
            bottomLeft:
                isMe ? Radius.circular(16.r) : Radius.circular(4.r),
            bottomRight:
                isMe ? Radius.circular(4.r) : Radius.circular(16.r),
          ),
        ),
        child: Text(
          text,
          style: TextStyle(
            fontFamily: Fonts.regular,
            fontSize: 14.sp,
            color: isMe
                ? Colours.black0F1729
                : Colours.white,
          ),
        ),
      ),
    );
  }
}
