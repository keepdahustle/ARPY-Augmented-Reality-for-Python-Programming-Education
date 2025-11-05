class QuizQuestion {
  final String question;
  final List<String> options;
  final int correctAnswer;
  final String explanation;

  QuizQuestion({
    required this.question,
    required this.options,
    required this.correctAnswer,
    required this.explanation,
  });
}

class QuizData {
  final String title;
  final String topic;
  final List<QuizQuestion> questions;

  QuizData({
    required this.title,
    required this.topic,
    required this.questions,
  });
}

class QuizRepository {
  static final Map<String, QuizData> _quizzes = {
    'integer': QuizData(
      title: 'Kuis: Tipe Data Integer',
      topic: 'Integer',
      questions: [
        QuizQuestion(
          question: 'Tipe data dari 7 adalah…',
          options: ['float', 'int', 'str'],
          correctAnswer: 1,
          explanation: 'Integer digunakan untuk bilangan bulat tanpa desimal.',
        ),
        QuizQuestion(
          question: 'Hasil 3 + 5 adalah…',
          options: ['35', '8', '3.5'],
          correctAnswer: 1,
          explanation: 'Operasi penjumlahan integer menghasilkan integer.',
        ),
        QuizQuestion(
          question: 'Hasil int("9") adalah…',
          options: ['9', '"9"', 'error'],
          correctAnswer: 0,
          explanation: 'Fungsi int() mengkonversi string angka menjadi integer.',
        ),
        QuizQuestion(
          question: 'Hasil 7 % 3 adalah…',
          options: ['1', '2', '4'],
          correctAnswer: 0,
          explanation: 'Operator % (modulo) memberikan sisa pembagian.',
        ),
        QuizQuestion(
          question: 'Hasil 10 // 3 adalah…',
          options: ['3', '3.33', '4'],
          correctAnswer: 0,
          explanation: 'Operator // melakukan pembagian bulat (floor division).',
        ),
      ],
    ),
    'boolean': QuizData(
      title: 'Kuis: Tipe Data Boolean',
      topic: 'Boolean',
      questions: [
        QuizQuestion(
          question: 'Tipe data dari 5 > 2 adalah…',
          options: ['str', 'bool', 'int'],
          correctAnswer: 1,
          explanation: 'Operasi perbandingan menghasilkan nilai boolean.',
        ),
        QuizQuestion(
          question: 'Hasil True and False adalah…',
          options: ['True', 'False', 'error'],
          correctAnswer: 1,
          explanation: 'Operator AND menghasilkan True hanya jika kedua operand True.',
        ),
        QuizQuestion(
          question: 'Hasil 3 == 3 adalah…',
          options: ['True', 'False', '3'],
          correctAnswer: 0,
          explanation: 'Operator == membandingkan kesamaan nilai.',
        ),
        QuizQuestion(
          question: 'Hasil not True adalah…',
          options: ['False', 'True', '0'],
          correctAnswer: 0,
          explanation: 'Operator NOT membalik nilai boolean.',
        ),
        QuizQuestion(
          question: 'Hasil (5 < 2) or (1 < 3) adalah…',
          options: ['True', 'False', 'None'],
          correctAnswer: 0,
          explanation: 'Operator OR menghasilkan True jika salah satu operand True.',
        ),
      ],
    ),
    'set': QuizData(
      title: 'Kuis: Tipe Data Set',
      topic: 'Set',
      questions: [
        QuizQuestion(
          question: 'Tipe data {1, 2, 3} adalah…',
          options: ['list', 'set', 'dict'],
          correctAnswer: 1,
          explanation: 'Kurung kurawal {} menandakan tipe data set.',
        ),
        QuizQuestion(
          question: 'Nilai len({1, 1, 2}) adalah…',
          options: ['3', '2', '1'],
          correctAnswer: 1,
          explanation: 'Set tidak mengizinkan duplikasi, jadi {1, 1, 2} menjadi {1, 2}.',
        ),
        QuizQuestion(
          question: 'Cara menambah angka 4 ke s = {1,2,3} adalah…',
          options: ['s.append(4)', 's.add(4)', 's[3] = 4'],
          correctAnswer: 1,
          explanation: 'Method add() digunakan untuk menambah elemen ke set.',
        ),
        QuizQuestion(
          question: 'Cara mengecek apakah 2 ada di s = {1,2,3}…',
          options: ['2 in s', 's.has(2)', 's.contains(2)'],
          correctAnswer: 0,
          explanation: 'Operator "in" digunakan untuk mengecek keanggotaan dalam set.',
        ),
        QuizQuestion(
          question: 'Hasil {1,2} | {2,3} adalah…',
          options: ['{1,2,3}', '{2}', '{1,3}'],
          correctAnswer: 0,
          explanation: 'Operator | melakukan union (gabungan) dua set.',
        ),
      ],
    ),
    'string': QuizData(
      title: 'Kuis: Tipe Data String',
      topic: 'String',
      questions: [
        QuizQuestion(
          question: 'Tipe data "Python" adalah…',
          options: ['str', 'list', 'int'],
          correctAnswer: 0,
          explanation: 'Teks dalam tanda kutip adalah tipe data string.',
        ),
        QuizQuestion(
          question: 'Hasil "Hi" + "!" adalah…',
          options: ['"Hi!"', '"Hi"', 'error'],
          correctAnswer: 0,
          explanation: 'Operator + pada string melakukan concatenation (penggabungan).',
        ),
        QuizQuestion(
          question: 'Nilai len("abc") adalah…',
          options: ['2', '3', '4'],
          correctAnswer: 1,
          explanation: 'Fungsi len() menghitung jumlah karakter dalam string.',
        ),
        QuizQuestion(
          question: 'Karakter pertama dari "cat" adalah…',
          options: ['"c"', '"a"', '"t"'],
          correctAnswer: 0,
          explanation: 'Indexing string dimulai dari 0, jadi "cat"[0] adalah "c".',
        ),
        QuizQuestion(
          question: 'Hasil "Hello".lower() adalah…',
          options: ['"hello"', '"HELLO"', '"Hello "'],
          correctAnswer: 0,
          explanation: 'Method lower() mengubah semua huruf menjadi huruf kecil.',
        ),
      ],
    ),
    'dictionary': QuizData(
      title: 'Kuis: Tipe Data Dictionary',
      topic: 'Dictionary',
      questions: [
        QuizQuestion(
          question: 'Tipe data {"age": 10} adalah…',
          options: ['set', 'dict', 'list'],
          correctAnswer: 1,
          explanation: 'Kurung kurawal dengan pasangan key:value adalah dictionary.',
        ),
        QuizQuestion(
          question: 'Jika d = {"name": "Ana"}, maka d["name"] bernilai…',
          options: ['"Ana"', 'name', 'error'],
          correctAnswer: 0,
          explanation: 'Akses nilai dictionary menggunakan key dalam kurung siku.',
        ),
        QuizQuestion(
          question: 'Menambah pasangan kunci–nilai "age:12" ke d adalah…',
          options: ['d.add("age", 12)', 'd["age"] = 12', 'd.push(12)'],
          correctAnswer: 1,
          explanation: 'Assignment dengan kurung siku menambah atau mengubah nilai dictionary.',
        ),
        QuizQuestion(
          question: 'Nilai len({"a":1,"b":2}) adalah…',
          options: ['1', '2', '3'],
          correctAnswer: 1,
          explanation: 'Fungsi len() pada dictionary menghitung jumlah pasangan key-value.',
        ),
        QuizQuestion(
          question: 'Hasil {"y":1}.get("x","kosong") adalah…',
          options: ['1', '"kosong"', 'None'],
          correctAnswer: 1,
          explanation: 'Method get() mengembalikan default value jika key tidak ditemukan.',
        ),
      ],
    ),
    'float': QuizData(
      title: 'Kuis: Tipe Data Float',
      topic: 'Float',
      questions: [
        QuizQuestion(
          question: 'Tipe data 3.0 adalah…',
          options: ['int', 'float', 'str'],
          correctAnswer: 1,
          explanation: 'Angka dengan titik desimal adalah tipe data float.',
        ),
        QuizQuestion(
          question: 'Hasil 7 / 2 adalah…',
          options: ['3.5', '3', '3,5'],
          correctAnswer: 0,
          explanation: 'Operator / selalu menghasilkan float dalam Python 3.',
        ),
        QuizQuestion(
          question: 'Hasil float("2.5") adalah…',
          options: ['2.5', '"2.5"', 'error'],
          correctAnswer: 0,
          explanation: 'Fungsi float() mengkonversi string angka menjadi float.',
        ),
        QuizQuestion(
          question: 'Hasil round(2.49) adalah…',
          options: ['2', '2.4', '3'],
          correctAnswer: 0,
          explanation: 'Fungsi round() membulatkan ke bilangan bulat terdekat.',
        ),
        QuizQuestion(
          question: 'Hasil 1.0 + 2 adalah…',
          options: ['3.0', '3', '"3.0"'],
          correctAnswer: 0,
          explanation: 'Operasi antara float dan int menghasilkan float.',
        ),
      ],
    ),
  };

  static QuizData? getQuiz(String quizId) {
    return _quizzes[quizId];
  }

  static List<Map<String, String>> getAllQuizzes() {
    return [
      {'id': 'integer', 'title': 'Integer', 'tag': 'Tipe Data'},
      {'id': 'boolean', 'title': 'Boolean', 'tag': 'Tipe Data'},
      {'id': 'set', 'title': 'Set', 'tag': 'Tipe Data'},
      {'id': 'string', 'title': 'String', 'tag': 'Tipe Data'},
      {'id': 'dictionary', 'title': 'Dictionary', 'tag': 'Tipe Data'},
      {'id': 'float', 'title': 'Float', 'tag': 'Tipe Data'},
    ];
  }
}
