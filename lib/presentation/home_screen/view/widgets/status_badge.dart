import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';

class StatusBadge extends StatelessWidget {
  final String status;
  final bool showDropdown;

  const StatusBadge({
    super.key,
    required this.status,
    this.showDropdown = false,
  });

  @override
  Widget build(BuildContext context) {
    Color backgroundColor;
    Color textColor;
    Color borderColor;

    switch (status.toLowerCase()) {
      case 'pending approval':
        textColor = AppColors.white;
        borderColor = AppColors.pendingApprovalBorder;
        break;
      case 'proposal sent':
        textColor = AppColors.proposalSentText;
        borderColor = AppColors.proposalSentText.withValues(alpha: 0.3);
        break;
      case 'ready for travel':
        textColor = AppColors.readyForTravelText;
        borderColor = AppColors.readyForTravelBg;
        break;
      default:
        backgroundColor = AppColors.pendingApprovalBg;
        textColor = AppColors.white;
        borderColor = AppColors.pendingApprovalBorder;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: borderColor,
          width: 1,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            status,
            style: TextStyle(
              color: textColor,
              fontSize: 12,
              fontWeight: FontWeight.w500,
              fontFamily: 'Inter',
            ),
          ),
          if (showDropdown) ...[
            const SizedBox(width: 4),
            Icon(
              Icons.keyboard_arrow_down,
              color: textColor,
              size: 16,
            ),
          ],
        ],
      ),
    );
  }
}

