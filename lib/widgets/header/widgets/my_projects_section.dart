import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:my_portfolio/themes/app_colors.dart';

// ─────────────────────────────────────────────
//  MyProjects Section
//  Grid de proyectos con filtro por categoría,
//  mockup visual por tipo y efecto glass.
//
//  Uso en DesktopScaffold:
//    sectionMyProjects() => const MyProjectsSection()
// ─────────────────────────────────────────────

// ─── Categorías de filtro ───
enum ProjectCategory { all, mobile, web, ui }

extension ProjectCategoryLabel on ProjectCategory {
  String get label {
    switch (this) {
      case ProjectCategory.all:
        return 'Todos';
      case ProjectCategory.mobile:
        return 'Mobile';
      case ProjectCategory.web:
        return 'Web';
      case ProjectCategory.ui:
        return 'UI / UX';
    }
  }
}

// ─── Modelo de proyecto ───
class ProjectModel {
  final String title;
  final String description;
  final List<String> tags;
  final Color accentColor;
  final ProjectCategory category;
  final ProjectMockupType mockupType;
  final String codeUrl;
  final String liveUrl;

  const ProjectModel({
    required this.title,
    required this.description,
    required this.tags,
    required this.accentColor,
    required this.category,
    required this.mockupType,
    this.codeUrl = '#',
    this.liveUrl = '#',
  });
}

enum ProjectMockupType { phone, web, design }

// ─────────────────────────────────────────────
//  Tus proyectos — edita aquí
// ─────────────────────────────────────────────
final List<ProjectModel> _projects = [
  const ProjectModel(
    title: 'Finance Tracker App',
    description:
        'App de gestión de finanzas personales con gráficas en tiempo real, categorías y presupuestos.',
    tags: ['Flutter', 'BLoC', 'Firebase'],
    accentColor: bluelight,
    category: ProjectCategory.mobile,
    mockupType: ProjectMockupType.phone,
  ),
  const ProjectModel(
    title: 'Portfolio Web',
    description:
        'Este mismo portafolio — construido con Flutter Web, responsive y con animaciones fluidas.',
    tags: ['Flutter Web', 'REST API'],
    accentColor: secondary,
    category: ProjectCategory.web,
    mockupType: ProjectMockupType.web,
  ),
  const ProjectModel(
    title: 'Task Manager',
    description:
        'Gestor de tareas con recordatorios, etiquetas por prioridad y sincronización offline-first.',
    tags: ['Flutter', 'SQLite', 'Riverpod'],
    accentColor: yellow,
    category: ProjectCategory.mobile,
    mockupType: ProjectMockupType.phone,
  ),
  const ProjectModel(
    title: 'Design System Kit',
    description:
        'Sistema de diseño con componentes reutilizables, tokens y guía de estilos para apps Flutter.',
    tags: ['Figma', 'Design System'],
    accentColor: green,
    category: ProjectCategory.ui,
    mockupType: ProjectMockupType.design,
  ),
  const ProjectModel(
    title: 'Social Connect',
    description:
        'App social con perfiles, feed de publicaciones, notificaciones push y chat en tiempo real.',
    tags: ['Flutter', 'GetX', 'REST'],
    accentColor: purple,
    category: ProjectCategory.mobile,
    mockupType: ProjectMockupType.phone,
  ),
  const ProjectModel(
    title: 'Dashboard Analytics',
    description:
        'Panel de analíticas con gráficas interactivas, exportación de datos y roles de usuario.',
    tags: ['Flutter Web', 'Supabase'],
    accentColor: secondary,
    category: ProjectCategory.web,
    mockupType: ProjectMockupType.web,
  ),
];

// ─────────────────────────────────────────────
//  Widget principal
// ─────────────────────────────────────────────
class MyProjectsSection extends StatefulWidget {
  const MyProjectsSection({super.key});

  @override
  State<MyProjectsSection> createState() => _MyProjectsSectionState();
}

class _MyProjectsSectionState extends State<MyProjectsSection> {
  ProjectCategory _selected = ProjectCategory.all;

  List<ProjectModel> get _filtered => _selected == ProjectCategory.all
      ? _projects
      : _projects.where((p) => p.category == _selected).toList();

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Blobs de fondo
        Positioned(
            top: -100,
            left: -80,
            child: _Blob(color: bluelight.withOpacity(0.18), size: 350)),
        Positioned(
            bottom: -80,
            right: -60,
            child: _Blob(color: secondary.withOpacity(0.15), size: 300)),
        Positioned(
            top: 100,
            right: 100,
            child: _Blob(color: yellow.withOpacity(0.12), size: 220)),

