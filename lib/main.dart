import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:dynamic_color/dynamic_color.dart';
import 'package:flutter/services.dart';
import 'package:hazari/employeeListPage.dart';
import 'package:hazari/homePage.dart';
import 'package:hazari/introPage.dart';
import 'package:hazari/loginPage.dart';
import 'package:hazari/otpPage.dart';
import 'package:hazari/registerBusinessPage.dart';
import 'package:hazari/registerEmployeePage.dart';
import 'package:hazari/CommonData.dart';

List<CameraDescription> cameras = [];

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  cameras = await availableCameras();
  runApp(const Hazari());
}

class Hazari extends StatelessWidget {
  const Hazari({super.key});

  @override
  Widget build(BuildContext context) {
    return DynamicColorBuilder(
      builder: (ColorScheme? lightDynamic, ColorScheme? darkDynamic) {
        ColorScheme lightColorScheme;
        ColorScheme darkColorScheme;

        if (lightDynamic != null && darkDynamic != null) {
          lightColorScheme = lightDynamic.harmonized();
          darkColorScheme = darkDynamic.harmonized();
        } else {
          lightColorScheme = ColorScheme.fromSeed(seedColor: Colors.pink);
          darkColorScheme = ColorScheme.fromSeed(
            seedColor: Colors.pink,
            brightness: Brightness.dark,
          );
        }

        return MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: ThemeData(colorScheme: lightColorScheme, useMaterial3: true),
          darkTheme: ThemeData(
            colorScheme: darkColorScheme,
            useMaterial3: true,
          ),
          initialRoute: AppRoutes.home,
          onGenerateRoute: (settings) {
            switch (settings.name) {
              case AppRoutes.home:
                return MaterialPageRoute(builder: (_) => const HomePage(), settings: settings);
              case AppRoutes.intro:
                return MaterialPageRoute(builder: (_) => const IntroPage(), settings: settings);
              case AppRoutes.login:
                return MaterialPageRoute(builder: (_) => const LoginPage(), settings: settings);
              case AppRoutes.otp:
                final args =
                    settings.arguments
                        as Map<
                          String,
                          dynamic
                        >?; // Or your specific argument type
                if (args != null && args.containsKey('email')) {
                  return MaterialPageRoute(
                    settings: settings,
                    builder: (_) => OtpPage(
                      email: args['email'] as String,
                      callback: args['callback'] as void Function(),
                    ),
                  );
                }
                return MaterialPageRoute(
                  settings: settings,
                  builder: (_) => Scaffold(
                    body: Center(
                      child: Text('Error: Missing arguments for OTP page'),
                    ),
                  ),
                );
              case AppRoutes.registerBusiness:
                return MaterialPageRoute(
                  builder: (_) => const RegisterBusinessPage(),
                  settings: settings
                );
              case AppRoutes.employeeList:
                return MaterialPageRoute(
                  builder: (_) => const EmployeeListPage(),
                  settings: settings
                );
              case AppRoutes.registerEmployee:
                final args = settings.arguments as Map<String, dynamic>?;
                if (args != null) {
                  return MaterialPageRoute(
                    settings: settings,
                    builder: (_) => RegisterEmployeePage(
                      empName: args['empName'],
                      empEmail: args['empEmail'],
                      editMode: args['editMode'],
                      empRole: args['role'],
                      canSupervisorMark: args['canSupervisorMark'],
                    ),
                  );
                }
                return MaterialPageRoute(
                  builder: (_) => const RegisterEmployeePage(),
                  settings: settings
                );
              default:
                return MaterialPageRoute(
                  settings: settings,
                  builder: (_) => Scaffold(
                    body: Center(
                      child: Text('No route defined for ${settings.name}'),
                    ),
                  ),
                );
            }
          },
        );
      },
    );
  }
}
