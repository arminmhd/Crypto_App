import 'package:crypto_app/core/constants/app_colors.dart';
import 'package:crypto_app/core/utils/responsive.dart';
import 'package:flutter/material.dart';
import '../../../../../core/enum/time_frame.dart';
import '../../../../../core/extension/time_frame_extention.dart';

class TimeFrameSelector extends StatelessWidget {
  final TimeFrame selected;
  final ValueChanged<TimeFrame> onChanged;

  const TimeFrameSelector({
    super.key,
    required this.selected,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: TimeFrame.values.map((tf) {
        final isSelected = tf == selected;

        return Padding(
          padding: EdgeInsets.symmetric(horizontal: 5.w(context)),
          child: InkWell(
            borderRadius: BorderRadius.circular(20),
            onTap: () => onChanged(tf),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              curve: Curves.easeOut,
              padding: EdgeInsets.symmetric(
                horizontal: 10.w(context),
                vertical: 6.h(context),
              ),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: isSelected
                      ? AppColors.primary
                      : Colors.white.withValues(alpha: 0.08),
                ),
              ),
              child: Text(
                tf.label,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: isSelected ? Colors.white : const Color(0xff94A3B8),
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}
