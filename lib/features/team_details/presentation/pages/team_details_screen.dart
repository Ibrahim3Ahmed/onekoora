import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class TeamDetailsScreen extends StatefulWidget {
  const TeamDetailsScreen({super.key});

  @override
  State<TeamDetailsScreen> createState() => _TeamDetailsScreenState();
}

class _TeamDetailsScreenState extends State<TeamDetailsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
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
                // Team Header
                SliverToBoxAdapter(
                  child: _buildTeamHeader(isDark),
                ),
                
                // Quick Stats
                SliverToBoxAdapter(
                  child: _buildQuickStats(isDark),
                ),
                
                // Tabs
                SliverPersistentHeader(
                  pinned: true,
                  delegate: _TabBarDelegate(
                    TabBar(
                      controller: _tabController,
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
                        Tab(text: 'Squad'),
                        Tab(text: 'Stats'),
                        Tab(text: 'Fixtures'),
                        Tab(text: 'News'),
                      ],
                    ),
                    isDark,
                  ),
                ),
                
                // Tab Content
                SliverFillRemaining(
                  child: TabBarView(
                    controller: _tabController,
                    children: [
                      _buildSquadTab(isDark),
                      _buildPlaceholderTab('Stats'),
                      _buildPlaceholderTab('Fixtures'),
                      _buildPlaceholderTab('News'),
                    ],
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
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
          child: Row(
            children: [
              IconButton(
                onPressed: () => context.pop(),
                icon: const Icon(Icons.arrow_back),
                color: isDark ? Colors.white : const Color(0xFF0F172A),
              ),
              const Expanded(
                child: Text(
                  'Team Details',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.more_horiz),
                color: isDark ? Colors.white : const Color(0xFF0F172A),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTeamHeader(bool isDark) {
    final theme = Theme.of(context);
    
    return Container(
      padding: const EdgeInsets.only(top: 24, bottom: 8),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            const Color(0xFF135BEC).withValues(alpha: 0.1),
            Colors.transparent,
          ],
        ),
      ),
      child: Column(
        children: [
          // Team Logo with Ranking Badge
          Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                width: 112,
                height: 112,
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.1),
                      blurRadius: 16,
                      spreadRadius: 4,
                    ),
                  ],
                  border: Border.all(
                    color: Colors.white,
                    width: 4,
                  ),
                ),
                padding: const EdgeInsets.all(16),
                child: Image.network(
                  'https://lh3.googleusercontent.com/aida-public/AB6AXuD_fcEDIOcMpQtR3pbaYyeXhCT4rLsnpC15Fg-rklfK0ye7-J5GeTRil2DQzYt9Wlfr0d3sh6Gh-RmKaFIyvmOB-vswD8AojhSumGMQC1zaXMFtETbwvQBYS0A0_ZVMecsgDptnzN8OcZC8ccC_gZSNYPyHqx7BoJ6XLAH0wOK2BIjrweamlxdzw2jZgGR_IWQgWUhzMmD3asM2gkP0ai7Qoeg2GlFoqA16_jfq29ObtKGiPgFV4vSIk9PIbQYl18ni0ofuRyoNGxI',
                  fit: BoxFit.contain,
                ),
              ),
              Positioned(
                bottom: -4,
                right: -4,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFF135BEC),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: isDark
                          ? const Color(0xFF101622)
                          : const Color(0xFFF6F6F8),
                      width: 2,
                    ),
                  ),
                  child: const Text(
                    '#1',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          
          // Team Name
          Text(
            'Manchester City',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w700,
              color: isDark ? Colors.white : const Color(0xFF0F172A),
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          
          // Competition Badge
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: isDark
                  ? const Color(0xFF1E3A8A).withValues(alpha: 0.3)
                  : const Color(0xFFDCEBFE),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.emoji_events,
                  size: 16,
                  color: isDark
                      ? const Color(0xFF93C5FD)
                      : const Color(0xFF1E40AF),
                ),
                const SizedBox(width: 6),
                Text(
                  'Premier League',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: isDark
                        ? const Color(0xFF93C5FD)
                        : const Color(0xFF1E40AF),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          
          // Quick Meta Info
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Column(
                children: [
                  Icon(
                    Icons.stadium,
                    size: 20,
                    color: theme.primaryColor,
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Etihad Stadium',
                    style: TextStyle(
                      fontSize: 14,
                      color: Color(0xFF94A3B8),
                    ),
                  ),
                ],
              ),
              Container(
                width: 1,
                height: 32,
                margin: const EdgeInsets.symmetric(horizontal: 24),
                color: isDark
                    ? const Color(0xFF1E293B)
                    : const Color(0xFFE2E8F0),
              ),
              Column(
                children: [
                  Icon(
                    Icons.person,
                    size: 20,
                    color: theme.primaryColor,
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Pep Guardiola',
                    style: TextStyle(
                      fontSize: 14,
                      color: Color(0xFF94A3B8),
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

  Widget _buildQuickStats(bool isDark) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: isDark ? const Color(0xFF1A2235) : Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: isDark
                      ? const Color(0xFF1E293B)
                      : const Color(0xFFE2E8F0),
                ),
              ),
              child: Column(
                children: [
                  Text(
                    '28',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w700,
                      color: isDark ? Colors.white : const Color(0xFF0F172A),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'MATCHES',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: isDark
                          ? const Color(0xFF94A3B8)
                          : const Color(0xFF64748B),
                      letterSpacing: 0.5,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: isDark ? const Color(0xFF1A2235) : Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: isDark
                      ? const Color(0xFF1E293B)
                      : const Color(0xFFE2E8F0),
                ),
              ),
              child: Stack(
                children: [
                  Positioned(
                    top: 0,
                    right: 0,
                    child: Icon(
                      Icons.sports_soccer,
                      size: 24,
                      color: Colors.grey.withValues(alpha: 0.1),
                    ),
                  ),
                  Column(
                    children: const [
                      Text(
                        '67',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF10B981),
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'GOALS',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF94A3B8),
                          letterSpacing: 0.5,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: isDark ? const Color(0xFF1A2235) : Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: isDark
                      ? const Color(0xFF1E293B)
                      : const Color(0xFFE2E8F0),
                ),
              ),
              child: Column(
                children: const [
                  Text(
                    '72%',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF135BEC),
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'WIN RATE',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF94A3B8),
                      letterSpacing: 0.5,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSquadTab(bool isDark) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Forwards Section
          _buildPositionSection(
            'Forwards',
            4,
            [
              _PlayerData(
                'Erling Haaland',
                'Norway',
                9,
                'FW',
                'https://lh3.googleusercontent.com/aida-public/AB6AXuAwHxRbVq859OPXZva9K9e3SzckDnODv_N6nhckmlmHsvHvBfd0DXKx_TNyqtUkF2AK66kiJzXB4x01yo-J8YZbYOHlOuOJElfXwVo7CNKWga863HJ98hD__tykZzLeWCHTM7BmCOCPgPYTWAktWE1e1ulyJLn3MgnzAvIhBSW5JRbKlbrs_iMQBmnmZG0nTLp4elLuphL3xQgwJvW2Ll_gRE37J_om2adV93XhtrLInXxxfY0eVL1ZeC5ZuKmoFcBkdD95YWTBE8g',
              ),
              _PlayerData(
                'Phil Foden',
                'England',
                47,
                'FW',
                'https://lh3.googleusercontent.com/aida-public/AB6AXuD62jIEDr_KBdGcVEDawAc-GOPQd0AVtpvwtKjvYX8RVZtW5_1TRNWB-XtNO4UNjTC5inshlVYOJTSdvVS5Ha5GwjaLmYNJZoHxBLB7Zoa1ECAh-TVeOiGmZ6xFzkgDfjjHgC02bYlkTNk5FWzVef-rnXa5RK1HZFijlwa2lHiUlTPoUXsGsLPCjT09C2kFzoIEyIfA6Qe7_oINWy6fxzRZeBzdYkqL6GoCWCP_Hv6XgXJTCGux6YyvVxn5P2Klxn3dKx_2A2OAzd0',
              ),
            ],
            Colors.red,
            isDark,
          ),
          
          const SizedBox(height: 16),
          
          // Midfielders Section
          _buildPositionSection(
            'Midfielders',
            6,
            [
              _PlayerData(
                'Kevin De Bruyne',
                'Belgium',
                17,
                'MF',
                'https://lh3.googleusercontent.com/aida-public/AB6AXuBFqXzjlVhAUQYqFN14WDZn3Nl7FEfXVx7NsjDcua3twupIDdxTKNZGpVJbOWNlmnsFhF9JTKylog4snJ7d66vCo6jrgCS8GPVFMryAEgUxksnR5YReNIzEc1mC6-JDbIaJffT6KKCJzrgGsxIo1dKQZ9O68npQgdDwtnHj2K3JrJKLtTRfUwNuGCLmHwTwwcjoZgKz6Bo8u10QU_VQfdpdnFlZdrtbif_exHJh_-FIg5jlA_8vpkR2VmB01IVo1d877JgfwlU_-oM',
                isCaptain: true,
              ),
              _PlayerData(
                'Rodri',
                'Spain',
                16,
                'MF',
                'https://lh3.googleusercontent.com/aida-public/AB6AXuC4SRnJ-Vx9tRpwcU8WF1N5cxo8VaF7MmxPEt74f6rIzozUt0xHfyrw-5dRLJiFAceJ1sS1LXAxkC7ajwINdXtzvPO7Xa-88lSmTiNsFYwSa1Fvi_FXqDh8eGrmC-F1mvU6431YA5ho2DOQgP8foJgWACRsOHHXefFT8-gDwJ4ObxK-3fUYXLuIFdGmewc-1p8dUFTBR5x-LOQybqUmA6tnPPiSdPT9NEexC984cNdXlAQaZmb6QcSvDiDJoMtwH-Lvn0_GNcoL4Zw',
              ),
              _PlayerData(
                'Bernardo Silva',
                'Portugal',
                20,
                'MF',
                'https://lh3.googleusercontent.com/aida-public/AB6AXuB0iUusRtXez5A-V-zsLD1MWeb4BpDM7F5BMCLd6mXAzGwCSdK3cy2tFd9xOLuzZOjE6Ls2J0hXHgFrJyPfk5jqqZtI2cQj931DF2lwismuqSZGg5gA6SCfuLG9UHw0M-6puVBv2B5ciIz67CfnynaNWcqrXB0swb28ApVn0Yg2fxyGlr192ILIky0w440Ao2zcc_AXBjKAbd8baQuOaxda4HnejkGuLH-i_h6kz8HUu5yIWY1MUK8CnYNQPteR4pGwNKRPZfDnWKE',
              ),
            ],
            Colors.green,
            isDark,
          ),
          
          const SizedBox(height: 16),
          
          // Defenders Section
          _buildPositionSection(
            'Defenders',
            5,
            [
              _PlayerData(
                'Ruben Dias',
                'Portugal',
                3,
                'DF',
                'https://lh3.googleusercontent.com/aida-public/AB6AXuDZsVK1TC0Bx0zACITk4Zm77A5_Y9BLPFGGq-JlWF2f47aFGmVWcJuWl6So70jKbkp-gZ_FYQ3PIAskyaadBe-JwZWRiNfr8vK8M-AeJSHFVZATnzrsqkmxc-z5ZyZoAZ_UxbsBaUT68vLYGgV82PLY5Gz79C089UsarDh9h3JC5OeqokO_weKLGGwEcrgbwVNjbkc8ZGUyxFcEzuwxyk3dPDwbgetfPvYoj6DAEUtgW9poy2_F4cPUe9b7DNPgAAO3-x-tmSPw4Fk',
              ),
            ],
            Colors.blue,
            isDark,
          ),
          
          const SizedBox(height: 80),
        ],
      ),
    );
  }

  Widget _buildPositionSection(
    String title,
    int playerCount,
    List<_PlayerData> players,
    Color positionColor,
    bool isDark,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: isDark ? Colors.white : const Color(0xFF0F172A),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 8,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: isDark
                      ? const Color(0xFF2D3748)
                      : const Color(0xFFE2E8F0),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  '$playerCount Players',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: isDark
                        ? const Color(0xFF94A3B8)
                        : const Color(0xFF64748B),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            children: players
                .map((player) => Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: _buildPlayerCard(player, positionColor, isDark),
                    ))
                .toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildPlayerCard(_PlayerData player, Color positionColor, bool isDark) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1A2235) : Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isDark ? const Color(0xFF1E293B) : const Color(0xFFE2E8F0),
        ),
      ),
      child: Row(
        children: [
          // Player Avatar with Position Badge
          Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  image: DecorationImage(
                    image: NetworkImage(player.imageUrl),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              Positioned(
                bottom: -4,
                right: -4,
                child: Container(
                  width: 20,
                  height: 20,
                  decoration: BoxDecoration(
                    color: positionColor,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: isDark
                          ? const Color(0xFF1A2235)
                          : Colors.white,
                      width: 2,
                    ),
                  ),
                  child: Center(
                    child: Text(
                      player.position,
                      style: const TextStyle(
                        fontSize: 8,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(width: 12),
          
          // Player Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  player.name,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: isDark ? Colors.white : const Color(0xFF0F172A),
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Row(
                  children: [
                    if (player.isCaptain) ...[
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: isDark
                              ? const Color(0xFFFDE047).withValues(alpha: 0.4)
                              : const Color(0xFFFEF3C7),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          'C',
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                            color: isDark
                                ? const Color(0xFFFDE047)
                                : const Color(0xFFA16207),
                          ),
                        ),
                      ),
                      const SizedBox(width: 6),
                    ],
                    Text(
                      player.nationality,
                      style: const TextStyle(
                        fontSize: 14,
                        color: Color(0xFF94A3B8),
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ],
            ),
          ),
          
          // Jersey Number
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: const Color(0xFF135BEC).withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Center(
              child: Text(
                '${player.number}',
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF135BEC),
                ),
              ),
            ),
          ),
        ],
      ),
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

class _PlayerData {
  final String name;
  final String nationality;
  final int number;
  final String position;
  final String imageUrl;
  final bool isCaptain;

  _PlayerData(
    this.name,
    this.nationality,
    this.number,
    this.position,
    this.imageUrl, {
    this.isCaptain = false,
  });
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
      padding: const EdgeInsets.only(top: 8),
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
