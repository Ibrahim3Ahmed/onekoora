import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/widgets/shared_bottom_nav.dart';
import '../../../../core/storage/favorites_storage.dart';
import '../../../../core/models/competition.dart';
import '../../../leagues/data/leagues_data.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  FavoritesStorage? _favoritesStorage;
  List<Competition> _favoriteLeagues = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadFavorites();
  }

  Future<void> _loadFavorites() async {
    _favoritesStorage = await FavoritesStorage.init();
    final favoriteIds = await _favoritesStorage!.getFavoriteCompetitions();
    
    setState(() {
      // Get all leagues (popular + all leagues)
      final allLeagues = [
        ...LeaguesData.popularLeagues,
        ...LeaguesData.allLeagues,
      ];
      
      // Filter to get only favorited ones
      _favoriteLeagues = allLeagues
          .where((league) => favoriteIds.contains(league.id))
          .toList();
      
      _isLoading = false;
    });
  }

  Future<void> _removeFavorite(int competitionId) async {
    if (_favoritesStorage == null) return;
    
    await _favoritesStorage!.removeFavoriteCompetition(competitionId);
    setState(() {
      _favoriteLeagues.removeWhere((league) => league.id == competitionId);
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark
          ? const Color(0xFF101622)
          : const Color(0xFFF6F6F8),
      body: Column(
        children: [
          // AppBar
          Container(
            decoration: BoxDecoration(
              color: (isDark
                      ? const Color(0xFF101622)
                      : const Color(0xFFF6F6F8))
                  .withValues(alpha: 0.95),
              border: Border(
                bottom: BorderSide(
                  color: isDark
                      ? Colors.white.withValues(alpha: 0.05)
                      : const Color(0xFFE2E8F0),
                  width: 1,
                ),
              ),
            ),
            child: SafeArea(
              bottom: false,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Favorites',
                      style: theme.textTheme.titleLarge,
                    ),


                  ],
                ),
              ),
            ),
          ),
          // Content
          Expanded(
            child: _isLoading
                ? const Center(child: CircularProgressIndicator())
                : _favoriteLeagues.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              width: 120,
                              height: 120,
                              decoration: BoxDecoration(
                                color: theme.primaryColor.withValues(alpha: 0.1),
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                Icons.favorite_outline,
                                size: 64,
                                color: theme.primaryColor,
                              ),
                            ),
                            const SizedBox(height: 24),
                            Text(
                              'No Favorites Yet',
                              style: theme.textTheme.titleMedium?.copyWith(
                                fontSize: 20,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 48),
                              child: Text(
                                'Add your favorite leagues and matches here for quick access',
                                textAlign: TextAlign.center,
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  fontSize: 14,
                                ),
                              ),
                            ),
                            const SizedBox(height: 24),
                            ElevatedButton.icon(
                              onPressed: () => context.go('/leagues'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: theme.primaryColor,
                                foregroundColor: Colors.white,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 24,
                                  vertical: 12,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              icon: const Icon(Icons.emoji_events, size: 20),
                              label: const Text(
                                'Browse Leagues',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.all(16),
                        itemCount: _favoriteLeagues.length,
                        itemBuilder: (context, index) {
                          final league = _favoriteLeagues[index];
                          return Container(
                            margin: const EdgeInsets.only(bottom: 12),
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: isDark
                                  ? const Color(0xFF1A2235)
                                  : Colors.white,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: isDark
                                    ? const Color(0xFF1E293B)
                                    : const Color(0xFFE2E8F0),
                              ),
                            ),
                            child: Row(
                              children: [
                                // League Logo
                                Container(
                                  width: 48,
                                  height: 48,
                                  padding: const EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                    color: isDark
                                        ? const Color(0xFF2D3748)
                                        : const Color(0xFFF6F6F8),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Image.network(
                                    league.emblem ?? '',
                                    fit: BoxFit.contain,
                                    errorBuilder: (context, error, stackTrace) {
                                      return Icon(
                                        Icons.emoji_events,
                                        color: theme.primaryColor,
                                      );
                                    },
                                  ),
                                ),
                                const SizedBox(width: 12),
                                // League Info
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        league.name,
                                        style: const TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        league.area?.toString() ?? 'International',
                                        style: TextStyle(
                                          fontSize: 14,
                                          color: isDark
                                              ? const Color(0xFF94A3B8)
                                              : const Color(0xFF64748B),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                // Remove Button
                                IconButton(
                                  onPressed: () => _removeFavorite(league.id),
                                  icon: const Icon(
                                    Icons.star,
                                    color: Colors.amber,
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
          ),
        ],
      ),
      bottomNavigationBar: const SharedBottomNav(currentIndex: 2),
    );
  }
}
