import 'package:flutter/material.dart';
import 'package:gelther/theme.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        'home page',
        style: primaryTextStyle,
      ),
    );
  }
}
