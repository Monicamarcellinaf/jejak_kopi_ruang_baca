class SpotItem {
  final String id;
  final String name;
  final String category;
  final String area;
  final String description;
  final String badgeTitle;
  final double latitude;
  final double longitude;

  const SpotItem({
    required this.id,
    required this.name,
    required this.category,
    required this.area,
    required this.description,
    required this.badgeTitle,
    required this.latitude,
    required this.longitude,
  });
}

const List<SpotItem> kSpotList = [
  SpotItem(
    id: 's1',
    name: 'Kopi Sudut Braga',
    category: 'Kedai Kopi',
    area: 'Braga, Bandung',
    description: 'Tempat tenang dengan aroma kopi manual brew dan pencahayaan hangat untuk membaca.',
    badgeTitle: 'Penjelajah Braga',
    latitude: -6.9175,
    longitude: 107.6096,
  ),
  SpotItem(
    id: 's2',
    name: 'Ruang Baca Literasi',
    category: 'Ruang Baca',
    area: 'Sumurbandung, Bandung',
    description: 'Koleksi buku arsitektur, teknologi, dan fiksi dengan meja kerja yang nyaman.',
    badgeTitle: 'Kutu Buku Kota',
    latitude: -6.9147,
    longitude: 107.6098,
  ),
  SpotItem(
    id: 's3',
    name: 'Matcha & Meja Kayu',
    category: 'Kafe & Teh',
    area: 'Cihapit, Bandung',
    description: 'Pilihan minuman matcha dan teh hangat yang cocok untuk diskusi santai atau tugas.',
    badgeTitle: 'Pencinta Matcha',
    latitude: -6.9068,
    longitude: 107.6214,
  ),
];
