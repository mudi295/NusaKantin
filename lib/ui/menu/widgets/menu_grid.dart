import 'package:flutter/material.dart';
import '../../../domain/models/menu_item.dart';
import '../menu_view_model.dart';

class MenuGrid extends StatelessWidget {
  const MenuGrid({super.key, required this.items, required this.viewModel});
  final List<MenuItem> items;
  final MenuViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
          sliver: SliverGrid(
            gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
              maxCrossAxisExtent: 245,
              mainAxisSpacing: 14,
              crossAxisSpacing: 14,
              mainAxisExtent: 205,
            ),
            delegate: SliverChildBuilderDelegate(
              (context, index) =>
                  _GridCard(item: items[index], viewModel: viewModel),
              childCount: items.length,
            ),
          ),
        ),
      ],
    );
  }
}

class _GridCard extends StatelessWidget {
  const _GridCard({required this.item, required this.viewModel});
  final MenuItem item;
  final MenuViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: () => viewModel.selectItem(item),
        child: Padding(
          padding: const EdgeInsets.all(15),
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Expanded(
              child: Center(
                child: Container(
                  width: 76,
                  height: 76,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                      color: const Color(0xFFFFF2E7),
                      borderRadius: BorderRadius.circular(22)),
                  child: Text(item.emoji, style: const TextStyle(fontSize: 40)),
                ),
              ),
            ),
            Text(item.nama,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style:
                    const TextStyle(fontWeight: FontWeight.w800, fontSize: 15)),
            const SizedBox(height: 5),
            Row(children: [
              Expanded(
                  child: Text(_rupiah(item.harga),
                      style: const TextStyle(
                          color: Color(0xFFDA6B2D),
                          fontWeight: FontWeight.w800))),
              IconButton(
                visualDensity: VisualDensity.compact,
                onPressed: () => viewModel.add(item),
                icon: const Icon(Icons.add_circle, color: Color(0xFFDA6B2D)),
                tooltip: 'Tambah ${item.nama}',
              ),
            ]),
          ]),
        ),
      ),
    );
  }
}

String _rupiah(int value) =>
    'Rp ${value.toString().replaceAllMapped(RegExp(r'(?=(\d{3})+(?!\d))'), (m) => '.')}';
