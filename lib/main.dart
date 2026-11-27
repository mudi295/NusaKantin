import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'ui/menu/menu_screen.dart';
import 'ui/menu/menu_view_model.dart';
import 'ui/pesanan/pesanan_screen.dart';
import 'ui/core/window_size.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Color(0xFFF7F8FA),
    statusBarIconBrightness: Brightness.dark,
    systemNavigationBarColor: Color(0xFFF7F8FA),
    systemNavigationBarIconBrightness: Brightness.dark,
  ));
  runApp(const NusaKantinApp());
}

class NusaKantinApp extends StatefulWidget {
  const NusaKantinApp({super.key});
  @override
  State<NusaKantinApp> createState() => _NusaKantinAppState();
}

class _NusaKantinAppState extends State<NusaKantinApp> {
  late final MenuViewModel viewModel;
  @override
  void initState() {
    super.initState();
    viewModel = MenuViewModel();
  }

  @override
  void dispose() {
    viewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'NusaKantin',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF7F8FA),
        colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFFDA6B2D), brightness: Brightness.light),
        chipTheme: ChipThemeData(
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
          side: BorderSide.none,
          selectedColor: const Color(0xFFFFE4D2),
          backgroundColor: Colors.white,
          labelStyle: const TextStyle(fontWeight: FontWeight.w600),
        ),
        filledButtonTheme: FilledButtonThemeData(
          style: FilledButton.styleFrom(
            backgroundColor: const Color(0xFFDA6B2D),
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          ),
        ),
      ),
      home: _MainShell(viewModel: viewModel),
    );
  }
}

class _MainShell extends StatefulWidget {
  const _MainShell({required this.viewModel});
  final MenuViewModel viewModel;
  @override
  State<_MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<_MainShell> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final sizeClass = windowSizeOf(context);
    final useRail = sizeClass != WindowSizeClass.compact;
    return AnimatedBuilder(
      animation: widget.viewModel,
      builder: (context, _) {
        final pages = [
          MenuScreen(viewModel: widget.viewModel),
          PesananScreen(viewModel: widget.viewModel),
        ];
        return Scaffold(
          body: SafeArea(
            top: false,
            child: Row(children: [
              if (useRail)
                NavigationRail(
                  selectedIndex: selectedIndex,
                  onDestinationSelected: (index) =>
                      setState(() => selectedIndex = index),
                  labelType: NavigationRailLabelType.all,
                  leading: const Padding(
                    padding: EdgeInsets.symmetric(vertical: 22),
                    child: Column(children: [
                      Icon(Icons.restaurant_menu_rounded,
                          size: 30, color: Color(0xFFDA6B2D)),
                      SizedBox(height: 8),
                      Text('NusaKantin',
                          style: TextStyle(fontWeight: FontWeight.w900)),
                    ]),
                  ),
                  destinations: [
                    const NavigationRailDestination(
                        icon: Icon(Icons.restaurant_menu_outlined),
                        selectedIcon: Icon(Icons.restaurant_menu),
                        label: Text('Menu')),
                    NavigationRailDestination(
                      icon: Badge(
                          label: Text('${widget.viewModel.totalItems}'),
                          isLabelVisible: widget.viewModel.totalItems > 0,
                          child: const Icon(Icons.receipt_long_outlined)),
                      selectedIcon: const Icon(Icons.receipt_long),
                      label: const Text('Pesanan'),
                    ),
                  ],
                ),
              if (useRail) const VerticalDivider(width: 1, thickness: 1),
              Expanded(
                  child: IndexedStack(index: selectedIndex, children: pages)),
            ]),
          ),
          bottomNavigationBar: useRail
              ? null
              : NavigationBar(
                  selectedIndex: selectedIndex,
                  onDestinationSelected: (index) =>
                      setState(() => selectedIndex = index),
                  destinations: [
                    const NavigationDestination(
                        icon: Icon(Icons.restaurant_menu_outlined),
                        selectedIcon: Icon(Icons.restaurant_menu),
                        label: 'Menu'),
                    NavigationDestination(
                      icon: Badge(
                          label: Text('${widget.viewModel.totalItems}'),
                          isLabelVisible: widget.viewModel.totalItems > 0,
                          child: const Icon(Icons.receipt_long_outlined)),
                      selectedIcon: const Icon(Icons.receipt_long),
                      label: 'Pesanan',
                    ),
                  ],
                ),
        );
      },
    );
  }
}
