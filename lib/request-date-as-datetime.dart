import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_datetime_picker_plus/flutter_datetime_picker_plus.dart';
import 'package:intl/intl.dart';

class RequestDateTime extends StatefulWidget {
  final String displayMessage;
  RequestDateTime(this.displayMessage, {super.key});
  @override
  _RequestDateTimeState createState() => _RequestDateTimeState();
}

class _RequestDateTimeState extends State<RequestDateTime> {

  String selectedDateAsDDMMMYYYY = '';
  DateTime selectedDateTime = DateTime.now();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    selectedDateAsDDMMMYYYY = DateFormat('ddMMMyyyy').format(selectedDateTime);
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(widget.displayMessage,
          style: const TextStyle(
              color: Colors.white,
              fontFamily: 'Montserrat',
              fontWeight: FontWeight.bold),),
        ),
      body: Container(
          color:Colors.white,
          child:Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: <Widget>[
                Container(
                  width: MediaQuery.of(context).size.width,
                  padding: const EdgeInsets.all(8.0),
                  child: ElevatedButton(
                    // color:Colors.grey,
                    onPressed: () {
                      // final date = await showDatePickerDialog(
                      //   context: context,
                      //   minDate: DateTime(2021, 1, 1),
                      //   maxDate: DateTime(2023, 12, 31),
                      // );
                    },
                    child: Text(
                      selectedDateAsDDMMMYYYY.toUpperCase(),
                      style: const TextStyle(color: Colors.white,
                          fontFamily: 'Montserrat',
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
                Container(
                  width: MediaQuery.of(context).size.width,
                  padding: const EdgeInsets.all(8.0),
                  child: ElevatedButton(
                    // color:Colors.blue,
                    onPressed: () {
                      Navigator.of(context).pop(selectedDateTime);
                    },
                    child: const Text(
                      'CONFIRM',
                      style: TextStyle(color: Colors.white,
                          fontFamily: 'Montserrat',
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                )
              ])
      ),
    );
  }
}