        Column(
          children: [
            // Header
            _SectionHeader(),
            const SizedBox(height: 32),

            // Filtros
            _FilterRow(
              selected: _selected,
              onSelect: (cat) => setState(() => _selected = cat),
            ),
            const SizedBox(height: 36),

            // Grid de proyectos
            LayoutBuilder(builder: (ctx, constraints) {
              final cols = constraints.maxWidth > 900
                  ? 3
                  : constraints.maxWidth > 600
                      ? 2
                      : 1;
              return _ProjectGrid(projects: _filtered, columns: cols);
            }),
          ],
        ),
      ],
    );
  }
}

// ─── Header ───
class _SectionHeader extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Text(
          'PORTAFOLIO',
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w700,
            letterSpacing: 3,
            color: bluelight,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          'Mis Proyectos',
          style: TextStyle(
            fontSize: 38,
            fontWeight: FontWeight.w800,
            color: Theme.of(context).colorScheme.onSurface,
            letterSpacing: -0.8,
            height: 1.1,
          ),
        ),
        const SizedBox(height: 14),
        Text(
          'Una selección de apps y proyectos que he construido,\ndesde ideas hasta productos funcionales.',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 14,
            color: Theme.of(context).colorScheme.onSurface.withOpacity(0.48),
            height: 1.65,
          ),
        ),
      ],
    );
  }
}

// ─── Filtros ───
class _FilterRow extends StatelessWidget {
  final ProjectCategory selected;
  final ValueChanged<ProjectCategory> onSelect;

  const _FilterRow({required this.selected, required this.onSelect});

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      alignment: WrapAlignment.center,
      children: ProjectCategory.values.map((cat) {
        final isActive = cat == selected;
        return _FilterChip(
          label: cat.label,
          isActive: isActive,
          onTap: () => onSelect(cat),
        );
      }).toList(),
    );
  }
}

class _FilterChip extends StatefulWidget {
  final String label;
  final bool isActive;
  final VoidCallback onTap;

  const _FilterChip({
    required this.label,
    required this.isActive,
    required this.onTap,
  });

  @override
  State<_FilterChip> createState() => _FilterChipState();
}

class _FilterChipState extends State<_FilterChip> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
          decoration: BoxDecoration(
            color: widget.isActive
                ? bluelight
                : _hovered
                    ? darkblue.withOpacity(0.09)
                    : darkblue.withOpacity(0.05),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: widget.isActive
                  ? bluelight
                  : Theme.of(context)
                      .colorScheme
                      .onSurface
                      .withOpacity(_hovered ? 0.25 : 0.12),
              width: 0.8,
            ),
          ),
          child: Text(
            widget.label,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: widget.isActive
                  ? Theme.of(context).colorScheme.onSurface
                  : Theme.of(context)
                      .colorScheme
                      .onSurface
                      .withOpacity(_hovered ? 1.0 : 0.5),
              letterSpacing: 0.3,
            ),
          ),
        ),
      ),
    );
  }
}

// ─── Grid ───
class _ProjectGrid extends StatelessWidget {
  final List<ProjectModel> projects;
  final int columns;

  const _ProjectGrid({required this.projects, required this.columns});

  @override
  Widget build(BuildContext context) {
    // Construimos filas manualmente para respetar columnas
    final rows = <Widget>[];
    for (int i = 0; i < projects.length; i += columns) {
      final rowItems = projects.sublist(
          i, (i + columns) > projects.length ? projects.length : i + columns);
      rows.add(
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: rowItems
              .map((p) => Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(8),
                      child: _ProjectCard(project: p),
                    ),
                  ))
              .toList()
            // Rellena columnas vacías si la fila incompleta
            ..addAll(List.generate(
              columns - rowItems.length,
              (_) => const Expanded(child: SizedBox()),
            )),
        ),
      );
    }

    return Column(children: rows);
  }
}

// ─── Tarjeta de proyecto ───
class _ProjectCard extends StatefulWidget {
  final ProjectModel project;
  const _ProjectCard({required this.project});

  @override
  State<_ProjectCard> createState() => _ProjectCardState();
}

