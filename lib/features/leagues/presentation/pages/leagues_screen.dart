import 'package:flutter/material.dart';
import '../../../../core/models/competition.dart';
import '../../../../core/widgets/shared_bottom_nav.dart';
import '../../../../core/storage/favorites_storage.dart';
import '../../data/leagues_data.dart';
import '../widgets/filter_chip_button.dart';
import '../widgets/league_item_card.dart';

class LeaguesScreen extends StatefulWidget {
  const LeaguesScreen({super.key});

  @override
  State<LeaguesScreen> createState() => _LeaguesScreenState();
}

class _LeaguesScreenState extends State<LeaguesScreen> {
  String _selectedFilter = 'Favorites';
  final TextEditingController _searchController = TextEditingController();
  List<Competition> _popularLeagues = [];
  List<Competition> _allLeagues = [];
  FavoritesStorage? _favoritesStorage;
  Set<int> _favoriteCompetitionIds = {};
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _initializeFavorites();
  }

  Future<void> _initializeFavorites() async {
    _favoritesStorage = await FavoritesStorage.init();
    _favoriteCompetitionIds = await _favoritesStorage!.getFavoriteCompetitions();
    
    setState(() {
      _popularLeagues = LeaguesData.popularLeagues.map((comp) {
        return Competition(
          id: comp.id,
          name: comp.name,
          code: comp.code,
          type: comp.type,
          emblem: comp.emblem,
          area: comp.area,
          currentSeason: comp.currentSeason,
          isFavorite: _favoriteCompetitionIds.contains(comp.id),
        );
      }).toList();
      
      _allLeagues = LeaguesData.allLeagues.map((comp) {
        return Competition(
          id: comp.id,
          name: comp.name,
          code: comp.code,
          type: comp.type,
          emblem: comp.emblem,
          area: comp.area,
          currentSeason: comp.currentSeason,
          isFavorite: _favoriteCompetitionIds.contains(comp.id),
        );
      }).toList();
      
      _isLoading = false;
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _toggleFavorite(Competition competition, bool isInPopular) async {
    if (_favoritesStorage == null) return;
    
    // Toggle in storage
    await _favoritesStorage!.toggleFavoriteCompetition(competition.id);
    
    // Update local state
    setState(() {
      if (_favoriteCompetitionIds.contains(competition.id)) {
        _favoriteCompetitionIds.remove(competition.id);
      } else {
        _favoriteCompetitionIds.add(competition.id);
      }
      
      // Find and update the competition
      final newIsFavorite = _favoriteCompetitionIds.contains(competition.id);
      
      if (isInPopular) {
        final index = _popularLeagues.indexWhere((c) => c.id == competition.id);
        if (index != -1) {
          _popularLeagues[index] = Competition(
            id: competition.id,
            name: competition.name,
            code: competition.code,
            type: competition.type,
            emblem: competition.emblem,
            area: competition.area,
            currentSeason: competition.currentSeason,
            isFavorite: newIsFavorite,
          );
        }
      } else {
        final index = _allLeagues.indexWhere((c) => c.id == competition.id);
        if (index != -1) {
          _allLeagues[index] = Competition(
            id: competition.id,
            name: competition.name,
            code: competition.code,
            type: competition.type,
            emblem: competition.emblem,
            area: competition.area,
            currentSeason: competition.currentSeason,
            isFavorite: newIsFavorite,
          );
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    if (_isLoading) {
      return Scaffold(
        backgroundColor: theme.scaffoldBackgroundColor,
        body: const Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: Column(
        children: [
          // Sticky Header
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
              child: Column(
                children: [
                  // Top Bar
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Leagues',
                          style: theme.textTheme.titleLarge,
                        ),
                        IconButton(
                          onPressed: () {},
                          icon: Icon(
                            Icons.manage_accounts_outlined,
                            color: theme.primaryColor,
                            size: 24,
                          ),
                          padding: const EdgeInsets.all(8),
                        ),
                      ],
                    ),
                  ),
                  // Search Bar
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Container(
                      decoration: BoxDecoration(
                        color: isDark
                            ? const Color(0xFF1A2233)
                            : Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: isDark
                              ? Colors.white.withValues(alpha: 0.1)
                              : const Color(0xFFE2E8F0),
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.02),
                            blurRadius: 4,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: TextField(
                        controller: _searchController,
                        style: TextStyle(
                          fontSize: 14,
                          color: isDark ? Colors.white : const Color(0xFF0F172A),
                        ),
                        decoration: InputDecoration(
                          hintText: 'Search leagues, cups...',
                          hintStyle: TextStyle(
                            color: isDark
                                ? const Color(0xFF64748B)
                                : const Color(0xFF94A3B8),
                            fontSize: 14,
                          ),
                          prefixIcon: Icon(
                            Icons.search,
                            color: const Color(0xFF94A3B8),
                            size: 20,
                          ),
                          border: InputBorder.none,
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 12,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  // Filter Chips
                  SizedBox(
                    height: 36,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      children: [
                        FilterChipButton(
                          label: 'Favorites',
                          isActive: _selectedFilter == 'Favorites',
                          onTap: () {
                            setState(() => _selectedFilter = 'Favorites');
                          },
                          icon: Icons.star,
                        ),
                        const SizedBox(width: 8),
                        FilterChipButton(
                          label: 'Popular',
                          isActive: _selectedFilter == 'Popular',
                          onTap: () {
                            setState(() => _selectedFilter = 'Popular');
                          },
                        ),
                        const SizedBox(width: 8),
                        FilterChipButton(
                          label: 'International',
                          isActive: _selectedFilter == 'International',
                          onTap: () {
                            setState(() => _selectedFilter = 'International');
                          },
                        ),
                        const SizedBox(width: 8),
                        FilterChipButton(
                          label: 'Europe',
                          isActive: _selectedFilter == 'Europe',
                          onTap: () {
                            setState(() => _selectedFilter = 'Europe');
                          },
                        ),
                        const SizedBox(width: 8),
                        FilterChipButton(
                          label: 'Asia',
                          isActive: _selectedFilter == 'Asia',
                          onTap: () {
                            setState(() => _selectedFilter = 'Asia');
                          },
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                ],
              ),
            ),
          ),
          // Scrollable Content
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                // Popular Section
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'POPULAR',
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: isDark
                              ? const Color(0xFF94A3B8)
                              : const Color(0xFF64748B),
                        ),
                      ),
                      TextButton(
                        onPressed: () {},
                        style: TextButton.styleFrom(
                          padding: EdgeInsets.zero,
                          minimumSize: Size.zero,
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        ),
                        child: Text(
                          'View All',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: theme.primaryColor,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(
                    color: isDark
                        ? const Color(0xFF1A2233)
                        : Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: isDark
                          ? Colors.white.withValues(alpha: 0.05)
                          : const Color(0xFFE2E8F0),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.02),
                        blurRadius: 4,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Column(
                    children: _popularLeagues.map((league) {
                      return LeagueItemCard(
                        competition: league,
                        onTap: () {
                          // Handle league tap
                        },
                        onFavoriteToggle: () => _toggleFavorite(league, true),
                      );
                    }).toList(),
                  ),
                ),
                // All Leagues Section
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 24, 20, 8),
                  child: Text(
                    'ALL LEAGUES',
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: isDark
                          ? const Color(0xFF94A3B8)
                          : const Color(0xFF64748B),
                    ),
                  ),
                ),
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(
                    color: isDark
                        ? const Color(0xFF1A2233)
                        : Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: isDark
                          ? Colors.white.withValues(alpha: 0.05)
                          : const Color(0xFFE2E8F0),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.02),
                        blurRadius: 4,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Column(
                    children: _allLeagues.map((league) {
                      return LeagueItemCard(
                        competition: league,
                        onTap: () {
                          // Handle league tap
                        },
                        onFavoriteToggle: () => _toggleFavorite(league, false),
                      );
                    }).toList(),
                  ),
                ),
                const SizedBox(height: 100), // Space for bottom nav
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: const SharedBottomNav(currentIndex: 1),
    );
  }
}

