import 'package:flutter/material.dart';
import 'package:pia_platform/pages/recruit/create.dart';
import 'package:pia_platform/pages/recruit/detail.dart';

void main() {
  runApp(const PiaPlatformApp());
}

class PiaPlatformApp extends StatelessWidget {
  const PiaPlatformApp({super.key});

  @override
  Widget build(BuildContext context) {
    final base = ThemeData(
      useMaterial3: true,
      fontFamily: 'Pretendard',
      colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF2D6CDF)),
    );

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Pia Platform',
      theme: base.copyWith(
        scaffoldBackgroundColor: const Color(0xFFF4F7FB),
        appBarTheme: const AppBarTheme(
          centerTitle: false,
          backgroundColor: Colors.transparent,
          surfaceTintColor: Colors.transparent,
          elevation: 0,
          titleTextStyle: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w800,
            color: Color(0xFF1E293B),
          ),
        ),
        cardTheme: CardThemeData(
          color: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          hintStyle: TextStyle(color: Colors.blueGrey.shade300),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(color: Color(0xFF2D6CDF), width: 1.5),
          ),
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        ),
      ),
      home: const MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  final TextEditingController _searchController = TextEditingController();
  int _selectedIndex = 0;

  final List<_PostItem> _recruitPosts = List.generate(
    8,
    (i) => _PostItem(
      title: '피아노/협연 모집 #${i + 1}',
      summary: '공연 일정 조율 가능 · 경력자 우대 · 간단한 포트폴리오 환영',
      badge: i.isEven ? '급구' : '신규',
      location: i.isEven ? '서울' : '경기',
    ),
  );

  final List<_PostItem> _storyPosts = List.generate(
    7,
    (i) => _PostItem(
      title: '연주 팁 공유 #${i + 1}',
      summary: '실전에서 바로 쓰는 연습 루틴과 무대 긴장 완화 팁 정리',
      badge: 'HOT',
      location: '커뮤니티',
    ),
  );

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tabs = [
      _buildHome(),
      _buildRecruitGrid(),
      _buildSimpleList('음악 이야기', _storyPosts, Icons.forum_outlined),
      _buildSimpleList('이벤트/공연', _recruitPosts, Icons.event_outlined),
      _buildSimpleList('고객센터', _storyPosts, Icons.support_agent_outlined),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Pia Platform'),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const RecruitmentCreatePage()),
          );
        },
        icon: const Icon(Icons.edit_note_rounded),
        label: const Text('글쓰기'),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
              child: TextField(
                controller: _searchController,
                onSubmitted: (_) => _showSnack('검색 기능은 준비 중입니다.'),
                decoration: InputDecoration(
                  hintText: '관심 있는 모집글, 연주자, 공연을 검색해보세요',
                  prefixIcon: const Icon(Icons.search_rounded),
                  suffixIcon: IconButton(
                    onPressed: () => _showSnack('검색 기능은 준비 중입니다.'),
                    icon: const Icon(Icons.tune_rounded),
                  ),
                ),
              ),
            ),
            Expanded(child: tabs[_selectedIndex]),
          ],
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (value) => setState(() => _selectedIndex = value),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: '홈'),
          NavigationDestination(icon: Icon(Icons.campaign_outlined), selectedIcon: Icon(Icons.campaign), label: '모집'),
          NavigationDestination(icon: Icon(Icons.menu_book_outlined), selectedIcon: Icon(Icons.menu_book), label: '이야기'),
          NavigationDestination(icon: Icon(Icons.celebration_outlined), selectedIcon: Icon(Icons.celebration), label: '공연'),
          NavigationDestination(icon: Icon(Icons.person_outline), selectedIcon: Icon(Icons.person), label: '고객센터'),
        ],
      ),
    );
  }

  Widget _buildHome() {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 100),
      children: [
        _heroCard(),
        const SizedBox(height: 16),
        _sectionTitle('지금 인기 있는 모집글', Icons.local_fire_department_outlined),
        const SizedBox(height: 10),
        SizedBox(
          height: 220,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: _recruitPosts.length,
            separatorBuilder: (_, __) => const SizedBox(width: 12),
            itemBuilder: (context, index) {
              final item = _recruitPosts[index];
              return _recruitCard(item, width: 240);
            },
          ),
        ),
        const SizedBox(height: 18),
        _sectionTitle('빠른 메뉴', Icons.grid_view_rounded),
        const SizedBox(height: 10),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: const [
            _QuickChip(label: '프로필', icon: Icons.badge_outlined),
            _QuickChip(label: '레슨/클래스', icon: Icons.school_outlined),
            _QuickChip(label: '뮤직마켓', icon: Icons.shopping_bag_outlined),
            _QuickChip(label: '자료실', icon: Icons.folder_open_outlined),
          ],
        ),
      ],
    );
  }

  Widget _buildRecruitGrid() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final crossAxisCount = constraints.maxWidth < 700 ? 1 : 2;
        return GridView.builder(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 100),
          itemCount: _recruitPosts.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: crossAxisCount == 1 ? 2.4 : 1.9,
          ),
          itemBuilder: (context, index) => _recruitCard(_recruitPosts[index]),
        );
      },
    );
  }

  Widget _buildSimpleList(String title, List<_PostItem> items, IconData icon) {
    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 100),
      itemCount: items.length + 1,
      separatorBuilder: (_, __) => const SizedBox(height: 10),
      itemBuilder: (context, index) {
        if (index == 0) {
          return _sectionTitle(title, icon);
        }
        final item = items[index - 1];
        return Card(
          child: ListTile(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            title: Text(item.title, style: const TextStyle(fontWeight: FontWeight.w700)),
            subtitle: Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Text(item.summary, maxLines: 2, overflow: TextOverflow.ellipsis),
            ),
            trailing: const Icon(Icons.chevron_right_rounded),
            onTap: () => _showSnack('상세 페이지는 준비 중입니다.'),
          ),
        );
      },
    );
  }

  Widget _heroCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: const LinearGradient(
          colors: [Color(0xFF2D6CDF), Color(0xFF7A4DFF)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('환영합니다 👋', style: TextStyle(color: Colors.white70, fontSize: 14)),
          SizedBox(height: 8),
          Text(
            '모바일에서도 빠르게\n모집글과 공연을 확인하세요',
            style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w800),
          ),
        ],
      ),
    );
  }

  Widget _recruitCard(_PostItem item, {double? width}) {
    return SizedBox(
      width: width,
      child: Card(
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => RecruitmentDetailPage(
                  post: {
                    'title': item.title,
                    'summary': item.summary,
                    'location': item.location,
                  },
                ),
              ),
            );
          },
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                      decoration: BoxDecoration(
                        color: const Color(0xFFE9F0FF),
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: Text(item.badge, style: const TextStyle(fontWeight: FontWeight.w700, color: Color(0xFF2D6CDF))),
                    ),
                    const Spacer(),
                    const Icon(Icons.bookmark_border_rounded),
                  ],
                ),
                const SizedBox(height: 12),
                Text(item.title, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800)),
                const SizedBox(height: 8),
                Text(item.summary, maxLines: 2, overflow: TextOverflow.ellipsis, style: TextStyle(color: Colors.grey.shade700)),
                const Spacer(),
                Row(
                  children: [
                    const Icon(Icons.place_outlined, size: 16),
                    const SizedBox(width: 4),
                    Text(item.location, style: TextStyle(color: Colors.grey.shade600)),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _sectionTitle(String title, IconData icon) {
    return Row(
      children: [
        Icon(icon, color: const Color(0xFF2D6CDF)),
        const SizedBox(width: 8),
        Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
      ],
    );
  }

  void _showSnack(String message) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
  }
}

class _QuickChip extends StatelessWidget {
  final String label;
  final IconData icon;

  const _QuickChip({required this.label, required this.icon});

  @override
  Widget build(BuildContext context) {
    return ActionChip(
      avatar: Icon(icon, size: 18),
      label: Text(label),
      side: BorderSide(color: Colors.blueGrey.shade100),
      backgroundColor: Colors.white,
      onPressed: () {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('$label 메뉴는 준비 중입니다.')),
        );
      },
    );
  }
}

class _PostItem {
  final String title;
  final String summary;
  final String badge;
  final String location;

  const _PostItem({
    required this.title,
    required this.summary,
    required this.badge,
    required this.location,
  });
}
