import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

Widget buildTableWidget(Map meta) {
  final headers = List<String>.from(meta['headers']);
  final rows = List<List>.from(meta['rows']);
  final title = meta['title'] as String;
  int monthIndex = headers.indexOf("Month");

  List<TableRow> tableRows = [];

  // Header row at the top
  tableRows.add(
    TableRow(
      children: headers.asMap().entries.map((entry) {
        final index = entry.key; // Get the index of the header
        final header = entry.value; // Get the header value


        return Padding(
          padding: EdgeInsets.symmetric(
            vertical: 12,
            horizontal: index == 0 ? 0 : 30, // No horizontal padding for the left column
          ),
          child: Text(
            header.replaceAll(RegExp(r'^\*\*|\*\*$'), ''),
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 14,
              color: Colors.white,
              fontFamily: 'Inter',
            ),
            textAlign: TextAlign.left,
          ),
        );
      }).toList(),
    ),
  );


  // Data rows

  for (var row in rows) {
    tableRows.add(
      TableRow(
        children: row.asMap().entries.map((entry) {
          final index = entry.key; // Get the index of the cell
          final cell = entry.value; // Get the cell value

          return Padding(
            padding: EdgeInsets.symmetric(
              vertical: 10,
              horizontal: index == 0 ? 0 : 30, // No horizontal padding for the left column
            ),
            child: Text(
              cell.toString(),
              textAlign: TextAlign.left,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontFamily: "Inter",
              ),
            ),
          );
        }).toList(),
      ),
    );
  }


  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 8),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title.replaceAll(RegExp(r'^\*\*|\*\*$'), ''),
          style: const TextStyle(
            fontFamily: "Inter",
            fontWeight: FontWeight.w500,
            fontSize: 14,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 12),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Table(
            defaultColumnWidth: const IntrinsicColumnWidth(),
            border: const TableBorder(
              horizontalInside: BorderSide(color: Colors.white24, width: 1),
              top: BorderSide.none,
              bottom: BorderSide.none,
              left: BorderSide.none,
              right: BorderSide.none,
              verticalInside: BorderSide.none,
            ),
            children: tableRows,
          ),
        ),
      ],
    ),
  );
}

String formatMonth(dynamic value) {
  print('formatMonth called with value: $value');
  try {
    DateTime date;
    if (value is DateTime) {
      date = value;
    } else {
      date = DateTime.parse(value.toString());
    }
    return DateFormat('MMMM, yyyy').format(date); // e.g., May, 2024
  } catch (_) {
    return value.toString(); // fallback in case of parsing error
  }
}
