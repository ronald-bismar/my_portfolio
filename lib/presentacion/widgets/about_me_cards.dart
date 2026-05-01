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
  final String descriptionViewMore;

  const _CardData({
    required this.icon,
    required this.iconBg,
    required this.blobColor,
    required this.title,
    required this.description,
    required this.descriptionViewMore,
  });
}

const _cards = [
  _CardData(
    icon: Icons.leaderboard_rounded,
    iconBg: bluelight,
    blobColor: bluelight,
    title: 'Liderazgo',
    description:
        'Soy una persona que le gusta, sacar adelante al equipo, colaborar con propuestas y buscar soluciones.',
    descriptionViewMore:
        'Siempre me gusta colaborar a mi equipo para que logremos nuestras metas juntos, en los lugares en los que estuve siempre celebrabamos cada hito y nos ayudabamos en cada obstaculo',
  ),
  _CardData(
    icon: Icons.record_voice_over_rounded,
    iconBg: secondary,
    blobColor: secondary,
    title: 'Comunicación',
    description:
        'Me gusta decir y explicar las cosas con tal de que la otra persona se sienta entendida.',
    descriptionViewMore:
        'En los equipos en los que trabaje, muchas veces habian diferencias de pensamiento para realizar nuestros proyectos, pero entendi que escuchar primero a la otra persona es una practica que tomé y que vi que nos ayuda a contruir mejores proyectos',
  ),
  _CardData(
    icon: Icons.auto_fix_high_rounded,
    iconBg: yellow,
    blobColor: yellow,
    title: 'Aprendizaje continuo',
    description:
        'Aprendo de forma autodidacta buscando las mejores opciones y herramientas para dar solución a un problema.',
    descriptionViewMore:
        'Me gusta aprender cosas nuevas, mejorar las cosas, y tambien buscar nuevas herramientas que nos ayuden a seguir mejorando nuestros productos digitales',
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
      decoration: BoxDecoration(
        border: Border.all(
          color: borderGlassMain,
          width: 1,
        ),
      ),
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      child: Stack(
        children: [
          // Fondo oscuro base
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: borderGlassMain,
                width: 30,
              ),
            ),
          ),

          // Blob azul — esquina superior izquierda
          Positioned(
            top: -60,
            left: -40,
            child: _Blob(
                color: bluelight.withOpacity(isDark ? 0.25 : 0.4), size: 260),
          ),

          // Blob rojo/salmon — centro
          Positioned(
            top: 20,
            left: 0,
            right: 0,
            child: Center(
              child: _Blob(
                  color: secondary.withOpacity(isDark ? 0.20 : 0.4), size: 300),
            ),
          ),

          // Blob amarillo — esquina inferior derecha
          Positioned(
            bottom: -60,
            right: -40,
            child: _Blob(
                color: yellow.withOpacity(isDark ? 0.22 : 0.4), size: 260),
          ),

          // Blur sobre los blobs

          if (isDark) ...[
            BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 50, sigmaY: 50),
              child: Container(
                decoration: BoxDecoration(
                  border: Border.all(
                    color: borderGlassMain,
                    width: 1,
                  ),
                ),
              ),
            )
          ],

          // Contenido
          Padding(
            padding: const EdgeInsets.all(32),
            child: child,
          ),
        ],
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
  bool _viewMore = false;
  @override
  Widget build(BuildContext context) {
    final d = widget.data;
    final textColor = Theme.of(context).colorScheme.onSurface;
    final isDark = context.watch<ThemeProvider>().isDark;
    final cardShadowColor =
        isDark ? white.withOpacity(0.05) : bluelight.withOpacity(0.05);
    final minimuOpacity = isDark ? 0.20 : 0.70;
    final maximunOpacity = isDark ? 0.40 : 0.90;
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        decoration: !isDark
            ? BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: darkblue.withOpacity(0.3),
                  width: 3,
                ),
              )
            : null,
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
                  opacity: _hovered ? maximunOpacity : minimuOpacity,
                  child: _Blob(color: d.blobColor, size: 140),
                ),
              ),

              // Blur interno
              if (isDark)
                BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
                  child: Container(
                    decoration: BoxDecoration(
                      color:
                          cardShadowColor.withOpacity(_hovered ? 0.07 : 0.04),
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

                    AnimatedSize(
                      duration: const Duration(milliseconds: 400),
                      curve: Curves.easeInOut,
                      alignment: Alignment.topCenter,
                      child: ConstrainedBox(
                        constraints: _viewMore
                            ? const BoxConstraints()
                            : const BoxConstraints(maxHeight: 0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              d.descriptionViewMore,
                              style: TextStyle(
                                color: textColor.withOpacity(0.65),
                                fontSize: 14,
                                height: 1.6,
                              ),
                            ),
                            const SizedBox(height: 24),
                          ],
                        ),
                      ),
                    ),

                    // Botón "Read More" estilo del diseño
                    _CardButton(
                      label: _viewMore ? 'Ver menos' : 'Más info',
                      color: d.iconBg,
                      onPressed: () {
                        setState(() => _viewMore = !_viewMore);
                      },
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
  final VoidCallback onPressed;

  const _CardButton(
      {required this.label, required this.color, required this.onPressed});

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
      child: InkWell(
        onTap: widget.onPressed,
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
