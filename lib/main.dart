import 'package:flutter/material.dart';
import 'package:pia_platform/pages/recruit/detail.dart';
import 'package:pia_platform/pages/recruit/create.dart';
import 'package:pia_platform/pages/recruit/edit.dart'; 

void main() {
  runApp(const PiaPlatformApp());
}

class PiaPlatformApp extends StatelessWidget {
  const PiaPlatformApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pia Platform',
      theme: ThemeData(
        fontFamily: 'Pretendard',
        colorScheme: ColorScheme.fromSwatch(primarySwatch: Colors.blue)
            .copyWith(secondary: Colors.amber),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: Colors.black87,
          elevation: 1,
          titleTextStyle: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
      ).copyWith(
        // TabBarTheme 대신 TabBarThemeData로 변경
        tabBarTheme: const TabBarThemeData(
          labelColor: Colors.blue,  // [700] 대신 기본 Colors.blue 사용
          unselectedLabelColor: Colors.black54,
          indicatorSize: TabBarIndicatorSize.tab,
          // 인디케이터도 단순화
          indicator: UnderlineTabIndicator(
            borderSide: BorderSide(
              width: 3,
              color: Colors.blue,
            ),
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.blue,  // primary 대신 backgroundColor
            foregroundColor: Colors.white, // onPrimary 대신 foregroundColor
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
        ),
      ),
      home: const MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({Key? key}) : super(key: key);

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> with SingleTickerProviderStateMixin {
  // 새롭게 바뀐 메뉴명들!
  final List<String> menuTitles = [    '홈', '모집/협연', '연주자 프로필', '음악 이야기', '뮤직 마켓', '자료실', '레슨/클래스', '이벤트/공연', '고객센터' ];

  late TabController _tabController;
  final TextEditingController _searchController = TextEditingController();

  // 더미데이터 생성 함수 - 이제 제목에 따라 달라질 수 있도록 파라미터 추가
  List<Map<String, String>> generateDummyItems(String prefix, int count, {bool isList = false}) {
    return List.generate(count, (index) => {
      'title': '$prefix #${index + 1}',
      'summary': isList ? '짧은 내용 요약이 여기에 표시됩니다.' : '$prefix 상세 설명이 여기에 들어갑니다. (더 긴 내용)',
      'thumbnail': '', // 이미지 등 추가 가능
    });
  }

  // 각 섹션 더미 데이터 (새로운 메뉴명에 맞게)
  late final List<Map<String, String>> recruitmentPosts; // 모집/협연
  late final List<Map<String, String>> musicianProfiles; // 연주자 프로필
  late final List<Map<String, String>> musicStories; // 음악 이야기 (리스트형)
  late final List<Map<String, String>> musicMarketItems; // 뮤직 마켓
  late final List<Map<String, String>> musicResources; // 자료실
  late final List<Map<String, String>> lessonsClasses; // 레슨/클래스
  late final List<Map<String, String>> eventsPerformances; // 이벤트/공연

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: menuTitles.length, vsync: this);

    // 각각 개수 맞춰서 데이터 생성
    recruitmentPosts = generateDummyItems('모집/협연', 9);
    musicianProfiles = generateDummyItems('연주자', 9);
    musicStories = generateDummyItems('음악 이야기', 10, isList: true); // 커뮤니티는 리스트형
    musicMarketItems = generateDummyItems('뮤직 마켓', 9);
    musicResources = generateDummyItems('자료실', 9);
    lessonsClasses = generateDummyItems('레슨/클래스', 9);
    eventsPerformances = generateDummyItems('이벤트/공연', 9);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _onSearch() {
    final keyword = _searchController.text.trim();
    if (keyword.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('검색어를 입력해주세요!')),
      );
      return;
    }
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('검색어: "$keyword" (검색 기능은 추후 구현예정)')),
    );
    // 실제 검색 결과 페이지로 이동 또는 UI 업데이트 로직 추가
  }

  // 그리드 섹션 위젯
  Widget buildGridSection(String title, List<Map<String, String>> items) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Text(title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        ),
        GridView.builder(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          shrinkWrap: true, // 그리드 뷰 크기를 내용물에 맞춰 축소
          physics: const NeverScrollableScrollPhysics(), // 내부 스크롤 방지
          itemCount: items.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3, // 3열 바둑판 배열
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 0.7, // 카드 비율 조정 (높이를 좀 더 길게)
          ),
          itemBuilder: (context, index) {
            final item = items[index];
            return GestureDetector(
              onTap: () {
                if (title == '지금 바로 참여하세요!') {  // 모집/협연 섹션일 경우
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => RecruitmentDetailPage(post: item),
                    ),
                  );
                } else {
                  // 다른 섹션들은 일단 스낵바로 표시
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('${item['title']} 클릭됨')),
                  );
                }
              },
              child: Card(
                elevation: 4,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.blue.shade50,
                          borderRadius: const BorderRadius.vertical(top: Radius.circular(15)),
                        ),
                        child: Icon(Icons.piano, size: 48, color: Theme.of(context).primaryColor),
                        alignment: Alignment.center,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item['title'] ?? '',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            item['summary'] ?? '',
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  // 리스트 섹션 위젯
  Widget buildListSection(String title, List<Map<String, String>> items) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Text(title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        ),
        ListView.separated(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: items.length,
          separatorBuilder: (_, __) => const Divider(height: 1, indent: 0, endIndent: 0),
          itemBuilder: (context, index) {
            final item = items[index];
            return ListTile(
              contentPadding: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
              leading: Icon(Icons.forum, color: Theme.of(context).primaryColor), // 아이콘 추가
              title: Text(
                item['title'] ?? '',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
              ),
              subtitle: Text(
                item['summary'] ?? '',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
              ),
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('${item['title']} 클릭됨')),
                );
                // 여기에 상세 페이지 이동 로직 추가
              },
            );
          },
        ),
      ],
    );
  }


  // _MainScreenState 클래스 내에 있는 build 메서드 수정
