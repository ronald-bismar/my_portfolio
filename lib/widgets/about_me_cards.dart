// ─── Datos de tus tarjetas — edita aquí ───
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:my_portfolio/themes/app_colors.dart';
import 'package:my_portfolio/themes/theme_provider.dart';
import 'package:provider/provider.dart';

class _CardData {
  final IconData icon;
  final Color iconBg;
  final Color blobColor;
  final String title;
  final String description;
  final String buttonLabel;

  const _CardData({
    required this.icon,
    required this.iconBg,
    required this.blobColor,
    required this.title,
    required this.description,
    required this.buttonLabel,
  });
}

const _cards = [
  _CardData(
    icon: Icons.phone_android_rounded,
    iconBg: bluelight,
    blobColor: bluelight,
    title: 'Mobile Development',
    description:
        'Desarrollo aplicaciones Flutter multiplataforma con UI/UX de alta calidad, rendimiento nativo y arquitecturas limpias.',
    buttonLabel: 'Ver proyectos',
  ),
  _CardData(
    icon: Icons.design_services_rounded,
    iconBg: secondary,
    blobColor: secondary,
    title: 'UI / UX Design',
    description:
        'Creo interfaces intuitivas y estéticamente atractivas, centradas en la experiencia del usuario y la accesibilidad.',
    buttonLabel: 'Ver diseños',
  ),
  _CardData(
    icon: Icons.code_rounded,
    iconBg: yellow,
    blobColor: yellow,
    title: 'Clean Architecture',
    description:
        'Aplico patrones como BLoC, MVVM y Clean Architecture para construir código mantenible, escalable y testeable.',
    buttonLabel: 'Más info',
  ),
];

class AboutMeCards extends StatelessWidget {
  const AboutMeCards({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, constraints) {
      final isNarrow = constraints.maxWidth < 700;
      return _GlassContainer(
        child: isNarrow
            ? Column(
                children: _cards
                    .map((c) => Padding(
                          padding: const EdgeInsets.only(bottom: 24),
                          child: _GlassCard(data: c),
                        ))
                    .toList(),
              )
            : Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: _cards
                    .map((c) => Expanded(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 12),
                            child: _GlassCard(data: c),
                          ),
                        ))
                    .toList(),
              ),
      );
    });
  }
}

// ─── Contenedor exterior con blobs y borde glass ───
class _GlassContainer extends StatelessWidget {
  final Widget child;
  const _GlassContainer({required this.child});

  @override
  Widget build(BuildContext context) {
    bool isDark = context.watch<ThemeProvider>().isDark;
    final borderGlassMain =
        isDark ? white.withOpacity(0.10) : bluelight.withOpacity(0.10);
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Stack(
          children: [
            // Fondo oscuro base
            Container(color: const Color(0xFF1A1A2E)),

            // Blob azul — esquina superior izquierda
            Positioned(
              top: -60,
              left: -40,
              child: _Blob(color: bluelight.withOpacity(0.25), size: 260),
            ),

            // Blob rojo/salmon — centro
            Positioned(
              top: 20,
              left: 0,
              right: 0,
              child: Center(
                child: _Blob(color: secondary.withOpacity(0.20), size: 300),
              ),
            ),

            // Blob amarillo — esquina inferior derecha
            Positioned(
              bottom: -60,
              right: -40,
              child: _Blob(color: yellow.withValues(alpha: 0.22), size: 260),
            ),

            // Blur sobre los blobs
            BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 60, sigmaY: 60),
              child: Container(color: Colors.transparent),
            ),

            // Borde glass sutil
            Container(
              decoration: BoxDecoration(
                border: Border.all(
                  color: borderGlassMain,
                  width: 1,
                ),
                borderRadius: BorderRadius.circular(20),
              ),
            ),

            // Contenido
            Padding(
              padding: const EdgeInsets.all(32),
              child: child,
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Tarjeta individual con efecto glass suave ───
class _GlassCard extends StatefulWidget {
  final _CardData data;
  const _GlassCard({required this.data});

  @override
  State<_GlassCard> createState() => _GlassCardState();
}

class _GlassCardState extends State<_GlassCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final d = widget.data;
    final textColor = Theme.of(context).colorScheme.onSurface;
    final isDark = context.watch<ThemeProvider>().isDark;
    final cardShadowColor =
        isDark ? white.withValues(alpha: 0.05) : bluelight.withOpacity(0.05);
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeInOut,
        transform: Matrix4.translationValues(0, _hovered ? -4 : 0, 0),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(14),
          child: Stack(
            children: [
              // Mini blob de color dentro de la tarjeta
              Positioned(
                top: -20,
                right: -20,
                child: AnimatedOpacity(
                  duration: const Duration(milliseconds: 300),
                  opacity: _hovered ? 0.35 : 0.18,
                  child: _Blob(color: d.blobColor, size: 140),
                ),
              ),

              // Blur interno
              BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
                child: Container(
                  decoration: BoxDecoration(
                    color: cardShadowColor.withValues(
                        alpha: _hovered ? 0.07 : 0.04),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: cardShadowColor,
                      width: 0.8,
                    ),
                  ),
                ),
              ),

              // Contenido de la tarjeta
              Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Ícono con fondo color
                    Container(
                      width: 52,
                      height: 52,
                      decoration: BoxDecoration(
                        color: d.iconBg,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(d.icon, color: textColor, size: 26),
                    ),

                    const SizedBox(height: 20),

                    // Título
                    Text(
                      d.title,
                      style: TextStyle(
                        color: textColor,
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        height: 1.3,
                      ),
                    ),

                    const SizedBox(height: 12),

                    // Descripción
                    Text(
                      d.description,
                      style: TextStyle(
                        color: textColor.withOpacity(0.65),
                        fontSize: 14,
                        height: 1.6,
                      ),
                    ),

                    const SizedBox(height: 24),

                    // Botón "Read More" estilo del diseño
                    _CardButton(
                      label: d.buttonLabel,
                      color: d.iconBg,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ─── Botón de tarjeta ───
class _CardButton extends StatefulWidget {
  final String label;
  final Color color;
  const _CardButton({required this.label, required this.color});

  @override
  State<_CardButton> createState() => _CardButtonState();
}

class _CardButtonState extends State<_CardButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      cursor: SystemMouseCursors.click,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          color: _hovered ? widget.color : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: widget.color, width: 1.2),
        ),
        child: Text(
          widget.label,
          style: TextStyle(
            color: _hovered ? primary : widget.color,
            fontSize: 13,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.3,
          ),
        ),
      ),
    );
  }
}

// ─── Blob helper ───
class _Blob extends StatelessWidget {
  final Color color;
  final double size;
  const _Blob({required this.color, required this.size});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
      ),
    );
  }
}
