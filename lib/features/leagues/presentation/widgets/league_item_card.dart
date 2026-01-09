import 'package:flutter/material.dart';
import '../../../../core/models/competition.dart';

class LeagueItemCard extends StatelessWidget {
  final Competition competition;
  final VoidCallback? onTap;
  final VoidCallback? onFavoriteToggle;

  const LeagueItemCard({
    super.key,
    required this.competition,
    this.onTap,
    this.onFavoriteToggle,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: isDark
                  ? Colors.white.withValues(alpha: 0.05)
                  : const Color(0xFFF1F5F9),
              width: 1,
            ),
          ),
        ),
        child: Row(
          children: [
            // League Logo with Flag Overlay
            SizedBox(
              width: 40,
              height: 40,
              child: Stack(
                children: [
                  // Main League Logo
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: isDark
                          ? Colors.white.withValues(alpha: 0.1)
                          : Colors.white,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.05),
                          blurRadius: 4,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    padding: const EdgeInsets.all(4),
                    child: _buildLeagueLogo(),
                  ),
                  // Country Flag Badge
                  if (competition.area?.flag != null)
                    Positioned(
                      right: -2,
                      bottom: -2,
                      child: Container(
                        width: 16,
                        height: 16,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: theme.scaffoldBackgroundColor,
                            width: 2,
                          ),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.network(
                            competition.area!.flag!,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return Container(
                                color: const Color(0xFF3B82F6),
                                child: const Icon(
                                  Icons.public,
                                  size: 10,
                                  color: Colors.white,
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(width: 16),
            // League Name and Country
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    competition.name,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    competition.area?.name ?? 'International',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            // Favorite Button
            IconButton(
              onPressed: onFavoriteToggle,
              icon: Icon(
                competition.isFavorite ? Icons.star : Icons.star_border,
                color: competition.isFavorite
                    ? theme.primaryColor
                    : (isDark
                        ? const Color(0xFF475569)
                        : const Color(0xFFCBD5E1)),
                size: 24,
              ),
              padding: const EdgeInsets.all(8),
              constraints: const BoxConstraints(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLeagueLogo() {
    if (competition.emblem != null) {
      return Image.network(
        competition.emblem!,
        fit: BoxFit.contain,
        errorBuilder: (context, error, stackTrace) {
          return _buildFallbackLogo();
        },
      );
    }
    return _buildFallbackLogo();
  }

  Widget _buildFallbackLogo() {
    // Create a gradient based on league name
    final colors = _getGradientColors();
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: colors,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Center(
        child: Text(
          _getInitials(),
          style: const TextStyle(
            color: Colors.white,
            fontSize: 10,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  String _getInitials() {
    final words = competition.name.split(' ');
    if (words.length >= 2) {
      return '${words[0][0]}${words[1][0]}'.toUpperCase();
    } else if (words.isNotEmpty) {
      return words[0].substring(0, words[0].length >= 2 ? 2 : 1).toUpperCase();
    }
    return 'L';
  }

  List<Color> _getGradientColors() {
    final code = competition.code.toLowerCase();
    if (code.contains('pl') || code.contains('premier')) {
      return [const Color(0xFF6366F1), const Color(0xFF8B5CF6)];
    } else if (code.contains('pd') || code.contains('la liga')) {
      return [const Color(0xFFF97316), const Color(0xFFDC2626)];
    } else if (code.contains('bl') || code.contains('bundes')) {
      return [const Color(0xFFDC2626), const Color(0xFF991B1B)];
    } else if (code.contains('sa') || code.contains('serie')) {
      return [const Color(0xFF3B82F6), const Color(0xFF2563EB)];
    } else if (code.contains('fl') || code.contains('ligue')) {
      return [const Color(0xFFEAB308), const Color(0xFFA16207)];
    } else if (code.contains('spl') || code.contains('saudi')) {
      return [const Color(0xFF059669), const Color(0xFF047857)];
    } else if (code.contains('cl') || code.contains('champions')) {
      return [const Color(0xFF001D54), const Color(0xFF003399)];
    }
    return [const Color(0xFF64748B), const Color(0xFF475569)];
  }
}