@override
Widget build(BuildContext context) {
  return Scaffold(
    appBar: AppBar(
      title: const Text('Pia Platform'),
      leading: Builder(
        builder: (BuildContext context) {
          return IconButton(
            icon: const Icon(Icons.menu),
            onPressed: () {
              Scaffold.of(context).openDrawer();
            },
            tooltip: MaterialLocalizations.of(context).openAppDrawerTooltip,
          );
        },
      ),
      bottom: TabBar(
        controller: _tabController,
        isScrollable: true,
        tabs: menuTitles.map((title) => Tab(text: title)).toList(),
      ),
    ),
    drawer: Drawer(
      // 기존 Drawer 내용 유지
      // ...
    ),
    body: Column(
      children: [
        // 검색창 영역
        Padding(
          padding: const EdgeInsets.all(12.0),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _searchController,
                  decoration: InputDecoration(
                    hintText: '궁금한 내용을 검색해보세요!',
                    prefixIcon: const Icon(Icons.search),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                      borderSide: BorderSide.none,
                    ),
                    filled: true,
                    fillColor: Colors.grey.shade100,
                    contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 0),
                  ),
                  onSubmitted: (_) => _onSearch(),
                ),
              ),
              const SizedBox(width: 8),
              ElevatedButton(
                onPressed: _onSearch,
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text('검색'),
              ),
            ],
          ),
        ),
        // 본문 영역 - TabBarView로 변경
        // 본문 영역 - TabBarView로 변경
        Expanded(
          child: TabBarView(
            controller: _tabController,
            children: [
              // 각 탭에 해당하는 화면들
              _buildHomeTab(),
              _buildRecruitmentTab(),     // 모집/협연
              _buildProfileTab(),         // 연주자 프로필
              _buildCommunityTab(),       // 음악 이야기
              _buildMarketTab(),          // 뮤직 마켓
              _buildResourceTab(),        // 자료실
              _buildLessonTab(),          // 레슨/클래스
              _buildEventTab(),           // 이벤트/공연
              _buildCustomerServiceTab(), // 고객센터
            ],
          ),
        ),
      ],
    ),
    floatingActionButton: FloatingActionButton.extended(
      onPressed: () {
        _showCategorySelectionDialog(context);
      },
      icon: const Icon(Icons.edit),
      label: const Text('글쓰기'),
      backgroundColor: Theme.of(context).primaryColor,
      foregroundColor: Colors.white,
    ),
  );
}

// 모집/협연 및 이벤트/공연 더미데이터는 _buildHomeTab() 내에서 사용하기 위해 잠시 재정의.
// 실제 앱에서는 이 데이터를 별도의 Provider나 Service에서 가져오게 돼!
// (이전에 정의했던 _buildRecruitmentTab 등과 데이터가 중복되지만, 여기서는 홈 화면 특화된 요약본이라 생각하자!)

