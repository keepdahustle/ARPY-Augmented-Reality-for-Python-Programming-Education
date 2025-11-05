import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../utils/app_colors.dart';
import '../models/quiz_data.dart';
import '../widgets/quiz_question_widget.dart';

class QuizDetailScreen extends StatefulWidget {
  final String quizId;

  const QuizDetailScreen({super.key, required this.quizId});

  @override
  State<QuizDetailScreen> createState() => _QuizDetailScreenState();
}

class _QuizDetailScreenState extends State<QuizDetailScreen> {
  QuizData? quizData;
  int currentQuestionIndex = 0;
  int? selectedAnswer;
  bool showResult = false;
  int correctAnswers = 0;
  List<int?> userAnswers = [];

  @override
  void initState() {
    super.initState();
    quizData = QuizRepository.getQuiz(widget.quizId);
    if (quizData != null) {
      userAnswers = List.filled(quizData!.questions.length, null);
    }
  }

  void selectAnswer(int answerIndex) {
    setState(() {
      selectedAnswer = answerIndex;
      userAnswers[currentQuestionIndex] = answerIndex;
    });
  }

  void nextQuestion() {
    if (selectedAnswer == quizData!.questions[currentQuestionIndex].correctAnswer) {
      correctAnswers++;
    }

    if (currentQuestionIndex < quizData!.questions.length - 1) {
      setState(() {
        currentQuestionIndex++;
        selectedAnswer = userAnswers[currentQuestionIndex];
        showResult = false;
      });
    } else {
      // Quiz completed
      _showQuizResults();
    }
  }

  void checkAnswer() {
    setState(() {
      showResult = true;
    });
  }

  void _showQuizResults() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: Text(
          'Quiz Selesai!',
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w600,
            color: AppColors.primaryDarkBlue,
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Skor Anda: $correctAnswers/${quizData!.questions.length}',
              style: GoogleFonts.poppins(fontSize: 18),
            ),
            const SizedBox(height: 8),
            Text(
              correctAnswers >= 3 ? 'Bagus! Anda memahami materi dengan baik.' : 'Terus belajar! Anda bisa mencoba lagi.',
              style: GoogleFonts.poppins(fontSize: 14, color: Colors.grey[600]),
              textAlign: TextAlign.center,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              Navigator.of(context).pop();
            },
            child: Text(
              'Kembali ke Beranda',
              style: GoogleFonts.poppins(color: AppColors.secondaryLightBlue),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (quizData == null) {
      return Scaffold(
        appBar: AppBar(
          title: Text('Quiz tidak ditemukan', style: GoogleFonts.poppins()),
        ),
        body: const Center(child: Text('Quiz tidak ditemukan')),
      );
    }

    final currentQuestion = quizData!.questions[currentQuestionIndex];

    return Scaffold(
      appBar: AppBar(
        title: Text(
          quizData!.title,
          style: GoogleFonts.poppins(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: AppColors.primaryDarkBlue,
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: AppColors.primaryDarkBlue),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Progress indicator
            Text(
              'Soal ${currentQuestionIndex + 1} dari ${quizData!.questions.length}',
              style: GoogleFonts.poppins(
                fontSize: 14,
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 8),
            LinearProgressIndicator(
              value: (currentQuestionIndex + 1) / quizData!.questions.length,
              backgroundColor: Colors.grey[300],
              valueColor: const AlwaysStoppedAnimation<Color>(AppColors.secondaryLightBlue),
            ),
            const SizedBox(height: 24),

            // Question
            Text(
              currentQuestion.question,
              style: GoogleFonts.poppins(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: AppColors.primaryDarkBlue,
              ),
            ),
            const SizedBox(height: 24),

            // Answer options
            Expanded(
              child: ListView.builder(
                itemCount: currentQuestion.options.length,
                itemBuilder: (context, index) {
                  return QuizQuestionWidget(
                    option: currentQuestion.options[index],
                    index: index,
                    isSelected: selectedAnswer == index,
                    showResult: showResult,
                    isCorrect: index == currentQuestion.correctAnswer,
                    onTap: showResult ? null : () => selectAnswer(index),
                  );
                },
              ),
            ),

            // Result explanation
            if (showResult) ...[
              Container(
                padding: const EdgeInsets.all(16),
                margin: const EdgeInsets.only(bottom: 16),
                decoration: BoxDecoration(
                  color: selectedAnswer == currentQuestion.correctAnswer
                      ? Colors.green.withOpacity(0.1)
                      : Colors.red.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: selectedAnswer == currentQuestion.correctAnswer
                        ? Colors.green
                        : Colors.red,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          selectedAnswer == currentQuestion.correctAnswer
                              ? Icons.check_circle
                              : Icons.cancel,
                          color: selectedAnswer == currentQuestion.correctAnswer
                              ? Colors.green
                              : Colors.red,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          selectedAnswer == currentQuestion.correctAnswer
                              ? 'Jawaban Benar!'
                              : 'Jawaban Salah!',
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w600,
                            color: selectedAnswer == currentQuestion.correctAnswer
                                ? Colors.green
                                : Colors.red,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      currentQuestion.explanation,
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        color: Colors.grey[700],
                      ),
                    ),
                  ],
                ),
              ),
            ],

            // Action button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: selectedAnswer == null
                    ? null
                    : showResult
                        ? nextQuestion
                        : checkAnswer,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.secondaryLightBlue,
                  disabledBackgroundColor: AppColors.lightGrey,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(
                  showResult
                      ? (currentQuestionIndex < quizData!.questions.length - 1
                          ? 'Soal Berikutnya'
                          : 'Selesai')
                      : 'Periksa Jawaban',
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
