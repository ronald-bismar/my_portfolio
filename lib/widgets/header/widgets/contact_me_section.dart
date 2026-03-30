import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:my_portfolio/themes/app_colors.dart';

// ─────────────────────────────────────────────
//  ContactMe Section
//  Formulario de contacto con efecto glass,
//  footer con email y redes sociales.
//
//  Uso en DesktopScaffold:
//    contactMeSection() => const ContactMeSection()
// ─────────────────────────────────────────────
class ContactMeSection extends StatefulWidget {
  const ContactMeSection({super.key});

  @override
  State<ContactMeSection> createState() => _ContactMeSectionState();
}

class _ContactMeSectionState extends State<ContactMeSection> {
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _subjectCtrl = TextEditingController();
  final _messageCtrl = TextEditingController();
  bool _sent = false;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _subjectCtrl.dispose();
    _messageCtrl.dispose();
    super.dispose();
  }

  void _handleSend() {
    if (_nameCtrl.text.isEmpty || _emailCtrl.text.isEmpty) return;
    setState(() => _sent = true);
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) setState(() => _sent = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Blobs de fondo
        Positioned(
            top: -80,
            left: -60,
            child: _Blob(color: secondary.withOpacity(0.12), size: 300)),
        Positioned(
            bottom: -60,
            right: -40,
            child: _Blob(color: bluelight.withOpacity(0.10), size: 260)),

        Column(
          children: [
            // ── Sección superior: texto + formulario ──
            LayoutBuilder(builder: (ctx, constraints) {
              final isWide = constraints.maxWidth > 700;
              return isWide
                  ? Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(flex: 2, child: _LeftText()),
                        const SizedBox(width: 48),
                        Expanded(
                            flex: 3,
                            child: _GlassForm(
                              nameCtrl: _nameCtrl,
                              emailCtrl: _emailCtrl,
                              subjectCtrl: _subjectCtrl,
                              messageCtrl: _messageCtrl,
                              sent: _sent,
                              onSend: _handleSend,
                            )),
                      ],
                    )
                  : Column(
                      children: [
                        _LeftText(),
                        const SizedBox(height: 32),
                        _GlassForm(
                          nameCtrl: _nameCtrl,
                          emailCtrl: _emailCtrl,
                          subjectCtrl: _subjectCtrl,
                          messageCtrl: _messageCtrl,
                          sent: _sent,
                          onSend: _handleSend,
                        ),
                      ],
                    );
            }),

            const SizedBox(height: 72),

            // ── Divisor ──
            Container(
              height: 0.5,
              color: white.withOpacity(0.08),
            ),

            const SizedBox(height: 48),

            // ── Footer: Contact label + email + redes ──
            _ContactFooter(),

            const SizedBox(height: 48),

            // ── Nav footer ──
            _NavFooter(),

            const SizedBox(height: 32),
          ],
        ),
      ],
    );
  }
}