Widget _buildHomeTab() {
  // 홈 화면용 모집/협연 더미데이터 (예: 핫한 게시물 3개 정도)
  List<Map<String, String>> homeRecruitmentData = [
    {
      'title': '서울 강남 피아노 반주자 급구! #1',
      'summary': '강남구 소재 학원 반주자 구합니다. 주 2회, 페이 협의 가능. 빠른 연락 주세요!',
      'location': '서울',
      'instrument': '피아노',
      'salary': '시간당 2.5만원',
    },
    {
      'title': '성악 전공 반주자 모십니다 #2',
      'summary': '성악 레슨 반주입니다. 성실하고 경험 있는 분 환영. 경기 지역.',
      'location': '경기',
      'instrument': '피아노',
      'salary': '회당 4만원',
    },
    {
      'title': '버스킹 기타 연주자 구함 #3',
      'summary': '주말 버스킹 팀 합류할 기타 연주자 구합니다. 재즈/팝 가능자 우대.',
      'location': '서울',
      'instrument': '기타',
      'salary': '페이 협의',
    },
  ];

  // 홈 화면용 이벤트/공연 더미데이터 (예: 주목할 만한 공연 3개 정도)
  List<Map<String, String>> homeEventsPerformances = [
    {
      'title': '2025 가을 정기 연주회',
      'summary': '베토벤 교향곡 5번 \'운명\'. 놓치지 마세요!',
      'date': '2025-11-15',
      'location': '예술의전당 콘서트홀',
      'image': 'https://via.placeholder.com/150', // 실제 이미지 URL로 교체
    },
    {
      'title': '재즈 트리오 \'블루스카이\' 라이브',
      'summary': '깊어가는 가을밤, 감미로운 재즈 선율에 빠져보세요.',
      'date': '2025-11-20',
      'location': '홍대 재즈 클럽',
      'image': 'https://via.placeholder.com/150',
    },
    {
      'title': '어린이 뮤지컬 \'음악탐험대\'',
      'summary': '온 가족이 함께 즐기는 신나는 음악 모험!',
      'date': '2025-12-01',
      'location': '어린이대공원 상상마당',
      'image': 'https://via.placeholder.com/150',
    },
  ];

  // 홈 화면용 추천 프로필 더미데이터 (3개 정도)
  List<Map<String, String>> homeProfileData = [
    {
      'name': '김플루트', 'instrument': '플루트', 'genre': '클래식',
      'description': '3년 경력의 전문 플루티스트. 웨딩 연주, 행사 반주 전문.',
    },
    {
      'name': '박재즈', 'instrument': '드럼', 'genre': '재즈',
      'description': '활기찬 드럼 연주로 밴드의 리듬을 책임집니다.',
    },
    {
      'name': '이보컬', 'instrument': '보컬', 'genre': 'K-POP',
      'description': '다양한 장르를 소화하는 파워풀한 보컬. 오디션 및 축가 전문.',
    },
  ];

  return SingleChildScrollView(
    child: Padding(
      padding: const EdgeInsets.all(12.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 환영 메시지 또는 오늘의 추천 같은 섹션 (선택 사항)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0),
            child: Text(
              '환영합니다, jane님!',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.blue[800],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 16.0),
            child: Text(
              '음악으로 가득한 하루를 시작해보세요!',
              style: TextStyle(fontSize: 16, color: Colors.grey[600]),
            ),
          ),

          // '모집/협연' 섹션
          _buildSectionTitle('지금 바로 참여하세요!', Icons.record_voice_over),
          SizedBox(
            height: 220, // 높이 고정
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: homeRecruitmentData.length,
              itemBuilder: (context, index) {
                final item = homeRecruitmentData[index];
                return GestureDetector(
                  onTap: () {
                    // 모집/협연 상세 페이지로 이동
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => RecruitmentDetailPage(post: item),
                      ),
                    );
                  },
                  child: Card(
                    margin: const EdgeInsets.only(right: 12),
                    elevation: 2,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    child: SizedBox(
                      width: 180, // 카드 너비 고정
                      child: Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item['title'] ?? '',
                              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              item['summary'] ?? '',
                              style: const TextStyle(fontSize: 13, color: Colors.grey),
                              maxLines: 3,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const Spacer(),
                            Row(
                              children: [
                                Icon(Icons.location_on, size: 14, color: Colors.blue[700]),
                                const SizedBox(width: 4),
                                Text(item['location'] ?? '', style: TextStyle(fontSize: 12, color: Colors.blue[700])),
                              ],
                            ),
                            Row(
                              children: [
                                Icon(Icons.music_note, size: 14, color: Colors.purple[700]),
                                const SizedBox(width: 4),
                                Text(item['instrument'] ?? '', style: TextStyle(fontSize: 12, color: Colors.purple[700])),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 20),

          // '연주자 프로필' 섹션 (간단하게)
          _buildSectionTitle('🌟 주목할 만한 연주자', Icons.stars),
          SizedBox(
            height: 180,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: homeProfileData.length,
              itemBuilder: (context, index) {
                final item = homeProfileData[index];
                return Card(
                  margin: const EdgeInsets.only(right: 12),
                  elevation: 2,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  child: SizedBox(
                    width: 150,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CircleAvatar(
                          backgroundColor: Colors.lightBlue.shade100,
                          radius: 30,
                          child: const Icon(Icons.person, size: 30, color: Colors.lightBlue),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          item['name'] ?? '',
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                        ),
                        Text(
                          '${item['instrument']} (${item['genre']})',
                          style: const TextStyle(fontSize: 12, color: Colors.grey),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 20),


          // '주변의 공연/이벤트' 섹션
          _buildSectionTitle('📣 놓치지 마세요! 공연/이벤트', Icons.event),
          SizedBox(
            height: 250, // 높이 고정
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: homeEventsPerformances.length,
              itemBuilder: (context, index) {
                final item = homeEventsPerformances[index];
                return Card(
                  margin: const EdgeInsets.only(right: 12),
                  elevation: 2,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  child: SizedBox(
                    width: 250, // 카드 너비 고정
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          flex: 3,
                          child: Container(
                            decoration: BoxDecoration(
                              image: DecorationImage(
                                image: NetworkImage(item['image'] ?? 'https://via.placeholder.com/150'),
                                fit: BoxFit.cover,
                              ),
                              borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                            ),
                          ),
                        ),
                        Expanded(
                          flex: 2,
                          child: Padding(
                            padding: const EdgeInsets.all(12.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item['title'] ?? '',
                                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  item['date'] ?? '',
                                  style: const TextStyle(fontSize: 13, color: Colors.red),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  item['location'] ?? '',
                                  style: const TextStyle(fontSize: 13, color: Colors.grey),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 20),

          // 추가적인 섹션들을 여기에 넣어주면 돼 (예: 신규 뮤직 마켓 상품, 최근 음악 이야기 등)
          // _buildSectionTitle('📰 최신 음악 이야기', Icons.chat),
          // const Text('여기에 최신 커뮤니티 글 목록'),
          // const SizedBox(height: 20),

          // _buildSectionTitle('💰 새로운 마켓 상품', Icons.shopping_bag),
          // const Text('여기에 최신 뮤직 마켓 상품 목록'),
          // const SizedBox(height: 20),

        ],
      ),
    ),
  );
}

// 섹션 타이틀 위젯 헬퍼 함수 (재사용성을 위해 별도로 정의)
Widget _buildSectionTitle(String title, IconData icon) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 12.0),
    child: Row(
      children: [
        Icon(icon, color: Colors.blue[700], size: 24),
        const SizedBox(width: 8),
        Text(
          title,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    ),
  );
}

// 음악 이야기 탭 (커뮤니티)
Widget _buildCommunityTab() {
  List<Map<String, String>> communityData = List.generate(10, (index) => {
    'title': '${index % 3 == 0 ? "질문" : index % 3 == 1 ? "후기" : "정보공유"}: ${index % 2 == 0 ? "연주회 준비 팁" : "악기 관리 방법"} #${index + 1}',
    'summary': '${index % 3 == 0 ? "처음으로 연주회를 준비하고 있어요. 조언 부탁드려요!" : index % 3 == 1 ? "어제 참석한 연주회 후기입니다." : "악기 관리에 대한 꿀팁 공유합니다."}',
    'author': '음악${index + 1}',
    'date': '2025-${10 - (index % 3)}-${20 - (index % 10)}',
    'likes': '${index * 3 + 5}',
    'comments': '${index * 2 + 1}',
  });

  return ListView.separated(
    padding: const EdgeInsets.all(12),
    itemCount: communityData.length,
    separatorBuilder: (context, index) => const Divider(height: 1),
    itemBuilder: (context, index) {
      final item = communityData[index];
      return ListTile(
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: item['title']?.contains('질문') == true ? Colors.blue[100] : 
                      item['title']?.contains('후기') == true ? Colors.green[100] : Colors.amber[100],
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(
                item['title']?.split(':')[0] ?? '',
                style: TextStyle(
                  fontSize: 12,
                  color: item['title']?.contains('질문') == true ? Colors.blue[700] : 
                        item['title']?.contains('후기') == true ? Colors.green[700] : Colors.amber[700],
                ),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                item['title']?.split(': ')[1] ?? '',
                style: const TextStyle(fontWeight: FontWeight.bold),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              item['summary'] ?? '',
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                Text(item['author'] ?? '', style: const TextStyle(fontSize: 12, color: Colors.grey)),
                const SizedBox(width: 8),
                Text(item['date'] ?? '', style: const TextStyle(fontSize: 12, color: Colors.grey)),
                const Spacer(),
                Icon(Icons.thumb_up, size: 14, color: Colors.grey[600]),
                const SizedBox(width: 4),
                Text(item['likes'] ?? '0', style: const TextStyle(fontSize: 12, color: Colors.grey)),
                const SizedBox(width: 8),
                Icon(Icons.comment, size: 14, color: Colors.grey[600]),
                const SizedBox(width: 4),
                Text(item['comments'] ?? '0', style: const TextStyle(fontSize: 12, color: Colors.grey)),
              ],
            ),
          ],
        ),
        onTap: () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('${item['title']} 게시글 상세 페이지는 곧 구현됩니다!')),
          );
        },
      );
    },
  );
}

// 모집/협연 탭
Widget _buildRecruitmentTab() {
  // 모집/협연 탭 - 더미데이터 10개
  List<Map<String, String>> recruitmentData = List.generate(10, (index) => {
    'title': '피아노 반주자 급구 #${index + 1}',
    'summary': '${index % 2 == 0 ? "서울" : "경기"} 지역 ${index % 3 == 0 ? "교회" : "학원"} 반주자 구합니다. 페이 협의 가능.',
    'location': index % 2 == 0 ? '서울' : '경기',
    'instrument': '피아노',
    'salary': '시간당 ${20 + index}만원',
  });

  return ListView.separated(
    padding: const EdgeInsets.all(12),
    itemCount: recruitmentData.length,
    separatorBuilder: (context, index) => const Divider(),
    itemBuilder: (context, index) {
      final item = recruitmentData[index];
      return ListTile(
        title: Text(
          item['title'] ?? '',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(item['summary'] ?? ''),
            const SizedBox(height: 4),
            Row(
              children: [
                Icon(Icons.location_on, size: 14, color: Colors.blue[700]),
                const SizedBox(width: 4),
                Text(item['location'] ?? '', style: TextStyle(color: Colors.blue[700], fontSize: 12)),
                const SizedBox(width: 8),
                Icon(Icons.music_note, size: 14, color: Colors.purple[700]),
                const SizedBox(width: 4),
                Text(item['instrument'] ?? '', style: TextStyle(color: Colors.purple[700], fontSize: 12)),
                const SizedBox(width: 8),
                Icon(Icons.attach_money, size: 14, color: Colors.green[700]),
                const SizedBox(width: 4),
                Text(item['salary'] ?? '', style: TextStyle(color: Colors.green[700], fontSize: 12)),
              ],
            ),
          ],
        ),
        onTap: () {
          // 상세 페이지로 이동
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => RecruitmentDetailPage(post: item)),
          );
        },
      );
    },
  );
}

