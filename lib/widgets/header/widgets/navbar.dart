import 'package:flutter/material.dart';
import 'package:my_portfolio/themes/app_colors.dart';
import 'package:my_portfolio/widgets/header/widgets/button_rounded.dart';
import 'package:my_portfolio/widgets/header/widgets/navitem.dart';

class Navbar extends StatelessWidget {
  final Widget? navbar;

  const Navbar({super.key, this.navbar});
  @override
  Widget build(
    BuildContext context,
  ) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        const NavItem(textItemNavbar: "Home"),
        const NavItem(textItemNavbar: "About me"),
        const NavItem(textItemNavbar: "Projects"),
        const NavItem(textItemNavbar: "Skills"),
        ElevatedButtonRounded(
            textButton: "Contact Me",
            onPressed: () {},
            backgroundColor: secondary,
            textColor: white)
      ],
    );
  }
}