class _ProjectCardState extends State<_ProjectCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final p = widget.project;
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeInOut,
        transform: Matrix4.translationValues(0, _hovered ? -8 : 0, 0),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Stack(
            children: [
              // Glass base
              BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 14, sigmaY: 14),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 220),
                  decoration: BoxDecoration(
                    color: darkblue.withOpacity(_hovered ? 0.07 : 0.04),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: darkblue.withOpacity(_hovered ? 0.2 : 0.09),
                      width: 0.8,
                    ),
                  ),
                ),
              ),

              // Contenido
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Área del mockup
                  _MockupArea(project: p, hovered: _hovered),

                  // Cuerpo
                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Tags
                        Wrap(
                          spacing: 6,
                          runSpacing: 6,
                          children: p.tags
                              .map((t) => _Tag(label: t, color: p.accentColor))
                              .toList(),
                        ),
                        const SizedBox(height: 12),

                        // Título
                        Text(
                          p.title,
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.onSurface,
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 6),

                        // Descripción
                        Text(
                          p.description,
                          style: TextStyle(
                            color: Theme.of(context)
                                .colorScheme
                                .onSurface
                                .withOpacity(0.5),
                            fontSize: 13,
                            height: 1.6,
                          ),
                        ),
                        const SizedBox(height: 18),

                        // Botones
                        Row(
                          children: [
                            _OutlineButton(
                              label: 'Código',
                              icon: Icons.code_rounded,
                              onTap: () {},
                            ),
                            const SizedBox(width: 10),
                            _FilledButton(
                              label: 'Ver proyecto',
                              color: p.accentColor,
                              onTap: () {},
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ─── Área visual del mockup ───
class _MockupArea extends StatelessWidget {
  final ProjectModel project;
  final bool hovered;

  const _MockupArea({required this.project, required this.hovered});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 180,
      decoration: BoxDecoration(
        color: project.accentColor.withOpacity(0.1),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Blob de fondo dentro del mockup
          AnimatedOpacity(
            duration: const Duration(milliseconds: 300),
            opacity: hovered ? 0.35 : 0.18,
            child: Container(
              width: 200,
              height: 200,
              decoration: BoxDecoration(
                color: project.accentColor,
                shape: BoxShape.circle,
              ),
            ),
          ),
          _buildMockup(),
        ],
      ),
    );
  }

  Widget _buildMockup() {
    switch (project.mockupType) {
      case ProjectMockupType.phone:
        return _PhoneMockup(color: project.accentColor);
      case ProjectMockupType.web:
        return _WebMockup(color: project.accentColor);
      case ProjectMockupType.design:
        return _DesignMockup(color: project.accentColor);
    }
  }
}

// ─── Mockup: teléfono ───
class _PhoneMockup extends StatelessWidget {
  final Color color;
  const _PhoneMockup({required this.color});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        _PhoneFrame(color: color, scale: 1.0),
        const SizedBox(width: 12),
        Transform.translate(
          offset: const Offset(0, 10),
          child: _PhoneFrame(color: color, scale: 0.8),
        ),
      ],
    );
  }
}

class _PhoneFrame extends StatelessWidget {
  final Color color;
  final double scale;
  const _PhoneFrame({required this.color, required this.scale});

