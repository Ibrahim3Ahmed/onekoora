import 'package:flutter/material.dart';

class UpcomingMatchCard extends StatelessWidget {
  final String homeTeam;
  final String awayTeam;
  final String time;
  final String timeLabel;
  final String homeLogoUrl;
  final String awayLogoUrl;

  const UpcomingMatchCard({
    super.key,
    required this.homeTeam,
    required this.awayTeam,
    required this.time,
    required this.timeLabel,
    required this.homeLogoUrl,
    required this.awayLogoUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF192233),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFF1E293B)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          // Time section
          Container(
            padding: const EdgeInsets.only(right: 16),
            decoration: const BoxDecoration(
              border: Border(
                right: BorderSide(color: Color(0xFF1E293B), width: 1),
              ),
            ),
            child: Column(
              children: [
                Text(
                  time,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                Text(
                  timeLabel,
                  style: const TextStyle(
                    fontSize: 11,
                    color: Color(0xFF92A4C9),
                  ),
                ),
              ],
            ),
          ),
          
          // Teams section
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: [
                  _buildTeamRow(homeTeam, homeLogoUrl),
                  const SizedBox(height: 8),
                  _buildTeamRow(awayTeam, awayLogoUrl),
                ],
              ),
            ),
          ),
          
          // Notification button
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: const Color(0xFF232F48),
              shape: BoxShape.circle,
            ),
            child: IconButton(
              onPressed: () {},
              padding: EdgeInsets.zero,
              icon: const Icon(
                Icons.notifications_active,
                color: Color(0xFF92A4C9),
                size: 20,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTeamRow(String teamName, String logoUrl) {
    return Row(
      children: [
        Image.network(
          logoUrl,
          width: 24,
          height: 24,
          fit: BoxFit.contain,
          errorBuilder: (_, __, ___) => const Icon(
            Icons.sports_soccer,
            size: 24,
            color: Colors.white,
          ),
        ),
        const SizedBox(width: 12),
        Text(
          teamName,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: Colors.white,
          ),
        ),
      ],
    );
  }
}
