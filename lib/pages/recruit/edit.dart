import 'package:flutter/material.dart';

class RecruitmentEditPage extends StatefulWidget {
  final Map<String, String> post; // 수정할 게시글 데이터
  
  const RecruitmentEditPage({Key? key, required this.post}) : super(key: key);
  
  @override
  State<RecruitmentEditPage> createState() => _RecruitmentEditPageState();
}

class _RecruitmentEditPageState extends State<RecruitmentEditPage> {
  final _formKey = GlobalKey<FormState>();
  
  // 입력 필드 컨트롤러들
  late TextEditingController _titleController;
  late TextEditingController _contentController;
  late TextEditingController _instrumentController;
  late TextEditingController _locationController;
  late TextEditingController _salaryController;
  
  @override
  void initState() {
    super.initState();
    // 기존 게시글 데이터로 컨트롤러 초기화
    _titleController = TextEditingController(text: widget.post['title'] ?? '');
    _contentController = TextEditingController(text: widget.post['summary'] ?? '');
    _instrumentController = TextEditingController(text: widget.post['instrument'] ?? '');
    _locationController = TextEditingController(text: widget.post['location'] ?? '');
    _salaryController = TextEditingController(text: widget.post['salary'] ?? '');
  }

  @override
  void dispose() {
    _titleController.dispose();
    _contentController.dispose();
    _instrumentController.dispose();
    _locationController.dispose();
    _salaryController.dispose();
    super.dispose();
  }

  void _updatePost() {
    if (_formKey.currentState!.validate()) {
      // 모든 필드가 유효하면, 여기서 데이터를 가져와서 처리!
      final title = _titleController.text;
      final content = _contentController.text;
      // 나머지 필드도 마찬가지로...
      
      // TODO: 백엔드 API 호출하여 DB 업데이트 로직 추가 예정!
      
      // 일단 성공 메시지를 띄우고 이전 페이지로 돌아가자!
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('"${title}" 게시글이 성공적으로 수정되었습니다!')),
      );
      Navigator.pop(context); // 수정 페이지 닫고 상세 페이지로 돌아가기
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('게시글 수정'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(
                  labelText: '제목',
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
                  border: OutlineInputBorder(),
                ),
                maxLines: 5,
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
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _locationController,
                decoration: const InputDecoration(
                  labelText: '활동 지역',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _salaryController,
                decoration: const InputDecoration(
                  labelText: '희망 페이',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 32),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _updatePost,
                  child: const Padding(
                    padding: EdgeInsets.symmetric(vertical: 15),
                    child: Text('수정 완료', style: TextStyle(fontSize: 18)),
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