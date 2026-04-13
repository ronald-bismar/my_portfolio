import 'package:flutter/material.dart';
import 'package:my_portfolio/constants.dart';

Widget myDrawer(BuildContext context, Function(String) onPressed) => Drawer(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      elevation: 0,
      child: Column(
        children: [
          const DrawerHeader(
            child: Icon(
              Icons.favorite,
              size: 64,
            ),
          ),
          Padding(
            padding: tilePadding,
            child: ListTile(
              onTap: () {
                Navigator.pop(context);
                onPressed("Home");
              },
              leading: const Icon(Icons.home),
              title: Text(
                'HOME',
                style: drawerTextColor,
              ),
            ),
          ),
          Padding(
            padding: tilePadding,
            child: ListTile(
              onTap: () {
                Navigator.pop(context);
                onPressed("About me");
              },
              leading: const Icon(Icons.settings),
              title: Text(
                'ABOUT ME',
                style: drawerTextColor,
              ),
            ),
          ),
          Padding(
            padding: tilePadding,
            child: ListTile(
              onTap: () {
                Navigator.pop(context);
                onPressed("Skills");
              },
              leading: const Icon(Icons.info),
              title: Text(
                'SKILLS',
                style: drawerTextColor,
              ),
            ),
          ),
          Padding(
            padding: tilePadding,
            child: ListTile(
              onTap: () {
                Navigator.pop(context);
                onPressed("Projects");
              },
              leading: const Icon(Icons.logout),
              title: Text(
                'PROJECTS',
                style: drawerTextColor,
              ),
            ),
          ),
          Padding(
            padding: tilePadding,
            child: ListTile(
              onTap: () {
                Navigator.pop(context);
                onPressed("Contact Me");
              },
              leading: const Icon(Icons.logout),
              title: Text(
                'CONTACT ME',
                style: drawerTextColor,
              ),
            ),
          ),
        ],
      ),
    );
