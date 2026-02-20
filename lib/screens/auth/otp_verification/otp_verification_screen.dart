import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../constants/app_strings.dart';
import '../../../constants/app_colors.dart';
import '../../../constants/app_text_styles.dart';
import '../../../components/primary_button.dart';
import 'otp_verification_controller.dart';

/// OTP Verification screen matching Figma: back + title, hint, 6 OTP boxes (54x54, 12r), Verify button (60h, 16r).
class OtpVerificationScreen extends GetView<OtpVerificationController> {
  const OtpVerificationScreen({super.key});

  /// Figma: #1E2A38 for title and Verify button background.
  static const Color _figmaDark = Color(0xFF1E2A38);

  /// Figma: #4F4F4F for hint text.
  static const Color _figmaHint = Color(0xFF4F4F4F);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundGrey,
      appBar: AppBar(
        backgroundColor: AppColors.backgroundGrey,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_rounded),
          onPressed: () => Get.back(),
          color: _figmaDark,
        ),
        centerTitle: false,
        title: Text(
          AppStrings.otpVerification.tr,
          style: AppTextStyles.displayLarge.copyWith(
            fontSize: 24,
            fontWeight: FontWeight.w600,
            color: _figmaDark,
          ),
        ),
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              padding: EdgeInsets.symmetric(
                horizontal: MediaQuery.of(context).size.width > 360 ? 24 : 16,
              ),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: constraints.maxHeight,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const SizedBox(height: 24),
                    Text(
                      AppStrings.otpSentHint.tr,
                      style: AppTextStyles.bodyMedium.copyWith(
                        fontSize: 18,
                        height: 1.53,
                        letterSpacing: 0.3,
                        wordSpacing: 0.3,
                        color: _figmaHint,
                      ),
                    ),
                    const SizedBox(height: 32),
                    Obx(
                      () => _OtpInput(
                        otp: controller.otp.value,
                        onChanged: controller.setOtp,
                        maxWidth: constraints.maxWidth -
                            (MediaQuery.of(context).size.width > 360 ? 48 : 32),
                      ),
                    ),
                    const SizedBox(height: 32),
                    SizedBox(
                      height: 60,
                      child: PrimaryButton(
                        title: AppStrings.verify.tr,
                        onPressed: controller.verify,
                        height: 60,
                        backgroundColor: _figmaDark,
                        foregroundColor: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 40),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _OtpInput extends StatefulWidget {
  final String otp;
  final ValueChanged<String> onChanged;
  final double maxWidth;

  const _OtpInput({
    required this.otp,
    required this.onChanged,
    required this.maxWidth,
  });

  @override
  State<_OtpInput> createState() => _OtpInputState();
}

class _OtpInputState extends State<_OtpInput> {
  late List<TextEditingController> _controllers;
  late List<FocusNode> _focusNodes;

  @override
  void initState() {
    super.initState();
    _controllers = List.generate(6, (_) => TextEditingController());
    _focusNodes = List.generate(6, (_) => FocusNode());
    _syncFromOtp();
  }

  void _syncFromOtp() {
    for (var i = 0; i < 6; i++) {
      final char = widget.otp.length > i ? widget.otp[i] : '';
      if (_controllers[i].text != char) {
        _controllers[i].text = char;
        _controllers[i].selection = TextSelection.collapsed(
          offset: char.length,
        );
      }
    }
  }

  @override
  void didUpdateWidget(_OtpInput oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.otp != widget.otp) _syncFromOtp();
  }

  @override
  void dispose() {
    for (final c in _controllers) {
      c.dispose();
    }
    for (final f in _focusNodes) {
      f.dispose();
    }
    super.dispose();
  }

  void _onChanged(int index, String value) {
    if (value.length > 1) {
      final digits = value.replaceAll(RegExp(r'\D'), '').split('');
      var i = index;
      for (final d in digits) {
        if (i < 6) {
          _controllers[i].text = d;
          _controllers[i].selection = TextSelection.collapsed(offset: 1);
          i++;
        }
      }
      if (i < 6) _focusNodes[i].requestFocus();
      _commit();
      return;
    }
    final digit = value.length == 1 ? value : '';
    _controllers[index].text = digit;
    _controllers[index].selection = TextSelection.collapsed(
      offset: digit.length,
    );
    if (digit.isEmpty && index > 0) {
      _focusNodes[index - 1].requestFocus();
    } else if (digit.isNotEmpty && index < 5) {
      _focusNodes[index + 1].requestFocus();
    }
    _commit();
  }

  void _commit() {
    final s = _controllers.map((c) => c.text).join();
    widget.onChanged(s);
  }

  /// Figma: 6 boxes 54x54, 12px radius, 13px gap; on small screens scale down to fit.
  @override
  Widget build(BuildContext context) {
    const gap = 13.0;
    const minBox = 40.0;
    const maxBox = 54.0;
    final available = widget.maxWidth;
    final boxSize = ((available - 5 * gap) / 6).clamp(minBox, maxBox);
    final actualGap = available > 0 ? (available - 6 * boxSize) / 5 : gap;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        for (var i = 0; i < 6; i++) ...[
          if (i > 0) SizedBox(width: actualGap.clamp(4.0, gap)),
          _buildBox(i, boxSize),
        ],
      ],
    );
  }

  Widget _buildBox(int index, double size) {
    return SizedBox(
      width: size,
      height: size,
      child: TextField(
        controller: _controllers[index],
        focusNode: _focusNodes[index],
        keyboardType: TextInputType.number,
        maxLength: 1,
        textAlign: TextAlign.center,
        style: AppTextStyles.titleMedium.copyWith(
          fontSize: (size * 0.4).clamp(16.0, 22.0),
        ),
        decoration: InputDecoration(
          counterText: '',
          contentPadding: EdgeInsets.zero,
          filled: true,
          fillColor: AppColors.backgroundWhite,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular((size * 0.22).clamp(8.0, 12.0)),
            borderSide: const BorderSide(color: AppColors.borderLight),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular((size * 0.22).clamp(8.0, 12.0)),
            borderSide: const BorderSide(color: AppColors.borderLight),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular((size * 0.22).clamp(8.0, 12.0)),
            borderSide: const BorderSide(
              color: AppColors.primaryBlue,
              width: 2,
            ),
          ),
        ),
        onChanged: (value) => _onChanged(index, value),
      ),
    );
  }
}
