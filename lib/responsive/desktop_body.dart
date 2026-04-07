import 'package:flutter/material.dart';
import 'package:my_portfolio/presentacion/presentation.dart';
import 'package:my_portfolio/presentacion/widgets/cellphone_profile.dart';
import 'package:my_portfolio/presentacion/widgets/sections.dart';
import 'package:my_portfolio/presentacion/widgets/text_name.dart';
import 'package:my_portfolio/themes/theme_provider.dart';
import 'package:my_portfolio/widgets/header/header.dart';
import 'package:my_portfolio/widgets/header/widgets/dark_mode_button.dart';
import 'package:my_portfolio/widgets/header/widgets/item_logo.dart';
import 'package:my_portfolio/widgets/header/widgets/navbar.dart';
import 'package:provider/provider.dart';

class DesktopScaffold extends StatefulWidget {
  const DesktopScaffold({Key? key}) : super(key: key);

  @override
  State<DesktopScaffold> createState() => _DesktopScaffoldState();
}

class _DesktopScaffoldState extends State<DesktopScaffold> {
  final GlobalKey _homeKey = GlobalKey();
  final GlobalKey _aboutMeKey = GlobalKey();
  final GlobalKey _skillsKey = GlobalKey();
  final GlobalKey _projectsKey = GlobalKey();
  final GlobalKey _contactKey = GlobalKey();

  void _scrollToSection(String route) {
    GlobalKey? targetKey;

    switch (route) {
      case "Home":
        targetKey = _homeKey;
        break;
      case "About me":
        targetKey = _aboutMeKey;
        break;
      case "Skills":
        targetKey = _skillsKey;
        break;
      case "Projects":
        targetKey = _projectsKey;
        break;
      case "Contact Me":
        targetKey = _contactKey;
        break;
    }

    if (targetKey?.currentContext != null) {
      Scrollable.ensureVisible(
        targetKey!.currentContext!,
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    List<Widget> itemsHeader = [
      const ItemLogo(),
      Navbar(onPressed: (route) => _scrollToSection(route)),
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
                  key: _homeKey,
                  heightScreen: heightScreen,
                  context: context,
                  itemRowOrColumn: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        TextName(onPressed: (route) => _scrollToSection(route)),
                        const CellphoneProfile()
                      ])),
              Presentation(
                  key: _aboutMeKey,
                  heightScreen: heightScreenAboutMe,
                  context: context,
                  itemRowOrColumn: sectionAboutMe(context)),
              Presentation(
                  key: _skillsKey,
                  heightScreen: heightScreenAboutMe,
                  context: context,
                  itemRowOrColumn: sectionMySkills()),
              Presentation(
                  key: _projectsKey,
                  context: context,
                  itemRowOrColumn: myProjectsSection()),
              Presentation(
                  key: _contactKey,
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
}
