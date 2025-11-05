import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../utils/app_colors.dart';
import '../models/quiz_question.dart';

class QuizScreen extends StatefulWidget {
  final String materialName;
  
  const QuizScreen({
    super.key,
    required this.materialName,
  });

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int _currentQuestionIndex = 0;
  int? _selectedAnswerIndex;
  bool _hasAnswered = false;
  bool _isCorrect = false;
  int _correctAnswers = 0;
  List<QuizQuestion> _questions = [];

  @override
  void initState() {
    super.initState();
    _loadQuestions();
  }

  void _loadQuestions() {
    _questions = _getQuestionsForMaterial(widget.materialName);
  }

  List<QuizQuestion> _getQuestionsForMaterial(String materialName) {
    switch (materialName.toLowerCase()) {
      case 'integer':
        return [
          QuizQuestion(
            question: 'Manakah tipe data Python yang digunakan untuk menyimpan bilangan bulat?',
            options: ['String', 'Float', 'Integer', 'Boolean'],
            correctAnswerIndex: 2,
            explanation: 'Integer digunakan untuk bilangan bulat tanpa desimal.',
          ),
          QuizQuestion(
            question: 'Apakah 3.14 termasuk tipe data integer?',
            options: ['Ya', 'Tidak', 'Tergantung konteks', 'Bisa keduanya'],
            correctAnswerIndex: 1,
            explanation: '3.14 adalah float karena memiliki desimal.',
          ),
          // Add more questions...
        ];
      default:
        return [
          QuizQuestion(
            question: 'Apa itu tipe data dalam Python?',
            options: ['Cara menyimpan data', 'Jenis variabel', 'Kategori nilai', 'Semua benar'],
            correctAnswerIndex: 3,
            explanation: 'Tipe data menentukan jenis nilai yang dapat disimpan.',
          ),
        ];
    }
  }

  void _selectAnswer(int index) {
    if (_hasAnswered) return;
    
    setState(() {
      _selectedAnswerIndex = index;
      _hasAnswered = true;
      _isCorrect = index == _questions[_currentQuestionIndex].correctAnswerIndex;
      if (_isCorrect) _correctAnswers++;
    });
  }

  void _nextQuestion() {
    if (_currentQuestionIndex < _questions.length - 1) {
      setState(() {
        _currentQuestionIndex++;
        _selectedAnswerIndex = null;
        _hasAnswered = false;
        _isCorrect = false;
      });
    } else {
      _showResults();
    }
  }

  void _showResults() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: Text(
          'Quiz Selesai!',
          style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Skor Anda: $_correctAnswers/${_questions.length}',
              style: GoogleFonts.poppins(fontSize: 18),
            ),
            const SizedBox(height: 8),
            Text(
              'Jawaban Benar: $_correctAnswers',
              style: GoogleFonts.poppins(),
            ),
            Text(
              'Jawaban Salah: ${_questions.length - _correctAnswers}',
              style: GoogleFonts.poppins(),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop(); // Close dialog
              Navigator.of(context).pop(); // Go back to previous screen
            },
            child: Text(
              'Kembali ke Beranda',
              style: GoogleFonts.poppins(
                color: AppColors.secondaryLightBlue,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_questions.isEmpty) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    final currentQuestion = _questions[_currentQuestionIndex];

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Kuis: Tipe Data Dasar ${widget.materialName}',
          style: GoogleFonts.poppins(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
        backgroundColor: Colors.white,
        foregroundColor: AppColors.primaryDarkBlue,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Progress indicator
            Text(
              'Soal ${_currentQuestionIndex + 1} dari ${_questions.length}',
              style: GoogleFonts.poppins(
                fontSize: 14,
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 8),
            
            LinearProgressIndicator(
              value: (_currentQuestionIndex + 1) / _questions.length,
              backgroundColor: AppColors.lightGrey,
              valueColor: const AlwaysStoppedAnimation<Color>(
                AppColors.secondaryLightBlue,
              ),
            ),
            const SizedBox(height: 32),
            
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
                  final isSelected = _selectedAnswerIndex == index;
                  final isCorrectAnswer = index == currentQuestion.correctAnswerIndex;
                  
                  Color borderColor = AppColors.lightGrey;
                  Color backgroundColor = Colors.white;
                  Widget? trailingIcon;
                  
                  if (_hasAnswered) {
                    if (isSelected) {
                      if (_isCorrect) {
                        borderColor = Colors.green;
                        backgroundColor = Colors.green.withOpacity(0.1);
                        trailingIcon = const Icon(Icons.check_circle, color: Colors.green);
                      } else {
                        borderColor = Colors.red;
                        backgroundColor = Colors.red.withOpacity(0.1);
                        trailingIcon = const Icon(Icons.cancel, color: Colors.red);
                      }
                    } else if (isCorrectAnswer) {
                      borderColor = Colors.green;
                      backgroundColor = Colors.green.withOpacity(0.1);
                      trailingIcon = const Icon(Icons.check_circle, color: Colors.green);
                    }
                  } else if (isSelected) {
                    borderColor = AppColors.secondaryLightBlue;
                  }
                  
                  return Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    child: InkWell(
                      onTap: () => _selectAnswer(index),
                      child: Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: backgroundColor,
                          border: Border.all(color: borderColor, width: 2),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          children: [
                            Radio<int>(
                              value: index,
                              groupValue: _selectedAnswerIndex,
                              onChanged: _hasAnswered ? null : (value) => _selectAnswer(value!),
                              activeColor: AppColors.secondaryLightBlue,
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                currentQuestion.options[index],
                                style: GoogleFonts.poppins(
                                  fontSize: 16,
                                  color: AppColors.primaryDarkBlue,
                                ),
                              ),
                            ),
                            if (trailingIcon != null) trailingIcon,
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            
            // Feedback message
            if (_hasAnswered) ...[
              Container(
                padding: const EdgeInsets.all(16),
                margin: const EdgeInsets.only(bottom: 16),
                decoration: BoxDecoration(
                  color: _isCorrect 
                      ? Colors.green.withOpacity(0.1)
                      : Colors.red.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: _isCorrect ? Colors.green : Colors.red,
                    width: 1,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _isCorrect ? 'Jawaban Benar!' : 'Jawaban Salah!',
                      style: GoogleFonts.poppins(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: _isCorrect ? Colors.green : Colors.red,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      currentQuestion.explanation,
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        color: Colors.grey[700],
                      ),
                    ),
                    const SizedBox(height: 8),
                    GestureDetector(
                      onTap: () {
                        // Navigate to material info
                      },
                      child: Text(
                        'Pelajari lagi tentang Tipe Data',
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          color: AppColors.secondaryLightBlue,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
            
            // Next button
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: _hasAnswered ? _nextQuestion : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: _hasAnswered 
                      ? AppColors.secondaryLightBlue 
                      : AppColors.lightGrey,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(
                  _currentQuestionIndex < _questions.length - 1 
                      ? 'Soal Berikutnya' 
                      : 'Selesai',
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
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
