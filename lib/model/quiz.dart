import 'package:quizku_app/model/question.dart';

class Quiz {
  final String id;
  final String title;
  final String categoryId;
  final int timeLimit;
  final List<Question> questions; // List of Question Objects
  final DateTime? createdAt;
  final DateTime? updatedAt;

  // 1. Constructor
  Quiz({
    required this.id,
    required this.title,
    required this.categoryId,
    required this.timeLimit,
    required this.questions,
    this.createdAt,
    this.updatedAt,
  });

  // 2. Factory Constructor (Dari Firebase ke Aplikasi)
  factory Quiz.fromMap(String id, Map<String, dynamic> map) {
    return Quiz(
      id: id,
      title: map['title'] ?? "",
      categoryId: map['categoryId'] ?? "",
      timeLimit: map['timeLimit'] ?? 0,

      // LOGIKA PENTING: Mengubah List mentah menjadi List<Question>
      questions: ((map['questions'] ?? []) as List)
          .map((e) => Question.fromMap(e)) // Memanggil fromMap milik Question
          .toList(),

      createdAt: map['createdAt']?.toDate(),
      updatedAt: map['updatedAt']?.toDate(),
    );
  }

  // 3. Method toMap (Dari Aplikasi ke Firebase)
  Map<String, dynamic> toMap({bool isUpdate = false}) {
    return {
      'title': title,
      'categoryId': categoryId,
      'timeLimit': timeLimit,

      // LOGIKA PENTING: Mengubah List<Question> kembali menjadi List mentah
      'questions': questions.map((e) => e.toMap()).toList(),
      if (isUpdate) 'updateAt': DateTime.now(),
      'createdAt': createdAt,
    };
  }

  // 4. Method copyWith (Untuk Edit Data)
  Quiz copyWith({
    String? title,
    String? categoryId,
    int? timeLimit,
    List<Question>? questions,
    DateTime? createdAt,
  }) {
    return Quiz(
      id: id,
      title: title ?? this.title,
      categoryId: categoryId ?? this.categoryId,
      timeLimit: timeLimit ?? this.timeLimit,
      questions: questions ?? this.questions,
      createdAt: createdAt,
    );
  }
}