  @override
  Widget build(BuildContext context) {
    return Transform.scale(
      scale: scale,
      child: Container(
        width: 64,
        height: 120,
        decoration: BoxDecoration(
          color: color.withOpacity(0.15),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: white.withOpacity(0.22), width: 1.5),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.35),
              blurRadius: 20,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Column(
          children: [
            const SizedBox(height: 8),
            // Notch
            Container(
              width: 20,
              height: 4,
              decoration: BoxDecoration(
                color: white.withOpacity(0.18),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 6),
            // Líneas de pantalla
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Column(
                  children: [
                    _PhoneLine(color: color, width: 1.0),
                    const _PhoneLine(color: null, width: 0.7),
                    const _PhoneLine(color: null, width: 1.0),
                    _PhoneLine(color: color, width: 0.5),
                    const _PhoneLine(color: null, width: 0.8),
                  ],
                ),
              ),
            ),
            // Botón home
            Container(
              width: 24,
              height: 5,
              margin: const EdgeInsets.only(bottom: 8),
              decoration: BoxDecoration(
                color: color.withOpacity(0.4),
                borderRadius: BorderRadius.circular(3),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PhoneLine extends StatelessWidget {
  final Color? color;
  final double width;
  const _PhoneLine({this.color, required this.width});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 5),
      height: 6,
      width: double.infinity,
      decoration: BoxDecoration(
        color:
            color != null ? color!.withOpacity(0.65) : white.withOpacity(0.12),
        borderRadius: BorderRadius.circular(3),
      ),
      alignment: Alignment.centerLeft,
      child: FractionallySizedBox(widthFactor: width, child: const SizedBox()),
    );
  }
}

// ─── Mockup: web browser ───
class _WebMockup extends StatelessWidget {
  final Color color;
  const _WebMockup({required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 200,
      height: 130,
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A2E),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: white.withOpacity(0.18), width: 1.2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.4),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          // Barra del navegador
          Container(
            height: 22,
            decoration: BoxDecoration(
              color: white.withOpacity(0.07),
              borderRadius:
                  const BorderRadius.vertical(top: Radius.circular(9)),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Row(
              children: [
                _WebDot(color: color),
                const SizedBox(width: 5),
                _WebDot(color: white.withOpacity(0.18)),
                const SizedBox(width: 5),
                _WebDot(color: white.withOpacity(0.18)),
              ],
            ),
          ),
          // Contenido
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                children: [
                  Row(children: [
                    Expanded(
                      flex: 2,
                      child: Container(
                        height: 36,
                        decoration: BoxDecoration(
                          color: color.withOpacity(0.18),
                          borderRadius: BorderRadius.circular(5),
                        ),
                      ),
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      flex: 3,
                      child: Container(
                        height: 36,
                        decoration: BoxDecoration(
                          color: white.withOpacity(0.06),
                          borderRadius: BorderRadius.circular(5),
                        ),
                      ),
                    ),
                  ]),
                  const SizedBox(height: 8),
                  Container(
                    height: 7,
                    decoration: BoxDecoration(
                      color: color.withOpacity(0.45),
                      borderRadius: BorderRadius.circular(3),
                    ),
                  ),
                  const SizedBox(height: 5),
                  Container(
                    height: 7,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: white.withOpacity(0.10),
                      borderRadius: BorderRadius.circular(3),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _WebDot extends StatelessWidget {
  final Color color;
  const _WebDot({required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 6,
      height: 6,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }
}

// ─── Mockup: diseño / UI ───
class _DesignMockup extends StatelessWidget {
  final Color color;
  const _DesignMockup({required this.color});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            _DesignCard(color: color, wide: true, tall: false),
            const SizedBox(width: 8),
            const _DesignCard(color: null, wide: false, tall: false),
          ],
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const _DesignCard(color: null, wide: false, tall: true),
            const SizedBox(width: 8),
            _DesignCard(color: color, wide: true, tall: true),
          ],
        ),
      ],
    );
  }
}

class _DesignCard extends StatelessWidget {
  final Color? color;
  final bool wide;
  final bool tall;
  const _DesignCard({this.color, required this.wide, required this.tall});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: wide ? 90 : 50,
      height: tall ? 50 : 36,
      decoration: BoxDecoration(
        color:
            color != null ? color!.withOpacity(0.22) : white.withOpacity(0.07),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: color != null
              ? color!.withOpacity(0.35)
              : white.withOpacity(0.12),
          width: 0.8,
        ),
      ),
      padding: const EdgeInsets.all(8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (color != null)
            Container(
              height: 5,
              width: 28,
              decoration: BoxDecoration(
                color: color!.withOpacity(0.7),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          const SizedBox(height: 4),
          Container(
            height: 4,
            decoration: BoxDecoration(
              color: white.withOpacity(0.12),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Tag ───
class _Tag extends StatelessWidget {
  final String label;
  final Color color;
  const _Tag({required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
      decoration: BoxDecoration(
        color: color.withOpacity(0.18),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          color: color == yellow ? const Color(0xFFc8a800) : color,
          letterSpacing: 0.3,
        ),
      ),
    );
  }
}

// ─── Botones ───
class _OutlineButton extends StatefulWidget {
  final String label;
  final IconData icon;
  final VoidCallback onTap;
  const _OutlineButton(
      {required this.label, required this.icon, required this.onTap});

  @override
  State<_OutlineButton> createState() => _OutlineButtonState();
}

class _OutlineButtonState extends State<_OutlineButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            color: _hovered ? white.withOpacity(0.08) : Colors.transparent,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: white.withOpacity(_hovered ? 0.28 : 0.14),
              width: 0.8,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(widget.icon, size: 14, color: white.withOpacity(0.55)),
              const SizedBox(width: 6),
              Text(
                widget.label,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: white.withOpacity(0.55),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FilledButton extends StatefulWidget {
  final String label;
  final Color color;
  final VoidCallback onTap;
  const _FilledButton(
      {required this.label, required this.color, required this.onTap});

  @override
  State<_FilledButton> createState() => _FilledButtonState();
}

class _FilledButtonState extends State<_FilledButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedOpacity(
          duration: const Duration(milliseconds: 180),
          opacity: _hovered ? 0.85 : 1.0,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: widget.color,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 6,
                  height: 6,
                  decoration: BoxDecoration(
                    color: white.withOpacity(0.6),
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 6),
                Text(
                  widget.label,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: white,
                  ),
                ),
              ],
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
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }
}
