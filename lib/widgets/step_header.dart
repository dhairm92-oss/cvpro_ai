import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';

class StepHeader extends StatelessWidget {
  final int currentStep;
  final String title;
  final VoidCallback? onSave;

  const StepHeader({super.key, required this.currentStep, required this.title, this.onSave});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            IconButton(
              icon: const Icon(Icons.arrow_back_ios_new_rounded, color: AppTheme.textWhite, size: 20),
              onPressed: () => Navigator.pop(context),
            ),
            Expanded(
              child: Text(title, textAlign: TextAlign.center,
                style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w600, color: AppTheme.textWhite)),
            ),
            TextButton(
              onPressed: onSave,
              child: Text('Save', style: GoogleFonts.poppins(color: AppTheme.accent, fontWeight: FontWeight.w600)),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          children: List.generate(4, (i) {
            final isActive = i + 1 == currentStep;
            final isDone = i + 1 < currentStep;
            return Expanded(
              child: Container(
                margin: EdgeInsets.only(right: i < 3 ? 8 : 0),
                child: Row(children: [
                  Expanded(
                    child: Container(
                      height: 3,
                      decoration: BoxDecoration(
                        color: (isActive || isDone) ? AppTheme.primary : AppTheme.border,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                  const SizedBox(width: 6),
                  Container(
                    width: 28, height: 28,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: (isActive || isDone) ? AppTheme.primary : AppTheme.border,
                    ),
                    child: Center(
                      child: isDone
                        ? const Icon(Icons.check, color: Colors.white, size: 14)
                        : Text('${i + 1}', style: GoogleFonts.poppins(
                            fontSize: 12, fontWeight: FontWeight.w600,
                            color: isActive ? Colors.white : AppTheme.textMuted)),
                    ),
                  ),
                ]),
              ),
            );
          }),
        ),
      ],
    );
  }
}
