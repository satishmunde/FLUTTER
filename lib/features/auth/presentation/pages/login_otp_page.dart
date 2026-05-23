import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:template/core/extensions/context_extensions.dart';
import 'package:template/core/localization/app_localizations.dart';
import 'package:template/features/auth/presentation/controllers/auth_controller.dart';

class LoginOtpPage extends ConsumerStatefulWidget {
  const LoginOtpPage({super.key});

  @override
  ConsumerState<LoginOtpPage> createState() => _LoginOtpPageState();
}

class _LoginOtpPageState extends ConsumerState<LoginOtpPage> {
  final _phoneController = TextEditingController();
  final List<TextEditingController> _otpControllers = List.generate(
    6,
    (_) => TextEditingController(),
  );
  final List<FocusNode> _focusNodes = List.generate(6, (_) => FocusNode());

  bool _otpSent = false;
  bool _isLoading = false;

  void _requestOtp() async {
    final phone = _phoneController.text.trim();
    if (phone.isEmpty || phone.length < 8) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a valid phone number.')),
      );
      return;
    }

    setState(() => _isLoading = true);
    await Future.delayed(const Duration(milliseconds: 1500));
    setState(() {
      _isLoading = false;
      _otpSent = true;
    });

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('OTP code sent successfully! Use code 123456.'),
          backgroundColor: context.colors.secondary,
        ),
      );
    }
  }

  void _verifyOtp() async {
    final otp = _otpControllers.map((c) => c.text).join();
    if (otp.length < 6) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter the complete 6-digit OTP.')),
      );
      return;
    }

    setState(() => _isLoading = true);
    await Future.delayed(const Duration(milliseconds: 1500));
    setState(() => _isLoading = false);

    if (otp == '123456' || otp == '000000') {
      // Mock log in session
      ref
          .read(authControllerProvider.notifier)
          .mockLogin(
            email: 'eve.holt@reqres.in',
            name: 'Satish OTP User',
          );
    } else {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text('Invalid OTP code. Please enter 123456.'),
            backgroundColor: context.colors.error,
          ),
        );
      }
    }
  }

  @override
  void dispose() {
    _phoneController.dispose();
    for (var c in _otpControllers) {
      c.dispose();
    }
    for (var f in _focusNodes) {
      f.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(context.tr('login_with_otp')),
        elevation: 0,
        backgroundColor: Colors.transparent,
        foregroundColor: context.colors.onSurface,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: context.paddingAllMedium,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 450),
            child: Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(24),
                side: BorderSide(color: context.colors.outlineVariant),
              ),
              elevation: 0,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24.0,
                  vertical: 32.0,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Brand Icon
                    CircleAvatar(
                      radius: 36,
                      backgroundColor: context.colors.primary.withOpacity(0.08),
                      child: Icon(
                        _otpSent
                            ? Icons.mark_email_read_outlined
                            : Icons.phone_android_rounded,
                        size: 36,
                        color: context.colors.primary,
                      ),
                    ).animate().scale(
                      duration: 450.ms,
                      curve: Curves.elasticOut,
                    ),

                    context.heightBoxLarge,

                    Text(
                      _otpSent
                          ? context.tr('otp_code')
                          : context.tr('mobile_number'),
                      textAlign: TextAlign.center,
                      style: context.textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    context.heightBoxSmall,
                    Text(
                      _otpSent
                          ? 'Enter the 6-digit verification code sent to your phone'
                          : context.tr('enter_mobile'),
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: context.colors.onSurface.withOpacity(0.5),
                        fontSize: 13,
                      ),
                    ),

                    const SizedBox(height: 32),

                    if (!_otpSent) ...[
                      // Mobile Input
                      TextField(
                        controller: _phoneController,
                        keyboardType: TextInputType.phone,
                        decoration: InputDecoration(
                          prefixIcon: const Icon(Icons.phone_rounded),
                          hintText: '+1 555-0199',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          labelText: context.tr('mobile_number'),
                        ),
                      ),
                      const SizedBox(height: 24),

                      // Submit phone
                      ElevatedButton(
                        onPressed: _isLoading ? null : _requestOtp,
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          backgroundColor: context.colors.primary,
                          foregroundColor: context.colors.onPrimary,
                          elevation: 0,
                        ),
                        child: _isLoading
                            ? const SizedBox(
                                height: 20,
                                width: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: Colors.white,
                                ),
                              )
                            : Text(
                                context.tr('request_otp'),
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 15,
                                ),
                              ),
                      ),
                    ] else ...[
                      // OTP Inputs
                      Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: List.generate(6, (index) {
                              return SizedBox(
                                width: 48,
                                child: TextField(
                                  controller: _otpControllers[index],
                                  focusNode: _focusNodes[index],
                                  keyboardType: TextInputType.number,
                                  textAlign: TextAlign.center,
                                  maxLength: 1,
                                  style: const TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                  ),
                                  decoration: InputDecoration(
                                    counterText: '',
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    contentPadding: const EdgeInsets.symmetric(
                                      vertical: 12,
                                    ),
                                  ),
                                  onChanged: (value) {
                                    if (value.isNotEmpty && index < 5) {
                                      _focusNodes[index + 1].requestFocus();
                                    } else if (value.isEmpty && index > 0) {
                                      _focusNodes[index - 1].requestFocus();
                                    }
                                  },
                                ),
                              );
                            }),
                          )
                          .animate()
                          .fade(duration: 400.ms)
                          .slideX(begin: 0.1, end: 0),

                      const SizedBox(height: 32),

                      // Verify OTP Button
                      ElevatedButton(
                        onPressed: _isLoading ? null : _verifyOtp,
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          backgroundColor: context.colors.primary,
                          foregroundColor: Colors.white,
                        ),
                        child: _isLoading
                            ? const SizedBox(
                                height: 20,
                                width: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: Colors.white,
                                ),
                              )
                            : Text(
                                context.tr('verify_otp'),
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 15,
                                ),
                              ),
                      ),

                      const SizedBox(height: 16),

                      // Go Back Button
                      TextButton(
                        onPressed: () => setState(() => _otpSent = false),
                        child: const Text('Change Phone Number'),
                      ),
                    ],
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
