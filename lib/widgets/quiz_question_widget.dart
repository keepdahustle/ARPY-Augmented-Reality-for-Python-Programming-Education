import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../utils/app_colors.dart';

class QuizQuestionWidget extends StatelessWidget {
  final String option;
  final int index;
  final bool isSelected;
  final bool showResult;
  final bool isCorrect;
  final VoidCallback? onTap;

  const QuizQuestionWidget({
    super.key,
    required this.option,
    required this.index,
    required this.isSelected,
    required this.showResult,
    required this.isCorrect,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    Color borderColor = Colors.grey[300]!;
    Color backgroundColor = Colors.white;
    IconData? icon;

    if (showResult) {
      if (isSelected && isCorrect) {
        borderColor = Colors.green;
        backgroundColor = Colors.green.withOpacity(0.1);
        icon = Icons.check_circle;
      } else if (isSelected && !isCorrect) {
        borderColor = Colors.red;
        backgroundColor = Colors.red.withOpacity(0.1);
        icon = Icons.cancel;
      } else if (!isSelected && isCorrect) {
        borderColor = Colors.green;
        backgroundColor = Colors.green.withOpacity(0.05);
        icon = Icons.check_circle_outline;
      }
    } else if (isSelected) {
      borderColor = AppColors.secondaryLightBlue;
      backgroundColor = AppColors.secondaryLightBlue.withOpacity(0.1);
    }

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: backgroundColor,
          border: Border.all(color: borderColor, width: 2),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isSelected ? AppColors.secondaryLightBlue : Colors.grey[400]!,
                  width: 2,
                ),
                color: isSelected ? AppColors.secondaryLightBlue : Colors.transparent,
              ),
              child: isSelected
                  ? const Icon(
                      Icons.circle,
                      size: 12,
                      color: Colors.white,
                    )
                  : null,
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                option,
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  color: AppColors.primaryDarkBlue,
                ),
              ),
            ),
            if (showResult && icon != null) ...[
              const SizedBox(width: 8),
              Icon(
                icon,
                color: isCorrect ? Colors.green : Colors.red,
                size: 24,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
