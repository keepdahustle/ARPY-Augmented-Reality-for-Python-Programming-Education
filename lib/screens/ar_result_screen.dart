import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../utils/app_colors.dart';
import 'quiz_detail_screen.dart';
import 'tasks_screen.dart';

class ARResultScreen extends StatelessWidget {
  final String materialName;
  
  const ARResultScreen({
    super.key,
    required this.materialName,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.primaryLightBlue,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.of(context).pop(),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.more_vert, color: Colors.white),
            onPressed: () {
              // Show menu options
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title
                  RichText(
                    text: TextSpan(
                      text: 'Visualisasi: ',
                      style: GoogleFonts.poppins(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                        color: AppColors.primaryDarkBlue,
                      ),
                      children: [
                        TextSpan(
                          text: materialName,
                          style: GoogleFonts.poppins(
                            color: AppColors.secondaryLightBlue,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  
                  // 3D Model Display
                  Container(
                    width: double.infinity,
                    height: 250,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.1),
                          spreadRadius: 2,
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Stack(
                      children: [
                        Center(
                          child: Image.network(
                            'https://hebbkx1anhila5yf.public.blob.vercel-storage.com/Result%20Page%20AR%20Aplikasi%20Mobile%20ARPY%20%28Augmented%20Reality%20Python%29-5JeA87QKyGioUYAFYVIcycfo959Vzc.png',
                            fit: BoxFit.contain,
                          ),
                        ),
                        Positioned(
                          bottom: 16,
                          right: 16,
                          child: Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(20),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.grey.withOpacity(0.3),
                                  spreadRadius: 1,
                                  blurRadius: 4,
                                ),
                              ],
                            ),
                            child: const Icon(
                              Icons.rotate_right,
                              size: 20,
                              color: AppColors.primaryDarkBlue,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  
                  // Description
                  Text(
                    _getDescription(materialName),
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      color: Colors.grey[700],
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 8),
                  
                  GestureDetector(
                    onTap: () {
                      // Navigate to detailed info
                    },
                    child: Text(
                      'Lihat Selengkapnya',
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        color: AppColors.secondaryLightBlue,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  const SizedBox(height: 32),
                  
                  // Action buttons
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () {
                            Navigator.of(context).pushAndRemoveUntil(
                              MaterialPageRoute(
                                builder: (context) => const TasksScreen(),
                              ),
                              (route) => route.isFirst,
                            );
                            
                            // Navigate to specific quiz based on material
                            Future.delayed(const Duration(milliseconds: 300), () {
                              String quizId = _getQuizId(materialName);
                              Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (context) => QuizDetailScreen(quizId: quizId),
                                ),
                              );
                            });
                          },
                          icon: const Icon(Icons.quiz, color: Colors.white),
                          label: Text(
                            'Quiz',
                            style: GoogleFonts.poppins(
                              color: Colors.white,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.secondaryLightBlue,
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () {
                            // Navigate to detailed info
                          },
                          icon: const Icon(Icons.info, color: Colors.white),
                          label: Text(
                            'Info',
                            style: GoogleFonts.poppins(
                              color: Colors.white,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primaryLightBlue,
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _getQuizId(String materialName) {
    switch (materialName.toLowerCase()) {
      case 'integer':
        return 'integer';
      case 'float':
        return 'float';
      case 'string':
        return 'string';
      case 'set':
        return 'set';
      case 'boolean':
        return 'boolean';
      case 'dictionary':
        return 'dictionary';
      default:
        return 'integer'; // Default fallback
    }
  }

  String _getDescription(String materialName) {
    switch (materialName.toLowerCase()) {
      case 'integer':
        return 'Integer adalah tipe data untuk bilangan bulat, yaitu angka tanpa koma, seperti 0, 1, 2, -3, atau -100. Integer digunakan saat kita butuh angka utuh, misalnya umur atau jumlah benda.';
      case 'float':
        return 'Float adalah tipe data untuk bilangan desimal, yaitu angka yang memiliki koma atau titik desimal, seperti 3.14, 2.5, atau -1.75. Float digunakan untuk perhitungan yang membutuhkan presisi desimal.';
      case 'string':
        return 'String adalah tipe data untuk teks atau karakter. Dalam Python, string ditulis di dalam tanda kutip, baik tunggal (\') maupun ganda ("). Contoh: "Hello World" atau \'Python\'.';
      case 'set':
        return 'Set adalah tipe data koleksi yang tidak berurut dan tidak mengizinkan duplikasi. Set digunakan untuk menyimpan beberapa item unik dalam satu variabel.';
      case 'boolean':
        return 'Boolean adalah tipe data yang hanya memiliki dua nilai: True atau False. Boolean digunakan untuk logika dan pengambilan keputusan dalam program.';
      case 'dictionary':
        return 'Dictionary adalah tipe data koleksi yang menyimpan data dalam pasangan key-value. Dictionary digunakan untuk menyimpan data yang saling berhubungan.';
      default:
        return 'Pelajari lebih lanjut tentang tipe data Python dan penggunaannya dalam pemrograman.';
    }
  }
}
