import 'package:flutter/material.dart';
import 'package:hazari/StickyHeaderDelegate.dart';

class AttendanceTablePage extends StatefulWidget {
  const AttendanceTablePage({super.key});

  @override
  State<AttendanceTablePage> createState() => _AttendanceTablePageState();
}

class _AttendanceTablePageState extends State<AttendanceTablePage> {
  final List<Map<String, String>> records = List.generate(
    30,
    (index) => {
      'date': '${index+1}/6/25',
      'punchIn': '9:00',
      'punchOut': '17:30',
      'note': '-',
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
                  'Date',
                  'In',
                  'Out',
                  'Note',
                  isHeader: true,
                ),
              ),
            ),
            SliverList(
              delegate: SliverChildBuilderDelegate(
                    (context, index) {
                  final record = records[index];
                  return tableRow(
                    index,
                    record['date']!,
                    record['punchIn']!,
                    record['punchOut']!,
                    record['note']!,
                  );
                },
                childCount: records.length,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget tableRow(int index,
    String date,
    String inTime,
    String outTime,
    String note, {
    bool isHeader = false,
  }) {
    final style = TextStyle(
      fontWeight: isHeader ? FontWeight.bold : FontWeight.normal,
      fontSize: 16,
    );

    return InkWell(
      onTap: isHeader?null:(){},
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 120,
              child: Center(child: Text(date, style: style)),
            ),
            Expanded(
              flex: 100,
              child: Center(child: Text(inTime, style: style)),
            ),
            Expanded(
              flex: 100,
              child: Center(child: Text(outTime, style: style)),
            ),
            Expanded(
              flex: 200,
              child: Center(child: Text(note, style: style)),
            ),
          ],
        ),
      ),
    );
  }
}