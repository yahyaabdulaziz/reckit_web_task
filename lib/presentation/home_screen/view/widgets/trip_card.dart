import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../../../domain/entities/trip_entity.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/utils/date_formatter.dart';
import 'status_badge.dart';

class TripCardOverlay extends StatelessWidget {
  final TripEntity trip;
  final bool isMobile;

  const TripCardOverlay({
    super.key,
    required this.trip,
    this.isMobile = false,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: Container(
        height: isMobile ? 320 : 360,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.4),
              blurRadius: 10,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Stack(
          children: [
            // Background image
            Positioned.fill(
              child: CachedNetworkImage(
                imageUrl: trip.coverImage,
                fit: BoxFit.cover,
                placeholder: (context, url) =>
                    Container(color: AppColors.cardBackground),
                errorWidget: (context, url, error) => Container(
                  color: AppColors.cardBackground,
                  child: const Icon(Icons.error, color: AppColors.lightGrey),
                ),
              ),
            ),

            Positioned.fill(
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent,
                      Colors.transparent,
                      const Color(0xFF0E0E0E).withValues(alpha: 0.9),
                      const Color(0xFF0E0E0E),
                    ],
                    stops: const [0.0, 0.3, 0.6, 0.9],
                  ),
                ),
              ),
            ),
            Positioned(
              top: 12,
              right: 12,
              child: Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: const Color(0xFF5C5C5C).withOpacity(0.8),
                  shape: BoxShape.circle,
                ),
                child: const Center(
                  child: Icon(Icons.more_horiz, color: Colors.white, size: 20),
                ),
              ),
            ),
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: Container(
                padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    StatusBadge(
                      status: trip.status,
                      showDropdown:
                          trip.status.toLowerCase() == 'pending approval' ||
                              trip.status.toLowerCase() == 'proposal sent',
                    ),
                    const SizedBox(height: 20),
                    Text(
                      trip.title,
                      style: const TextStyle(
                        color: AppColors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        fontFamily: 'Inter',
                        height: 1.3,
                        letterSpacing: -0.2,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Icon(
                          Icons.calendar_today_outlined,
                          size: 14,
                          color: AppColors.lightGrey.withOpacity(0.6),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          DateFormatter.formatDates(
                              trip.dates.start, trip.dates.end),
                          style: TextStyle(
                            color: AppColors.lightGrey.withOpacity(0.6),
                            fontSize: 13,
                            fontFamily: 'Inter',
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        _buildParticipants(trip.participants),
                        Flexible(
                          child: Text(
                            '${trip.unfinishedTasks} unfinished tasks',
                            style: TextStyle(
                              color: AppColors.lightGrey.withOpacity(0.6),
                              fontSize: 13,
                              fontFamily: 'Inter',
                              fontWeight: FontWeight.w400,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildParticipants(List<Participant> participants) {
    const double avatarSize = 28.0;
    const double overlap = 10.0;
    final int visibleCount = participants.length > 3 ? 3 : participants.length;
    final int remainingCount = participants.length - visibleCount;

    return SizedBox(
      height: avatarSize,
      width: avatarSize +
          (visibleCount - 1) * (avatarSize - overlap) +
          (remainingCount > 0 ? (avatarSize - overlap) : 0),
      child: Stack(
        children: [
          ...List.generate(visibleCount, (index) {
            return Positioned(
              left: index * (avatarSize - overlap),
              child: Container(
                width: avatarSize,
                height: avatarSize,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.black, width: 1.5),
                ),
                child: ClipOval(
                  child: CachedNetworkImage(
                    imageUrl: participants[index].avatarUrl,
                    fit: BoxFit.cover,
                    placeholder: (context, url) => Container(
                      color: AppColors.lightGrey.withOpacity(0.3),
                    ),
                    errorWidget: (context, url, error) => Container(
                      color: AppColors.lightGrey.withOpacity(0.3),
                      child: const Icon(
                        Icons.person,
                        color: AppColors.lightGrey,
                        size: 14,
                      ),
                    ),
                  ),
                ),
              ),
            );
          }),
          if (remainingCount > 0)
            Positioned(
              left: visibleCount * (avatarSize - overlap),
              child: Container(
                width: avatarSize,
                height: avatarSize,
                decoration: BoxDecoration(
                  color: AppColors.accent,
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.black, width: 1.5),
                ),
                child: Center(
                  child: Text(
                    '+$remainingCount',
                    style: const TextStyle(
                      color: AppColors.black,
                      fontSize: 9,
                      fontWeight: FontWeight.w700,
                      fontFamily: 'Inter',
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
