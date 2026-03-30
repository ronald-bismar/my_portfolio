import 'package:flutter/material.dart';

class Header extends StatelessWidget implements PreferredSizeWidget {
  final List<Widget> itemsHeader;

  const Header({super.key, required this.itemsHeader});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: const Color.fromARGB(0, 238, 240, 248),
      centerTitle: true,
      title: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10.0),
        child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: itemsHeader),
      ),
      toolbarHeight: 66.0,
      elevation: 0,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(66.0);
}
