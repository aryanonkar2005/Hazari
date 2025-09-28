import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hazari/CommonData.dart';
import 'package:hazari/employeeListPage.dart';
import 'package:hazari/introPage.dart';

class RegisterBusinessPage extends StatefulWidget {
  const RegisterBusinessPage({super.key});

  @override
  State<RegisterBusinessPage> createState() => _RegisterBusinessPageState();
}

class _RegisterBusinessPageState extends State<RegisterBusinessPage> {
  final TextEditingController _bNameCont = TextEditingController();
  var nextBtnPressed;

  @override
  void initState() {
    super.initState();
    _bNameCont.addListener(_onTextChanged);
    _bNameCont.text = tempBName;
  }

  void _onTextChanged() {
    if (_bNameCont.text.isNotEmpty) {
      setState(() {
        nextBtnPressed = () {
          tempBName = _bNameCont.text.trim();
          Navigator.pushNamed(
            context,AppRoutes.employeeList
          );
        };
      });
    } else {
      setState(() {
        nextBtnPressed = null;
      });
    }
  }

  @override
  void dispose() {
    _bNameCont.dispose();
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
      body: SafeArea(
        child: SingleChildScrollView(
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
                      "Business registration",
                      style: TextStyle(
                        fontFamily: 'ProductSans',
                        fontSize: 32,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    SizedBox(height: 16),
                    Text(
                      "Enter the full name of your business",
                      style: TextStyle(
                        fontFamily: 'ProductSans',
                        fontSize: 16,
                      ),
                    ),
                    SizedBox(height: 32),
                    TextFormField(
                      autofocus: true,
                      controller: _bNameCont,
                      textCapitalization: TextCapitalization.words,
                      inputFormatters: [
                        LengthLimitingTextInputFormatter(32),
                      ],
                      textInputAction: TextInputAction.next,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        labelText: "Name of your business",
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 32),
              Padding(
                padding: const EdgeInsets.only(
                  right: 24,
                  left: 8,
                  bottom: 48,
                ),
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
                      onPressed: nextBtnPressed,
                      child: Text(
                        "Next",
                        style: TextStyle(fontFamily: 'ProductSans'),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
