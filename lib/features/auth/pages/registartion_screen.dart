import 'package:brahmakoshpartners/core/const/colours.dart';
import 'package:brahmakoshpartners/core/const/fonts.dart';
import 'package:brahmakoshpartners/core/const/routes.dart';
import 'package:brahmakoshpartners/features/auth/components/custom_text_field.dart';
import 'package:brahmakoshpartners/features/auth/components/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key});

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _experienceController = TextEditingController();
  final _bioController = TextEditingController();

  String? _selectedExpertise;
  final List<String> _expertiseList = [
    'Astrology',
    'Vastu',
    'Numerology',
    'Face Reading',
    'Career Guidance',
    'Marriage Guidance',
  ];

  bool _chat = true;
  bool _audio = false;
  bool _video = false;

  void _submit() {
    if (!_formKey.currentState!.validate()) return;

    if (_selectedExpertise == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select your expertise')),
      );
      return;
    }

    if (!_chat && !_audio && !_video) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Select at least one consultation mode')),
      );
      return;
    }

    // TODO: API call → register expert
    // On success:
    goRouter.go('/app');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: Colours.appBackgroundGradient,
        ),
        child: SafeArea(
          bottom: false,
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 24.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                24.h.verticalSpace,

                Text(
                  'Complete Your Profile',
                  style: TextStyle(
                    fontFamily: Fonts.bold,
                    fontSize: 26.sp,
                    color: Colours.white,
                  ),
                ),

                8.h.verticalSpace,

                Text(
                  'Tell us about your expertise to start receiving consultations',
                  style: TextStyle(
                    fontFamily: Fonts.regular,
                    fontSize: 14.sp,
                    color: Colours.grey75879A,
                  ),
                ),

                32.h.verticalSpace,

                Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      CustomTextField(
                        controller: _nameController,
                        hint: 'Full name',
                        validator: (v) =>
                            v == null || v.isEmpty ? 'Name is required' : null,
                      ),

                      16.h.verticalSpace,

                      CustomTextField(
                        controller: _phoneController,
                        hint: 'Phone number',
                        keyboardType: TextInputType.phone,
                        validator: (v) =>
                            v == null || v.length < 10 ? 'Invalid phone' : null,
                      ),

                      16.h.verticalSpace,

                      _DropdownField(
                        value: _selectedExpertise,
                        hint: 'Primary expertise',
                        items: _expertiseList,
                        onChanged: (v) =>
                            setState(() => _selectedExpertise = v),
                      ),

                      16.h.verticalSpace,

                      CustomTextField(
                        controller: _experienceController,
                        hint: 'Years of experience',
                        keyboardType: TextInputType.number,
                        validator: (v) =>
                            v == null || v.isEmpty ? 'Required' : null,
                      ),

                      16.h.verticalSpace,

                      CustomTextField(
                        controller: _bioController,
                        hint: 'Short bio (about you)',
                        // maxLines: 4,
                        validator: (v) =>
                            v == null || v.length < 20
                                ? 'Minimum 20 characters'
                                : null,
                      ),

                      24.h.verticalSpace,

                      _SectionTitle(text: 'Consultation Modes'),

                      12.h.verticalSpace,

                      _ToggleRow(
                        label: 'Chat',
                        value: _chat,
                        onChanged: (v) => setState(() => _chat = v),
                      ),
                      _ToggleRow(
                        label: 'Audio',
                        value: _audio,
                        onChanged: (v) => setState(() => _audio = v),
                      ),
                      _ToggleRow(
                        label: 'Video',
                        value: _video,
                        onChanged: (v) => setState(() => _video = v),
                      ),

                      32.h.verticalSpace,

                      PrimaryButton(
                        text: 'Complete Registration',
                        onTap: _submit,
                      ),

                      24.h.verticalSpace,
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
class _DropdownField extends StatelessWidget {
  final String? value;
  final String hint;
  final List<String> items;
  final ValueChanged<String?> onChanged;

  const _DropdownField({
    required this.value,
    required this.hint,
    required this.items,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      value: value,
      dropdownColor: Colours.blue020617,
      decoration: InputDecoration(
        filled: true,
        fillColor: Colours.blue020617,
        hintText: hint,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.r),
        ),
      ),
      items: items
          .map(
            (e) => DropdownMenuItem(
              value: e,
              child: Text(
                e,
                style: TextStyle(
                  fontFamily: Fonts.medium,
                  fontSize: 14.sp,
                  color: Colours.white,
                ),
              ),
            ),
          )
          .toList(),
      onChanged: onChanged,
    );
  }
}
class _SectionTitle extends StatelessWidget {
  final String text;
  const _SectionTitle({required this.text});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        fontFamily: Fonts.semiBold,
        fontSize: 16.sp,
        color: Colours.white,
      ),
    );
  }
}
class _ToggleRow extends StatelessWidget {
  final String label;
  final bool value;
  final ValueChanged<bool> onChanged;

  const _ToggleRow({
    required this.label,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 8.h),
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      decoration: BoxDecoration(
        color: Colours.blue020617,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: Colours.blue151E30),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontFamily: Fonts.medium,
              fontSize: 14.sp,
              color: Colours.white,
            ),
          ),

          Switch(
            value: value,
            onChanged: onChanged,
            activeColor: Colours.orangeFF9F07,
            inactiveThumbColor: Colours.grey667993,
            inactiveTrackColor: Colours.blue151E30,
          ),
        ],
      ),
    );
  }
}
