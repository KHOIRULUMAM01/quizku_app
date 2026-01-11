class Question {
  final String text;
  final List<String> options;
  final int correctOptionIndex;

  // 1. Constructor Utama
  Question({
    required this.text,
    required this.options,
    required this.correctOptionIndex,
  });

  // 2. Factory Constructor (Dari Firebase/Map ke Aplikasi)
  factory Question.fromMap(Map<String, dynamic> map) {
    return Question(
      text: map['text'] ?? "",
      // Mengubah List dinamis dari Firebase menjadi List<String>
      options: List<String>.from(map['options'] ?? []),
      correctOptionIndex: map['correctOptionIndex'] ?? 0,
    );
  }

  // 3. Method toMap (Dari Aplikasi ke Firebase)
  Map<String, dynamic> toMap() {
    return {
      'text': text,
      'options': options,
      'correctOptionIndex': correctOptionIndex,
    };
  }

  // 4. Method copyWith (Untuk Edit Data)
  Question copyWith({
    String? text,
    List<String>? options,
    int? correctOptionIndex,
  }) {
    return Question(
      text: text ?? this.text,
      options: options ?? this.options,
      correctOptionIndex: correctOptionIndex ?? this.correctOptionIndex,
    );
  }
}
