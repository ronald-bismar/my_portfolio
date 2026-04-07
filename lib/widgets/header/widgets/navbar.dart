import 'package:flutter/material.dart';
import 'package:my_portfolio/themes/app_colors.dart';
import 'package:my_portfolio/widgets/header/widgets/button_rounded.dart';
import 'package:my_portfolio/widgets/header/widgets/navitem.dart';

class Navbar extends StatelessWidget {
  final Widget? navbar;
  // I need a void callback to navigate to the sections of the page when clicking on the items of the navbar, implementing right now
  final Function(String) onPressed;

  const Navbar({super.key, this.navbar, required this.onPressed});
  @override
  Widget build(
    BuildContext context,
  ) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        NavItem(textItemNavbar: "Home", onPressed: () => onPressed("Home")),
        NavItem(
            textItemNavbar: "About me", onPressed: () => onPressed("About me")),
        NavItem(
            textItemNavbar: "Projects", onPressed: () => onPressed("Projects")),
        NavItem(textItemNavbar: "Skills", onPressed: () => onPressed("Skills")),
        ElevatedButtonRounded(
            textButton: "Contact Me",
            onPressed: () => onPressed("Contact Me"),
            backgroundColor: secondary,
            textColor: white)
      ],
    );
  }
}
