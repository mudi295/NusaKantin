import 'package:flutter/material.dart';
import '../../../domain/models/menu_item.dart';
import '../menu_view_model.dart';

class MenuList extends StatelessWidget {
  const MenuList({super.key, required this.items, required this.viewModel});
  final List<MenuItem> items;
  final MenuViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 100),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: _MenuTile(item: item, viewModel: viewModel),
        );
      },
    );
  }
}

class _MenuTile extends StatelessWidget {
  const _MenuTile({required this.item, required this.viewModel});
  final MenuItem item;
  final MenuViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: () => viewModel.selectItem(item),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              Container(
                width: 62,
                height: 62,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                    color: const Color(0xFFFFF2E7),
                    borderRadius: BorderRadius.circular(16)),
                child: Text(item.emoji, style: const TextStyle(fontSize: 30)),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(item.nama,
                          style: theme.textTheme.titleMedium
                              ?.copyWith(fontWeight: FontWeight.w700)),
                      const SizedBox(height: 4),
                      Text(item.kategori,
                          style: theme.textTheme.bodySmall
                              ?.copyWith(color: const Color(0xFF718096))),
                      const SizedBox(height: 7),
                      Text(_rupiah(item.harga),
                          style: const TextStyle(
                              color: Color(0xFFDA6B2D),
                              fontWeight: FontWeight.w800)),
                    ]),
              ),
              IconButton.filledTonal(
                onPressed: () => viewModel.add(item),
                icon: const Icon(Icons.add_rounded),
                tooltip: 'Tambah ${item.nama}',
              ),
            ],
          ),
        ),
      ),
    );
  }
}

String _rupiah(int value) =>
    'Rp ${value.toString().replaceAllMapped(RegExp(r'(?=(\d{3})+(?!\d))'), (m) => '.')}';
