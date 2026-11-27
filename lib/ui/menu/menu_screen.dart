import 'package:flutter/material.dart';
import '../core/window_size.dart';
import 'menu_view_model.dart';
import 'widgets/menu_detail.dart';
import 'widgets/menu_grid.dart';
import 'widgets/menu_list.dart';

class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key, required this.viewModel});
  final MenuViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    final sizeClass = windowSizeOf(context);
    final isCompact = sizeClass == WindowSizeClass.compact;
    final isExpanded = sizeClass == WindowSizeClass.expanded;

    return SafeArea(
      child: LayoutBuilder(
        builder: (context, constraints) {
          final shortLandscape =
              constraints.maxWidth > constraints.maxHeight &&
              constraints.maxHeight < 500;

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
        Padding(
          padding: EdgeInsets.fromLTRB(
              20, shortLandscape ? 8 : 18, 20, shortLandscape ? 4 : 10),
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('Jelajahi menu',
                style: Theme.of(context)
                    .textTheme
                    .headlineMedium
                    ?.copyWith(
                        fontWeight: FontWeight.w900,
                        fontSize: shortLandscape ? 26 : null)),
            const SizedBox(height: 5),
            const Text('Temukan makanan favorit di NusaKantin.',
                style: TextStyle(color: Color(0xFF667085))),
            SizedBox(height: shortLandscape ? 6 : 16),
            Wrap(
                spacing: 8,
                runSpacing: 8,
                children: viewModel.categories
                    .map((category) => ChoiceChip(
                          visualDensity: shortLandscape
                              ? VisualDensity.compact
                              : VisualDensity.standard,
                          label: Text(category),
                          selected: viewModel.selectedCategory == category,
                          onSelected: (_) => viewModel.selectCategory(category),
                        ))
                    .toList()),
          ]),
        ),
        Expanded(
          child: isCompact
              ? MenuList(items: viewModel.filteredMenu, viewModel: viewModel)
              : Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                  Expanded(
                    flex: isExpanded ? 3 : 2,
                    child: MenuGrid(
                        items: viewModel.filteredMenu, viewModel: viewModel),
                  ),
                  SizedBox(
                    width: isExpanded ? 330 : 250,
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(0, 8, 20, 20),
                      child: MenuDetail(
                          item: viewModel.selectedItem, viewModel: viewModel),
                    ),
                  ),
                ]),
        ),
          ],
          );
        },
      ),
    );
  }
}
