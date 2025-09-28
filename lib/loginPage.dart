import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hazari/introPage.dart';
import 'package:url_launcher/url_launcher.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _emailController = TextEditingController();
  final String _termsOfService = 'https://aashirwad-hospital.vercel.app/';
  final String _privacyPolicy =
      'https://aashirwad-hospital-trauma-center.vercel.app/';

  void _openPrivacyPolicy() async {
    if (!await launchUrl(Uri.parse(_termsOfService))) {
      throw 'Could not launch $_termsOfService';
    }
  }

  void _openTermsOfService() async {
    if (!await launchUrl(Uri.parse(_privacyPolicy))) {
      throw 'Could not launch $_privacyPolicy';
    }
  }

  @override
  void dispose() {
    _emailController.dispose(); // Always dispose controllers!
    super.dispose();
  }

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
          padding: const EdgeInsets.only(bottom: 8.0),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.only(
                  top: 48,
                  bottom: 0,
                  left: 24,
                  right: 24,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Theme.of(context).brightness == Brightness.dark
                        ? ColorFiltered(
                            colorFilter: ColorFilter.matrix(<double>[
                              1, 0, 0, 0, 255, // Red: 1x + 30
                              0, 1, 0, 0, 255, // Green: 1x + 30
                              0, 0, 1, 0, 255, // Blue: 1x + 30
                              0, 0, 0, 1, 0, // Alpha: 1x + 0
                            ]),
                            child: Image.asset(
                              'assets/app_icon.png',
                              width: 48,
                              height: 48,
                            ),
                          )
                        : Image.asset(
                            "assets/app_icon.png",
                            width: 48,
                            height: 48,
                          ),
                    SizedBox(height: 32),
                    Text(
                      "Sign in",
                      style: TextStyle(
                        fontFamily: 'ProductSans',
                        fontSize: 32,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    SizedBox(height: 16),
                    Text(
                      "Enter your email address:",
                      style: TextStyle(fontFamily: 'ProductSans', fontSize: 16),
                    ),
                    SizedBox(height: 32),
                    TextField(
                      controller: _emailController,
                      keyboardType: TextInputType.emailAddress,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        labelText: "Email address",
                      ),
                    ),
                    SizedBox(height: 32),
                    RichText(
                      text: TextSpan(
                        style: TextStyle(
                          height: 1.5,
                          fontSize: Theme.of(
                            context,
                          ).textTheme.bodyMedium!.fontSize,
                          fontFamily: 'ProductSans',
                          color: Theme.of(context).textTheme.bodyMedium!.color,
                        ),
                        children: [
                          TextSpan(text: "By continuing, you agree to Hazari's"),
                          TextSpan(
                            text: " Terms of Service ",
                            style: TextStyle(
                              color: Theme.of(context).colorScheme.primary,
                            ),
                            recognizer: TapGestureRecognizer()
                              ..onTap = _openTermsOfService,
                          ),
                          TextSpan(text: "and"),
                          TextSpan(
                            text: " Privacy Policy.",
                            style: TextStyle(
                              color: Theme.of(context).colorScheme.primary,
                            ),
                            recognizer: TapGestureRecognizer()
                              ..onTap = _openPrivacyPolicy,
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 32),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(right: 24, left: 8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    TextButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: Text(
                        "Back",
                        style: TextStyle(fontFamily: 'ProductSans'),
                      ),
                    ),
                    FilledButton(
                      onPressed: () {},
                      child: Text(
                        "Next",
                        style: TextStyle(fontFamily: 'ProductSans'),
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(child: SizedBox()),
              Center(
                child: Text(
                  "An app by Aryan Onkar",
                  style: TextStyle(
                    fontFamily: 'ProductSans',
                    fontSize: Theme.of(context).textTheme.labelSmall?.fontSize,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
