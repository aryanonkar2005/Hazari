import 'package:flutter/material.dart';
import 'package:hazari/StickyHeaderDelegate.dart';

class EmployeeTablePage extends StatefulWidget {
  const EmployeeTablePage({super.key});

  @override
  State<EmployeeTablePage> createState() => _EmployeeTablePageState();
}

class _EmployeeTablePageState extends State<EmployeeTablePage> {
  final List<Map<String, String>> records = List.generate(
    30,
        (index) => {
      'name': 'Aryan',
      'email': 'aryanonkar2005@gmail.com',
      'attendance': '25/31',
    },
  );
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: SizedBox(
        width: MediaQuery.of(context).size.width,
        child: CustomScrollView(
          slivers: [
            SliverPersistentHeader(
              pinned: true,
              delegate: StickyHeaderDelegate(
                child: tableRow(
                  0,
                  'Name',
                  'Salary',
                  'Attendance',
                  isHeader: true,
                ),
              ),
            ),
            SliverList(
              delegate: SliverChildBuilderDelegate((context, index) {
                final record = records[index];
                return tableRow(
                  index,
                  record['name']!,
                  record['salary']!,
                  record['attendance']!,
                );
              }, childCount: records.length),
            ),
          ],
        ),
      ),
    );
  }

  Widget tableRow(
      int index,
      String date,
      String inTime,
      String outTime, {
        bool isHeader = false,
      }) {
    final style = TextStyle(
      fontWeight: isHeader ? FontWeight.bold : FontWeight.normal,
      fontSize: 16,
    );

    return InkWell(
      onTap: isHeader?null:() {},
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 1,
              child: Center(child: Text(date, style: style)),
            ),
            Expanded(
              flex: 1,
              child: Center(child: Text(inTime, style: style)),
            ),
            Expanded(
              flex: 1,
              child: Center(child: Text(outTime, style: style)),
            ),
          ],
        ),
      ),
    );
  }
}
