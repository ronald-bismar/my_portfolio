// ─── Footer de contacto ───
import 'package:flutter/material.dart';
import 'package:my_portfolio/themes/app_colors.dart';

class ContactFooter extends StatelessWidget {
  const ContactFooter({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Título "Contact" con colores
        RichText(
          text: TextSpan(
            style: const TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.5,
            ),
            children: [
              const TextSpan(text: 'Con', style: TextStyle(color: secondary)),
              const TextSpan(
                  text: 'ta', style: TextStyle(color: Color(0xFFF8D862))),
              TextSpan(
                  text: 'ct',
                  style: TextStyle(
                      color: Theme.of(context).colorScheme.onSurface)),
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
          color: _hovered ? secondary : Theme.of(context).colorScheme.onSurface,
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
            color: _hovered
                ? Theme.of(context).colorScheme.onSurface.withOpacity(0.10)
                : Theme.of(context).colorScheme.onSurface.withOpacity(0.05),
            shape: BoxShape.circle,
            border: Border.all(
              color: Theme.of(context)
                  .colorScheme
                  .onSurface
                  .withOpacity(_hovered ? 0.25 : 0.12),
              width: 0.8,
            ),
          ),
          child: Icon(
            widget.icon,
            size: 18,
            color: _hovered
                ? Theme.of(context).colorScheme.onSurface
                : Theme.of(context).colorScheme.onSurface.withOpacity(0.55),
          ),
        ),
      ),
    );
  }
}

// ─── Nav footer ───
class NavFooter extends StatelessWidget {
  final _links = const ['Home', 'Services', 'Projects', 'Contact'];

  const NavFooter({super.key});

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
                color:
                    Theme.of(context).colorScheme.onSurface.withOpacity(0.15),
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
          color: _hovered
              ? Theme.of(context).colorScheme.onSurface
              : Theme.of(context).colorScheme.onSurface.withOpacity(0.40),
          letterSpacing: 0.2,
        ),
        child: Text(widget.label),
      ),
    );
  }
}
