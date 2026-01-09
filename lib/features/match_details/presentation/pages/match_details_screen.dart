import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class MatchDetailsScreen extends StatefulWidget {
  final int? matchId;
  
  const MatchDetailsScreen({super.key, this.matchId});

  @override
  State<MatchDetailsScreen> createState() => _MatchDetailsScreenState();
}

class _MatchDetailsScreenState extends State<MatchDetailsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  int _selectedTabIndex = 0;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 5, vsync: this);
    _tabController.addListener(() {
      setState(() {
        _selectedTabIndex = _tabController.index;
      });
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF101622) : const Color(0xFFF6F6F8),
      body: Column(
        children: [
          // App Bar
          _buildAppBar(context, isDark),
          
          // Scrollable Content
          Expanded(
            child: CustomScrollView(
              slivers: [
                // Scoreboard Section
                SliverToBoxAdapter(
                  child: _buildScoreboard(isDark),
                ),
                
                // Tabs
                SliverPersistentHeader(
                  pinned: true,
                  delegate: _TabBarDelegate(
                    TabBar(
                      controller: _tabController,
                      isScrollable: true,
                      indicatorColor: theme.primaryColor,
                      indicatorWeight: 3,
                      labelColor: theme.primaryColor,
                      unselectedLabelColor: isDark
                          ? const Color(0xFF94A3B8)
                          : const Color(0xFF64748B),
                      labelStyle: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                      ),
                      tabs: const [
                        Tab(text: 'Summary'),
                        Tab(text: 'Lineups'),
                        Tab(text: 'Stats'),
                        Tab(text: 'H2H'),
                        Tab(text: 'Table'),
                      ],
                    ),
                    isDark,
                  ),
                ),
                
                // Tab Content
                SliverToBoxAdapter(
                  child: SizedBox(
                    height: MediaQuery.of(context).size.height,
                    child: TabBarView(
                      controller: _tabController,
                      children: [
                        _buildSummaryTab(isDark),
                        _buildPlaceholderTab('Lineups'),
                        _buildPlaceholderTab('Stats'),
                        _buildPlaceholderTab('H2H'),
                        _buildPlaceholderTab('Table'),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAppBar(BuildContext context, bool isDark) {
    return Container(
      decoration: BoxDecoration(
        color: (isDark ? const Color(0xFF101622) : const Color(0xFFF6F6F8))
            .withValues(alpha: 0.95),
        border: Border(
          bottom: BorderSide(
            color: isDark
                ? const Color(0xFF1E293B)
                : const Color(0xFFE2E8F0),
            width: 1,
          ),
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                onPressed: () => context.pop(),
                icon: const Icon(Icons.arrow_back),
                color: isDark ? Colors.white : const Color(0xFF0F172A),
              ),
              const Expanded(
                child: Text(
                  'Premier League',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.more_vert),
                color: isDark ? Colors.white : const Color(0xFF0F172A),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildScoreboard(bool isDark) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
      child: Stack(
        children: [
          // Background glow
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Center(
              child: Container(
                width: 300,
                height: 200,
                decoration: BoxDecoration(
                  gradient: RadialGradient(
                    colors: [
                      const Color(0xFF135BEC).withValues(alpha: 0.2),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),
          ),
          
          // Content
          Column(
            children: [
              // Teams and Score
              Row(
                children: [
                  // Home Team
                  Expanded(
                    child: Column(
                      children: [
                        Container(
                          width: 64,
                          height: 64,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.1),
                                blurRadius: 8,
                                spreadRadius: 2,
                              ),
                            ],
                          ),
                          padding: const EdgeInsets.all(12),
                          child: Image.network(
                            'https://lh3.googleusercontent.com/aida-public/AB6AXuAU3jCUTrojCeB2rVYvaG6SicnWxgYKK22LmRzZRgnbzk7OBeP1OMW38jRiBwgKXyXVVNFVRopi1xNkDBOG9V8v2i0lvP4HPAZsJd7ayzYAsMWMC8DeJj_9-hxaYr5FjQ9fOYzU0cYyJxXd00XWp26fl4xnoNrLpAonURRgTaiXN8a85sW7k113RLM20yxkCybH1KXXEudlrensa3moRR7FN0DtoxraCw7PCpT_RK457Nt_Ga6KTiwrT6LuHhLfrF0CcHWa3mm0iMk',
                            fit: BoxFit.contain,
                          ),
                        ),
                        const SizedBox(height: 12),
                        const Text(
                          'Man United',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                  
                  // Score
                  Expanded(
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              '2',
                              style: TextStyle(
                                fontSize: 36,
                                fontWeight: FontWeight.w900,
                                color: isDark ? Colors.white : const Color(0xFF0F172A),
                              ),
                            ),
                            const Padding(
                              padding: EdgeInsets.symmetric(horizontal: 8),
                              child: Text(
                                '-',
                                style: TextStyle(
                                  fontSize: 24,
                                  color: Color(0xFF94A3B8),
                                ),
                              ),
                            ),
                            Text(
                              '1',
                              style: TextStyle(
                                fontSize: 36,
                                fontWeight: FontWeight.w900,
                                color: isDark ? Colors.white : const Color(0xFF0F172A),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        // Live indicator
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.red.withValues(alpha: 0.1),
                            border: Border.all(
                              color: Colors.red.withValues(alpha: 0.2),
                            ),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                width: 8,
                                height: 8,
                                decoration: const BoxDecoration(
                                  color: Colors.red,
                                  shape: BoxShape.circle,
                                ),
                              ),
                              const SizedBox(width: 6),
                              const Text(
                                "72' LIVE",
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.red,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'Old Trafford',
                          style: TextStyle(
                            fontSize: 12,
                            color: Color(0xFF94A3B8),
                          ),
                        ),
                      ],
                    ),
                  ),
                  
                  // Away Team
                  Expanded(
                    child: Column(
                      children: [
                        Container(
                          width: 64,
                          height: 64,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.1),
                                blurRadius: 8,
                                spreadRadius: 2,
                              ),
                            ],
                          ),
                          padding: const EdgeInsets.all(12),
                          child: Image.network(
                            'https://lh3.googleusercontent.com/aida-public/AB6AXuAiOfC8v2b-8HsP-O6Z0eeLB2wwBFpdTj03xLuB3YyEQYqjDS5C0Mq1PUj4Vi_W1pum8TGfbgRohmcG7as-vRRAiwS910penuc70xnhRL2MDUVgOYpedxFpebc6mfTJrQ73Eb-b5LFuI02Sy7wiKkPEKN-IPoaS_QdTPAl-jrXRET17mxiztDIAJBM9dsB9CgNqpxXzIKrh5uaZWcwpSWjT5A06y4ukNuFG2So5myaL7Mhlj9kYJTFkWnmpHXQtJjSPE-2YOaT9pd0',
                            fit: BoxFit.contain,
                          ),
                        ),
                        const SizedBox(height: 12),
                        const Text(
                          'Liverpool',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              
              const SizedBox(height: 24),
              
              // Action Buttons
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: isDark
                            ? const Color(0xFF1C2433)
                            : const Color(0xFF94A3B8),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      icon: const Icon(Icons.play_circle, size: 18),
                      label: const Text(
                        'Watch Live',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF135BEC),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 4,
                        shadowColor: const Color(0xFF135BEC).withValues(alpha: 0.3),
                      ),
                      icon: const Icon(Icons.attach_money, size: 18),
                      label: const Text(
                        'Bet Now',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryTab(bool isDark) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Events Section
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Events',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: isDark ? Colors.white : const Color(0xFF0F172A),
                ),
              ),
              TextButton(
                onPressed: () {},
                child: const Text(
                  'View all',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF135BEC),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: isDark ? const Color(0xFF1C2433) : Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: isDark
                    ? const Color(0xFF1E293B)
                    : const Color(0xFFE2E8F0),
              ),
            ),
            child: Column(
              children: [
                _buildEventItem(
                  time: "12'",
                  homeEvent: 'Rashford',
                  homeDetail: 'Assist: B. Fernandes',
                  icon: Icons.sports_soccer,
                  iconColor: isDark ? Colors.white : const Color(0xFF0F172A),
                  isHomeTeam: true,
                  isDark: isDark,
                ),
                _buildEventItem(
                  time: "34'",
                  awayEvent: 'Fabinho',
                  awayDetail: 'Yellow Card',
                  icon: Icons.style,
                  iconColor: Colors.yellow.shade700,
                  isHomeTeam: false,
                  isDark: isDark,
                ),
                _buildEventItem(
                  time: "55'",
                  awayEvent: 'Nunez',
                  awayDetail: 'Gakpo',
                  icon: Icons.sync_alt,
                  iconColor: const Color(0xFF135BEC),
                  isHomeTeam: false,
                  isDark: isDark,
                ),
                _buildEventItem(
                  time: "60'",
                  awayEvent: 'Salah',
                  icon: Icons.sports_soccer,
                  iconColor: isDark ? Colors.white : const Color(0xFF0F172A),
                  isHomeTeam: false,
                  isDark: isDark,
                ),
                _buildEventItem(
                  time: "72'",
                  homeEvent: 'Fernandes',
                  homeDetail: 'Penalty',
                  icon: Icons.sports_soccer,
                  iconColor: isDark ? Colors.white : const Color(0xFF0F172A),
                  isHomeTeam: true,
                  isDark: isDark,
                  isLast: true,
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 24),
          
          // Stats Section
          Text(
            'Match Statistics',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: isDark ? Colors.white : const Color(0xFF0F172A),
            ),
          ),
          const SizedBox(height: 16),
          
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: isDark ? const Color(0xFF1C2433) : Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: isDark
                    ? const Color(0xFF1E293B)
                    : const Color(0xFFE2E8F0),
              ),
            ),
            child: Column(
              children: [
                _buildStatItem('Possession', 58, 42, isDark),
                const SizedBox(height: 24),
                _buildStatItem('Shots', 12, 8, isDark, showCount: true),
                const SizedBox(height: 24),
                _buildStatItem('Shots on Target', 5, 3, isDark, showCount: true),
                const SizedBox(height: 24),
                _buildStatItem('Corners', 7, 4, isDark, showCount: true),
                const SizedBox(height: 24),
                _buildStatItem('Yellow Cards', 1, 3, isDark,
                    showCount: true, barColor: Colors.yellow.shade700),
              ],
            ),
          ),
          
          const SizedBox(height: 24),
          const Center(
            child: Text(
              'Data provided by StatsPerform',
              style: TextStyle(
                fontSize: 10,
                color: Color(0xFF94A3B8),
              ),
            ),
          ),
          const SizedBox(height: 80),
        ],
      ),
    );
  }

  Widget _buildEventItem({
    required String time,
    String? homeEvent,
    String? homeDetail,
    String? awayEvent,
    String? awayDetail,
    required IconData icon,
    required Color iconColor,
    required bool isHomeTeam,
    required bool isDark,
    bool isLast = false,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          // Home side
          Expanded(
            child: homeEvent != null
                ? Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        homeEvent,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: isDark ? Colors.white : const Color(0xFF0F172A),
                        ),
                      ),
                      if (homeDetail != null)
                        Text(
                          homeDetail,
                          style: const TextStyle(
                            fontSize: 12,
                            color: Color(0xFF94A3B8),
                          ),
                        ),
                    ],
                  )
                : const SizedBox(),
          ),
          
          // Timeline
          SizedBox(
            width: 40,
            child: Column(
              children: [
                if (!isLast)
                  Container(
                    width: 2,
                    height: 8,
                    color: isDark ? const Color(0xFF1E293B) : const Color(0xFFE2E8F0),
                  ),
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: isDark ? const Color(0xFF1C2433) : Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(icon, size: 16, color: iconColor),
                ),
                if (!isLast)
                  Container(
                    width: 2,
                    height: 8,
                    color: isDark ? const Color(0xFF1E293B) : const Color(0xFFE2E8F0),
                  ),
              ],
            ),
          ),
          
          // Time or Away side
          Expanded(
            child: isHomeTeam
                ? Text(
                    time,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF94A3B8),
                    ),
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (awayEvent != null)
                        Text(
                          awayEvent,
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: isDark ? Colors.white : const Color(0xFF0F172A),
                          ),
                        ),
                      if (awayDetail != null)
                        Text(
                          awayDetail,
                          style: const TextStyle(
                            fontSize: 12,
                            color: Color(0xFF94A3B8),
                          ),
                        ),
                      if (!isHomeTeam && awayEvent != null)
                        Text(
                          time,
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF94A3B8),
                          ),
                        ),
                    ],
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(
    String label,
    int homeValue,
    int awayValue,
    bool isDark, {
    bool showCount = false,
    Color? barColor,
  }) {
    final total = homeValue + awayValue;
    final homePercent = (homeValue / total * 100).toInt();
    final awayPercent = (awayValue / total * 100).toInt();
    final primaryColor = barColor ?? const Color(0xFF135BEC);

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              showCount ? '$homeValue' : '$homePercent%',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: isDark ? Colors.white : const Color(0xFF0F172A),
              ),
            ),
            Text(
              label.toUpperCase(),
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: Color(0xFF94A3B8),
                letterSpacing: 0.5,
              ),
            ),
            Text(
              showCount ? '$awayValue' : '$awayPercent%',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: isDark ? Colors.white : const Color(0xFF0F172A),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        if (!showCount)
          // Full width bar for possession
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: Row(
              children: [
                Expanded(
                  flex: homePercent,
                  child: Container(
                    height: 8,
                    color: primaryColor,
                  ),
                ),
                Expanded(
                  flex: awayPercent,
                  child: Container(
                    height: 8,
                    color: Colors.red.shade600,
                  ),
                ),
              ],
            ),
          )
        else
          // Split bars for stats
          Row(
            children: [
              Expanded(
                child: Align(
                  alignment: Alignment.centerRight,
                  child: FractionallySizedBox(
                    widthFactor: homePercent / 100,
                    child: Container(
                      height: 8,
                      decoration: BoxDecoration(
                        color: primaryColor,
                        borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(4),
                          bottomLeft: Radius.circular(4),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 4),
              Expanded(
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: FractionallySizedBox(
                    widthFactor: awayPercent / 100,
                    child: Container(
                      height: 8,
                      decoration: BoxDecoration(
                        color: barColor != null
                            ? barColor
                            : (isDark
                                ? const Color(0xFF475569)
                                : const Color(0xFFCBD5E1)),
                        borderRadius: const BorderRadius.only(
                          topRight: Radius.circular(4),
                          bottomRight: Radius.circular(4),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
      ],
    );
  }

  Widget _buildPlaceholderTab(String title) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.construction,
            size: 64,
            color: Colors.grey.shade400,
          ),
          const SizedBox(height: 16),
          Text(
            '$title Tab',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Colors.grey.shade600,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Coming soon...',
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey.shade500,
            ),
          ),
        ],
      ),
    );
  }
}

class _TabBarDelegate extends SliverPersistentHeaderDelegate {
  final TabBar tabBar;
  final bool isDark;

  _TabBarDelegate(this.tabBar, this.isDark);

  @override
  double get minExtent => 50;
  @override
  double get maxExtent => 50;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return Container(
      color: isDark ? const Color(0xFF101622) : const Color(0xFFF6F6F8),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: isDark
                ? const Color(0xFF1E293B)
                : const Color(0xFFE2E8F0),
            width: 1,
          ),
        ),
      ),
      child: tabBar,
    );
  }

  @override
  bool shouldRebuild(_TabBarDelegate oldDelegate) {
    return false;
  }
}
