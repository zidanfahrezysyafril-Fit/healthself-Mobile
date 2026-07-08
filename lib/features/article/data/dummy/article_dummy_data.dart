class DummyArticle {
  final String id;
  final String title;
  final String category;
  final String imageUrl;
  final String author;
  final String date;
  final String content;

  const DummyArticle({
    required this.id,
    required this.title,
    required this.category,
    required this.imageUrl,
    required this.author,
    required this.date,
    required this.content,
  });
}

final List<DummyArticle> dummyArticles = [
  DummyArticle(
    id: '1',
    title: 'Pentingnya Kesadaran Diri (Mindfulness) di Era Digital',
    category: 'Psikologi',
    imageUrl: 'https://images.unsplash.com/photo-1506126613408-eca07ce68773?q=80&w=800&auto=format&fit=crop',
    author: 'Dr. Jane Doe',
    date: '28 Jun 2026',
    content: '''Kesadaran diri atau mindfulness adalah kemampuan untuk hadir sepenuhnya di momen saat ini. Di era digital yang dipenuhi dengan notifikasi dan distraksi, kemampuan ini menjadi semakin berharga.

Banyak penelitian menunjukkan bahwa melatih mindfulness dapat menurunkan tingkat stres, mengurangi gejala kecemasan, dan meningkatkan fokus secara keseluruhan.

Beberapa langkah sederhana untuk memulai mindfulness:
1. Matikan notifikasi ponsel selama 1 jam setiap hari.
2. Fokus pada pernapasan Anda saat sedang menunggu atau berada di kendaraan.
3. Saat makan, cobalah untuk benar-benar merasakan tekstur dan rasa makanan tanpa menonton layar.''',
  ),
  DummyArticle(
    id: '2',
    title: 'Cara Efektif Mengatasi Kecemasan Berlebih di Malam Hari',
    category: 'Kesehatan Mental',
    imageUrl: 'https://images.unsplash.com/photo-1517898717281-8e4385a41802?q=80&w=800&auto=format&fit=crop',
    author: 'Dr. John Smith',
    date: '27 Jun 2026',
    content: '''Banyak orang mengalami peningkatan kecemasan saat malam tiba. Hal ini wajar terjadi karena saat suasana menjadi hening, pikiran yang tadinya sibuk bekerja mulai mencari-cari masalah yang belum terselesaikan.

Untuk mengatasinya, cobalah teknik "brain dump" sebelum tidur. Tuliskan semua kekhawatiran Anda di atas kertas. Dengan memindahkannya ke kertas, otak Anda akan merasa bahwa masalah tersebut sudah "ditangani" untuk sementara waktu.

Selain itu, hindari paparan cahaya biru (blue light) dari layar minimal 30 menit sebelum tidur, karena cahaya ini dapat menekan produksi melatonin, hormon yang mengatur siklus tidur.''',
  ),
  DummyArticle(
    id: '3',
    title: 'Membangun Kebiasaan Tidur yang Baik untuk Pemulihan Fisik',
    category: 'Tidur',
    imageUrl: 'https://images.unsplash.com/photo-1541781774459-bb2af2f05b55?q=80&w=800&auto=format&fit=crop',
    author: 'Sarah Lee',
    date: '26 Jun 2026',
    content: '''Tidur bukan sekadar waktu istirahat, melainkan fase krusial di mana tubuh dan otak melakukan perbaikan sel, konsolidasi memori, dan pembersihan racun-racun metabolik.

Orang dewasa disarankan untuk tidur selama 7-9 jam setiap malam. Namun, kualitas tidur sama pentingnya dengan durasi. 

Untuk meningkatkan kualitas tidur:
- Buat jadwal tidur yang konsisten, bahkan di akhir pekan.
- Pastikan suhu kamar Anda sejuk (sekitar 18-22 derajat Celcius).
- Kurangi asupan kafein di sore dan malam hari.''',
  ),
  DummyArticle(
    id: '4',
    title: 'Manfaat Meditasi 10 Menit Setiap Pagi',
    category: 'Meditasi',
    imageUrl: 'https://images.unsplash.com/photo-1528319725582-ddc096101511?q=80&w=800&auto=format&fit=crop',
    author: 'Budi Santoso',
    date: '25 Jun 2026',
    content: '''Memulai hari dengan terburu-buru dapat memicu respons stres yang akan bertahan sepanjang hari. Sebaliknya, meluangkan waktu 10 menit untuk bermeditasi dapat mengubah lintasan hari Anda.

Meditasi pagi membantu menstabilkan detak jantung, menurunkan kortisol, dan memberikan Anda ruang mental untuk merencanakan hari dengan lebih tenang.

Anda tidak perlu peralatan khusus. Cukup duduk bersila di tempat yang nyaman, pejamkan mata, dan fokuslah pada udara yang masuk dan keluar dari hidung Anda. Jika pikiran mengembara, jangan menghakiminya, cukup kembalikan fokus ke napas.''',
  ),
];
