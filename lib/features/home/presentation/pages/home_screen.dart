import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/api/api_service.dart';
import '../../../../core/models/match.dart' as models;
import '../../../../core/widgets/shared_bottom_nav.dart';
import '../../../settings/presentation/pages/settings_screen.dart';
import '../cubit/matches_cubit.dart';
import '../cubit/matches_state.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => MatchesCubit(ApiService()),
      child: const _HomeScreenContent(),
    );
  }
}

class _HomeScreenContent extends StatefulWidget {
  const _HomeScreenContent();

  @override
  State<_HomeScreenContent> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<_HomeScreenContent> {
  int _selectedTabIndex = 0;
  int _selectedDateIndex = 2; // Wednesday selected
  int _selectedNavIndex = 0;

  final List<String> _tabs = ['Live', 'Today', 'Upcoming', 'Yesterday'];

  @override
  void initState() {
    super.initState();
    _loadMatchesForTab(0); // Load Live matches initially
  }

  void _loadMatchesForTab(int tabIndex) {
    final cubit = context.read<MatchesCubit>();
    switch (tabIndex) {
      case 0:
        cubit.loadLive();
        break;
      case 1:
        cubit.loadToday();
        break;
      case 2:
        cubit.loadTomorrow();
        break;
      case 3:
        cubit.loadYesterday();
        break;
    }
  }

  


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF101622),
      body: Column(
        children: [
          _buildAppBar(),
          Expanded(
            child: _buildMatchesList(),
          ),
        ],
      ),
      bottomNavigationBar: _buildBottomNavBar(),
    );
  }

  Widget _buildMatchesList() {
    return BlocBuilder<MatchesCubit, MatchesState>(
      builder: (context, state) {
        if (state is MatchesLoading) {
          return const Center(
            child: CircularProgressIndicator(
              color: Color(0xFF135BEC),
            ),
          );
        }

        if (state is MatchesError) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.error_outline,
                  color: Colors.red,
                  size: 48,
                ),
                const SizedBox(height: 16),
                const Text(
                  'Error loading matches',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  state.message,
                  style: const TextStyle(
                    color: Color(0xFF92A4C9),
                    fontSize: 12,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () => _loadMatchesForTab(_selectedTabIndex),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF135BEC),
                  ),
                  child: const Text('Retry'),
                ),
              ],
            ),
          );
        }

        if (state is MatchesLoaded) {
          final matchesData = state.matches;
          
          if (matchesData.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Icon(
                    Icons.sports_soccer,
                    color: Color(0xFF92A4C9),
                    size: 48,
                  ),
                  SizedBox(height: 16),
                  Text(
                    'No matches available',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
            );
          }

          // Group matches by competition
          final groupedMatches = <String, List<models.Match>>{};
          for (var matchData in matchesData) {
            final match = models.Match.fromJson(matchData);
            final compName = match.competition?.name ?? 'Other';
            groupedMatches.putIfAbsent(compName, () => []).add(match);
          }

          return RefreshIndicator(
            onRefresh: () async {
              _loadMatchesForTab(_selectedTabIndex);
            },
            child: ListView.builder(
              padding: const EdgeInsets.only(bottom: 80, top: 16),
              itemCount: groupedMatches.length,
              itemBuilder: (context, index) {
                final compName = groupedMatches.keys.elementAt(index);
                final matches = groupedMatches[compName]!;
                return _buildCompetitionSection(compName, matches);
              },
            ),
          );
        }

        // Initial state
        return const SizedBox();
      },
    );
  }

  Widget _buildCompetitionSection(String competitionName, List<models.Match> matches) {
    return Padding(
      padding: const EdgeInsets.only(left: 16, right: 16, bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildLeagueHeader(competitionName, matches.first),
          const SizedBox(height: 12),
          ...matches.map((match) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: _buildMatchCard(match),
          )),
        ],
      ),
    );
  }

  Widget _buildLeagueHeader(String leagueName, models.Match match) {
    return Row(
      children: [
        Container(
          width: 32,
          height: 32,
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 4,
                spreadRadius: 1,
              ),
            ],
          ),
          child: match.competition?.emblem != null
              ? Image.network(
                  match.competition!.emblem!,
                  fit: BoxFit.contain,
                  errorBuilder: (_, __, ___) => const Icon(Icons.sports_soccer, size: 20),
                )
              : const Icon(Icons.sports_soccer, size: 20),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                leagueName,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              Text(
                match.stage ?? '',
                style: const TextStyle(
                  fontSize: 11,
                  color: Color(0xFF92A4C9),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildMatchCard(models.Match match) {
    if (match.isLive) {
      return _buildLiveMatchCard(match);
    } else if (match.isFinished) {
      return _buildFinishedMatchCard(match);
    } else {
      return _buildUpcomingMatchCard(match);
    }
  }

  Widget _buildLiveMatchCard(models.Match match) {
    final homeScore = match.score?.fullTime?.home ?? 0;
    final awayScore = match.score?.fullTime?.away ?? 0;

    return GestureDetector(
      onTap: () => context.push('/match/${match.id}'),
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFFFFFFFF),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFF1E293B)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.2),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
      ),
      child: Column(
        children: [
          // Header
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: const BoxDecoration(
              color: Color(0xFF1F2937),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(12),
                topRight: Radius.circular(12),
              ),
              border: Border(
                bottom: BorderSide(color: Color(0xFF374151), width: 0.5),
              ),
            ),
            child: Row(
              children: [
                Container(
                  width: 10,
                  height: 10,
                  decoration: BoxDecoration(
                    color: Colors.red,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.red.withOpacity(0.5),
                        blurRadius: 6,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                const Text(
                  'Live',
                  style: TextStyle(
                    color: Colors.red,
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.5,
                  ),
                ),
              ],
            ),
          ),
          
          // Match content
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                // Home team
                Expanded(
                  child: Column(
                    children: [
                      Container(
                        width: 56,
                        height: 56,
                        child: match.homeTeam.crest != null
                            ? Image.network(
                                match.homeTeam.crest!,
                                fit: BoxFit.contain,
                                errorBuilder: (_, __, ___) => const Icon(
                                  Icons.sports_soccer,
                                  size: 40,
                                  color: Colors.white,
                                ),
                              )
                            : const Icon(
                                Icons.sports_soccer,
                                size: 40,
                                color: Colors.white,
                              ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        match.homeTeam.shortName ?? match.homeTeam.name,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          height: 1.2,
                        ),
                      ),
                    ],
                  ),
                ),
                
                // Score
                Container(
                  width: 96,
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            '$homeScore',
                            style: const TextStyle(
                              fontSize: 32,
                              fontWeight: FontWeight.w900,
                              color: Colors.white,
                              letterSpacing: -1,
                            ),
                          ),
                          const Padding(
                            padding: EdgeInsets.symmetric(horizontal: 12),
                            child: Text(
                              '-',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF475569),
                              ),
                            ),
                          ),
                          Text(
                            '$awayScore',
                            style: const TextStyle(
                              fontSize: 32,
                              fontWeight: FontWeight.w900,
                              color: Colors.white,
                              letterSpacing: -1,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFF101622),
                          borderRadius: BorderRadius.circular(4),
                          border: Border.all(color: const Color(0xFF1E293B)),
                        ),
                        child: const Text(
                          'Live',
                          style: TextStyle(
                            fontSize: 9,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF92A4C9),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                
                // Away team
                Expanded(
                  child: Column(
                    children: [
                      Container(
                        width: 56,
                        height: 56,
                        child: match.awayTeam.crest != null
                            ? Image.network(
                                match.awayTeam.crest!,
                                fit: BoxFit.contain,
                                errorBuilder: (_, __, ___) => const Icon(
                                  Icons.sports_soccer,
                                  size: 40,
                                  color: Colors.white,
                                ),
                              )
                            : const Icon(
                                Icons.sports_soccer,
                                size: 40,
                                color: Colors.white,
                              ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        match.awayTeam.shortName ?? match.awayTeam.name,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          height: 1.2,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          
          // Watch button
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF135BEC).withOpacity(0.1),
                  foregroundColor: const Color(0xFF135BEC),
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    Icon(Icons.play_circle, size: 18),
                    SizedBox(width: 8),
                    Text(
                      'Watch Live',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
      ),
    );
  }

  Widget _buildUpcomingMatchCard(models.Match match) {
    final matchDate = match.utcDate;
    final time = '${matchDate.hour.toString().padLeft(2, '0')}:${matchDate.minute.toString().padLeft(2, '0')}';
    final now = DateTime.now();
    final isToday = matchDate.day == now.day && matchDate.month == now.month;
    final timeLabel = isToday ? 'Today' : '${matchDate.day}/${matchDate.month}';

    return GestureDetector(
      onTap: () => context.push('/match/${match.id}'),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: const Color(0xFF192233),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFF1E293B)),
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
                  Row(
                    children: [
                      Text(
                        match.competition?.name ?? 'Match',
                        style: const TextStyle(
                          fontSize: 12,
                          color: Color(0xFFFFFFFF),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      if (match.stage != null) ...[
                        const SizedBox(width: 8),
                        Container(
                          width: 4,
                          height: 4,
                          decoration: const BoxDecoration(
                            color: Color(0xFFFFFFFF),
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          match.stage!,
                          style: const TextStyle(
                            fontSize: 12,
                            color: Color(0xFF92A4C9),
                          ),
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 8),
                  _buildTeamRow(
                    match.homeTeam.shortName ?? match.homeTeam.name,
                    match.homeTeam.crest,
                  ),
                  const SizedBox(height: 8),
                  _buildTeamRow(
                    match.awayTeam.shortName ?? match.awayTeam.name,
                    match.awayTeam.crest,
                  ),
                ],
              ),
            ),
          ),
          
          // Notification button
          Container(
            width: 40,
            height: 40,
            decoration: const BoxDecoration(
              color: Color(0xFF232F48),
              shape: BoxShape.circle,
            ),
            child: IconButton(
              onPressed: () {},
              padding: EdgeInsets.zero,
              icon: const Icon(
                Icons.notifications_none,
                color: Color(0xFF92A4C9),
                size: 20,
              ),
            ),
          ),
        ],
      ),
      ),
    );
  }

  Widget _buildFinishedMatchCard(models.Match match) {
    final homeScore = match.score?.fullTime?.home ?? 0;
    final awayScore = match.score?.fullTime?.away ?? 0;

    return GestureDetector(
      onTap: () => context.push('/match/${match.id}'),
      child: Opacity(
        opacity: 0.8,
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: const Color(0xFF192233),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: const Color(0xFF1E293B)),
          ),
        child: Column(
          children: [
            // Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1E293B),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: const Text(
                    'Finished',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF92A4C9),
                    ),
                  ),
                ),
                const Text(
                  'Full Time',
                  style: TextStyle(
                    fontSize: 11,
                    color: Color(0xFF92A4C9),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            
            // Match details
            Row(
              children: [
                // Home team
                Expanded(
                  child: Column(
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        child: match.homeTeam.crest != null
                            ? Image.network(
                                match.homeTeam.crest!,
                                fit: BoxFit.contain,
                                errorBuilder: (_, __, ___) => const Icon(
                                  Icons.sports_soccer,
                                  size: 40,
                                  color: Colors.white,
                                ),
                              )
                            : const Icon(
                                Icons.sports_soccer,
                                size: 40,
                                color: Colors.white,
                              ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        match.homeTeam.shortName ?? match.homeTeam.name,
                        textAlign: TextAlign.center,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
                
                // Score
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    children: [
                      Text(
                        '$homeScore',
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 8),
                        child: Text(
                          '-',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF475569),
                          ),
                        ),
                      ),
                      Text(
                        '$awayScore',
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
                
                // Away team
                Expanded(
                  child: Column(
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        child: match.awayTeam.crest != null
                            ? Image.network(
                                match.awayTeam.crest!,
                                fit: BoxFit.contain,
                                errorBuilder: (_, __, ___) => const Icon(
                                  Icons.sports_soccer,
                                  size: 40,
                                  color: Colors.white,
                                ),
                              )
                            : const Icon(
                                Icons.sports_soccer,
                                size: 40,
                                color: Colors.white,
                              ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        match.awayTeam.shortName ?? match.awayTeam.name,
                        textAlign: TextAlign.center,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      ),
    );
  }

  Widget _buildTeamRow(String teamName, String? logoUrl) {
    return Row(
      children: [
        Container(
          width: 24,
          height: 24,
          child: logoUrl != null
              ? Image.network(
                  logoUrl,
                  fit: BoxFit.contain,
                  errorBuilder: (_, __, ___) => const Icon(
                    Icons.sports_soccer,
                    size: 24,
                    color: Colors.white,
                  ),
                )
              : const Icon(
                  Icons.sports_soccer,
                  size: 24,
                  color: Colors.white,
                ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            teamName,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: Colors.white,
            ),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }

  Widget _buildAppBar() {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF101622).withValues(alpha: 0.95),
        border: const Border(
          bottom: BorderSide(color: Color(0xFF1E293B), width: 1),
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Column(
          children: [
            // Top bar with logo and actions
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                children: [
                  Container(
                    width: 32,
                    height: 32,
                    decoration: const BoxDecoration(
                      color: Color(0xFF135BEC),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.sports_soccer,
                      color: Colors.white,
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Text(
                    'OneKoora',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      letterSpacing: -0.5,
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.search, color: Color(0xFF94A3B8)),
                    padding: const EdgeInsets.all(8),
                    constraints: const BoxConstraints(),
                  ),
                  const SizedBox(width: 8),
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.notifications, color: Color(0xFF94A3B8)),
                    padding: const EdgeInsets.all(8),
                    constraints: const BoxConstraints(),
                  ),
                ],
              ),
            ),
            
            // Filter tabs
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: SizedBox(
                height: 36,
                child: ListView.separated(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  scrollDirection: Axis.horizontal,
                  itemCount: _tabs.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 8),
                  itemBuilder: (context, index) {
                    final isSelected = _selectedTabIndex == index;
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          _selectedTabIndex = index;
                        });
                        _loadMatchesForTab(index);
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? const Color(0xFF135BEC)
                              : const Color(0xFF192233),
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(
                            color: isSelected
                                ? Colors.transparent
                                : const Color(0xFF1E293B),
                          ),
                          boxShadow: isSelected
                              ? [
                                  BoxShadow(
                                    color: const Color(0xFF135BEC).withOpacity(0.2),
                                    blurRadius: 12,
                                    spreadRadius: 2,
                                  ),
                                ]
                              : null,
                        ),
                        child: Center(
                          child: Text(
                            _tabs[index],
                            style: TextStyle(
                              color: isSelected ? Colors.white : const Color(0xFF94A3B8),
                              fontSize: 14,
                              fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
            
            // Date calendar strip

    ]),
      ),
    );
  }

  Widget _buildBottomNavBar() {
    return const SharedBottomNav(currentIndex: 0);
  }
}
