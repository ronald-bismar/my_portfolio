import 'package:flutter/material.dart';
import 'package:my_portfolio/constants.dart';
import 'package:my_portfolio/presentacion/presentation.dart';
import 'package:my_portfolio/presentacion/widgets/cellphone_profile.dart';
import 'package:my_portfolio/presentacion/widgets/sections.dart';
import 'package:my_portfolio/presentacion/widgets/text_name.dart';
import 'package:my_portfolio/widgets/header/header.dart';
import 'package:my_portfolio/widgets/header/widgets/item_logo.dart';

class MobileScaffold extends StatefulWidget {
  const MobileScaffold({Key? key}) : super(key: key);

  @override
  State<MobileScaffold> createState() => _MobileScaffoldState();
}

class _MobileScaffoldState extends State<MobileScaffold> {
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
      drawer: myDrawer,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Presentation(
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
