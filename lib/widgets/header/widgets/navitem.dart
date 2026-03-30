import 'package:flutter/material.dart';
import 'package:my_portfolio/themes/theme_provider.dart';
import 'package:provider/provider.dart';

class NavItem extends StatelessWidget {
  final String textItemNavbar;

  const NavItem({super.key, required this.textItemNavbar});
  @override
  Widget build(
    BuildContext context,
  ) {
    bool isDark = context.watch<ThemeProvider>().isDark;
    return Container(
        padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 10),
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          child: Text(
            textItemNavbar,
            style: TextStyle(
                fontSize: 16,
                color: Theme.of(context)
                    .colorScheme
                    .onSurface
                    .withValues(alpha: isDark ? 0.7 : 1),
                fontWeight: isDark ? FontWeight.w400 : FontWeight.w600),
          ),
        ));
  }
}