// 연주자 프로필 탭
Widget _buildProfileTab() {
  List<Map<String, String>> profileData = List.generate(10, (index) => {
    'title': '${index % 3 == 0 ? "피아노" : index % 3 == 1 ? "바이올린" : "첼로"} 연주자 ${index + 1}',
    'summary': '${index + 3}년 경력의 ${index % 3 == 0 ? "피아노" : index % 3 == 1 ? "바이올린" : "첼로"} 연주자입니다. ${index % 2 == 0 ? "클래식" : "재즈"} 전공.',
    'instrument': index % 3 == 0 ? '피아노' : index % 3 == 1 ? '바이올린' : '첼로',
    'experience': '${index + 3}년',
    'location': index % 4 == 0 ? '서울' : index % 4 == 1 ? '부산' : index % 4 == 2 ? '대구' : '인천',
    'genre': index % 2 == 0 ? '클래식' : '재즈',
  });

    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: profileData.length,
      itemBuilder: (context, index) {
        final item = profileData[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: ListTile(
            contentPadding: const EdgeInsets.all(16),
            leading: CircleAvatar(
              backgroundColor: Colors.blue.shade100,
              child: Icon(Icons.person, color: Colors.blue.shade700),
            ),
            title: Text(
              item['title'] ?? '',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item['summary'] ?? ''),
                const SizedBox(height: 4),
                Wrap(
                  spacing: 8,
                  children: [
                    Chip(
                      label: Text(item['instrument'] ?? ''),
                      backgroundColor: Colors.blue.shade50,
                      labelStyle: TextStyle(color: Colors.blue.shade700, fontSize: 12),
                    ),
                    Chip(
                      label: Text(item['location'] ?? ''),
                      backgroundColor: Colors.green.shade50,
                      labelStyle: TextStyle(color: Colors.green.shade700, fontSize: 12),
                    ),
                    Chip(
                      label: Text(item['genre'] ?? ''),
                      backgroundColor: Colors.amber.shade50,
                      labelStyle: TextStyle(color: Colors.amber.shade700, fontSize: 12),
                    ),
                  ],
                ),
              ],
            ),
            onTap: () {
              // 프로필 상세 페이지로 이동 (아직 구현 안됨)
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('${item['title']} 프로필 상세 페이지는 곧 구현됩니다!')),
              );
            },
          ),
        );
      },
    );
  }

