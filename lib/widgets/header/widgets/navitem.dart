import 'package:flutter/material.dart';
import 'package:my_portfolio/themes/theme_provider.dart';
import 'package:provider/provider.dart';

class NavItem extends StatefulWidget {
  final String textItemNavbar;
  final VoidCallback? onPressed;

  const NavItem({super.key, required this.textItemNavbar, this.onPressed});

  @override
  State<NavItem> createState() => _NavItemState();
}

class _NavItemState extends State<NavItem> {
  bool hovered = false;

  @override
  Widget build(
    BuildContext context,
  ) {
    bool isDark = context.watch<ThemeProvider>().isDark;

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => hovered = true),
      onExit: (_) => setState(() => hovered = false),
      child:  GestureDetector(
        onTap: widget.onPressed,
        child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 10),
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              child: Text(
                widget.textItemNavbar,
                style: TextStyle(
                    fontSize: 16,
                    color: Theme.of(context)
                        .colorScheme
                        .onSurface
                        .withOpacity(hovered ? 1 : 0.7),
                    fontWeight: isDark ? FontWeight.w400 : FontWeight.w600),
              ),
            )),
      ),
    );
  }
}
