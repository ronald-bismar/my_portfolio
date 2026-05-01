import 'package:flutter/material.dart';
import 'package:my_portfolio/presentacion/widgets/contact_me_section.dart';
import 'package:my_portfolio/presentacion/widgets/footer.dart';
import 'package:my_portfolio/presentacion/widgets/my_projects_section.dart';
import 'package:my_portfolio/presentacion/widgets/skills_cards.dart';
import 'package:my_portfolio/presentacion/widgets/text_normal.dart';
import 'package:my_portfolio/presentacion/widgets/title_large_text.dart';
import 'package:my_portfolio/presentacion/widgets/about_me_cards.dart';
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

Widget titleAboutMe(BuildContext context) {
  final textColor = Theme.of(context).colorScheme.onSurface;

  return Column(
    crossAxisAlignment: CrossAxisAlignment.center,
    children: [
      const SizedBox(height: 40),
      titleText("About Me", textColor: textColor),
      const SizedBox(height: 40),
      Padding(
        padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 30),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isMobile = constraints.maxWidth < 700;

            return isMobile
                ? Column(
                    children: [
                      _profileImage(),
                      const SizedBox(height: 20),
                      titleNormal(
                        'Soy un desarrollador móvil apasionado por la tecnología y la innovación. Me encanta crear aplicaciones móviles que sean intuitivas, funcionales y estéticamente atractivas. Mi objetivo es contribuir al desarrollo de aplicaciones móviles que hagan la vida de las personas más fácil y divertida.  ¡Estoy emocionado de seguir creciendo como desarrollador y enfrentar nuevos desafíos en el mundo del desarrollo móvil!',
                        textColor: textColor,
                      ),
                    ],
                  )
                : Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        flex: 2,
                        child: titleNormal(
                          'Soy un desarrollador móvil apasionado por la tecnología y la innovación. Me encanta crear aplicaciones móviles que sean intuitivas, funcionales y estéticamente atractivas. Mi objetivo es contribuir al desarrollo de aplicaciones móviles que hagan la vida de las personas más fácil y divertida.  ¡Estoy emocionado de seguir creciendo como desarrollador y enfrentar nuevos desafíos en el mundo del desarrollo móvil!',
                          textColor: textColor,
                        ),
                      ),
                      const SizedBox(width: 60),
                      _profileImage(),
                      const SizedBox(width: 60),
                    ],
                  );
          },
        ),
      ),
    ],
  );
}

Widget _profileImage() {
  return ClipRRect(
    borderRadius: BorderRadius.circular(100),
    child: Image.asset(
      'assets/images/image_profile_cv.png',
      width: 200,
      height: 200,
      fit: BoxFit.cover,
    ),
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
