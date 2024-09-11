import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gelther/models/user_model.dart';
import 'package:gelther/providers/auth_provider.dart';
import 'package:gelther/theme.dart';
import 'package:provider/provider.dart';

class EditProfilePage extends StatelessWidget {
  const EditProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    AuthProvider authProvider = Provider.of<AuthProvider>(context);
    UserModel user = authProvider.user;

    PreferredSizeWidget header() {
      return AppBar(
        backgroundColor: backgroundColor1,
        leading: IconButton(
          icon: Icon(Icons.close),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: Text(
          'Edit Profile',
          style: primaryTextStyle.copyWith(
            fontSize: 18,
            fontWeight: medium,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(
              Icons.check,
              color: primaryColor,
            ),
          )
        ],
        elevation: 0,
        centerTitle: true,
      );
    }

    Widget nameInput() {
      return Container(
        width: double.infinity,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Name',
              style: secondaryTextStyle.copyWith(fontSize: 13),
            ),
            // SizedBox(height: 4),
            TextFormField(
              style: primaryTextStyle,
              decoration: InputDecoration(
                hintText: '${user.name}',
                hintStyle: primaryTextStyle.copyWith(fontSize: 16),
                enabledBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: subtitleColor)),
              ),
            )
          ],
        ),
      );
    }

    Widget usernameInput() {
      return Container(
        width: double.infinity,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Username',
              style: secondaryTextStyle.copyWith(fontSize: 13),
            ),
            // SizedBox(height: 4),
            TextFormField(
              style: primaryTextStyle,
              decoration: InputDecoration(
                hintText: '@${user.username}',
                hintStyle: primaryTextStyle.copyWith(fontSize: 16),
                enabledBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: subtitleColor)),
              ),
            )
          ],
        ),
      );
    }

    Widget emailInput() {
      return Container(
        width: double.infinity,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Email Address',
              style: secondaryTextStyle.copyWith(fontSize: 13),
            ),
            // SizedBox(height: 4),
            TextFormField(
              style: primaryTextStyle,
              decoration: InputDecoration(
                hintText: '${user.email}',
                hintStyle: primaryTextStyle.copyWith(fontSize: 16),
                enabledBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: subtitleColor)),
              ),
            )
          ],
        ),
      );
    }

    Widget content() {
      return Container(
        padding: EdgeInsets.all(defaultMargin),
        width: double.infinity,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              width: 100,
              height: 100,
              // decoration: BoxDecoration(
              //   shape: BoxShape.circle,
              //   image: DecorationImage(
              //     image: AssetImage('assets/image_profile.png'),
              //   ),
              // ),
              child: ClipOval(
                child: SvgPicture.network(user.profilePhotoUrl!),
              ),
            ),
            SizedBox(height: 30),
            nameInput(),
            SizedBox(height: 24),
            usernameInput(),
            SizedBox(height: 24),
            emailInput(),
          ],
        ),
      );
    }

    return Scaffold(
      backgroundColor: backgroundColor3,
      appBar: header(),
      body: content(),
      resizeToAvoidBottomInset: false,
    );
  }
}
