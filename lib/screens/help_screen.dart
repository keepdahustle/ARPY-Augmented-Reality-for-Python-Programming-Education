import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../utils/app_colors.dart';
import '../widgets/faq_item.dart';

class HelpScreen extends StatefulWidget {
  const HelpScreen({super.key});

  @override
  State<HelpScreen> createState() => _HelpScreenState();
}

class _HelpScreenState extends State<HelpScreen> {
  final TextEditingController _searchController = TextEditingController();
  List<FAQItem> _filteredFAQs = [];
  
  final List<FAQItem> _allFAQs = [
    FAQItem(
      title: 'Cara Scan Kartu AR',
      content: 'Untuk menggunakan fitur AR:\n\n1. Tekan tombol kamera di beranda\n2. Arahkan kamera ke kartu AR\n3. Pastikan pencahayaan cukup\n4. Tunggu hingga kartu terdeteksi\n5. Model 3D akan muncul secara otomatis',
      icon: Icons.camera_alt,
    ),
    FAQItem(
      title: 'Cara Mengerjakan Kuis',
      content: 'Langkah mengerjakan kuis:\n\n1. Buka halaman Task\n2. Pilih kuis yang ingin dikerjakan\n3. Baca soal dengan teliti\n4. Pilih jawaban yang tepat\n5. Klik "Periksa Jawaban"\n6. Lanjut ke soal berikutnya',
      icon: Icons.quiz,
    ),
    FAQItem(
      title: 'Memulai dengan ARPY',
      content: 'ARPY adalah aplikasi pembelajaran Python menggunakan Augmented Reality. AR adalah cara mengubah dunia nyata dengan menambahkan elemen digital ke dalamnya. Berbeda dengan virtual reality yang membuat lingkungan virtual sepenuhnya, AR menggabungkan dunia nyata dengan elemen digital.',
      icon: Icons.info,
    ),
    FAQItem(
      title: 'Menggunakan Visualisasi AR',
      content: 'Cara menggunakan visualisasi AR:\n\n1. Scan kartu AR untuk melihat model 3D\n2. Model dapat diputar dengan gestur\n3. Gunakan tombol "Pelajari Materi" untuk membaca penjelasan\n4. Akses kuis terkait melalui tombol Quiz',
      icon: Icons.view_in_ar,
    ),
    FAQItem(
      title: 'Download & Persiapan Kartu AR',
      content: 'Persiapan kartu AR:\n\n1. Download kartu dari menu "Download Kartu AR"\n2. Cetak dengan ukuran sesuai panduan\n3. Potong kartu secara rapi\n4. Pastikan kartu tidak rusak atau terlipat\n5. Gunakan kertas berkualitas baik',
      icon: Icons.download,
    ),
    FAQItem(
      title: 'Kebijakan Privasi',
      content: 'ARPY menghormati privasi pengguna. Data yang dikumpulkan hanya digunakan untuk meningkatkan pengalaman pembelajaran. Kami tidak membagikan informasi pribadi kepada pihak ketiga tanpa persetujuan.',
      icon: Icons.privacy_tip,
    ),
    FAQItem(
      title: 'Hubungi Kami',
      content: 'Butuh bantuan lebih lanjut?\n\nEmail: support@arpy.app\nTelepon: +62 123 456 789\nJam operasional: 09:00 - 17:00 WIB\n\nTim support kami siap membantu Anda!',
      icon: Icons.contact_support,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _filteredFAQs = _allFAQs;
  }

  void _filterFAQs(String query) {
    setState(() {
      if (query.isEmpty) {
        _filteredFAQs = _allFAQs;
      } else {
        _filteredFAQs = _allFAQs.where((faq) =>
          faq.title.toLowerCase().contains(query.toLowerCase()) ||
          faq.content.toLowerCase().contains(query.toLowerCase())
        ).toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Bantuan',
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
      body: Column(
        children: [
          // Search bar
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              controller: _searchController,
              onChanged: _filterFAQs,
              decoration: InputDecoration(
                hintText: 'Cari topik bantuan...',
                hintStyle: GoogleFonts.poppins(color: Colors.grey[500]),
                prefixIcon: const Icon(Icons.search, color: AppColors.primaryLightBlue),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: AppColors.lightGrey),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: AppColors.secondaryLightBlue),
                ),
                filled: true,
                fillColor: Colors.white,
              ),
            ),
          ),
          
          // FAQ List
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              itemCount: _filteredFAQs.length,
              itemBuilder: (context, index) {
                return FAQItemWidget(faqItem: _filteredFAQs[index]);
              },
            ),
          ),
        ],
      ),
    );
  }
}
