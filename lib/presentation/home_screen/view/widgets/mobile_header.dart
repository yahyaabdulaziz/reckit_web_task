import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../core/constants/app_colors.dart';

class MobileHeader extends StatelessWidget {
  const MobileHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.black,
      child: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    '9:41',
                    style: TextStyle(
                      color: AppColors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      fontFamily: 'Inter',
                    ),
                  ),
                  Row(
                    children: [
                      Icon(Icons.signal_cellular_4_bar,
                          color: AppColors.white, size: 16),
                      const SizedBox(width: 4),
                      Icon(Icons.wifi, color: AppColors.white, size: 16),
                      const SizedBox(width: 4),
                      Icon(Icons.battery_full,
                          color: AppColors.white, size: 16),
                    ],
                  ),
                ],
              ),
            ),
            // App bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    icon: const Icon(Icons.menu, color: AppColors.white),
                    onPressed: () {},
                  ),
                  SvgPicture.asset(
                    'assets/icons/logo_icon.svg',
                    width: 82,
                    height: 40,
                    semanticsLabel: 'My SVG Image',
                  ),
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
                        Container(
                          width: 32,
                          height: 32,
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
                                    size: 18,
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
