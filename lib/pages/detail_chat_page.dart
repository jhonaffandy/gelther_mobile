import 'package:flutter/material.dart';
import 'package:gelther/theme.dart';

class DetailChatPage extends StatelessWidget {
  const DetailChatPage({super.key});

  @override
  Widget build(BuildContext context) {
    PreferredSizeWidget header() {
      return PreferredSize(
        preferredSize: const Size.fromHeight(70),
        child: AppBar(
          title: Row(
            children: [
              Image.asset(
                'assets/image_shop_logo_on.png',
                width: 50,
              ),
              SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Shoe Store',
                    style: primaryTextStyle.copyWith(
                      fontWeight: medium,
                      fontSize: 14,
                    ),
                  ),
                  Text(
                    'Online',
                    style: secondaryTextStyle.copyWith(
                      fontSize: 14,
                      fontWeight: light,
                    ),
                  )
                ],
              )
            ],
          ),
          backgroundColor: backgroundColor1,
          centerTitle: false,
          elevation: 0,
        ),
      );
    }

    return Scaffold(
      backgroundColor: backgroundColor3,
      appBar: header(), // Now it works
    );
  }
}
