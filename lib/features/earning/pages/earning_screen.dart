import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:brahmakoshpartners/core/const/colours.dart';
import 'package:brahmakoshpartners/core/const/fonts.dart';

class EarningScreen extends StatelessWidget {
  const EarningScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(gradient: Colours.appBackgroundGradient),
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  24.verticalSpace,

                  /// TITLE
                  Text(
                    'Earnings',
                    style: TextStyle(
                      fontSize: 24.sp,
                      fontFamily: Fonts.bold,
                      color: Colours.white,
                    ),
                  ),

                  40.verticalSpace,

                  /// TOTAL LIFETIME CARD
                  _LifetimeEarningsCard(),

                  16.verticalSpace,

                  /// WALLET BALANCE
                  _WalletBalanceCard(),

                  20.verticalSpace,

                  /// TODAY + MONTH
                  Row(
                    children: [
                      Expanded(
                        child: _MiniStatCard(title: 'Today', value: '₹2,450'),
                      ),
                      16.horizontalSpace,
                      Expanded(
                        child: _MiniStatCard(
                          title: 'This Month',
                          value: '₹45,000',
                        ),
                      ),
                    ],
                  ),

                  24.verticalSpace,

                  /// SOURCE BREAKDOWN
                  _SourceBreakdown(),

                  32.verticalSpace,

                  /// RECENT TRANSACTIONS
                  Text(
                    'Recent Transactions',
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontFamily: Fonts.medium,
                      color: Colours.whiteCAD0CD,
                    ),
                  ),

                  16.verticalSpace,

                  _TransactionTile(
                    title: 'Payout To Bank',
                    subtitle: '20 Oct processed',
                    amount: '-₹10,000',
                    isPositive: false,
                  ),

                  12.verticalSpace,

                  _TransactionTile(
                    title: 'Consultation Earnings',
                    subtitle: 'Today · pending',
                    amount: '+₹2,450',
                    isPositive: true,
                  ),

                  40.verticalSpace,
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _LifetimeEarningsCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20.r),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [const Color(0xFF2A2E8A), const Color(0xFF1B1F6A)],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Total Lifetime Earnings',
            style: TextStyle(
              fontSize: 14.sp,
              fontFamily: Fonts.bold,
              color: Colours.white,
            ),
          ),
          8.verticalSpace,
          Text(
            '₹1,250,000',
            style: TextStyle(
              fontSize: 28.sp,
              fontFamily: Fonts.bold,
              color: Colours.whiteF0F3F1,
            ),
          ),
          8.verticalSpace,
          Container(
            padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
            decoration: BoxDecoration(
              color: Colours.green26B100.withOpacity(0.15),
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Text(
              '+12% from last month',
              style: TextStyle(
                fontSize: 12.sp,
                color: Colours.green2CB780.withOpacity(0.60),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _WalletBalanceCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: Colours.orangeEB900B,
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'My Wallet Balance',
            style: TextStyle(
              fontSize: 14.sp,
              fontFamily: Fonts.bold,
              color: Colours.black1A1A1A,
            ),
          ),
          8.verticalSpace,
          Text(
            '₹12,450',
            style: TextStyle(
              fontSize: 28.sp,
              fontFamily: Fonts.bold,
              color: Colours.black1A1A1A,
            ),
          ),
        ],
      ),
    );
  }
}

class _MiniStatCard extends StatelessWidget {
  final String title;
  final String value;

  const _MiniStatCard({required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        gradient: Colours.cardGradient,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: Colours.blue262930),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 14.sp,
              color: Colours.white,
              fontFamily: Fonts.bold,
            ),
          ),
          8.verticalSpace,
          Text(
            value,
            style: TextStyle(
              fontSize: 22.sp,
              fontFamily: Fonts.bold,
              color: Colours.white,
            ),
          ),
        ],
      ),
    );
  }
}

class _SourceBreakdown extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        gradient: Colours.cardGradient,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: Colours.blue1D283A),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Source Breakdown',
            style: TextStyle(
              fontSize: 14.sp,
              fontFamily: Fonts.bold,
              color: Colours.white,
            ),
          ),
          20.verticalSpace,
          _ProgressRow(label: 'Chat', value: 0.5),
          14.verticalSpace,
          _ProgressRow(label: 'Audio', value: 0.3),
          14.verticalSpace,
          _ProgressRow(label: 'Video', value: 0.2),
        ],
      ),
    );
  }
}

class _ProgressRow extends StatelessWidget {
  final String label;
  final double value;

  const _ProgressRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              label,
              style: TextStyle(
                fontSize: 14.sp,
                color: Colours.white,
                fontFamily: Fonts.regular,
              ),
            ),
            Text(
              '${(value * 100).toInt()}%',
              style: TextStyle(
                fontSize: 14.sp,
                color: Colours.white,
                fontFamily: Fonts.regular,
              ),
            ),
          ],
        ),
        8.verticalSpace,
        ClipRRect(
          borderRadius: BorderRadius.circular(6.r),
          child: LinearProgressIndicator(
            value: value,
            minHeight: 6.h,
            backgroundColor: Colours.blue1D283A,
            valueColor: AlwaysStoppedAnimation<Color>(Colours.orangeEB900B),
          ),
        ),
      ],
    );
  }
}

class _TransactionTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final String amount;
  final bool isPositive;

  const _TransactionTile({
    required this.title,
    required this.subtitle,
    required this.amount,
    required this.isPositive,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colours.blue0F172A,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: Colours.blue1D283A),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 12.sp,
                    fontFamily: Fonts.bold,
                    color: Colours.white,
                  ),
                ),
                4.verticalSpace,
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 10.sp,
                    fontFamily: Fonts.regular,
                    color: Colours.grey485A6E,
                  ),
                ),
              ],
            ),
          ),
          Text(
            amount,
            style: TextStyle(
              fontSize: 16.sp,
              fontFamily: Fonts.bold,
              color: isPositive ? Colours.green2AB581 : Colours.grey75879A,
            ),
          ),
        ],
      ),
    );
  }
}
