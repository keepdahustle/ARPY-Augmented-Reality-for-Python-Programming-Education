import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../utils/app_colors.dart';
import 'ar_result_screen.dart';

class ARScanScreen extends StatefulWidget {
  const ARScanScreen({super.key});

  @override
  State<ARScanScreen> createState() => _ARScanScreenState();
}

class _ARScanScreenState extends State<ARScanScreen> {
  bool _isCardDetected = false;

  @override
  void initState() {
    super.initState();
    // Simulate card detection after 3 seconds
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        setState(() {
          _isCardDetected = true;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightGrey,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.black,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Stack(
                    children: [
                      // Camera feed placeholder
                      Container(
                        width: double.infinity,
                        height: double.infinity,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          image: const DecorationImage(
                            image: NetworkImage('https://hebbkx1anhila5yf.public.blob.vercel-storage.com/Scan%20AR%20Aplikasi%20Mobile%20ARPY%20%28Augmented%20Reality%20Python%29-8gp8VSpUw7b57M5sNTbnKKgbABT3LM.png'),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      
                      // AR Content overlay (when card detected)
                      if (_isCardDetected)
                        Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              // 3D Model placeholder
                              Container(
                                width: 200,
                                height: 150,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Image.network(
                                  'https://hebbkx1anhila5yf.public.blob.vercel-storage.com/Scan%20AR%20Aplikasi%20Mobile%20ARPY%20%28Augmented%20Reality%20Python%29-8gp8VSpUw7b57M5sNTbnKKgbABT3LM.png',
                                  fit: BoxFit.contain,
                                ),
                              ),
                            ],
                          ),
                        ),
                      
                      // Control buttons
                      Positioned(
                        bottom: 20,
                        left: 20,
                        child: FloatingActionButton(
                          mini: true,
                          onPressed: () {
                            // Show help dialog
                            _showHelpDialog(context);
                          },
                          backgroundColor: Colors.white.withOpacity(0.8),
                          child: const Icon(
                            Icons.help_outline,
                            color: AppColors.primaryDarkBlue,
                          ),
                        ),
                      ),
                      
                      Positioned(
                        bottom: 20,
                        right: 20,
                        child: FloatingActionButton(
                          mini: true,
                          onPressed: () {
                            Navigator.of(context).pop();
                          },
                          backgroundColor: Colors.white.withOpacity(0.8),
                          child: const Icon(
                            Icons.close,
                            color: AppColors.primaryDarkBlue,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            
            // Bottom panel
            Container(
              padding: const EdgeInsets.all(20),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                ),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (_isCardDetected) ...[
                    Text(
                      'Kartu AR Terdeteksi!',
                      style: GoogleFonts.poppins(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: AppColors.primaryDarkBlue,
                      ),
                    ),
                    const SizedBox(height: 12),
                  ],
                  
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: _isCardDetected ? () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) => const ARResultScreen(
                              materialName: 'Integer',
                            ),
                          ),
                        );
                      } : null,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _isCardDetected 
                            ? AppColors.secondaryLightBlue 
                            : AppColors.lightGrey,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: Text(
                        'Pelajari Materi',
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
          ],
        ),
      ),
    );
  }

  void _showHelpDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          'Panduan Scanning',
          style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
        ),
        content: Text(
          'Arahkan kamera ke kartu AR dan pastikan pencahayaan cukup. Kartu akan terdeteksi secara otomatis.',
          style: GoogleFonts.poppins(),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(
              'Mengerti',
              style: GoogleFonts.poppins(
                color: AppColors.secondaryLightBlue,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
