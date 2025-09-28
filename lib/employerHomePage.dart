import 'package:flutter/material.dart';
import 'package:hazari/employeeTablePage.dart';
import 'package:hazari/employerProfilePage.dart';

class EmployerHomepage extends StatefulWidget {
  const EmployerHomepage({super.key});

  @override
  State<EmployerHomepage> createState() => _EmployerHomepageState();
}

class _EmployerHomepageState extends State<EmployerHomepage> {
  int selectedIndex = 0;

  static const List<Widget> _screens = <Widget>[
    EmployeeTablePage(),
    EmployerProfilePage(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      selectedIndex = index;
    });
  }

  void _handleMenuSelection(String value) {}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: selectedIndex != 1
          ? AppBar(
              title: Text("Aashirwad Hospital"),
              centerTitle: true,
              actions: [
                PopupMenuButton<String>(
                  onSelected: _handleMenuSelection,
                  icon: const Icon(Icons.more_vert), // 3-dots icon
                  itemBuilder: (BuildContext context) =>
                      <PopupMenuEntry<String>>[
                        PopupMenuItem<String>(
                          value: 'Add staff',
                          child: Padding(
                            padding: const EdgeInsets.only(left: 4),
                            child: Text('Add staff',style: Theme.of(context).textTheme.bodyLarge),
                          ),
                        ),
                        PopupMenuItem<String>(
                          value: 'Switch business',
                          child: Padding(
                            padding: const EdgeInsets.only(left: 4),
                            child: Text('Switch business', style: Theme.of(context).textTheme.bodyLarge),
                          ),
                        ),
                        PopupMenuItem<String>(
                          value: 'Download as excel',
                          child: Padding(
                            padding: const EdgeInsets.only(left: 4),
                            child: Text('Download as excel', style: Theme.of(context).textTheme.bodyLarge),
                          ),
                        ),
                      ],
                ),
              ],
              backgroundColor: Theme.of(context).colorScheme.primary,
              foregroundColor: Theme.of(context).colorScheme.onPrimary,
            )
          : null,
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        elevation: 3,
        shadowColor: Colors.black,
        onDestinationSelected: _onItemTapped,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.table_chart_outlined),
            selectedIcon: Icon(Icons.table_chart),
            label: 'Attendance',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outlined),
            selectedIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
      body: _screens[selectedIndex],
    );
  }
}
