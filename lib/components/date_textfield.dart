import 'package:flutter/material.dart';
import "package:intl/intl.dart";

class DateTextField extends StatefulWidget {
  @override
  _DateTextFieldState createState() => _DateTextFieldState();
}

class _DateTextFieldState extends State<DateTextField> {
  final TextEditingController _dateController = TextEditingController();

  Future<void> _pickDate(BuildContext context) async {
    final DateTime? pickedDate = await showDatePicker(
      barrierColor: Colors.transparent,
      context: context,
      initialDate: DateTime.now(),       // default date
      firstDate: DateTime.now(),     // earliest date
      lastDate: DateTime(2100), // latest date
    );

    if (pickedDate != null) {
      final String formattedDate =
      DateFormat('dd-MM-yyyy').format(pickedDate); // Format date
      _dateController.text = formattedDate;
    }
  }

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: _dateController,
      readOnly: true, // prevent manual typing
      decoration: InputDecoration(
        labelText: "Select Date",
        prefixIcon: Icon(Icons.calendar_today),
        border: InputBorder.none,
        focusedBorder: InputBorder.none
      ),
      onTap: () => _pickDate(context), // show date picker on tap
    );
  }
}
