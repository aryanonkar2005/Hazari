import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pinput/pinput.dart';
import 'package:hazari/mailer.dart';

class OtpPage extends StatefulWidget {
  final email;
  final callback;

  const OtpPage({super.key, required this.email, required this.callback});

  @override
  State<OtpPage> createState() => _OtpPageState();
}

class _OtpPageState extends State<OtpPage> with AutomaticKeepAliveClientMixin {
  int EXPIRY_SEC = 300;
  int RESEND_SEC = 30;
  late DateTime _expiryEndTime;
  late DateTime _resendEndTime;
  late Duration _expiry_countdown;
  late Duration _resend_countdown;
  late Timer _expiryTimer;
  late Timer _resendTimer;
  bool showError = false;
  late String otpSent;
  bool sending = true;

  void _validatePin(String pin) {
    if (pin.length == 4) {
      setState(() {
        if (pin == otpSent) {
          widget.callback();
        } else {
          showError = true;
        }
      });
    } else {
      setState(() {
        showError = false;
      });
    }
  }

  void sendOTP() {
    setState(() {
      sending = true;
    });
    otpSent = (Random().nextInt(9000) + 1000).toString();
    sendOtpEmail("Your OTP is $otpSent", "OTP Verification", widget.email).then(
      (v) => {
        setState(() {
          sending = false;
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text("OTP sent successfully")));

          _expiry_countdown = Duration(seconds: EXPIRY_SEC);
          _resend_countdown = Duration(seconds: RESEND_SEC);

          _expiryEndTime = DateTime.now().add(Duration(seconds: EXPIRY_SEC));
          _resendEndTime = DateTime.now().add(Duration(seconds: RESEND_SEC));
          _expiryTimer = Timer.periodic(Duration(seconds: 1), (_) {
            final timeRemaining = _expiryEndTime.difference(DateTime.now());
            setState(() {
              if (timeRemaining.isNegative) {
                _expiryTimer.cancel();
                _expiry_countdown = Duration.zero;
                otpSent = "NULL";
              } else {
                _expiry_countdown = timeRemaining;
              }
            });
          });
          _resendTimer = Timer.periodic(Duration(seconds: 1), (_) {
            final timeRemaining = _resendEndTime.difference(DateTime.now());
            setState(() {
              if (timeRemaining.isNegative) {
                _resendTimer.cancel();
                _resend_countdown = Duration.zero;
              } else {
                _resend_countdown = timeRemaining;
              }
            });
          });
        }),
      },
    );
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      sendOTP();
    });
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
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
                      "Enter OTP",
                      style: TextStyle(
                        fontFamily: 'ProductSans',
                        fontSize: 32,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    SizedBox(height: 16),
                    Text(
                      "Enter the OTP sent to this email address: ${widget.email}",
                      style: TextStyle(fontFamily: 'ProductSans', fontSize: 16, height: 1.5),
                    ),
                    SizedBox(height: 32),
                    Pinput(
                      length: 4,
                      onChanged: (pin) => _validatePin(pin),
                      defaultPinTheme: showError
                          ? PinTheme(
                              textStyle: TextStyle(
                                fontSize: 24,
                                fontFamily: 'ProductSans',
                                color: Theme.of(context).colorScheme.error,
                              ),
                              height: 64,
                              width: 64,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(16),
                                color: Theme.of(
                                  context,
                                ).colorScheme.error.withAlpha(24),
                                border: Border.all(
                                  color: Theme.of(context).colorScheme.error,
                                ),
                              ),
                            )
                          : PinTheme(
                              textStyle: TextStyle(
                                fontSize: 24,
                                fontFamily: 'ProductSans',
                              ),
                              height: 64,
                              width: 64,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(16),
                                color: Theme.of(
                                  context,
                                ).colorScheme.surfaceVariant.withAlpha(128),
                              ),
                            ),
                    ),
                    SizedBox(height: 32),
                    if (sending)
                      Text(
                        "Sending OTP...",
                        style: TextStyle(
                          fontFamily: "ProductSans",
                          fontSize: 16,
                        ),
                      )
                    else
                      Column(
                        spacing: 8,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (_expiry_countdown == Duration.zero)
                            Text(
                              style: TextStyle(
                                fontSize: 16,
                                fontFamily: "ProductSans",
                                color: Theme.of(context).colorScheme.error,
                              ),
                              "OTP has expired",
                            )
                          else
                            Text(
                              style: TextStyle(
                                fontSize: 16,
                                fontFamily: "ProductSans",
                              ),
                              "OTP expires in ${_expiry_countdown.inMinutes.toString().padLeft(2, '0')}:${(_expiry_countdown.inSeconds % 60).toString().padLeft(2, '0')}",
                            ),
                          if (_resend_countdown == Duration.zero)
                            GestureDetector(
                              onTap: sendOTP,
                              child: Text(
                                "Resend OTP",
                                style: TextStyle(
                                  fontSize: 16,
                                  fontFamily: "ProductSans",
                                  color: Theme.of(context).colorScheme.primary,
                                ),
                              ),
                            )
                          else
                            Text(
                              "You can send another OTP in ${_resend_countdown.inMinutes.toString().padLeft(2, '0')}:${(_resend_countdown.inSeconds % 60).toString().padLeft(2, '0')}",
                              style: TextStyle(
                                fontSize: 16,
                                fontFamily: "ProductSans",
                                color: Theme.of(context).disabledColor,
                              ),
                            ),
                        ],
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
                      onPressed: null,
                      child: Text(
                        "Verify",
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

  @override
  bool get wantKeepAlive => true;
}
