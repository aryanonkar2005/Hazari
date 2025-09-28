import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hazari/CommonData.dart';
import 'package:hazari/intro_page_svg.dart';
import 'package:hazari/CommonData.dart';
import 'package:hazari/registerBusinessPage.dart';

class IntroPage extends StatefulWidget {
  const IntroPage({super.key});

  @override
  State<IntroPage> createState() => _IntroPageState();
}

class _IntroPageState extends State<IntroPage> {
  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: Theme.of(context).scaffoldBackgroundColor,
        statusBarIconBrightness: Theme.of(context).brightness == Brightness.dark
            ? Brightness.light
            : Brightness.dark,
      ),
    );
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(
            top: 48,
            bottom: 8,
            left: 24,
            right: 24,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Theme.of(context).brightness == Brightness.dark
                  ? ColorFiltered(
                      colorFilter: ColorFilter.matrix(<double>[
                        1, 0, 0, 0, 255,
                        0, 1, 0, 0, 255,
                        0, 0, 1, 0, 255,
                        0, 0, 0, 1, 0,
                      ]),
                      child: Image.asset(
                        'assets/app_icon.png',
                        width: 48,
                        height: 48,
                      ),
                    )
                  : Image.asset("assets/app_icon.png", width: 48, height: 48),
              SizedBox(height: 32),
              Text(
                "Hazari",
                style: TextStyle(
                  fontFamily: 'ProductSans',
                  fontSize: 32,
                  fontWeight: FontWeight.w400,
                ),
              ),
              SizedBox(height: 16),
              Text(
                "A smart attendance app designed to replace traditional biometric systems, making employee attendance management easier, faster and cost effective for businesses of all sizes.",
                style: TextStyle(fontFamily: 'ProductSans', fontSize: 16),
              ),
              SizedBox(height: 32),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  FilledButton.tonal(
                    onPressed: () {
                      tempBName = "";
                      addedEmps = [];
                      Navigator.pushNamed(
                        context,
                        AppRoutes.registerBusiness,
                      );
                    },
                    child: Text(
                      "Register new business",
                      style: TextStyle(fontFamily: 'ProductSans'),
                    ),
                  ),
                  FilledButton(
                    onPressed: () {
                      Navigator.pushNamed(
                          context,
                          AppRoutes.login);
                    },
                    child: Text(
                      "Sign in",
                      style: TextStyle(fontFamily: 'ProductSans'),
                    ),
                  ),
                ],
              ),
              Expanded(
                child: Center(
                  child: SvgPicture.string(
                    getIntroPageSVG(context),
                    width: 260,
                    height: 260,
                  ),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "An app by Aryan Onkar",
                    style: TextStyle(
                      fontFamily: 'ProductSans',
                      fontSize: Theme.of(
                        context,
                      ).textTheme.labelSmall?.fontSize,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
