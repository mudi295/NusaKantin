import 'package:flutter/material.dart';
import '../../domain/models/menu_item.dart';
import '../menu/menu_view_model.dart';

class PesananScreen extends StatelessWidget {
  const PesananScreen({super.key, required this.viewModel});

  final MenuViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    final items =
        viewModel.menu.where((item) => viewModel.quantityOf(item) > 0).toList();

    return SafeArea(
      child: LayoutBuilder(
        builder: (context, constraints) {
          final landscape =
              constraints.maxWidth > constraints.maxHeight &&
              constraints.maxWidth >= 600;

          final compact = landscape && constraints.maxHeight < 500;

          final list = items.isEmpty
              ? const _EmptyOrder()
              : ListView.separated(
                  padding: EdgeInsets.all(compact ? 12 : 20),
                  itemCount: items.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 10),
                  itemBuilder: (context, index) => _OrderTile(
                    item: items[index],
                    viewModel: viewModel,
                  ),
                );

          final summary = _OrderSummary(
            viewModel: viewModel,
            compact: compact,
          );

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.fromLTRB(
                  20,
                  compact ? 8 : 18,
                  20,
                  compact ? 4 : 8,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Pesanan saya',
                      style: Theme.of(context).textTheme.headlineMedium
                          ?.copyWith(
                            fontWeight: FontWeight.w900,
                            fontSize: compact ? 26 : null,
                          ),
                    ),
                    const SizedBox(height: 5),
                    const Text(
                      'Periksa kembali pesanan sebelum checkout.',
                      style: TextStyle(color: Color(0xFF667085)),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: landscape
                    ? Row(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Expanded(flex: 3, child: list),
                          SizedBox(
                            width: compact ? 270 : 300,
                            child: Padding(
                              padding: EdgeInsets.fromLTRB(
                                0,
                                compact ? 8 : 12,
                                16,
                                compact ? 8 : 20,
                              ),
                              child: SingleChildScrollView(
                                child: summary,
                              ),
                            ),
                          ),
                        ],
                      )
                    : Column(
                        children: [
                          Expanded(child: list),
                          Padding(
                            padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
                            child: summary,
                          ),
                        ],
                      ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _OrderTile extends StatelessWidget {
  const _OrderTile({required this.item, required this.viewModel});

  final MenuItem item;
  final MenuViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    final qty = viewModel.quantityOf(item);

    return Container(
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Text(item.emoji, style: const TextStyle(fontSize: 30)),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.nama,
                  style: const TextStyle(fontWeight: FontWeight.w800),
                ),
                Text(
                  '${_rupiah(item.harga)} / item',
                  style: const TextStyle(
                    color: Color(0xFF667085),
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: () => viewModel.remove(item),
            icon: const Icon(Icons.remove_circle_outline),
          ),
          Text(
            '$qty',
            style: const TextStyle(fontWeight: FontWeight.w800),
          ),
          IconButton(
            onPressed: () => viewModel.add(item),
            icon: const Icon(
              Icons.add_circle_outline,
              color: Color(0xFFDA6B2D),
            ),
          ),
        ],
      ),
    );
  }
}

class _OrderSummary extends StatelessWidget {
  const _OrderSummary({
    required this.viewModel,
    this.compact = false,
  });

  final MenuViewModel viewModel;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final padding = compact ? 12.0 : 18.0;

    return Container(
      padding: EdgeInsets.all(padding),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Ringkasan pembayaran',
            style: TextStyle(
              fontWeight: FontWeight.w800,
              fontSize: compact ? 15 : 16,
            ),
          ),
          SizedBox(height: compact ? 7 : 12),
          Row(
            children: [
              const Expanded(child: Text('Total item')),
              Text('${viewModel.totalItems}'),
            ],
          ),
          SizedBox(height: compact ? 6 : 8),
          Row(
            children: [
              const Expanded(
                child: Text(
                  'Total harga',
                  style: TextStyle(fontWeight: FontWeight.w800),
                ),
              ),
              Flexible(
                child: Text(
                  _rupiah(viewModel.totalPrice),
                  textAlign: TextAlign.end,
                  style: TextStyle(
                    fontWeight: FontWeight.w900,
                    color: const Color(0xFFDA6B2D),
                    fontSize: compact ? 17 : 18,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: compact ? 9 : 14),
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              style: FilledButton.styleFrom(
                minimumSize: Size.fromHeight(compact ? 40 : 48),
                padding: EdgeInsets.symmetric(
                  vertical: compact ? 8 : 12,
                  horizontal: 8,
                ),
              ),
              onPressed: viewModel.totalItems == 0
                  ? null
                  : () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Pesanan berhasil dikonfirmasi!'),
                        ),
                      );
                      viewModel.clearCart();
                    },
              child: Text(
                'Konfirmasi pesanan',
                style: TextStyle(fontSize: compact ? 13 : 14),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _EmptyOrder extends StatelessWidget {
  const _EmptyOrder();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.shopping_bag_outlined,
              size: 58,
              color: Color(0xFFB5BBC6),
            ),
            const SizedBox(height: 12),
            Text(
              'Belum ada pesanan',
              style: Theme.of(context)
                  .textTheme
                  .titleLarge
                  ?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 5),
            const Text(
              'Yuk, pilih menu favoritmu terlebih dahulu.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Color(0xFF667085)),
            ),
          ],
        ),
      ),
    );
  }
}

String _rupiah(int value) =>
    'Rp ${value.toString().replaceAllMapped(RegExp(r'(?=(\d{3})+(?!\d))'), (m) => '.')}';
