class ProjectStep {
  final String title;
  final String description;
  final bool isCompleted;

  ProjectStep({
    required this.title,
    required this.description,
    this.isCompleted = false,
  });
}

class ProjectData {
  final String id;
  final String title;
  final String description;
  final String level;
  final String fullDescription;
  final List<ProjectStep> steps;
  final List<String> requirements;
  final List<String> features;

  ProjectData({
    required this.id,
    required this.title,
    required this.description,
    required this.level,
    required this.fullDescription,
    required this.steps,
    required this.requirements,
    required this.features,
  });
}

class ProjectRepository {
  static final Map<String, ProjectData> _projects = {
    'calculator': ProjectData(
      id: 'calculator',
      title: 'Aplikasi Kalkulator',
      description: 'Rancang dan bangun Aplikasi Kalkulator Simpel',
      level: 'Dasar',
      fullDescription: 'Dalam proyek ini, Anda akan membuat aplikasi kalkulator sederhana yang dapat melakukan operasi matematika dasar. Proyek ini cocok untuk pemula yang ingin memahami konsep dasar pemrograman Python seperti input/output, operasi matematika, dan struktur kontrol.',
      requirements: [
        'Python 3.x terinstall',
        'Text editor atau IDE (VS Code, PyCharm, dll)',
        'Pemahaman dasar tentang variabel dan fungsi',
        'Pengetahuan operasi matematika dasar',
      ],
      features: [
        'Penjumlahan (+)',
        'Pengurangan (-)',
        'Perkalian (*)',
        'Pembagian (/)',
        'Interface yang user-friendly',
        'Error handling untuk input tidak valid',
      ],
      steps: [
        ProjectStep(
          title: 'Setup Project',
          description: 'Buat file Python baru bernama "kalkulator.py" dan setup struktur dasar program',
        ),
        ProjectStep(
          title: 'Buat Fungsi Operasi',
          description: 'Implementasikan fungsi untuk penjumlahan, pengurangan, perkalian, dan pembagian',
        ),
        ProjectStep(
          title: 'Buat Menu Interface',
          description: 'Rancang menu pilihan operasi yang mudah dipahami pengguna',
        ),
        ProjectStep(
          title: 'Implementasi Input/Output',
          description: 'Buat sistem input untuk menerima angka dan pilihan operasi dari pengguna',
        ),
        ProjectStep(
          title: 'Error Handling',
          description: 'Tambahkan penanganan error untuk input tidak valid dan pembagian dengan nol',
        ),
        ProjectStep(
          title: 'Testing & Debugging',
          description: 'Test semua fungsi dan perbaiki bug yang ditemukan',
        ),
      ],
    ),
    'cashier': ProjectData(
      id: 'cashier',
      title: 'Kasir Restoran',
      description: 'Kembangkan Sistem Kasir Restoran',
      level: 'Menengah',
      fullDescription: 'Proyek ini menantang Anda untuk membangun sistem kasir restoran sederhana yang dapat mengelola menu, pesanan, dan perhitungan total pembayaran. Anda akan belajar tentang struktur data, manipulasi list/dictionary, dan logika bisnis sederhana.',
      requirements: [
        'Python 3.x terinstall',
        'Pemahaman tentang list dan dictionary',
        'Pengetahuan tentang loop dan conditional',
        'Konsep dasar OOP (opsional)',
      ],
      features: [
        'Database menu makanan dan minuman',
        'Sistem pemesanan',
        'Perhitungan total otomatis',
        'Aplikasi pajak dan diskon',
        'Cetak struk pembayaran',
        'Manajemen stok sederhana',
      ],
      steps: [
        ProjectStep(
          title: 'Setup Database Menu',
          description: 'Buat struktur data untuk menyimpan menu makanan dan minuman dengan harga',
        ),
        ProjectStep(
          title: 'Buat Sistem Pemesanan',
          description: 'Implementasikan fungsi untuk menambah item ke pesanan dan menghitung jumlah',
        ),
        ProjectStep(
          title: 'Perhitungan Total',
          description: 'Buat fungsi untuk menghitung subtotal, pajak, diskon, dan total akhir',
        ),
        ProjectStep(
          title: 'Interface Menu',
          description: 'Rancang tampilan menu yang mudah dibaca dan navigasi yang intuitif',
        ),
        ProjectStep(
          title: 'Sistem Struk',
          description: 'Implementasikan fungsi untuk mencetak struk pembayaran yang detail',
        ),
        ProjectStep(
          title: 'Validasi & Testing',
          description: 'Tambahkan validasi input dan test semua fitur sistem kasir',
        ),
      ],
    ),
  };

  static ProjectData? getProject(String projectId) {
    return _projects[projectId];
  }

  static List<ProjectData> getAllProjects() {
    return _projects.values.toList();
  }
}
