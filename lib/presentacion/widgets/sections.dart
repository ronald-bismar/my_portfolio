import 'package:flutter/material.dart';
import 'package:my_portfolio/presentacion/widgets/text_normal.dart';
import 'package:my_portfolio/presentacion/widgets/title_large_text.dart';
import 'package:my_portfolio/widgets/about_me_cards.dart';
import 'package:my_portfolio/widgets/header/widgets/contact_me_section.dart';
import 'package:my_portfolio/widgets/header/widgets/footer.dart';
import 'package:my_portfolio/widgets/header/widgets/my_projects_section.dart';
import 'package:my_portfolio/widgets/header/widgets/skills_cards.dart';

sectionAboutMe(BuildContext context) {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 40.0),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [titleAboutMe(context), const AboutMeCards()],
    ),
  );
}

titleAboutMe(BuildContext context) {
  return Column(
    mainAxisAlignment: MainAxisAlignment.center,
    crossAxisAlignment: CrossAxisAlignment.center,
    children: [
      titleText("About Me", textColor: Theme.of(context).colorScheme.onSurface),
      const SizedBox(height: 16),
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 30.0),
        child: titleNormal(
            'Soy un desarrollador móvil apasionado por la tecnología y la innovación. Me encanta crear aplicaciones móviles que sean intuitivas, funcionales y estéticamente atractivas. Mi objetivo es contribuir al desarrollo de aplicaciones móviles que hagan la vida de las personas más fácil y divertida.  ¡Estoy emocionado de seguir creciendo como desarrollador y enfrentar nuevos desafíos en el mundo del desarrollo móvil!',
            textColor: Theme.of(context).colorScheme.onSurface),
      ),
    ],
  );
}

sectionMySkills() {
  return const Padding(
    padding: EdgeInsets.symmetric(horizontal: 40),
    child: MySkillsSection(),
  );
}

myProjectsSection() {
  return const Padding(
    padding: EdgeInsets.symmetric(horizontal: 40),
    child: MyProjectsSection(),
  );
}

contactMeSection() {
  return const Padding(
    padding: EdgeInsets.symmetric(horizontal: 40),
    child: ContactMeSection(),
  );
}

footerSection() {
  return const Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // ── Footer: Contact label + email + redes ──
        ContactFooter(),

        SizedBox(height: 48),

        // ── Nav footer ──
        NavFooter(),

        SizedBox(height: 32),
      ]);
}
