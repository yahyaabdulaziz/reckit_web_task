import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../core/constants/app_colors.dart';

class DesktopHeader extends StatelessWidget {
  const DesktopHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.black,
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Row(
              children: [
                SvgPicture.asset(
                  'assets/icons/logo_icon.svg',
                  width: 82,
                  height: 40,
                  semanticsLabel: 'My SVG Image',
                ),
                const Spacer(),
                const SizedBox(width: 60),
                _buildNavItem('Items', isActive: true),
                _buildNavItem('Pricing'),
                _buildNavItem('Info'),
                _buildNavItem('Tasks'),
                _buildNavItem('Analytics'),
              ],
            ),
          ),
          const SizedBox(width: 12),
          IntrinsicHeight(
            child: Row(
              children: [
                SvgPicture.asset(
                  'assets/icons/settings.svg',
                  width: 24,
                  height: 24,
                  semanticsLabel: 'My SVG Image',
                ),
                const SizedBox(width: 12),
                SvgPicture.asset(
                  'assets/icons/alarm.svg',
                  width: 24,
                  height: 24,
                  semanticsLabel: 'My SVG Image',
                ),
                const SizedBox(width: 12),
                VerticalDivider(
                  color: Color(0xff484848),
                  width: 22,
                  thickness: 1,
                ),
                const SizedBox(width: 12),
                Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                      ),
                      child: ClipOval(
                        child: Image.asset(
                          'assets/icons/person.jpg',
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              color: AppColors.accent,
                              child: const Icon(
                                Icons.person,
                                color: AppColors.black,
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    const Text(
                      'John Doe',
                      style: TextStyle(
                        color: AppColors.white,
                        fontSize: 14,
                        fontFamily: 'Inter',
                      ),
                    ),
                    const SizedBox(width: 4),
                    const Icon(
                      Icons.keyboard_arrow_down,
                      color: AppColors.white,
                      size: 20,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNavItem(String text, {bool isActive = false}) {
    return GestureDetector(
      onTap: () {},
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              text,
              style: TextStyle(
                color: isActive
                    ? AppColors.white
                    : AppColors.notActive,
                fontSize: 14,
                fontWeight: isActive ? FontWeight.w600 : FontWeight.normal,
                fontFamily: 'Inter',
              ),
            ),
            if (isActive) ...[
              const SizedBox(height: 8),
              Container(
                height: 2,
                width: text.length * 8.0,
                color: AppColors.accent,
              ),
            ] else ...[
              const SizedBox(height: 10),
            ],
          ],
        ),
      ),
    );
  }
}
