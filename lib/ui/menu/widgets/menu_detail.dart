import 'package:flutter/material.dart';
import '../../../domain/models/menu_item.dart';
import '../menu_view_model.dart';

class MenuDetail extends StatelessWidget {
  const MenuDetail({super.key, required this.item, required this.viewModel});
  final MenuItem? item;
  final MenuViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, constraints) {
      final compactPanel = constraints.maxWidth < 300;
      if (item == null) {
        return Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
              color: Colors.white, borderRadius: BorderRadius.circular(24)),
          child: const Center(
              child: Column(mainAxisSize: MainAxisSize.min, children: [
            Icon(Icons.touch_app_rounded, size: 42, color: Color(0xFFDA6B2D)),
            SizedBox(height: 12),
            Text('Pilih menu untuk melihat detail',
                textAlign: TextAlign.center,
                style: TextStyle(fontWeight: FontWeight.w700)),
          ])),
        );
      }
      final selected = item!;
      return Container(
        padding: EdgeInsets.all(compactPanel ? 16 : 24),
        decoration: BoxDecoration(
            color: Colors.white, borderRadius: BorderRadius.circular(24)),
        child: SingleChildScrollView(
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Align(
                alignment: Alignment.centerRight,
                child: Chip(label: Text(selected.kategori))),
            Center(
                child: Container(
              width: compactPanel ? 100 : 140,
              height: compactPanel ? 100 : 140,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                  color: const Color(0xFFFFF2E7),
                  borderRadius: BorderRadius.circular(30)),
              child: Text(selected.emoji,
                  style: TextStyle(fontSize: compactPanel ? 52 : 72)),
            )),
            const SizedBox(height: 22),
            Text(selected.nama,
                style: Theme.of(context)
                    .textTheme
                    .headlineSmall
                    ?.copyWith(fontWeight: FontWeight.w800)),
            const SizedBox(height: 10),
            Text(selected.deskripsi,
                style: const TextStyle(color: Color(0xFF667085), height: 1.5)),
            const SizedBox(height: 20),
            Text(_rupiah(selected.harga),
                style: const TextStyle(
                    fontSize: 22,
                    color: Color(0xFFDA6B2D),
                    fontWeight: FontWeight.w900)),
            const SizedBox(height: 18),
            SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: () => viewModel.add(selected),
                  icon: const Icon(Icons.add_shopping_cart_rounded),
                  label: const Text('Tambah ke pesanan'),
                )),
          ]),
        ),
      );
    });
  }
}

String _rupiah(int value) =>
    'Rp ${value.toString().replaceAllMapped(RegExp(r'(?=(\d{3})+(?!\d))'), (m) => '.')}';
