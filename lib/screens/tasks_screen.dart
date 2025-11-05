import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../utils/app_colors.dart';
import '../widgets/quiz_card.dart';
import '../widgets/project_card.dart';
import '../models/quiz_data.dart';
import '../models/project_data.dart';
import 'quiz_detail_screen.dart';
import 'all_quizzes_screen.dart';
import 'project_detail_screen.dart';

class TasksScreen extends StatelessWidget {
  const TasksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final quizzes = QuizRepository.getAllQuizzes();
    final projects = ProjectRepository.getAllProjects();

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Tasks',
          style: GoogleFonts.poppins(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: AppColors.primaryDarkBlue,
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        automaticallyImplyLeading: false,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Quiz Section
            Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: Colors.orange.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Icon(
                    Icons.quiz,
                    color: Colors.orange,
                  ),
                ),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Ayo Mulai Quiz!',
                      style: GoogleFonts.poppins(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: AppColors.primaryDarkBlue,
                      ),
                    ),
                    Text(
                      'Jawab dan kerjakan pertanyaan menarik!',
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
                const Spacer(),
                TextButton(
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) => const AllQuizzesScreen(),
                      ),
                    );
                  },
                  child: Text(
                    'Lihat Semua',
                    style: GoogleFonts.poppins(
                      color: AppColors.secondaryLightBlue,
                      fontSize: 14,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            
            SizedBox(
              height: 160,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: quizzes.length > 3 ? 3 : quizzes.length,
                itemBuilder: (context, index) {
                  final quiz = quizzes[index];
                  return Padding(
                    padding: EdgeInsets.only(right: index < 2 ? 12 : 0),
                    child: QuizCard(
                      quizNumber: index + 1,
                      tag: quiz['tag']!,
                      title: quiz['title']!,
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) => QuizDetailScreen(quizId: quiz['id']!),
                          ),
                        );
                      },
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 32),
            
            // Projects Section
            Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: Colors.green.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Image.asset(
                    'assets/images/snake_icon.png',
                    width: 24,
                    height: 24,
                  ),
                ),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Yuk Ikuti Proyek!',
                      style: GoogleFonts.poppins(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: AppColors.primaryDarkBlue,
                      ),
                    ),
                    Text(
                      'Implementasikan apa yang sudah dipelajari',
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 16),
            
            ...projects.map((project) => Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: ProjectCard(
                title: project.title,
                description: project.description,
                level: project.level,
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => ProjectDetailScreen(projectId: project.id),
                    ),
                  );
                },
              ),
            )).toList(),
          ],
        ),
      ),
    );
  }
}
