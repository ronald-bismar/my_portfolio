import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:my_portfolio/themes/app_colors.dart';

class _SkillCard {
  final IconData icon;
  final Color iconBg;
  final String title;
  final String description;

  const _SkillCard({
    required this.icon,
    required this.iconBg,
    required this.title,
    required this.description,
  });
}

const _skills = [
  _SkillCard(
    icon: Icons.phone_android_rounded,
    iconBg: secondary,
    title: 'Patrones de Diseño',
    description:
        'Desarrollo aplicaciones móviles con arquitecturas modernas y buenas prácticas para código limpio, mantenible y escalable.',
  ),
  _SkillCard(
    icon: Icons.layers_rounded,
    iconBg: bluelight,
    title: 'Clean Architecture',
    description:
        'Implementación de BLoC, MVVM y patrones SOLID para código mantenible, escalable y testeable.',
  ),
  _SkillCard(
    icon: Icons.design_services_rounded,
    iconBg: yellow,
    title: 'UI / UX Design',
    description:
        'Diseño de interfaces centradas en el usuario, accesibles y estéticamente atractivas para web y mobile, tu aplicacion se verá bonita.',
  ),
];

class _TechLogo {
  final String asset;
  final String label;
  const _TechLogo({required this.asset, required this.label});
}

const _techLogos = [
  _TechLogo(asset: 'assets/icons/android.png', label: 'Android'),
  _TechLogo(asset: 'assets/icons/flutter.png', label: 'Flutter'),
  _TechLogo(asset: 'assets/icons/sql.png', label: 'SQL'),
  _TechLogo(asset: 'assets/icons/sqlite.png', label: 'SQLite'),
  _TechLogo(asset: 'assets/icons/firebase.png', label: 'Firebase'),
  _TechLogo(asset: 'assets/icons/nest.png', label: 'NestJS'),
];

class _TechLogosRow extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 16,
      runSpacing: 16,
      children: _techLogos.map((tech) => _TechLogoItem(tech: tech)).toList(),
    );
  }
}

class _TechLogoItem extends StatefulWidget {
  final _TechLogo tech;
  const _TechLogoItem({required this.tech});

  @override
  State<_TechLogoItem> createState() => _TechLogoItemState();
}

class _TechLogoItemState extends State<_TechLogoItem> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: _hovered
              ? bluelight.withOpacity(0.12)
              : bluelight.withOpacity(0.05),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: _hovered
                ? bluelight.withOpacity(0.3)
                : bluelight.withOpacity(0.1),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              widget.tech.asset,
              width: 24,
              height: 24,
              errorBuilder: (_, __, ___) =>
                  const Icon(Icons.code, size: 24, color: bluelight),
            ),
            const SizedBox(width: 8),
            Text(
              widget.tech.label,
              style: TextStyle(
                color:
                    Theme.of(context).colorScheme.onSurface.withOpacity(0.75),
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
//  Widget principal
// ─────────────────────────────────────────────
class MySkillsSection extends StatelessWidget {
  const MySkillsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, constraints) {
      final isNarrow = constraints.maxWidth < 720;

      return Stack(
        children: [
          // Blobs de fondo
          Positioned(
            top: -80,
            left: -60,
            child: _Blob(color: bluelight.withOpacity(0.22), size: 320),
          ),
          Positioned(
            bottom: -60,
            right: 100,
            child: _Blob(color: secondary.withOpacity(0.18), size: 280),
          ),
          Positioned(
            bottom: -40,
            right: -40,
            child: _Blob(color: yellow.withOpacity(0.15), size: 240),
          ),

          // Contenido
          isNarrow
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _LeftPanel(),
                    const SizedBox(height: 40),
                    _RightPanel(),
                  ],
                )
              : Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(flex: 4, child: _LeftPanel()),
                    const SizedBox(width: 48),
                    Expanded(flex: 5, child: _RightPanel()),
                  ],
                ),
        ],
      );
    });
  }
}

class _LeftPanel extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Título
        Text(
          'My Skills',
          style: TextStyle(
            color: Theme.of(context).colorScheme.onSurface,
            fontSize: 42,
            fontWeight: FontWeight.w800,
            letterSpacing: -1.0,
            height: 1.1,
          ),
        ),
        const SizedBox(height: 20),

        // Descripción
        Text(
          'Soy un desarrollador mobile apasionado por la tecnología. '
          'Me especializo en Flutter creando aplicaciones intuitivas, '
          'funcionales y estéticamente atractivas para iOS y Android.',
          style: TextStyle(
            color: Theme.of(context).colorScheme.onSurface.withOpacity(0.55),
            fontSize: 14,
            height: 1.7,
          ),
        ),
        const SizedBox(height: 40),

        _TechLogosRow(),
      ],
    );
  }
}

class _RightPanel extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: _skills.asMap().entries.map((e) {
        final index = e.key;
        final skill = e.value;
        return Padding(
          padding: EdgeInsets.only(
            bottom: index < _skills.length - 1 ? 16 : 0,
          ),
          child: _HorizontalSkillCard(data: skill),
        );
      }).toList(),
    );
  }
}

// ─── Tarjeta horizontal con glass ───
class _HorizontalSkillCard extends StatefulWidget {
  final _SkillCard data;
  const _HorizontalSkillCard({required this.data});

  @override
  State<_HorizontalSkillCard> createState() => _HorizontalSkillCardState();
}

class _HorizontalSkillCardState extends State<_HorizontalSkillCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final d = widget.data;
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeInOut,
        transform: Matrix4.translationValues(_hovered ? 6 : 0, 0, 0),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(14),
          child: Stack(
            children: [
              // Glass background
              BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 220),
                  decoration: BoxDecoration(
                    color: _hovered
                        ? bluelight.withOpacity(0.09)
                        : bluelight.withOpacity(0.05),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: _hovered
                          ? bluelight.withOpacity(0.18)
                          : bluelight.withOpacity(0.09),
                      width: 0.8,
                    ),
                  ),
                ),
              ),

              // Mini blob de acento al hacer hover
              Positioned(
                top: -20,
                right: -20,
                child: AnimatedOpacity(
                  duration: const Duration(milliseconds: 280),
                  opacity: _hovered ? 0.25 : 0.0,
                  child: _Blob(color: d.iconBg, size: 100),
                ),
              ),

              // Contenido
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
                child: Row(
                  children: [
                    // Ícono
                    Container(
                      width: 52,
                      height: 52,
                      decoration: BoxDecoration(
                        color: d.iconBg,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(d.icon,
                          color: Theme.of(context).colorScheme.onSurface,
                          size: 24),
                    ),
                    const SizedBox(width: 18),

                    // Texto
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            d.title,
                            style: TextStyle(
                              color: Theme.of(context).colorScheme.onSurface,
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 5),
                          Text(
                            d.description,
                            style: TextStyle(
                              color: Theme.of(context)
                                  .colorScheme
                                  .onSurface
                                  .withOpacity(0.55),
                              fontSize: 13,
                              height: 1.5,
                            ),
                          ),
                        ],
                      ),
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
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }
}