// 뮤직 마켓 탭 - 이어서
Widget _buildMarketTab() {
  List<Map<String, String>> marketData = List.generate(10, (index) => {
    'title': '${index % 4 == 0 ? "피아노" : index % 4 == 1 ? "바이올린" : index % 4 == 2 ? "기타" : "드럼"} ${index % 2 == 0 ? "판매" : "구매"}',
    'summary': '${index % 2 == 0 ? "상태 좋은 " : ""}${index % 4 == 0 ? "피아노" : index % 4 == 1 ? "바이올린" : index % 4 == 2 ? "기타" : "드럼"} ${index % 2 == 0 ? "팝니다" : "삽니다"}. ${index % 2 == 0 ? "2년 사용" : ""}',
    'price': '${(index + 1) * 10}만원',
    'location': index % 5 == 0 ? '서울' : index % 5 == 1 ? '부산' : index % 5 == 2 ? '대구' : index % 5 == 3 ? '인천' : '광주',
    'date': '2025-${10 - (index % 3)}-${20 - (index % 10)}',
  });

  return GridView.builder(
    padding: const EdgeInsets.all(12),
    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
      crossAxisCount: 2,
      mainAxisSpacing: 10,
      crossAxisSpacing: 10,
      childAspectRatio: 0.8,
    ),
    itemCount: marketData.length,
    itemBuilder: (context, index) {
      final item = marketData[index];
      return GestureDetector(
        onTap: () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('${item['title']} 상세 페이지는 곧 구현됩니다!')),
          );
        },
        child: Card(
          elevation: 3,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 3,
                child: Container(
                  decoration: BoxDecoration(
                    color: item['title']?.contains('피아노') == true ? Colors.blue[100] :
                          item['title']?.contains('바이올린') == true ? Colors.purple[100] :
                          item['title']?.contains('기타') == true ? Colors.amber[100] : Colors.green[100],
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                  ),
                  width: double.infinity,
                  child: Center(
                    child: Icon(
                      item['title']?.contains('피아노') == true ? Icons.piano :
                      item['title']?.contains('바이올린') == true ? Icons.music_note :
                      item['title']?.contains('기타') == true ? Icons.music_video : Icons.audiotrack,
                      size: 50,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              Expanded(
                flex: 2,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item['title'] ?? '',
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        item['price'] ?? '',
                        style: TextStyle(color: Colors.red[700], fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          Icon(Icons.location_on, size: 12, color: Colors.grey[600]),
                          const SizedBox(width: 2),
                          Text(item['location'] ?? '', style: const TextStyle(fontSize: 12, color: Colors.grey)),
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
    },
  );
}

// 자료실 탭 - 이어서
Widget _buildResourceTab() {
  List<Map<String, String>> resourceData = List.generate(10, (index) => {
    'title': '${index % 3 == 0 ? "클래식" : index % 3 == 1 ? "재즈" : "팝"} ${index % 2 == 0 ? "악보" : "연주 영상"}',
    'summary': '${index % 3 == 0 ? "베토벤" : index % 3 == 1 ? "빌 에반스" : "아델"}의 ${index % 2 == 0 ? "악보" : "연주 영상"}입니다.',
    'uploader': '음악${index + 1}',
    'date': '2025-${10 - (index % 3)}-${20 - (index % 10)}',
    'views': '${index * 10 + 30}',
    'downloads': '${index * 5 + 10}',
  });

  return ListView.builder(
    padding: const EdgeInsets.all(12),
    itemCount: resourceData.length,
    itemBuilder: (context, index) {
      final item = resourceData[index];
      return Card(
        margin: const EdgeInsets.only(bottom: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: ListTile(
          contentPadding: const EdgeInsets.all(12),
          leading: Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: item['title']?.contains('악보') == true ? Colors.amber[100] : Colors.blue[100],
              borderRadius: BorderRadius.circular(8),
            ),
            child: Center(
              child: Icon(
                item['title']?.contains('악보') == true ? Icons.library_music : Icons.videocam,
                size: 30,
                color: item['title']?.contains('악보') == true ? Colors.amber[700] : Colors.blue[700],
              ),
            ),
          ),
          title: Text(
            item['title'] ?? '',
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(item['summary'] ?? ''),
              const SizedBox(height: 4),
              Row(
                children: [
                  Text(item['uploader'] ?? '', style: const TextStyle(fontSize: 12, color: Colors.grey)),
                  const SizedBox(width: 8),
                  Text(item['date'] ?? '', style: const TextStyle(fontSize: 12, color: Colors.grey)),
                  const Spacer(),
                  Icon(Icons.visibility, size: 14, color: Colors.grey[600]),
                  const SizedBox(width: 4),
                  Text(item['views'] ?? '0', style: const TextStyle(fontSize: 12, color: Colors.grey)),
                  const SizedBox(width: 8),
                  Icon(Icons.download, size: 14, color: Colors.grey[600]),
                  const SizedBox(width: 4),
                  Text(item['downloads'] ?? '0', style: const TextStyle(fontSize: 12, color: Colors.grey)),
                ],
              ),
            ],
          ),
          onTap: () {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('${item['title']} 상세 페이지는 곧 구현됩니다!')),
            );
          },
        ),
      );
    },
  );
}