// ─── Texto izquierdo ───
class _LeftText extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        RichText(
          text: const TextSpan(
            style: TextStyle(
              fontSize: 40,
              fontWeight: FontWeight.w800,
              color: white,
              height: 1.2,
              letterSpacing: -0.5,
            ),
            children: [
              TextSpan(text: "Let's Talk\nAbout Your\nProject"),
            ],
          ),
        ),
        const SizedBox(height: 20),
        Text(
          'Cuéntame sobre tu idea y construyamos\nalgo increíble juntos.',
          style: TextStyle(
            fontSize: 14,
            color: white.withOpacity(0.45),
            height: 1.7,
          ),
        ),
        const SizedBox(height: 32),
        // Indicadores de disponibilidad
        Row(
          children: [
            Container(
              width: 8,
              height: 8,
              decoration: const BoxDecoration(
                color: Color(0xFF1D9E75),
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 8),
            Text(
              'Disponible para proyectos',
              style: TextStyle(
                fontSize: 13,
                color: white.withOpacity(0.55),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

// ─── Formulario glass ───
class _GlassForm extends StatelessWidget {
  final TextEditingController nameCtrl;
  final TextEditingController emailCtrl;
  final TextEditingController subjectCtrl;
  final TextEditingController messageCtrl;
  final bool sent;
  final VoidCallback onSend;

  const _GlassForm({
    required this.nameCtrl,
    required this.emailCtrl,
    required this.subjectCtrl,
    required this.messageCtrl,
    required this.sent,
    required this.onSend,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
        child: Container(
          padding: const EdgeInsets.all(28),
          decoration: BoxDecoration(
            color: white.withOpacity(0.05),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: white.withOpacity(0.10),
              width: 0.8,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _ContactField(
                controller: nameCtrl,
                hint: 'Your Name',
                icon: Icons.person_outline_rounded,
              ),
              const SizedBox(height: 14),
              _ContactField(
                controller: emailCtrl,
                hint: 'Your Email',
                icon: Icons.mail_outline_rounded,
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 14),
              _ContactField(
                controller: subjectCtrl,
                hint: 'Your Subject',
                icon: Icons.subject_rounded,
              ),
              const SizedBox(height: 14),
              _ContactField(
                controller: messageCtrl,
                hint: 'Brief about your project..',
                icon: Icons.edit_note_rounded,
                maxLines: 5,
              ),
              const SizedBox(height: 22),
              _SendButton(sent: sent, onTap: onSend),
            ],
          ),
        ),
      ),
    );
  }
}

// ─── Campo de texto ───
class _ContactField extends StatefulWidget {
  final TextEditingController controller;
  final String hint;
  final IconData icon;
  final TextInputType? keyboardType;
  final int maxLines;

  const _ContactField({
    required this.controller,
    required this.hint,
    required this.icon,
    this.keyboardType,
    this.maxLines = 1,
  });

  @override
  State<_ContactField> createState() => _ContactFieldState();
}

class _ContactFieldState extends State<_ContactField> {
  bool _focused = false;

  @override
  Widget build(BuildContext context) {
    return Focus(
      onFocusChange: (f) => setState(() => _focused = f),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        decoration: BoxDecoration(
          color: _focused ? white.withOpacity(0.08) : white.withOpacity(0.04),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color:
                _focused ? secondary.withOpacity(0.6) : white.withOpacity(0.10),
            width: 0.8,
          ),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
        child: Row(
          crossAxisAlignment: widget.maxLines > 1
              ? CrossAxisAlignment.start
              : CrossAxisAlignment.center,
          children: [
            Padding(
              padding: EdgeInsets.only(
                top: widget.maxLines > 1 ? 12 : 0,
              ),
              child: Icon(
                widget.icon,
                size: 16,
                color: _focused
                    ? secondary.withOpacity(0.8)
                    : white.withOpacity(0.30),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: TextField(
                controller: widget.controller,
                maxLines: widget.maxLines,
                keyboardType: widget.keyboardType,
                style: const TextStyle(
                  color: white,
                  fontSize: 13.5,
                ),
                decoration: InputDecoration(
                  hintText: widget.hint,
                  hintStyle: TextStyle(
                    color: white.withOpacity(0.28),
                    fontSize: 13.5,
                  ),
                  border: InputBorder.none,
                  isDense: true,
                  contentPadding: const EdgeInsets.symmetric(vertical: 10),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Botón Send ───
class _SendButton extends StatefulWidget {
  final bool sent;
  final VoidCallback onTap;
  const _SendButton({required this.sent, required this.onTap});

  @override
  State<_SendButton> createState() => _SendButtonState();
}

class _SendButtonState extends State<_SendButton> {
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
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 11),
          decoration: BoxDecoration(
            color: widget.sent
                ? const Color(0xFF1D9E75)
                : _hovered
                    ? secondary.withOpacity(0.85)
                    : secondary,
            borderRadius: BorderRadius.circular(10),
            boxShadow: [
              BoxShadow(
                color: secondary.withOpacity(_hovered ? 0.35 : 0.20),
                blurRadius: 16,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                widget.sent ? Icons.check_rounded : Icons.send_rounded,
                size: 15,
                color: white,
              ),
              const SizedBox(width: 8),
              Text(
                widget.sent ? 'Enviado!' : 'Send',
                style: const TextStyle(
                  color: white,
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.3,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ─── Footer de contacto ───
class _ContactFooter extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Título "Contact" con colores
        RichText(
          text: const TextSpan(
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.5,
            ),
            children: [
              TextSpan(text: 'Con', style: TextStyle(color: secondary)),
              TextSpan(text: 'ta', style: TextStyle(color: Color(0xFFF8D862))),
              TextSpan(text: 'ct', style: TextStyle(color: white)),
            ],
          ),
        ),
        const SizedBox(height: 14),
        // Email
        const _HoverableEmail(email: 'ronaldlimachimamani72@gmail.com'),
        const SizedBox(height: 22),
        // Iconos sociales
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _SocialIcon(icon: Icons.sports_basketball_outlined, onTap: () {}),
            Container(
              width: 1,
              height: 24,
              color: white.withOpacity(0.15),
              margin: const EdgeInsets.symmetric(horizontal: 16),
            ),
            _SocialIcon(icon: Icons.brush_outlined, onTap: () {}),
          ],
        ),
      ],
    );
  }
}

class _HoverableEmail extends StatefulWidget {
  final String email;
  const _HoverableEmail({required this.email});

  @override
  State<_HoverableEmail> createState() => _HoverableEmailState();
}

class _HoverableEmailState extends State<_HoverableEmail> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedDefaultTextStyle(
        duration: const Duration(milliseconds: 180),
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: _hovered ? secondary : white,
          letterSpacing: 0.2,
        ),
        child: Text(widget.email),
      ),
    );
  }
}

class _SocialIcon extends StatefulWidget {
  final IconData icon;
  final VoidCallback onTap;
  const _SocialIcon({required this.icon, required this.onTap});

  @override
  State<_SocialIcon> createState() => _SocialIconState();
}

class _SocialIconState extends State<_SocialIcon> {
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
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: _hovered ? white.withOpacity(0.10) : white.withOpacity(0.05),
            shape: BoxShape.circle,
            border: Border.all(
              color: white.withOpacity(_hovered ? 0.25 : 0.12),
              width: 0.8,
            ),
          ),
          child: Icon(
            widget.icon,
            size: 18,
            color: _hovered ? white : white.withOpacity(0.55),
          ),
        ),
      ),
    );
  }
}

// ─── Nav footer ───
class _NavFooter extends StatelessWidget {
  final _links = const ['Home', 'Services', 'Projects', 'Contact'];

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: _links.asMap().entries.map((e) {
        return Row(
          children: [
            if (e.key != 0)
              Container(
                width: 1,
                height: 12,
                color: white.withOpacity(0.15),
                margin: const EdgeInsets.symmetric(horizontal: 16),
              ),
            _NavLink(label: e.value),
          ],
        );
      }).toList(),
    );
  }
}

class _NavLink extends StatefulWidget {
  final String label;
  const _NavLink({required this.label});

  @override
  State<_NavLink> createState() => _NavLinkState();
}

class _NavLinkState extends State<_NavLink> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedDefaultTextStyle(
        duration: const Duration(milliseconds: 150),
        style: TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w500,
          color: _hovered ? white : white.withOpacity(0.40),
          letterSpacing: 0.2,
        ),
        child: Text(widget.label),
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

