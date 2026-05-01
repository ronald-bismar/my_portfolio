import 'package:flutter/material.dart';

class ThemeIconButton extends StatelessWidget {
  final bool isDark;
  final ValueChanged<bool> onToggle;

  const ThemeIconButton({
    super.key,
    required this.isDark,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: isDark ? 'Switch to light mode' : 'Switch to dark mode',
      waitDuration: const Duration(milliseconds: 400),
      child: IconButton(
        // Smooth circular hover/splash area
        style: IconButton.styleFrom(
          shape: const CircleBorder(),
        ),
        icon: AnimatedSwitcher(
          duration: const Duration(milliseconds: 450),
          // Rotate + fade transition
          transitionBuilder: (child, animation) {
            return RotationTransition(
              turns: Tween<double>(begin: 0.5, end: 1.0).animate(
                CurvedAnimation(
                  parent: animation,
                  curve: Curves.easeInOutCubic,
                ),
              ),
              child: FadeTransition(
                opacity: animation,
                child: child,
              ),
            );
          },
          child: Icon(
            isDark ? Icons.dark_mode_rounded : Icons.light_mode_rounded,
            // ValueKey forces AnimatedSwitcher to detect the widget change
            key: ValueKey(isDark),
            color: isDark
                ? const Color(0xFF818CF8) // indigo moon
                : const Color(0xFFF59E0B), // amber sun
          ),
        ),
        onPressed: () => onToggle(!isDark),
      ),
    );
  }
}

// ─────────────────────────────────────────────
//  Full runnable demo
// ─────────────────────────────────────────────
void main() => runApp(const MyApp());

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool _isDark = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Theme Button Demo',
      debugShowCheckedModeBanner: false,
      themeMode: _isDark ? ThemeMode.dark : ThemeMode.light,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF6366F1),
          brightness: Brightness.light,
        ),
        useMaterial3: true,
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF818CF8),
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      home: _DemoPage(
        isDark: _isDark,
        onToggle: (val) => setState(() => _isDark = val),
      ),
    );
  }
}

class _DemoPage extends StatelessWidget {
  final bool isDark;
  final ValueChanged<bool> onToggle;

  const _DemoPage({required this.isDark, required this.onToggle});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My App'),
        centerTitle: false,
        actions: [
          // ── Just paste this in your real navbar ──
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: ThemeIconButton(
              isDark: isDark,
              onToggle: onToggle,
            ),
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 400),
              child: Text(
                isDark ? '🌙  Dark mode' : '☀️  Light mode',
                key: ValueKey(isDark),
                style: Theme.of(context).textTheme.headlineMedium,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Press the icon in the navbar',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Theme.of(context)
                        .colorScheme
                        .onSurface
                        .withOpacity(0.5),
                  ),
            ),
          ],
        ),
      ),
    );
  }
}