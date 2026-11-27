import 'package:flutter/widgets.dart';

enum WindowSizeClass { compact, medium, expanded }

WindowSizeClass windowSizeOf(BuildContext context) {
  final width = MediaQuery.sizeOf(context).width;
  if (width < 600) return WindowSizeClass.compact;
  if (width < 840) return WindowSizeClass.medium;
  return WindowSizeClass.expanded;
}
