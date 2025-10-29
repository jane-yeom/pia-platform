import 'package:flutter/material.dart'; 

// 모집/협연 글 상세 페이지 클래스
class RecruitmentDetailPage extends StatefulWidget {
  final Map<String, String> post; // 게시글 데이터
  
  const RecruitmentDetailPage({Key? key, required this.post}) : super(key: key);
  
  @override
  State<RecruitmentDetailPage> createState() => _RecruitmentDetailPageState();
}

class _RecruitmentDetailPageState extends State<RecruitmentDetailPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('모집/협연 상세'),
        actions: [
          // 수정 버튼
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () {
              // 수정 페이지로 이동 (나중에 구현)
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('수정 기능은 곧 구현될 예정입니다!')),
              );
            },
          ),
          // 삭제 버튼
          IconButton(
            icon: const Icon(Icons.delete),
            onPressed: () {
              // 삭제 확인 다이얼로그 표시
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text('게시글 삭제'),
                  content: const Text('정말 이 게시글을 삭제하시겠습니까?'),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('취소'),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.pop(context); // 다이얼로그 닫기
                        Navigator.pop(context); // 상세 페이지 닫고 목록으로 돌아가기
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('게시글이 삭제되었습니다.')),
                        );
                      },
                      child: const Text('삭제'),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 게시글 제목
            Text(
              widget.post['title'] ?? '제목 없음',
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            
            // 게시글 내용
            Text(
              widget.post['summary'] ?? '내용 없음',
              style: const TextStyle(fontSize: 16),
            ),
            
            const SizedBox(height: 24),
            
            // 여기에 추가 정보들 (작성일, 작성자 등)
            const Text('작성일: 2025-10-28', style: TextStyle(color: Colors.grey)),
            const Text('작성자: 음악천재', style: TextStyle(color: Colors.grey)),
            
            const SizedBox(height: 32),
            
            // 지원하기 버튼
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('지원 기능은 곧 구현될 예정입니다!')),
                  );
                },
                child: const Padding(
                  padding: EdgeInsets.symmetric(vertical: 12),
                  child: Text('지원하기', style: TextStyle(fontSize: 18)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}