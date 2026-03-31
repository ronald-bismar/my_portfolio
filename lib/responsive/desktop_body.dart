import 'package:flutter/material.dart';
import 'package:my_portfolio/themes/theme_provider.dart';
import 'package:my_portfolio/widgets/about_me_cards.dart';
import 'package:my_portfolio/widgets/header/header.dart';
import 'package:my_portfolio/widgets/header/widgets/contact_me_section.dart';
import 'package:my_portfolio/widgets/header/widgets/dark_mode_button.dart';
import 'package:my_portfolio/widgets/header/widgets/footer.dart';
import 'package:my_portfolio/widgets/header/widgets/item_logo.dart';
import 'package:my_portfolio/widgets/header/widgets/navbar.dart';
import 'package:my_portfolio/widgets/header/widgets/skills_cards.dart';
import 'package:my_portfolio/widgets/presentacion/presentation.dart';
import 'package:my_portfolio/widgets/presentacion/widgets/cellphone_profile.dart';
import 'package:my_portfolio/widgets/presentacion/widgets/text_name.dart';
import 'package:my_portfolio/widgets/presentacion/widgets/text_normal.dart';
import 'package:my_portfolio/widgets/presentacion/widgets/title_large_text.dart';
import 'package:provider/provider.dart';

import '../widgets/header/widgets/my_projects_section.dart';

class DesktopScaffold extends StatefulWidget {
  const DesktopScaffold({Key? key}) : super(key: key);

  @override
  State<DesktopScaffold> createState() => _DesktopScaffoldState();
}

class _DesktopScaffoldState extends State<DesktopScaffold> {
  @override
  Widget build(BuildContext context) {
    List<Widget> itemsHeader = [
      const ItemLogo(),
      const Navbar(),
      ThemeIconButton(
        onToggle: (_) {
          context.read<ThemeProvider>().toggle();
        },
        isDark: context.watch<ThemeProvider>().isDark,
      )
    ];
    double heightScreen = MediaQuery.of(context).size.height -
        (MediaQuery.of(context).size.height * 0.15);
    double heightScreenAboutMe = MediaQuery.of(context).size.height -
        (MediaQuery.of(context).size.height * 0.0);
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: Header(
        itemsHeader: itemsHeader,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Presentation(
                  heightScreen: heightScreen,
                  context: context,
                  itemRowOrColumn: const Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [TextName(), CellphoneProfile()])),
              Presentation(
                  heightScreen: heightScreenAboutMe,
                  context: context,
                  itemRowOrColumn: sectionAboutMe()),
              Presentation(
                  heightScreen: heightScreenAboutMe,
                  context: context,
                  itemRowOrColumn: sectionMySkills()),
              Presentation(
                  context: context, itemRowOrColumn: myProjectsSection()),
              Presentation(
                  heightScreen: heightScreenAboutMe,
                  context: context,
                  itemRowOrColumn: contactMeSection()),
              Presentation(context: context, itemRowOrColumn: footerSection())
            ],
          ),
        ),
      ),
    );
  }

  sectionAboutMe() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 40.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [titleAboutMe(), const AboutMeCards()],
      ),
    );
  }

  titleAboutMe() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        titleText("About Me",
            textColor: Theme.of(context).colorScheme.onSurface),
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
}
