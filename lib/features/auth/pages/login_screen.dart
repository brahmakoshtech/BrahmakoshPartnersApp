import 'package:brahmakoshpartners/core/const/assets.dart';
import 'package:brahmakoshpartners/core/const/colours.dart';
import 'package:brahmakoshpartners/core/const/fonts.dart';
import 'package:brahmakoshpartners/features/auth/components/custom_text_field.dart';
import 'package:brahmakoshpartners/features/auth/components/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  bool _obscurePassword = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _onLogin() async {
    if (_formKey.currentState!.validate()) {
      await Future.delayed(const Duration(milliseconds: 300));

      bool isRegistered = DateTime.now().second % 2 == 3;

      if (isRegistered) {
        context.go('/app');
      } else {
        context.go('/register');
      }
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
          bottom: false,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.w),
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: MediaQuery.of(context).size.height,
              ),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    60.h.verticalSpace,

                    const _AppLogo(),

                    32.h.verticalSpace,

                    Text(
                      'Welcome Back',
                      style: TextStyle(
                        fontFamily: Fonts.bold,
                        fontSize: 30.sp,
                        color: Colours.white,
                      ),
                    ),

                    8.h.verticalSpace,

                    Text(
                      'Login to start receiving live consultations',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontFamily: Fonts.regular,
                        fontSize: 14.sp,
                        color: Colours.grey75879A,
                      ),
                    ),

                    40.h.verticalSpace,

                    Form(
                      key: _formKey,
                      child: Column(
                        children: [
                          CustomTextField(
                            controller: _emailController,
                            hint: 'Email address',
                            keyboardType: TextInputType.emailAddress,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Email is required';
                              }
                              if (!value.contains('@')) {
                                return 'Enter a valid email';
                              }
                              return null;
                            },
                          ),

                          16.h.verticalSpace,

                          CustomTextField(
                            controller: _passwordController,
                            hint: 'Password',
                            obscureText: _obscurePassword,
                            suffix: IconButton(
                              onPressed: () {
                                setState(() {
                                  _obscurePassword = !_obscurePassword;
                                });
                              },
                              icon: Icon(
                                _obscurePassword
                                    ? Icons.visibility_off
                                    : Icons.visibility,
                                color: Colours.grey667993,
                                size: 20.sp,
                              ),
                            ),
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Password is required';
                              }
                              if (value.length < 6) {
                                return 'Minimum 6 characters required';
                              }
                              return null;
                            },
                          ),

                          28.h.verticalSpace,

                          PrimaryButton(text: 'Login', onTap: _onLogin),
                        ],
                      ),
                    ),

                    24.h.verticalSpace,

                    _DividerWithText(text: 'OR'),

                    24.h.verticalSpace,

                    _GoogleLoginButton(
                      onTap: () {
                        // TODO: Google sign-in
                      },
                    ),

                    40.h.verticalSpace,

                    Text(
                      'By continuing, you agree to our Terms & Privacy Policy',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontFamily: Fonts.light,
                        fontSize: 12.sp,
                        color: Colours.grey667993,
                      ),
                    ),

                    24.h.verticalSpace,
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _GoogleLoginButton extends StatelessWidget {
  final VoidCallback onTap;

  const _GoogleLoginButton({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 54.h,
      child: OutlinedButton(
        onPressed: onTap,
        style: OutlinedButton.styleFrom(
          side: BorderSide(color: Colours.blue151E30),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.r),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(Assets.icGoogleLogo),
            12.w.horizontalSpace,
            Text(
              'Continue with Google',
              style: TextStyle(
                fontFamily: Fonts.medium,
                fontSize: 16.sp,
                color: Colours.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AppLogo extends StatelessWidget {
  const _AppLogo();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 110.w,
      width: 110.w,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: const LinearGradient(
          colors: [Colours.orangeF6B537, Colours.orangeD29F22],
        ),
      ),
      alignment: Alignment.center,
      child: Text(
        'B',
        style: TextStyle(
          fontFamily: Fonts.bold,
          fontSize: 44.sp,
          color: Colours.black0F1729,
        ),
      ),
    );
  }
}

class _DividerWithText extends StatelessWidget {
  final String text;

  const _DividerWithText({required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: Divider(color: Colours.blue151E30, thickness: 1)),

        12.w.horizontalSpace,

        Text(
          text,
          style: TextStyle(
            fontFamily: Fonts.medium,
            fontSize: 12.sp,
            color: Colours.grey667993,
          ),
        ),

        12.w.horizontalSpace,

        Expanded(child: Divider(color: Colours.blue151E30, thickness: 1)),
      ],
    );
  }
}
