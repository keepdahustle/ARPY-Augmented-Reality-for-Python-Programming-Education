# ARPY - Augmented Reality for Python Programming Education

ARPY adalah aplikasi mobile Flutter yang menggabungkan pembelajaran Python dasar dengan teknologi Augmented Reality (AR). Aplikasi ini dirancang untuk membuat pembelajaran konsep programming menjadi lebih interaktif dan mudah dipahami.

## Fitur Utama

### 🎯 Pembelajaran Interaktif
- **AR Visualization**: Scan kartu AR untuk melihat visualisasi 3D konsep Python
- **Quiz System**: 6 kategori quiz untuk tipe data Python (Integer, Boolean, Set, String, Dictionary, Float)
- **Mini Projects**: Proyek praktis seperti Aplikasi Kalkulator dan Kasir Restoran
- **Progress Tracking**: Pantau kemajuan belajar dengan statistik lengkap

### 📱 Antarmuka User-Friendly
- **Modern Design**: Menggunakan color palette yang konsisten dan menarik
- **Smooth Navigation**: Transisi halaman yang halus dengan bottom navigation
- **Responsive Layout**: Optimized untuk berbagai ukuran layar Android
- **Accessibility**: Mengikuti prinsip User-Centered Design

### 🛒 Integrasi E-commerce
- **AR Card Purchase**: Link langsung ke toko online untuk membeli kartu AR
- **Marketing Integration**: Terintegrasi dengan Shopee dan Tokopedia

## Struktur Aplikasi

### Halaman Utama
1. **Login/Register**: Autentikasi pengguna dengan validasi lengkap
2. **Home**: Dashboard utama dengan greeting, AR card info, dan scan history
3. **Tasks**: Daftar quiz dan mini project yang tersedia
4. **Guide/FAQ**: Bantuan dan panduan penggunaan aplikasi
5. **Profile**: Profil pengguna dengan statistik dan pengaturan

### Fitur AR
- **AR Scan**: Scan kartu AR menggunakan kamera
- **3D Visualization**: Tampilan model 3D interaktif untuk konsep Python
- **Material Info**: Penjelasan detail setiap konsep programming

### Sistem Quiz
- **6 Kategori Quiz**: Integer, Boolean, Set, String, Dictionary, Float
- **5 Soal per Quiz**: Multiple choice dengan penjelasan jawaban
- **Progress Tracking**: Skor dan riwayat quiz tersimpan
- **Immediate Feedback**: Feedback langsung setelah menjawab

### Mini Projects
- **Aplikasi Kalkulator**: Proyek dasar untuk pemula
- **Kasir Restoran**: Proyek menengah dengan fitur lebih kompleks
- **Step-by-step Guide**: Panduan lengkap pengerjaan proyek
- **File Submission**: Sistem upload file untuk penilaian

## Teknologi yang Digunakan

### Framework & Libraries
- **Flutter**: Framework utama untuk pengembangan mobile
- **Dart**: Bahasa pemrograman
- **Google Fonts**: Typography (Poppins font family)
- **Flutter Unity Widget**: Integrasi AR dan 3D models
- **URL Launcher**: Untuk membuka link eksternal

### Arsitektur
- **MVC Pattern**: Pemisahan model, view, dan controller
- **Service Layer**: Layer untuk komunikasi dengan backend
- **Repository Pattern**: Manajemen data yang terstruktur
- **Navigation Helper**: Custom navigation dengan smooth transitions

## Persiapan Backend Integration

Aplikasi ini telah disiapkan untuk integrasi backend dengan:

### API Services
- **QuizService**: Manajemen quiz dan hasil
- **ProjectService**: Manajemen proyek dan submission
- **UserService**: Autentikasi dan manajemen pengguna

### Data Models
- **QuizData**: Model untuk quiz dan pertanyaan
- **ProjectData**: Model untuk proyek dan langkah-langkah
- **User Models**: Model untuk data pengguna

### Configuration
- **AppConstants**: Konfigurasi API endpoints dan konstanta
- **Environment Setup**: Siap untuk multiple environment (dev, staging, prod)

## Instalasi dan Setup

### Prerequisites
- Flutter SDK (>=3.0.0)
- Android Studio atau VS Code
- Android device atau emulator

### Langkah Instalasi
1. Clone repository
2. Run `flutter pub get` untuk install dependencies
3. Pastikan assets sudah tersedia di folder `assets/images/`
4. Run `flutter run` untuk menjalankan aplikasi

### Assets Required
- `assets/images/snake_icon.png`: Icon ular ARPY
- `assets/images/ARPY-Logo.png`: Logo aplikasi
- Font Poppins (via Google Fonts)

## Struktur File

\`\`\`
lib/
├── constants/          # Konstanta aplikasi
├── models/            # Data models
├── screens/           # UI screens
├── services/          # API services
├── utils/             # Utilities dan helpers
├── widgets/           # Reusable widgets
└── main.dart          # Entry point aplikasi
\`\`\`

## Roadmap

### Phase 1 (Current)
- ✅ UI/UX Implementation
- ✅ Quiz System
- ✅ Mini Projects
- ✅ AR Integration Setup

### Phase 2 (Next)
- 🔄 Backend API Integration
- 🔄 User Authentication
- 🔄 Progress Synchronization
- 🔄 File Upload System

### Phase 3 (Future)
- 📋 Advanced AR Features
- 📋 Social Learning Features
- 📋 Gamification Elements
- 📋 Offline Mode

## Contributing

Untuk berkontribusi pada proyek ini:
1. Fork repository
2. Buat feature branch
3. Commit changes
4. Push ke branch
5. Create Pull Request

## Support

Untuk bantuan dan support:
- Email: support@arpy.com
- Documentation: [Link to docs]
- Issues: [GitHub Issues]

## License

Copyright © 2024 ARPY Team. All rights reserved.
