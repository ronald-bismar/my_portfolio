import 'package:flutter/material.dart';
import 'package:my_portfolio/constants.dart';
import 'package:my_portfolio/presentacion/presentation.dart';
import 'package:my_portfolio/presentacion/widgets/cellphone_profile.dart';
import 'package:my_portfolio/presentacion/widgets/sections.dart';
import 'package:my_portfolio/presentacion/widgets/text_name.dart';
import 'package:my_portfolio/themes/theme_provider.dart';
import 'package:my_portfolio/widgets/header/header.dart';
import 'package:my_portfolio/widgets/header/widgets/dark_mode_button.dart';
import 'package:my_portfolio/widgets/header/widgets/item_logo.dart';
import 'package:provider/provider.dart';

class TabletScaffold extends StatefulWidget {
  const TabletScaffold({Key? key}) : super(key: key);

  @override
  State<TabletScaffold> createState() => _TabletScaffoldState();
}

class _TabletScaffoldState extends State<TabletScaffold> {
  @override
  Widget build(BuildContext context) {
    List<Widget> itemsHeader = [
      const ItemLogo(),
      ThemeIconButton(
        onToggle: (_) {
          context.read<ThemeProvider>().toggle();
        },
        isDark: context.watch<ThemeProvider>().isDark,
      )
    ];
    double heightScreen = MediaQuery.of(context).size.height -
        (MediaQuery.of(context).size.height / 10);
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: Header(
        itemsHeader: itemsHeader,
      ),
      drawer: myDrawer,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Presentation(
                  heightScreen: heightScreen * 2,
                  context: context,
                  itemRowOrColumn: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        TextName(onPressed: (_) {}),
                        const CellphoneProfile()
                      ])),
              Presentation(
                  context: context, itemRowOrColumn: sectionAboutMe(context)),
              Presentation(
                  context: context, itemRowOrColumn: sectionMySkills()),
              Presentation(
                  context: context, itemRowOrColumn: myProjectsSection()),
              Presentation(
                  context: context, itemRowOrColumn: contactMeSection()),
              Presentation(context: context, itemRowOrColumn: footerSection())
            ],
          ),
        ),
      ),
    );
  }
}