// 이벤트/공연 탭 이어서
Widget _buildEventTab() {
  List<Map<String, String>> eventData = List.generate(10, (index) => {
    'title': '${index % 3 == 0 ? "클래식" : index % 3 == 1 ? "재즈" : "대중음악"} ${index % 2 == 0 ? "콘서트" : "오디션"}',
    'summary': '${index % 3 == 0 ? "베토벤" : index % 3 == 1 ? "재즈 앙상블" : "대중음악"} ${index % 2 == 0 ? "공연" : "오디션"}이 열립니다.',
    'date': '2025-${11 + (index % 2)}-${10 + (index % 20)}',
    'time': '${14 + (index % 8)}:00',
    'location': index % 5 == 0 ? '서울 예술의전당' : index % 5 == 1 ? '부산 문화회관' : index % 5 == 2 ? '대구 콘서트홀' : index % 5 == 3 ? '인천 공연장' : '온라인',
    'price': index % 3 == 0 ? '무료' : '${(index + 1) * 10000}원',
  });

  return ListView.builder(
    padding: const EdgeInsets.all(12),
    itemCount: eventData.length,
    itemBuilder: (context, index) {
      final item = eventData[index];
      
      return Card(
        margin: const EdgeInsets.only(bottom: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              height: 120,
              decoration: BoxDecoration(
                color: item['title']?.contains('클래식') == true ? Colors.purple[100] :
                      item['title']?.contains('재즈') == true ? Colors.blue[100] : Colors.green[100],
                borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
              ),
              alignment: Alignment.center,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    item['title'] ?? '',
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.3),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      '${item['date']} ${item['time']}',
                      style: const TextStyle(
                        fontSize: 16,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item['summary'] ?? '',
                    style: const TextStyle(fontSize: 16),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Icon(Icons.location_on, size: 16, color: Colors.grey[600]),
                      const SizedBox(width: 4),
                      Text(item['location'] ?? '', style: const TextStyle(fontSize: 14)),
                      const Spacer(),
                      Text(
                        item['price'] ?? '',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                          color: item['price'] == '무료' ? Colors.green[700] : Colors.red[700],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('${item['title']} 상세 정보는 곧 구현됩니다!')),
                        );
                      },
                      child: const Text('상세 정보'),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.amber,
                      ),
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('${item['title']} 예약 기능은 곧 구현됩니다!')),
                        );
                      },
                      child: const Text('예약하기'),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    },
  );
}

