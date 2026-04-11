import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:my_portfolio/data/helpers/send_email_js.dart';
import 'package:my_portfolio/themes/app_colors.dart';
import 'package:my_portfolio/themes/theme_provider.dart';
import 'package:provider/provider.dart';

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
  bool _sending = false; // 👈

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _subjectCtrl.dispose();
    _messageCtrl.dispose();

    super.dispose();
  }

  void _handleSend() async {
    if (_nameCtrl.text.isEmpty || _emailCtrl.text.isEmpty) return;

    setState(() => _sending = true);

    final success = await sendEmailWithEmailJS(
      name: _nameCtrl.text,
      email: _emailCtrl.text,
      subject: _subjectCtrl.text,
      message: _messageCtrl.text,
    );

    if (!mounted) return;
    setState(() {
      _sending = false;
      _sent = success;
    });

    if (success) {
      _nameCtrl.clear();
      _emailCtrl.clear();
      _subjectCtrl.clear();
      _messageCtrl.clear();

      Future.delayed(const Duration(seconds: 3), () {
        if (mounted) setState(() => _sent = false);
      });
    }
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
          mainAxisAlignment: MainAxisAlignment.center,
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
                              sending: _sending,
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
                          sending: _sending, // 👈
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
          text: TextSpan(
            style: TextStyle(
              fontSize: 40,
              fontWeight: FontWeight.w800,
              color: Theme.of(context).colorScheme.onSurface,
              height: 1.2,
              letterSpacing: -0.5,
            ),
            children: const [
              TextSpan(text: "Let's Talk\nAbout Your\nProject"),
            ],
          ),
        ),
        const SizedBox(height: 20),
        Text(
          'Cuéntame sobre tu idea y construyamos\nalgo increíble juntos.',
          style: TextStyle(
            fontSize: 14,
            color: Theme.of(context).colorScheme.onSurface.withOpacity(0.45),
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
                color:
                    Theme.of(context).colorScheme.onSurface.withOpacity(0.55),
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
  final bool sending; // 👈
  final VoidCallback onSend;

  const _GlassForm({
    required this.nameCtrl,
    required this.emailCtrl,
    required this.subjectCtrl,
    required this.messageCtrl,
    required this.sent,
    required this.sending, // 👈
    required this.onSend,
  });

  @override
  Widget build(BuildContext context) {
    final isDart = Theme.of(context).brightness == Brightness.dark;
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
              color:
                  isDart ? white.withOpacity(0.10) : bluelight.withOpacity(0.6),
              width: isDart ? 0.8 : 2.2,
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
              _SendButton(sent: sent, sending: sending, onTap: onSend),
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
    final isDark = context.watch<ThemeProvider>().isDark;
    final focusedOpacity = isDark ? 0.6 : 0.8;
    final focusedOpacityBoxDecoration = isDark ? 0.08 : 0.25;
    final unfocusedOpacityBoxDecoration = isDark ? 0.04 : 0.20;
    final hintOpacity = isDark ? 0.28 : 0.65;

    return Focus(
      onFocusChange: (f) => setState(() => _focused = f),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        decoration: BoxDecoration(
          color: _focused
              ? Theme.of(context)
                  .colorScheme
                  .onSurface
                  .withOpacity(focusedOpacityBoxDecoration)
              : Theme.of(context)
                  .colorScheme
                  .onSurface
                  .withOpacity(unfocusedOpacityBoxDecoration),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: _focused
                ? secondary.withOpacity(focusedOpacity)
                : white.withOpacity(0.10),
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
                    : Theme.of(context).colorScheme.onSurface.withOpacity(0.30),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: TextField(
                controller: widget.controller,
                maxLines: widget.maxLines,
                keyboardType: widget.keyboardType,
                style: TextStyle(
                  color: Theme.of(context).colorScheme.onSurface,
                  fontSize: 13.5,
                ),
                decoration: InputDecoration(
                  hintText: widget.hint,
                  hintStyle: TextStyle(
                    color: Theme.of(context)
                        .colorScheme
                        .onSurface
                        .withOpacity(hintOpacity),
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
  final bool sending; // 👈
  final VoidCallback onTap;
  const _SendButton(
      {required this.sent, required this.sending, required this.onTap});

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
            // En el build del botón, reemplaza el Row children:
            children: [
              if (widget.sending)
                const SizedBox(
                  width: 15,
                  height: 15,
                  child:
                      CircularProgressIndicator(strokeWidth: 2, color: white),
                )
              else
                Icon(
                  widget.sent ? Icons.check_rounded : Icons.send_rounded,
                  size: 15,
                  color: white,
                ),
              const SizedBox(width: 8),
              Text(
                widget.sending
                    ? 'Enviando...'
                    : widget.sent
                        ? '¡Enviado!'
                        : 'Send',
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
