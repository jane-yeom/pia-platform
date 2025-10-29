import 'package:flutter/material.dart';

class RecruitmentCreatePage extends StatefulWidget {
  const RecruitmentCreatePage({Key? key}) : super(key: key);

  @override
  State<RecruitmentCreatePage> createState() => _RecruitmentCreatePageState();
}

class _RecruitmentCreatePageState extends State<RecruitmentCreatePage> {
  final _formKey = GlobalKey<FormState>(); // 폼 상태를 관리할 GlobalKey

  // 입력 필드 컨트롤러들
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _contentController = TextEditingController();
  final TextEditingController _instrumentController = TextEditingController();
  final TextEditingController _locationController = TextEditingController();
  final TextEditingController _salaryController = TextEditingController();

  // 리소스 해제
  @override
  void dispose() {
    _titleController.dispose();
    _contentController.dispose();
    _instrumentController.dispose();
    _locationController.dispose();
    _salaryController.dispose();
    super.dispose();
  }

  // 게시글 등록 버튼 클릭 시 동작
  void _submitPost() {
    if (_formKey.currentState!.validate()) { // 폼 유효성 검사
      // 모든 필드가 유효하면, 여기서 데이터를 가져와서 처리!
      final title = _titleController.text;
      final content = _contentController.text;
      final instrument = _instrumentController.text;
      final location = _locationController.text;
      final salary = _salaryController.text;

      // TODO: 백엔드 API 호출하여 DB에 저장하는 로직 추가 예정!

      // 일단 성공 메시지를 띄우고 이전 페이지로 돌아가자!
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('"${title}" 게시글이 성공적으로 등록되었습니다!')),
      );
      Navigator.pop(context); // 작성 페이지 닫고 이전 화면(메인 화면)으로 돌아가기
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('모집/협연 게시글 작성'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey, // 폼에 GlobalKey 연결
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(
                  labelText: '제목',
                  hintText: 'ex) 서울 강남 피아노 반주자 구합니다',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return '제목을 입력해주세요.';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _contentController,
                decoration: const InputDecoration(
                  labelText: '상세 내용',
                  hintText: '공연 일정, 페이, 요구 사항 등 상세 내용을 작성해주세요.',
                  border: OutlineInputBorder(),
                ),
                maxLines: 5, // 여러 줄 입력 가능
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return '상세 내용을 입력해주세요.';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _instrumentController,
                decoration: const InputDecoration(
                  labelText: '주요 악기',
                  hintText: 'ex) 피아노, 기타, 바이올린 등',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return '주요 악기를 입력해주세요.';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _locationController,
                decoration: const InputDecoration(
                  labelText: '활동 지역',
                  hintText: 'ex) 서울 강남구, 경기 성남시 분당구',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return '활동 지역을 입력해주세요.';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _salaryController,
                decoration: const InputDecoration(
                  labelText: '희망 페이 (선택사항)',
                  hintText: 'ex) 시급 2만원, 건당 5만원 (선택)',
                  border: OutlineInputBorder(),
                ),
                // 페이는 숫자로만 입력받거나 드롭다운 등으로 선택하게 하는 것도 좋음
                // 현재는 일단 문자열로 입력
              ),
              const SizedBox(height: 32),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _submitPost,
                  child: const Padding(
                    padding: EdgeInsets.symmetric(vertical: 15),
                    child: Text('게시글 등록', style: TextStyle(fontSize: 18)),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}