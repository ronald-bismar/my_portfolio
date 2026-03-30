import 'package:flutter/material.dart';
import 'package:my_portfolio/themes/app_colors.dart';
import 'package:my_portfolio/widgets/header/widgets/button_rounded.dart';

class TextName extends StatelessWidget {
  const TextName({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
        child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        firstText(),
        nameText(),
        cargoText(),
        timeExperienceText(),
        buttonsContactAndDownloadCV()
      ],
    ));
  }

  firstText() {
    return const FittedBox(
      fit: BoxFit.contain,
      child: Text(
        "Hi!, My Name is",
        style: TextStyle(fontSize: 30),
      ),
    );
  }

  nameText() {
    return const FittedBox(
        fit: BoxFit.contain,
        child: Text(
          "Ronald Bismar",
          style: TextStyle(fontSize: 80, fontWeight: FontWeight.bold),
        ));
  }

  cargoText() {
    return const FittedBox(
      fit: BoxFit.contain,
      child: Text(
        "Mobile Developer",
        style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
      ),
    );
  }

  timeExperienceText() {
    DateTime startDate = DateTime(2023, 1, 1);
    DateTime actually = DateTime.now();
    int yearsOfExperience = actually.year - startDate.year; // Fecha de inicio
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: FittedBox(
        fit: BoxFit.contain,
        child: Text(
          "with $yearsOfExperience + years of experience in the digital world",
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
        ),
      ),
    );
  }

  buttonsContactAndDownloadCV() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ElevatedButtonRounded(
              textButton: "Contact Me",
              onPressed: () {},
              backgroundColor: secondary,
              textColor: white),
          const SizedBox(
            width: 20,
          ),
          ElevatedButtonRounded(
              textButton: "Descargar CV",
              onPressed: () {},
              backgroundColor: white,
              textColor: darkblue)
        ],
      ),
    );
  }
}
