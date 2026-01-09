import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class LeagueDetailsScreen extends StatefulWidget {
  const LeagueDetailsScreen({super.key});

  @override
  State<LeagueDetailsScreen> createState() => _LeagueDetailsScreenState();
}

class _LeagueDetailsScreenState extends State<LeagueDetailsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  int _selectedRound = 27;
  bool _isFavorite = true;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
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
                // League Header
                SliverToBoxAdapter(
                  child: _buildLeagueHeader(isDark),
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
                        Tab(text: 'Matches'),
                        Tab(text: 'Standings'),
                        Tab(text: 'Top Scorers'),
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
                      _buildMatchesTab(isDark),
                      _buildPlaceholderTab('Standings'),
                      _buildPlaceholderTab('Top Scorers'),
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
    final theme = Theme.of(context);
    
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
                  'Premier League',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                  ),
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              IconButton(
                onPressed: () {
                  setState(() {
                    _isFavorite = !_isFavorite;
                  });
                },
                icon: Icon(
                  _isFavorite ? Icons.star : Icons.star_outline,
                  color: theme.primaryColor,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLeagueHeader(bool isDark) {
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
                width: 250,
                height: 120,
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
              // League Logo
              Container(
                width: 96,
                height: 96,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.1),
                      blurRadius: 12,
                      spreadRadius: 2,
                    ),
                  ],
                  border: Border.all(
                    color: isDark
                        ? const Color(0xFF1E293B)
                        : const Color(0xFFE2E8F0),
                  ),
                ),
                padding: const EdgeInsets.all(16),
                child: Image.network(
                  'https://lh3.googleusercontent.com/aida-public/AB6AXuBcZZsyqR9XzYM90a6vwPIzYrsovfgVLwKovH0a4-GOVZa2MJNeLmEOd5ULd6KwkNSZvuXTC2LnMgXgW7q_FwxB3ybeXlJm6Sk_kByyMt4SSXUyXV-6YFO5oyOO4Qhe7R5EXmuiLkLLFgtLYC_F8UCjlF2JNVv2mj-Ptsdp1KdFOyJn6BJgUo5EEZLymn-r575dAiAybTQvG1NdYY_xxUyhldhl-d-s1u50O_UupSz7RKFpu3etkCKbcSfHhoNkEwB8b1hJAddeQJE',
                  fit: BoxFit.contain,
                ),
              ),
              const SizedBox(height: 12),
              
              // League Name
              Text(
                'Premier League',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                  color: isDark ? Colors.white : const Color(0xFF0F172A),
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              
              // Country and Season
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 20,
                    height: 14,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(2),
                      image: const DecorationImage(
                        image: NetworkImage(
                          'https://lh3.googleusercontent.com/aida-public/AB6AXuABW3B9mgBxjAuiTgYHEJ9IgHyEmEymBG-DeU5Ef4-ZkOJoPVwweCSCTxuu0D27vVdKXqPuGW46UfGmiCGGqtbcnCTxTRMHGl9aCexSyMfuJDfWBGI_wrvTdhUeT48EMOP-L2Pczyf7SILpmL1NLYwu8GThddkf6P6DD3M3M4Rn3hHjLNm0QF8289GVR7P6i-_ttUt1h67ev3J_RoQiu7ZGEzxahEOpdzMBboaGeKO1GmSZ_fBd1nt7niovjFlPiU21LSs2x_mCKEU',
                        ),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  const SizedBox(width: 6),
                  const Text(
                    'England',
                    style: TextStyle(
                      fontSize: 14,
                      color: Color(0xFF94A3B8),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Container(
                    width: 4,
                    height: 4,
                    margin: const EdgeInsets.symmetric(horizontal: 8),
                    decoration: const BoxDecoration(
                      color: Color(0xFF94A3B8),
                      shape: BoxShape.circle,
                    ),
                  ),
                  const Text(
                    '2023/24 Season',
                    style: TextStyle(
                      fontSize: 14,
                      color: Color(0xFF94A3B8),
                      fontWeight: FontWeight.w500,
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

  Widget _buildMatchesTab(bool isDark) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Round Selector
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: List.generate(5, (index) {
                final round = 26 + index;
                final isSelected = round == _selectedRound;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ElevatedButton(
                    onPressed: () {
                      setState(() {
                        _selectedRound = round;
                      });
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: isSelected
                          ? const Color(0xFF135BEC)
                          : (isDark
                              ? const Color(0xFF1C2433)
                              : Colors.white),
                      foregroundColor: isSelected
                          ? Colors.white
                          : (isDark
                              ? const Color(0xFF94A3B8)
                              : const Color(0xFF64748B)),
                      elevation: isSelected ? 4 : 0,
                      shadowColor: isSelected
                          ? const Color(0xFF135BEC).withValues(alpha: 0.3)
                          : null,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 10,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                        side: isSelected
                            ? BorderSide.none
                            : BorderSide(
                                color: isDark
                                    ? const Color(0xFF1E293B)
                                    : const Color(0xFFE2E8F0),
                              ),
                      ),
                    ),
                    child: Text(
                      'Round $round',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight:
                            isSelected ? FontWeight.w700 : FontWeight.w500,
                      ),
                    ),
                  ),
                );
              }),
            ),
          ),
          const SizedBox(height: 24),
          
          // Today's Matches
          Text(
            'Today, 24 Feb',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: isDark
                  ? const Color(0xFF94A3B8)
                  : const Color(0xFF64748B),
            ),
          ),
          const SizedBox(height: 12),
          
          // Live Match
          _buildLiveMatchCard(isDark),
          const SizedBox(height: 12),
          
          // Upcoming Matches
          _buildUpcomingMatchCard(
            'Man Utd',
            'Fulham',
            '15:00',
            'https://lh3.googleusercontent.com/aida-public/AB6AXuDmeQuiAM0SuWCq8MqiURspq-03JIm2Ve29rTgk4OM-SbbkfN_ly_xR-uLVuGy-pKHMOx8FY7oTdhPlMShMs90kiWYct2evAimcXwGgHxPEP-P6lw4TY8ZFieOW0hZ8LDFCp45ugN4MhX2MSipXQCKhIvx_aQx0K4-3rY2enkeP8FEenc_1L0v2h__7oApHaOmVmWCc-mxvomfpIjcAJ-GGKhgu5vP2Ks8ANd83HG1-Y-BG3RYhueN6ryRTxN1X8ehj38gK-SbdtVc',
            'https://lh3.googleusercontent.com/aida-public/AB6AXuAYbDACs_64_af_ncasg5fr5teXi97FMS5H3LCbeuhXji1EsnngW6JcKeOSMHGbwo0w6b5QFwk2niHMaujwZGmNdwlpl3zm8j7nrkSPXNw6J6nwbJ2jv9LXPQOTvGTwzojMHWBAE3iqeh_KfiZlYU99sQ1_i6dc17FItB4PtsYnGZvB_BoDxWynVSrKb0PlIpzmGUMhDzj5eoeHfGAAx2AQQnlW_SriuLuMFqYhrX9tM4MenJAu3bBjMZj-nPZbskzSpagpkHGVH-w',
            isDark,
          ),
          const SizedBox(height: 12),
          
          _buildUpcomingMatchCard(
            'Aston Villa',
            'Nottm Forest',
            '17:30',
            'https://lh3.googleusercontent.com/aida-public/AB6AXuBjaXMonfVE8H1nO_Clytkk9El0CNKwqmYIIj-99MV5YMiPbNbvGovfDxGKRbQwg8kIAiWvfPOb25a_1tmp6DdfSMQf-FqcY277WYv4hte8rIQ1FgBz6DjexJzfN7e84YJH8h4C6uX8rTZHToa4H2uhSyYXHG5PlRUAPQA90Vpb8TUW74lRmJMKK6Hh-GT2IQOtM0k5VrZjhefJv5-G7gSst1-cZKVPa1iptRttH8kwf9jbXPUnqkdUDQosc_pNLauZ4bVVb2-ZJAA',
            'https://lh3.googleusercontent.com/aida-public/AB6AXuAcIo9h1sb5HpM01Dv7-ML6BUGgB7a6-ay--WuTeumLy_JLhl4seKnldkrLp_1VVadUhlu7F2DTxdlP04MlkWMv5ybclJFjahL-ezOG1_C-WAX1GM-USeuhoLw4-gW1s1CsmGxqd-HEj_tZi5dFavf4v_Da1Mz7rAoY_le1j_tO6cGSCmJgSLxvpRCtFsZyolzr53BtUBazboU301KK4vuU5OAZicmGPPCUcnJCOIkTb8EN0T02QY35CvclwTmsBSd4iG2xPQI_kLM',
            isDark,
          ),
          
          const SizedBox(height: 24),
          
          // Tomorrow Section
          Text(
            'Tomorrow, 25 Feb',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: isDark
                  ? const Color(0xFF94A3B8)
                  : const Color(0xFF64748B),
            ),
          ),
          const SizedBox(height: 12),
          
          Opacity(
            opacity: 0.7,
            child: _buildUpcomingMatchCard(
              'Chelsea',
              'Liverpool',
              '14:00',
              'https://lh3.googleusercontent.com/aida-public/AB6AXuCySP9203Rr_xAnEZG5KBVPriOyPWfGpzzNN-Kl5TxCGRASCpI79oTmWWYobd8_eKCCQfqgEGJH-5yLZgoPTCFVbHeqjtXgJ72EKjM3gMbS22IUXFsYE4V0d-aguJQHDy6XbgVHM75K7Eaqn8OfD5JqPo5-mhOYq_aD6RXIYy7ZI106cnP_NTt9B7nfu4xK_WNT4RgzcpuYFBa9sZdzOmJC65LHOLLVw7Ww2qYRDOsQ5GfR2QEwDXlKYGso4FSG-9r8DTptilCr1TM',
              'https://lh3.googleusercontent.com/aida-public/AB6AXuCtah8ju3zQvh0SgkIwTvCoRv3Br6z4gP01zoDVDnPAO6JXBExtMKxVQafsx2nY4rTaCBCoFT0W9MI_vFP0bzPSckVBulWeLqoNKqxgbxGy6gg2SkQR53xU6wJy0-a5KGaa0YH85C2aeME8TADgqLkaVTR9Np5iuca-g9Ee75x2qUVIOQ2T392lqwrCxVIt7Re46tFda1XQLCR9H68q7EkiSDfJ0fGKDW3_KmFi8HQ1GLopem2VC6udTiHuVu4UQ--0Ylld_xXJ068',
              isDark,
            ),
          ),
          
          const SizedBox(height: 24),
          
          // Promotional Banner
          Container(
            height: 96,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
                colors: [
                  Color(0xFF135BEC),
                  Color(0xFF3B82F6),
                ],
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Stack(
              children: [
                Positioned(
                  right: -16,
                  bottom: -16,
                  child: Icon(
                    Icons.live_tv,
                    size: 80,
                    color: Colors.white.withValues(alpha: 0.2),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'SEASON PASS',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                          color: Colors.white.withValues(alpha: 0.8),
                          letterSpacing: 1.2,
                        ),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        'Watch All Matches Live',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 24),
          
          // Top Scorers Preview
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Top Scorers',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: isDark ? Colors.white : const Color(0xFF0F172A),
                ),
              ),
              TextButton(
                onPressed: () {},
                child: const Text(
                  'View All',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF135BEC),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          
          Container(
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
                _buildTopScorerItem(
                  1,
                  'Erling Haaland',
                  'Manchester City',
                  17,
                  'https://lh3.googleusercontent.com/aida-public/AB6AXuD9h6WcrA32PEVIAt7yyIjgAUVDfrOvACNwPTctU6mMlYteycSwc9r5mplwGmw_-e4bhX5MjdtNlS3NJdjLFjb6q1ClJofO1rekgdSKwsbJ6LuZAXCxIiQ1JtGNtiXN8G2CuHbhbiVR4XsgGvqtrXtE8D8Uegf3dt6HcT2f3XCeaCSx_4z32byT8k3Sl60m0dPputsgtwqLJ0FJErli5VFXDy2II0JdoLnoSejJ0vBRMxE-bJTq7JiEng_TgXMW06kjtEsyw_9lCaY',
                  'https://lh3.googleusercontent.com/aida-public/AB6AXuBo7qUrqPa02q0v9C0_ismJHCssgfCFdzjy4QrikHT_TLBsknc3BeFJZQH1F4OWnZmXW6sbORY-5Fm6wCzNeg8jpyuJ3NTZphsK42cuSBPmPQC0uMTereoiFtaz2OYs9P9ALY9CMMQasMbRb3Dv-IsRqbATbotLLY-K_YxluJhvzLM3vS4aoyKr51DS-wltNWC-BDM7PhlLBDMaeiWfL6E6dqStZdOn8veVGS4yrgJePvgQXCmkILH4AQSGF_Pp99ZDIxtN_PVkPSQ',
                  isDark,
                  true,
                ),
                Divider(
                  height: 1,
                  color: isDark
                      ? const Color(0xFF1E293B)
                      : const Color(0xFFE2E8F0),
                ),
                _buildTopScorerItem(
                  2,
                  'Mohamed Salah',
                  'Liverpool',
                  15,
                  'https://lh3.googleusercontent.com/aida-public/AB6AXuCWWTKB7sua_xOgEx11B7gimfCBsf1kv-0JYglf2qLaYj16aYYK1LrQrSxoD01tu64aMK4daDKPtcXvl1SesidSVNkulodcm_NgxLLinbIVrOL3PYOYJEvAd9d4-OGKr3c7v5dhgVEFLgbO57zkz1R4G90qsk1Oiq_v2MZ_yWN9GIilhPSWNol7B_ld8Ebc-X1xBVirGYqFgGymlhcMXOhoJXsGMS6wbqpGCAMA4doiYxc2Q5rHRgr5byayJr_wgHFVa0ZH89wXxLk',
                  'https://lh3.googleusercontent.com/aida-public/AB6AXuAV-fWiZRmJVgbgspK-uLr858SWhET1u4AbA6NJBWwAFj86c3ozH_xGivcr9GLlxzNa8Pq5HCh-Qd3elf3jyP1yiAWwJ_24z7r6MSbvNc4cCdl-pGm_TFTvIub-NlkGWkuGwmuNKA79YNwUCJ2qod7QPKGUne6hHOMWAw0hLB1PuUf8hwGSj5DPfhcIKwMX0sTODl2UMQe85hTenulryVfbkNCa3c26vyQfHclaXVZUaCGeShfT8zEl0nbD-AVPFtVfGypqOiNaaUw',
                  isDark,
                  false,
                ),
              ],
            ),
          ),
          const SizedBox(height: 80),
        ],
      ),
    );
  }

  Widget _buildLiveMatchCard(bool isDark) {
    return GestureDetector(
      onTap: () => context.push('/match-details'),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF1C2433) : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isDark ? const Color(0xFF1E293B) : const Color(0xFFE2E8F0),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: isDark ? 0.2 : 0.05),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          children: [
            // Live Indicator
            Align(
              alignment: Alignment.topRight,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 8,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: Colors.red.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.circle,
                      size: 6,
                      color: Colors.red,
                    ),
                    SizedBox(width: 4),
                    Text(
                      "LIVE 72'",
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        color: Colors.red,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 8),
            
            // Teams and Score
            Row(
              children: [
                // Home Team
                Expanded(
                  child: Column(
                    children: [
                      Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: isDark
                              ? const Color(0xFF2D3748)
                              : const Color(0xFFF6F6F8),
                          shape: BoxShape.circle,
                        ),
                        padding: const EdgeInsets.all(8),
                        child: Image.network(
                          'https://lh3.googleusercontent.com/aida-public/AB6AXuA6-rKc3T5H2EXzVYuBx-1Yf8z1yOo14zaaWQFqI5O3pohzmKNfkSFGDKCqlqS09LR1am-2oOdAHqI-ksDCjFSlutrWw8Bn1VW158ra4cDlQqMu97RAL8HJ3wTqaA42mS_BRO2LDnZ4qO-ss4giRkXrrhPmFWUqnMa6pg6FjKFgifJ4jBRAU6qioEcUhT9nUKutpX7_ZPVjkNsd-iZ9iXFgrO2u4nSU_nicNUUbar1XaD2SDqDHE-qTP1lEbH4XNGSLxXw2zN6qIbQ',
                          fit: BoxFit.contain,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Arsenal',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                        ),
                        textAlign: TextAlign.center,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                
                // Score
                Expanded(
                  child: Column(
                    children: [
                      Text(
                        '2 - 1',
                        style: TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.w900,
                          color: isDark ? Colors.white : const Color(0xFF0F172A),
                        ),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        '2nd Half',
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
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: isDark
                              ? const Color(0xFF2D3748)
                              : const Color(0xFFF6F6F8),
                          shape: BoxShape.circle,
                        ),
                        padding: const EdgeInsets.all(8),
                        child: Image.network(
                          'https://lh3.googleusercontent.com/aida-public/AB6AXuCtNeVeoF_GLQQw7N9OjZ4aTZQdPdoBToITrPXZNf-r4QYFeKe-8iF7ajQVYYtvwLb6Pyj8dlVD3zhsPDxUcLVNsSkSJvl4OpdOkD4s1EWYfRwYnQhHoH0sFxLsthWgSzeBw6-s0iOyS55opCv0mu8CPUknHCJK2pAmGBEUmFIqs7yRsnvtPHrkHRuhiUdsXq9olI1xCh63_7dtESnqPO-N-X2Vcy56qzaHKKE2051J2TNHVMwZnpJOMEvl7CQCD2nPi1bhfGO_U_A',
                          fit: BoxFit.contain,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Newcastle',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                        ),
                        textAlign: TextAlign.center,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            
            Divider(
              height: 24,
              color: isDark ? const Color(0xFF1E293B) : const Color(0xFFE2E8F0),
            ),
            
            // Stadium
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.stadium,
                  size: 14,
                  color: isDark
                      ? const Color(0xFF94A3B8)
                      : const Color(0xFF64748B),
                ),
                const SizedBox(width: 4),
                const Text(
                  'Emirates Stadium',
                  style: TextStyle(
                    fontSize: 12,
                    color: Color(0xFF94A3B8),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildUpcomingMatchCard(
    String homeTeam,
    String awayTeam,
    String time,
    String homeLogo,
    String awayLogo,
    bool isDark,
  ) {
    return GestureDetector(
      onTap: () => context.push('/match-details'),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF1C2433) : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isDark ? const Color(0xFF1E293B) : const Color(0xFFE2E8F0),
          ),
        ),
        child: Row(
          children: [
            // Home Team
            Expanded(
              child: Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: isDark
                          ? const Color(0xFF2D3748)
                          : const Color(0xFFF6F6F8),
                      shape: BoxShape.circle,
                    ),
                    padding: const EdgeInsets.all(6),
                    child: Image.network(
                      homeLogo,
                      fit: BoxFit.contain,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      homeTeam,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
            
            // Time
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 6,
              ),
              decoration: BoxDecoration(
                color: isDark
                    ? const Color(0xFF2D3748)
                    : const Color(0xFFF6F6F8),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text(
                time,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: isDark ? Colors.white : const Color(0xFF0F172A),
                ),
              ),
            ),
            
            // Away Team
            Expanded(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Expanded(
                    child: Text(
                      awayTeam,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                      textAlign: TextAlign.right,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: isDark
                          ? const Color(0xFF2D3748)
                          : const Color(0xFFF6F6F8),
                      shape: BoxShape.circle,
                    ),
                    padding: const EdgeInsets.all(6),
                    child: Image.network(
                      awayLogo,
                      fit: BoxFit.contain,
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

  Widget _buildTopScorerItem(
    int rank,
    String name,
    String team,
    int goals,
    String playerImage,
    String teamLogo,
    bool isDark,
    bool isFirst,
  ) {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          // Rank
          SizedBox(
            width: 16,
            child: Text(
              '$rank',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: isDark
                    ? const Color(0xFF94A3B8)
                    : const Color(0xFF64748B),
              ),
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(width: 16),
          
          // Player Image with Team Badge
          Stack(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  image: DecorationImage(
                    image: NetworkImage(playerImage),
                    fit: BoxFit.cover,
                  ),
                  border: Border.all(
                    color: isDark ? const Color(0xFF1C2433) : Colors.white,
                    width: 2,
                  ),
                ),
              ),
              Positioned(
                bottom: -2,
                right: -2,
                child: Container(
                  width: 20,
                  height: 20,
                  decoration: BoxDecoration(
                    color: isDark ? const Color(0xFF2D3748) : Colors.white,
                    shape: BoxShape.circle,
                  ),
                  padding: const EdgeInsets.all(2),
                  child: Image.network(
                    teamLogo,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(width: 12),
          
          // Name and Team
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: isDark ? Colors.white : const Color(0xFF0F172A),
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  team,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Color(0xFF94A3B8),
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          
          // Goals
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 4,
            ),
            decoration: BoxDecoration(
              color: isFirst
                  ? const Color(0xFF135BEC).withValues(alpha: 0.1)
                  : (isDark
                      ? const Color(0xFF2D3748)
                      : const Color(0xFFF6F6F8)),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              '$goals',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: isFirst
                    ? const Color(0xFF135BEC)
                    : (isDark ? Colors.white : const Color(0xFF0F172A)),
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
