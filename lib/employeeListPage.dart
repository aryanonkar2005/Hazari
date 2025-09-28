import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hazari/CommonData.dart';
import 'package:url_launcher/url_launcher.dart';

class EmployeeListPage extends StatefulWidget {
  const EmployeeListPage({super.key});

  @override
  State<EmployeeListPage> createState() => _EmployeeListPageState();
}

class _EmployeeListPageState extends State<EmployeeListPage> {
  var noEmployeesAdded = [
    {'name': '', 'email': ''},
    {'name': '', 'email': 'No employees added'},
    {'name': '', 'email': ''},
  ];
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
                      "Register employees",
                      style: TextStyle(
                        fontFamily: 'ProductSans',
                        fontSize: 32,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    SizedBox(height: 16),
                    Text(
                      "One by one register all the employees working at ${tempBName}",
                      style: TextStyle(fontFamily: 'ProductSans', fontSize: 16),
                    ),
                    SizedBox(height: 32),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton.tonalIcon(
                        onPressed: () {
                          Navigator.pushNamed(
                            context,
                            AppRoutes.registerEmployee,
                          ).then((value) => {setState(() {})});
                        },
                        label: Text("Register an employee"),
                        icon: Icon(Icons.add),
                      ),
                    ),
                    SizedBox(height: 8),
                    Card(
                      margin: EdgeInsets.zero,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      color: Theme.of(
                        context,
                      ).colorScheme.surfaceVariant.withAlpha(128),
                      elevation: 0,
                      child: Column(
                        children: [
                          Table(
                            columnWidths: const {
                              0: FlexColumnWidth(2),
                              1: FlexColumnWidth(1.5),
                              2: FlexColumnWidth(2),
                            },
                            children: const [
                              TableRow(
                                children: [
                                  Padding(
                                    padding: EdgeInsets.all(16),
                                    child: Center(
                                      child: Text(
                                        'Name',
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                        ),
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding: EdgeInsets.all(16),
                                    child: Center(
                                      child: Text(
                                        'Email',
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                        ),
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding: EdgeInsets.all(16),
                                    child: Center(
                                      child: Text(
                                        'Edit/Delete',
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                        ),
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          Divider(
                            height: 0,
                            color:
                                Theme.of(context).brightness == Brightness.dark
                                ? Theme.of(context).dividerColor
                                : null,
                          ),
                          Table(
                            defaultVerticalAlignment:
                                TableCellVerticalAlignment.middle,
                            columnWidths: const {
                              0: FlexColumnWidth(2),
                              1: FlexColumnWidth(1.5),
                              2: FlexColumnWidth(2),
                            },
                            children:
                                (addedEmps.isEmpty
                                        ? noEmployeesAdded
                                        : addedEmps)
                                    .map((data) {
                                      return TableRow(
                                        children: [
                                          Tooltip(
                                            message: data['name']!.toString(),
                                            child: Padding(
                                              padding: const EdgeInsets.all(
                                                8.0,
                                              ),
                                              child: Center(
                                                child: Text(
                                                  data['name']!.toString(),
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  maxLines: 1,
                                                  textAlign: TextAlign.center,
                                                ),
                                              ),
                                            ),
                                          ),
                                          Tooltip(
                                            message: data['email']!.toString(),
                                            child: Padding(
                                              padding: const EdgeInsets.all(
                                                8.0,
                                              ),
                                              child: Center(
                                                child: Text(
                                                  data['email']!.toString(),
                                                  overflow: addedEmps.isNotEmpty
                                                      ? TextOverflow.ellipsis
                                                      : TextOverflow.visible,
                                                  textAlign: TextAlign.center,
                                                ),
                                              ),
                                            ),
                                          ),
                                          Padding(
                                            padding: const EdgeInsets.all(8.0),
                                            child: Center(
                                              child: Offstage(
                                                offstage: addedEmps.isEmpty,
                                                child: Row(
                                                  mainAxisSize:
                                                      MainAxisSize.min,
                                                  children: [
                                                    IconButton(
                                                      icon: const Icon(
                                                        Icons.edit_outlined,
                                                        size: 20,
                                                      ),
                                                      onPressed: () {
                                                        Navigator.pushNamed(
                                                          context,
                                                          AppRoutes
                                                              .registerEmployee,
                                                          arguments: {
                                                            'editMode': true,
                                                            'empName':
                                                                data['name'],
                                                            'empEmail':
                                                                data['email'],
                                                            'role':
                                                                data['role'],
                                                            'canSupervisorMark':
                                                                data['canSupervisorMark'],
                                                          },
                                                        ).then(
                                                          (value) => {
                                                            setState(() {}),
                                                          },
                                                        );
                                                      },
                                                    ),
                                                    IconButton(
                                                      icon: const Icon(
                                                        Icons.delete_outlined,
                                                        size: 20,
                                                      ),
                                                      onPressed: () {
                                                        setState(() {
                                                          addedEmps.remove(
                                                            data,
                                                          );
                                                        });
                                                      },
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      );
                                    })
                                    .toList(),
                          ),
                        ],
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
                          TextSpan(
                            text: "By continuing, you agree to Hazari's",
                          ),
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
                padding: const EdgeInsets.only(right: 24, left: 8, bottom: 48),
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
                      onPressed: () async {
                        if (addedEmps.isEmpty) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text(
                                "Please register at least one employee.",
                              ),
                            ),
                          );
                          return;
                        }
                        if (!addedEmps.any(
                          (emp) => emp['role'] == UserRole.admin,
                        )) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                "Please register at least one employee with admin rights.",
                              ),
                            ),
                          );
                          return;
                        }
                        if (!addedEmps.any(
                          (emp) =>
                              emp['role'] == UserRole.employee ||
                              (emp['role'] == UserRole.supervisor &&
                                  emp['canSupervisorMark']),
                        )) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text(
                                "You haven't registered a single employee who has to mark attendance regularly.",
                              ),
                            ),
                          );
                          return;
                        }
                        
                      },
                      child: Text(
                        "Finish",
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
