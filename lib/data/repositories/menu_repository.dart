import '../../domain/models/menu_item.dart';

class MenuRepository {
  const MenuRepository();

  List<MenuItem> getMenu() => const [
        MenuItem(
            id: 'm1',
            nama: 'Nasi Goreng Spesial',
            kategori: 'Makanan',
            harga: 18000,
            deskripsi:
                'Nasi goreng dengan telur, ayam suwir, dan sayuran segar.',
            emoji: '🍛'),
        MenuItem(
            id: 'm2',
            nama: 'Mie Ayam',
            kategori: 'Makanan',
            harga: 15000,
            deskripsi: 'Mie kenyal dengan ayam berbumbu dan kuah hangat.',
            emoji: '🍜'),
        MenuItem(
            id: 'm3',
            nama: 'Ayam Geprek',
            kategori: 'Makanan',
            harga: 20000,
            deskripsi: 'Ayam crispy dengan sambal geprek dan nasi hangat.',
            emoji: '🍗'),
        MenuItem(
            id: 'm4',
            nama: 'Roti Bakar Cokelat',
            kategori: 'Snack',
            harga: 12000,
            deskripsi: 'Roti panggang renyah dengan cokelat dan susu.',
            emoji: '🍞'),
        MenuItem(
            id: 'm5',
            nama: 'Kentang Goreng',
            kategori: 'Snack',
            harga: 10000,
            deskripsi: 'Kentang goreng gurih, cocok untuk teman belajar.',
            emoji: '🍟'),
        MenuItem(
            id: 'm6',
            nama: 'Es Teh Lemon',
            kategori: 'Minuman',
            harga: 8000,
            deskripsi: 'Teh segar dengan perasan lemon dan es.',
            emoji: '🍋'),
        MenuItem(
            id: 'm7',
            nama: 'Kopi Susu',
            kategori: 'Minuman',
            harga: 14000,
            deskripsi: 'Kopi pilihan dengan susu creamy.',
            emoji: '☕'),
        MenuItem(
            id: 'm8',
            nama: 'Jus Alpukat',
            kategori: 'Minuman',
            harga: 15000,
            deskripsi: 'Jus alpukat lembut dengan topping cokelat.',
            emoji: '🥑'),
      ];
}
