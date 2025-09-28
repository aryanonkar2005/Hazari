import 'package:flutter/material.dart';
import 'package:hazari/attendanceTablePage.dart';
import 'package:hazari/employeeTablePage.dart';
import 'package:hazari/employerHomePage.dart';
import 'package:hazari/introPage.dart';
import 'package:hazari/loginPage.dart';
import 'package:hazari/otpPage.dart';
import 'package:hazari/punchPage.dart';
import 'package:hazari/profilePage.dart';
import 'package:hazari/ConditionalCenter.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;
  final List<String> items = [
    'Aashirwad Hospital',
    'Aashirwad Hospital & Trauma Center',
  ];
  String selectedItem = 'Aashirwad Hospital';

  double _calculateTextWidth(String text) {
    final TextPainter textPainter = TextPainter(
      text: TextSpan(text: text, style: TextStyle(fontSize: 16)),
      maxLines: 1,
      textDirection: TextDirection.ltr,
    )..layout();
    return textPainter.size.width;
  }

  static const List<Widget> _screens = <Widget>[
    PunchPage(),
    AttendanceTablePage(),
    ProfilePage(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  void _handleMenuSelection(String value) {}

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final selectedTextWidth = _calculateTextWidth(selectedItem);
    if (false) {
      return IntroPage();
    } else {
      return Scaffold(
        appBar: _selectedIndex == 2 ? null : AppBar(
          automaticallyImplyLeading: false,
          actions: _selectedIndex != 1 ? null : [
            Theme(
              data: Theme.of(context).brightness == Brightness.dark
                  ? ThemeData.light()
                  : ThemeData.dark(),
              child: Tooltip(message:"Save as excel file",child: IconButton(onPressed: (){}, icon: Icon(Icons.download))),
            ),
          ],
          backgroundColor: colorScheme.primary,
          title: Stack(
            children: [
              Padding(
                padding: EdgeInsets.only(left: _selectedIndex == 1 ? 8.0 : 0.0),
                child: ConditionalCenter(
                  shouldCenter: _selectedIndex == 0,
                  child: IntrinsicWidth(
                    child: Opacity(
                      opacity: 0.0,
                      child: DropdownButton<String>(
                        value: selectedItem,
                        isExpanded: true,
                        items: items.map((String value) {
                          return DropdownMenuItem<String>(
                            value: value,
                            child: Text(value),
                          );
                        }).toList(),
                        onChanged: (String? newValue) {
                          if (newValue != null) {
                            setState(() {
                              selectedItem = newValue;
                            });
                          }
                        },
                      ),
                    ),
                  ),
                ),
              ),
              Theme(
                data: Theme.of(context).brightness == Brightness.dark
                    ? ThemeData.light()
                    : ThemeData.dark(),
                child: Padding(
                  padding: EdgeInsets.only(left: _selectedIndex == 0 ? 40 : 0.0),
                  child: ConditionalCenter(
                    shouldCenter: _selectedIndex == 0,
                    child: IgnorePointer(
                      child: DropdownButtonHideUnderline(
                        child: SizedBox(
                          width: selectedTextWidth + 40,
                          child: DropdownButton<String>(
                            value: selectedItem,
                            isExpanded: true,
                            items: items.map((String value) {
                              return DropdownMenuItem<String>(
                                value: value,
                                child: Text(value),
                              );
                            }).toList(),
                            onChanged: (String? newValue) {
                              if (newValue != null) {
                                setState(() {
                                  selectedItem = newValue;
                                });
                              }
                            },
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        body: _screens[_selectedIndex],
        bottomNavigationBar: NavigationBar(
          backgroundColor: Theme.of(context).colorScheme.primary.withAlpha(16),
          selectedIndex: _selectedIndex,
          onDestinationSelected: _onItemTapped,
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.fingerprint),
              selectedIcon: Icon(Icons.fingerprint),
              label: 'Mark attendance',
            ),
            NavigationDestination(
              icon: Icon(Icons.table_chart_outlined),
              selectedIcon: Icon(Icons.table_chart),
              label: 'My attendance',
            ),
            NavigationDestination(
              icon: Icon(Icons.person_outline),
              selectedIcon: Icon(Icons.person),
              label: 'Profile',
            ),
          ],
        ),
      );
    }
  }
}