// 레슨/클래스 탭 이어서
Widget _buildLessonTab() {
  List<Map<String, String>> lessonData = List.generate(10, (index) => {
    'title': '${index % 4 == 0 ? "피아노" : index % 4 == 1 ? "바이올린" : index % 4 == 2 ? "기타" : "보컬"} ${index % 3 == 0 ? "초급" : index % 3 == 1 ? "중급" : "고급"} 레슨',
    'summary': '${index % 2 == 0 ? "주 1회" : "주 2회"} ${index % 3 == 0 ? "온라인" : index % 3 == 1 ? "오프라인" : "혼합"} 수업입니다.',
    'instructor': '강사${index + 1}',
    'price': '${(index + 1) * 5}만원/월',
    'location': index % 5 == 0 ? '서울' : index % 5 == 1 ? '부산' : index % 5 == 2 ? '대구' : index % 5 == 3 ? '인천' : '온라인',
    'rating': '${(index % 5) + 1}.${index % 10}',
  });

  return ListView.builder(
    padding: const EdgeInsets.all(12),
    itemCount: lessonData.length,
    itemBuilder: (context, index) {
      final item = lessonData[index];
      final rating = double.tryParse(item['rating'] ?? '0') ?? 0.0;
      
      return Card(
        margin: const EdgeInsets.only(bottom: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Column(
          children: [
            Container(
              width: double.infinity,
              height: 100,
              decoration: BoxDecoration(
                color: item['title']?.contains('피아노') == true ? Colors.blue[100] :
                      item['title']?.contains('바이올린') == true ? Colors.purple[100] :
                      item['title']?.contains('기타') == true ? Colors.amber[100] : Colors.pink[100],
                borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
              ),
              alignment: Alignment.center,
              child: Text(
                item['title'] ?? '',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: item['title']?.contains('피아노') == true ? Colors.blue[700] :
                        item['title']?.contains('바이올린') == true ? Colors.purple[700] :
                        item['title']?.contains('기타') == true ? Colors.amber[700] : Colors.pink[700],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item['summary'] ?? '',
                    style: const TextStyle(fontSize: 16),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Icon(Icons.person, size: 16, color: Colors.grey[600]),
                      const SizedBox(width: 4),
                      Text('강사: ${item['instructor']}', style: const TextStyle(fontSize: 14)),
                      const Spacer(),
                      Text(
                        item['price'] ?? '',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                          color: Colors.red[700],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Icon(Icons.location_on, size: 16, color: Colors.grey[600]),
                      const SizedBox(width: 4),
                      Text(item['location'] ?? '', style: const TextStyle(fontSize: 14)),
                      const Spacer(),
                      Row(
                        children: [
                          ...List.generate(5, (i) => Icon(
                            i < rating ? Icons.star : Icons.star_border,
                            size: 16,
                            color: Colors.amber,
                          )),
                          const SizedBox(width: 4),
                          Text(item['rating'] ?? '', style: const TextStyle(fontSize: 14)),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
            TextButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('${item['title']} 상세 페이지는 곧 구현됩니다!')),
                );
              },
              child: const Text('자세히 보기'),
            ),
          ],
        ),
      );
    },
  );
}

// 고객센터 탭 마무리
Widget _buildCustomerServiceTab() {
  List<Map<String, String>> faqData = List.generate(10, (index) => {
    'question': index % 3 == 0 ? '계정 관련 문의' : 
               index % 3 == 1 ? '서비스 이용 문의' : '결제 관련 문의',
    'title': index % 3 == 0 ? '비밀번호를 잊어버렸어요.' : 
            index % 3 == 1 ? '반주자 구인글은 어떻게 올리나요?' : 
            '결제가 완료되었는데 서비스를 이용할 수 없어요.',
    'answer': index % 3 == 0 ? '로그인 화면에서 [비밀번호 찾기] 버튼을 클릭하여 가입 시 등록한 이메일로 임시 비밀번호를 받을 수 있습니다.' :
             index % 3 == 1 ? '메인 화면 하단의 [글쓰기] 버튼을 클릭한 후 [모집/협연]을 선택하여 작성하실 수 있습니다.' :
             '결제 내역 확인 후 고객센터(1234-5678)로 문의해 주세요. 빠르게 도와드리겠습니다.',
  });

  return SingleChildScrollView(
    padding: const EdgeInsets.all(12),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 고객센터 상단 영역
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.blue[50],
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                '무엇을 도와드릴까요?',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                '고객님의 불편사항을 해결해드리겠습니다.',
                style: TextStyle(
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton.icon(
                      icon: const Icon(Icons.email),
                      label: const Text('1:1 문의하기'),
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('1:1 문의 기능은 곧 구현됩니다!')),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: ElevatedButton.icon(
                      icon: const Icon(Icons.phone),
                      label: const Text('전화 상담'),
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('전화 상담: 1234-5678 (평일 9:00-18:00)')),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        
        const SizedBox(height: 24),
        
        // 자주 묻는 질문 (FAQ) 섹션
        const Text(
          '자주 묻는 질문 (FAQ)',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 16),
        
        // FAQ 아코디언 리스트
        ...faqData.map((faq) => Card(
          margin: const EdgeInsets.only(bottom: 8),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          child: ExpansionTile(
            leading: Icon(
              faq['question']?.contains('계정') == true ? Icons.person :
              faq['question']?.contains('서비스') == true ? Icons.help : Icons.payment,
              color: faq['question']?.contains('계정') == true ? Colors.blue :
                     faq['question']?.contains('서비스') == true ? Colors.amber : Colors.green,
            ),
            title: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  faq['question'] ?? '',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[600],
                  ),
                ),
                Text(
                  faq['title'] ?? '',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(Icons.question_answer, color: Colors.blue),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        faq['answer'] ?? '',
                        style: const TextStyle(
                          fontSize: 15,
                          height: 1.5,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        )).toList(),
        
        const SizedBox(height: 24),
        
        // 공지사항 섹션
        const Text(
          '공지사항',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 16),
        
        // 공지사항 리스트
        ...List.generate(5, (index) => ListTile(
          title: Text(
            '[공지] ${index == 0 ? "서비스 점검 안내" : index == 1 ? "개인정보처리방침 개정" : index == 2 ? "앱 업데이트 안내" : index == 3 ? "이용약관 변경" : "신규 기능 추가"}',
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          subtitle: Text('2025-${10 - (index % 3)}-${20 - (index % 10)}'),
          trailing: const Icon(Icons.arrow_forward_ios, size: 16),
          onTap: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('공지사항 상세 페이지는 곧 구현됩니다!')),
            );
          },
        )),
        
        const SizedBox(height: 40),
        
                // 하단 정보 (고객센터 탭 가장 아래)
        Center(
          child: Column(
            children: [
              const Text(
                '반주자 플랫폼 고객센터',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                '대표: 음악천재 | 사업자등록번호: 123-45-67890',
                style: TextStyle(fontSize: 12, color: Colors.grey),
              ),
              const Text(
                '통신판매업신고번호: 2025-서울강남-12345',
                style: TextStyle(fontSize: 12, color: Colors.grey),
              ),
              const SizedBox(height: 8),
              const Text(
                'Copyright © 2025 Pia Platform. All rights reserved.',
                style: TextStyle(fontSize: 12, color: Colors.grey),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ],
    ),
  );
}
  void _showCategorySelectionDialog(BuildContext context) {
    showModalBottomSheet( // 모달 시트(팝업)를 아래에서 위로 올림
      context: context,
      builder: (BuildContext bc) {
        return Container(
          height: 250, // 팝업 높이 조절
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              const Text(
                '어떤 글을 작성하시겠어요?',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              Expanded(
                child: GridView.count(
                  crossAxisCount: 3, // 3열 그리드
                  childAspectRatio: 2.5, // 가로가 세로보다 길게
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 10,
                  children: [
                    // 모집/협연
                    ElevatedButton(
                      onPressed: () {
                        Navigator.pop(bc); // 모달 닫기
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const RecruitmentCreatePage()),
                        );
                      },
                      child: const Text('모집/협연', textAlign: TextAlign.center),
                    ),
                    // 음악 이야기
                    ElevatedButton(
                      onPressed: () {
                        Navigator.pop(bc); // 모달 닫기
                        // TODO: 나중에 MusicStoryCreatePage로 이동
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('음악 이야기 작성 페이지는 곧 구현됩니다!')),
                        );
                      },
                      child: const Text('음악 이야기', textAlign: TextAlign.center),
                    ),
                    // 뮤직 마켓
                    ElevatedButton(
                      onPressed: () {
                        Navigator.pop(bc); // 모달 닫기
                        // TODO: 나중에 MusicMarketCreatePage로 이동
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('뮤직 마켓 작성 페이지는 곧 구현됩니다!')),
                        );
                      },
                      child: const Text('뮤직 마켓', textAlign: TextAlign.center),
                    ),
                    // 다른 카테고리도 필요하면 추가!
                    ElevatedButton(
                      onPressed: () {
                        Navigator.pop(bc); // 모달 닫기
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('자료실 글쓰기는 곧 구현됩니다!')),
                        );
                      },
                      child: const Text('자료실', textAlign: TextAlign.center),
                    ),
                    ElevatedButton(
                      onPressed: () {
                        Navigator.pop(bc); // 모달 닫기
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('레슨/클래스 글쓰기는 곧 구현됩니다!')),
                        );
                      },
                      child: const Text('레슨/클래스', textAlign: TextAlign.center),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              TextButton(
                onPressed: () {
                  Navigator.pop(bc); // 모달 닫기
                },
                child: const Text('취소', style: TextStyle(fontSize: 16)),
              ),
            ],
          ),
        );
      },
    );
  }
}