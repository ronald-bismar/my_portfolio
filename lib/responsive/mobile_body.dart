import 'package:flutter/material.dart';
import 'package:my_portfolio/presentacion/presentation.dart';
import 'package:my_portfolio/presentacion/widgets/cellphone_profile.dart';
import 'package:my_portfolio/presentacion/widgets/drawer.dart';
import 'package:my_portfolio/presentacion/widgets/header.dart';
import 'package:my_portfolio/presentacion/widgets/item_logo.dart';
import 'package:my_portfolio/presentacion/widgets/sections.dart';
import 'package:my_portfolio/presentacion/widgets/text_name.dart';

class MobileScaffold extends StatefulWidget {
  const MobileScaffold({Key? key}) : super(key: key);

  @override
  State<MobileScaffold> createState() => _MobileScaffoldState();
}

class _MobileScaffoldState extends State<MobileScaffold> {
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

  List<Widget> itemsHeader = [
    const ItemLogo(),
  ];
  @override
  Widget build(BuildContext context) {
    double heightScreen = MediaQuery.of(context).size.height -
        (MediaQuery.of(context).size.height * 0.22);
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: Header(
        itemsHeader: itemsHeader,
      ),
      drawer: myDrawer(context, (section) => _scrollToSection(section)),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Presentation(
                  key: _homeKey,
                  heightScreen: heightScreen *
                      2, //Para duplicar la pantalla verticalmente
                  context: context,
                  itemRowOrColumn: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        TextName(
                          onPressed: (_) {},
                        ),
                        const CellphoneProfile()
                      ])),
              Presentation(
                  key: _aboutMeKey,
                  context: context,
                  itemRowOrColumn: sectionAboutMe(context)),
              Presentation(
                  key: _skillsKey,
                  context: context,
                  itemRowOrColumn: sectionMySkills()),
              Presentation(
                  key: _projectsKey,
                  context: context,
                  itemRowOrColumn: myProjectsSection()),
              Presentation(
                  key: _contactKey,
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
