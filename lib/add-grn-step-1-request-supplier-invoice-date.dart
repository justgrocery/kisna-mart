import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:ansimart/add-grn-step-1.dart';
import 'package:ansimart/add-supplier-invoice-id.dart';
import 'package:ansimart/firebase_options.dart';
import 'package:intl/intl.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';
import 'package:vph_web_date_picker/vph_web_date_picker.dart';

import 'package:ansimart/main.dart';
import 'dart:io' show Platform;


class AddGRNStep1RequestSupplierInvoiceDate extends StatefulWidget {
  final String title = "KIRANAWALA";

  const AddGRNStep1RequestSupplierInvoiceDate({super.key});

  @override
  _AddGRNStep1RequestSupplierInvoiceDateState createState() => _AddGRNStep1RequestSupplierInvoiceDateState();
}

class _AddGRNStep1RequestSupplierInvoiceDateState extends State<AddGRNStep1RequestSupplierInvoiceDate> {
  _AddGRNStep1RequestSupplierInvoiceDateState() : super();

  late TextEditingController _supplierInvoiceDateTextController;
  late DateTime _selectedDate;

  final GlobalKey<ScaffoldState> _key = GlobalKey();

  String year = DateFormat('yyyy').format(DateTime.now());
  String month = DateFormat('MM').format(DateTime.now());
  String day = DateFormat('dd').format(DateTime.now());

  late AppBar appBar;
  Color listViewItemHighlightedColor = Colors.green;
  Color highlightedDuplicateListViewItemColor = Colors.green;
  int highlightedListViewItemIndex = 0;
  int highlightedDuplicateListViewItemIndex = 0;

  FocusNode dayTextFormFieldFocusNode = new FocusNode();
  FocusNode monthTextFormFieldFocusNode = new FocusNode();
  FocusNode yearTextFormFieldFocusNode = new FocusNode();

  FocusNode confirmDateButtonContainerFocusNode = new FocusNode();
  FocusNode confirmDateButtonFocusNode = new FocusNode();

  FocusNode dayInputFocusNode = new FocusNode();
  FocusNode monthInputFocusNode = new FocusNode();
  FocusNode yearInputFocusNode = new FocusNode();

  TextEditingController yearInputTextEditingController = new TextEditingController();
  TextEditingController monthInputTextEditingController = new TextEditingController();
  TextEditingController dayInputTextEditingController = new TextEditingController();

  @override
  void initState() {
    WidgetsFlutterBinding.ensureInitialized();
    super.initState();

    _selectedDate = DateTime.now();
    _supplierInvoiceDateTextController =
        TextEditingController(
            text: DateFormat('dd-MMM-yyyy').format(_selectedDate)
                .toString()
                .toUpperCase());

    print('RequestDate:initState:year:' + year);
    print('RequestDate:initState:month:' + month);
    print('RequestDate:initState:day:' + day);

    dayInputTextEditingController.text = day;
    monthInputTextEditingController.text = month;
    yearInputTextEditingController.text = year;

    dayInputFocusNode.addListener(() {
      if (dayInputFocusNode.hasFocus) {
        dayInputTextEditingController.selection = TextSelection(baseOffset: 0,
            extentOffset: dayInputTextEditingController.text.length);
      }
    });

    WidgetsBinding.instance?.addPostFrameCallback((_) {
      // do something
      print("Build Completed");
      FocusScope.of(context).requestFocus(dayInputFocusNode);
    });
  }

  @override
  void dispose() {
    // ServicesBinding.instance.keyboard.removeHandler(_onKey);
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
    final textFieldKey = GlobalKey();

    AppBar appBar = AppBar(
      title: Text('STOCK INWARD DATE'),
      automaticallyImplyLeading: false,
      leading: IconButton(
        icon: Icon(Icons.keyboard_backspace),
        tooltip: 'Go Back',
        onPressed: () {
          focusGRNSupplierInvoiceIdButtonNode = false;
          focusGRNSupplierInvoiceAmountButtonNode = false;
          focusGRNStockInwardAmountButtonNode = false;
          focusGRNStockInwardProductCountButtonNode = false;
          focusGRNSupplierInvoiceDateButtonNode = false;
          focusGRNStockInwardDateButtonNode = true;
          focusConfirmGRNDetailsButtonNode = false;

          Navigator.of(context).pop(null);
          Navigator.of(context).push<dynamic>(
              MaterialPageRoute<dynamic>(
                  builder: (BuildContext context) {
                    return const AddGRNStep1();
                  }));
        },
      ),
    );
    SystemChrome.setPreferredOrientations([

      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
    if (kIsWeb)
      return
        FocusScope(
            autofocus: true,
            child: Focus(
                autofocus: true,
                canRequestFocus: true,
                onKey: (data, event) {
                  print(data);
                  print(event);
                  if (event.isKeyPressed(LogicalKeyboardKey.f1)) {
                    print('FocusScope -> Focus ->F1:Handled');
                    return KeyEventResult.handled;
                  }
                  if (event.isKeyPressed(LogicalKeyboardKey.f2)) {
                    print('FocusScope -> Focus ->F2:Handled');
                    return KeyEventResult.handled;
                  }
                  if (event.isKeyPressed(LogicalKeyboardKey.f3)) {
                    print('FocusScope -> Focus ->F3:Handled');
                    return KeyEventResult.handled;
                  }
                  if (event.isKeyPressed(LogicalKeyboardKey.f4)) {
                    print('FocusScope -> Focus ->F4:Handled');
                    return KeyEventResult.handled;
                  }
                  if (event.isKeyPressed(LogicalKeyboardKey.f5)) {
                    print('FocusScope -> Focus ->F5:Handled');
                    return KeyEventResult.handled;
                  }
                  if (event.isKeyPressed(LogicalKeyboardKey.f6)) {
                    print('FocusScope -> Focus ->F6:Handled');
                    return KeyEventResult.handled;
                  }
                  if (event.isKeyPressed(LogicalKeyboardKey.f7)) {
                    print('FocusScope -> Focus ->F7:Handled');
                    return KeyEventResult.handled;
                  }
                  if (event.isKeyPressed(LogicalKeyboardKey.f8)) {
                    print('FocusScope -> Focus ->F8:Handled');
                    return KeyEventResult.handled;
                  }
                  if (event.isKeyPressed(LogicalKeyboardKey.f9)) {
                    print('FocusScope -> Focus ->F9:Handled');
                    return KeyEventResult.handled;
                  }
                  if (event.isKeyPressed(LogicalKeyboardKey.f10)) {
                    print('FocusScope -> Focus ->F10:Handled');
                    return KeyEventResult.handled;
                  }
                  if (event.isKeyPressed(LogicalKeyboardKey.f11)) {
                    print('FocusScope -> Focus ->F11:Handled');
                    return KeyEventResult.handled;
                  }
                  if (event.isKeyPressed(LogicalKeyboardKey.f12)) {
                    print('FocusScope -> Focus ->F12:Handled');
                    return KeyEventResult.handled;
                  }
                  if (event.isKeyPressed(LogicalKeyboardKey.arrowDown)) {
                    print('FocusScope:Arrow Key Down Pressed.');
                    print('FocusScope -> Focus ->arrowDown:Handled');
                    return KeyEventResult.handled;
                  }
                  if (event.isKeyPressed(LogicalKeyboardKey.arrowUp)) {
                    print('FocusScope:Arrow Key Up Pressed.');
                    print('FocusScope -> Focus ->arrowUp:Handled');
                    return KeyEventResult.handled;;
                  }
                  if (event.isKeyPressed(LogicalKeyboardKey.tab)) {
                    print('FocusScope -> Focus ->Tab:Handled');
                    return KeyEventResult.handled;
                  }
                  if (event.isKeyPressed(LogicalKeyboardKey.escape)) {
                    print(
                        'RequestNumber -> FocusScope -> Focus -> Escape -> Handled');
                    focusGRNSupplierInvoiceIdButtonNode = false;
                    focusGRNSupplierInvoiceAmountButtonNode = false;
                    focusGRNStockInwardAmountButtonNode = false;
                    focusGRNSupplierInvoiceDateButtonNode = false;
                    focusGRNStockInwardDateButtonNode = true;
                    focusConfirmGRNDetailsButtonNode = false;

                    Navigator.of(context).pop(null);
                    Navigator.of(context).push<dynamic>(
                        MaterialPageRoute<dynamic>(
                            builder: (BuildContext context) {
                              return const AddGRNStep1();
                            }));
                    // return KeyEventResult.handled;
                  }
                  if (event.isKeyPressed(LogicalKeyboardKey.enter) ||
                      event.isKeyPressed(LogicalKeyboardKey.numpadEnter)) {
                    print(
                        'RequestDate -> FocusScope -> Focus -> Enter -> Captured');
                    if (dayInputFocusNode.hasFocus) {
                      print('dayInputTextField has focus.');
                    }
                    if (confirmDateButtonFocusNode.hasFocus) {
                      print('Date Confirmed');
                      print('day:' + day);
                      print('month:' + month);
                      print('year:' + year);
                      String selectedDate = year + month + day;
                      print('RequestDate -> selectedDate ->' +
                          selectedDate.toString());
                      grnStockInwardDate =
                          day.toString() + '-' + monthNumtoString[month].toString() +
                              '-' + year.toString();

                      focusGRNSupplierInvoiceIdButtonNode = false;
                      focusGRNSupplierInvoiceAmountButtonNode = false;
                      focusGRNStockInwardAmountButtonNode = false;
                      focusGRNStockInwardProductCountButtonNode = false;
                      focusGRNSupplierInvoiceDateButtonNode = false;
                      focusGRNStockInwardDateButtonNode = true;
                      focusConfirmGRNDetailsButtonNode = false;

                      Navigator.of(context).pop(null);
                      Navigator.of(context).push<dynamic>(
                          MaterialPageRoute(builder: (BuildContext context) {
                            return AddGRNStep1();
                          }));
                    }
                    print(
                        'RequestDate -> FocusScope -> Focus -> Enter -> Handled');
                    return KeyEventResult.handled;
                  }
                  return KeyEventResult.ignored;
                },
                child:
                Scaffold(
                    appBar: appBar,
                    body: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SizedBox(
                              width: MediaQuery
                                  .of(context)
                                  .size
                                  .width,
                              height: appBar.preferredSize.height,
                              child:
                              RawKeyboardListener(
                                onKey: (key) {
                                  if (key.runtimeType.toString() ==
                                      'RawKeyDownEvent') {
                                    if (key.logicalKey.keyLabel ==
                                        'Arrow Down') {
                                      print('Arrow Down Pressed');
                                    }
                                    if (key.logicalKey.keyLabel == 'Arrow Up') {
                                      print('Arrow Up Pressed');
                                    }
                                    if (key.logicalKey.keyLabel == 'Escape') {
                                      print('Escape Pressed');
                                      focusGRNSupplierInvoiceIdButtonNode =
                                      false;
                                      focusGRNSupplierInvoiceAmountButtonNode =
                                      false;
                                      focusGRNStockInwardAmountButtonNode =
                                      false;
                                      focusGRNSupplierInvoiceDateButtonNode =
                                      false;
                                      focusGRNStockInwardDateButtonNode = true;
                                      focusConfirmGRNDetailsButtonNode = false;

                                      Navigator.of(context).pop(null);
                                      Navigator.of(context).push<dynamic>(
                                          MaterialPageRoute<dynamic>(
                                              builder: (BuildContext context) {
                                                return const AddGRNStep1();
                                              }));
                                    }
                                  }
                                },
                                focusNode: dayTextFormFieldFocusNode,
                                child: TextFormField(
                                    focusNode: dayInputFocusNode,
                                    controller: dayInputTextEditingController,
                                    textCapitalization: TextCapitalization
                                        .characters,
                                    keyboardType: TextInputType.number,
                                    style: TextStyle(
                                      fontFamily: 'Montserrat',
                                      fontWeight: FontWeight.bold,
                                      fontSize: 24.0,
                                      color: Colors.black,
                                    ),
                                    autofocus: true,
                                    textAlign: TextAlign.center,
                                    cursorColor: Colors.black,
                                    cursorWidth: 8.0,
                                    decoration: InputDecoration(
                                        hintStyle: TextStyle(
                                            fontFamily: 'Montserrat',
                                            fontSize: 30.0,
                                            fontWeight: FontWeight.bold)),
                                    onFieldSubmitted: (value) {
                                      if (value != null && value.length > 0) {
                                        day = value;
                                        print('day:' + day);
                                        FocusScope.of(context).requestFocus(
                                            monthInputFocusNode);
                                      }
                                      else {
                                        print(
                                            'Entered Barcode is either null,empty or invalid. Please check');
                                      }
                                    }
                                ),
                              )
                          ),
                          SizedBox(
                              width: MediaQuery
                                  .of(context)
                                  .size
                                  .width,
                              height: appBar.preferredSize.height,
                              child:
                              RawKeyboardListener(
                                onKey: (key) {
                                  if (key.runtimeType.toString() ==
                                      'RawKeyDownEvent') {
                                    if (key.logicalKey.keyLabel ==
                                        'Arrow Down') {
                                      print('Arrow Down Pressed');
                                    }
                                    if (key.logicalKey.keyLabel == 'Arrow Up') {
                                      print('Arrow Up Pressed');
                                    }
                                    if (key.logicalKey.keyLabel == 'Escape') {
                                      print('Escape Pressed');
                                      focusGRNSupplierInvoiceIdButtonNode =
                                      false;
                                      focusGRNSupplierInvoiceAmountButtonNode =
                                      false;
                                      focusGRNStockInwardAmountButtonNode =
                                      false;
                                      focusGRNSupplierInvoiceDateButtonNode =
                                      false;
                                      focusGRNStockInwardDateButtonNode = true;
                                      focusConfirmGRNDetailsButtonNode = false;

                                      Navigator.of(context).pop(null);
                                      Navigator.of(context).push<dynamic>(
                                          MaterialPageRoute<dynamic>(
                                              builder: (BuildContext context) {
                                                return const AddGRNStep1();
                                              }));
                                    }
                                  }
                                },
                                focusNode: monthTextFormFieldFocusNode,
                                child: TextFormField(
                                    focusNode: monthInputFocusNode,
                                    controller: monthInputTextEditingController,
                                    textCapitalization: TextCapitalization
                                        .characters,
                                    keyboardType: TextInputType.number,
                                    style: TextStyle(
                                      fontFamily: 'Montserrat',
                                      fontWeight: FontWeight.bold,
                                      fontSize: 24.0,
                                      color: Colors.black,
                                    ),
                                    autofocus: true,
                                    textAlign: TextAlign.center,
                                    cursorColor: Colors.black,
                                    cursorWidth: 8.0,
                                    decoration: InputDecoration(
                                        hintStyle: TextStyle(
                                            fontFamily: 'Montserrat',
                                            fontSize: 30.0,
                                            fontWeight: FontWeight.bold)),
                                    onFieldSubmitted: (value) {
                                      if (value != null && value.length > 0) {
                                        month = value;
                                        print('month:' + month);
                                        FocusScope.of(context).requestFocus(
                                            yearInputFocusNode);
                                      }
                                      else {
                                        print(
                                            'Entered Barcode is either null,empty or invalid. Please check');
                                      }
                                    }
                                ),
                              )
                          ),
                          SizedBox(
                              width: MediaQuery
                                  .of(context)
                                  .size
                                  .width,
                              height: appBar.preferredSize.height,
                              child:
                              RawKeyboardListener(
                                onKey: (key) {
                                  if (key.runtimeType.toString() ==
                                      'RawKeyDownEvent') {
                                    if (key.logicalKey.keyLabel ==
                                        'Arrow Down') {
                                      print('Arrow Down Pressed');
                                    }
                                    if (key.logicalKey.keyLabel == 'Arrow Up') {
                                      print('Arrow Up Pressed');
                                    }
                                    if (key.logicalKey.keyLabel == 'Escape') {
                                      print('Escape Pressed');
                                      focusGRNSupplierInvoiceIdButtonNode =
                                      false;
                                      focusGRNSupplierInvoiceAmountButtonNode =
                                      false;
                                      focusGRNStockInwardAmountButtonNode =
                                      false;
                                      focusGRNSupplierInvoiceDateButtonNode =
                                      false;
                                      focusGRNStockInwardDateButtonNode = true;
                                      focusConfirmGRNDetailsButtonNode = false;

                                      Navigator.of(context).pop(null);
                                      Navigator.of(context).push<dynamic>(
                                          MaterialPageRoute<dynamic>(
                                              builder: (BuildContext context) {
                                                return const AddGRNStep1();
                                              }));
                                    }
                                  }
                                },
                                focusNode: yearTextFormFieldFocusNode,
                                child: TextFormField(
                                    focusNode: yearInputFocusNode,
                                    controller: yearInputTextEditingController,
                                    textCapitalization: TextCapitalization
                                        .characters,
                                    keyboardType: TextInputType.number,
                                    style: TextStyle(
                                      fontFamily: 'Montserrat',
                                      fontWeight: FontWeight.bold,
                                      fontSize: 24.0,
                                      color: Colors.black,
                                    ),
                                    autofocus: true,
                                    textAlign: TextAlign.center,
                                    cursorColor: Colors.black,
                                    cursorWidth: 8.0,
                                    decoration: InputDecoration(
                                        hintStyle: TextStyle(
                                            fontFamily: 'Montserrat',
                                            fontSize: 30.0,
                                            fontWeight: FontWeight.bold)),
                                    onFieldSubmitted: (value) {
                                      if (value != null && value.length > 0) {
                                        // Navigator.of(context).pop(double.parse(value.toString()));
                                        year = value;
                                        print('year:' + year);
                                        print('Date Confirmed');
                                        print('day:' + day);
                                        print('month:' + month);
                                        print('year:' + year);
                                        String selectedDate = year + month +
                                            day;
                                        print('RequestDate -> selectedDate ->' +
                                            selectedDate.toString());
                                        grnSupplierInvoiceDate = day.toString() +
                                            '-' + monthNumtoString[month].toString() +
                                            '-' + year.toString();

                                        focusGRNSupplierInvoiceIdButtonNode =
                                        false;
                                        focusGRNSupplierInvoiceAmountButtonNode =
                                        false;
                                        focusGRNStockInwardAmountButtonNode =
                                        false;
                                        focusGRNStockInwardProductCountButtonNode =
                                        false;
                                        focusGRNSupplierInvoiceDateButtonNode =
                                        false;
                                        focusGRNStockInwardDateButtonNode =
                                        true;
                                        focusConfirmGRNDetailsButtonNode = false;

                                        Navigator.of(context).pop(null);
                                        Navigator.of(context).push<dynamic>(
                                            MaterialPageRoute(builder: (
                                                BuildContext context) {
                                              return AddGRNStep1();
                                            }));
                                      }
                                      else {
                                        print(
                                            'Entered Barcode is either null,empty or invalid. Please check');
                                      }
                                    }
                                ),
                              )
                          ),
                          // SizedBox(
                          //   width: MediaQuery
                          //       .of(context)
                          //       .size
                          //       .width,
                          //   height: appBar.preferredSize.height,
                          //   child:
                          //   RawKeyboardListener(
                          //       onKey: (key) {
                          //         if (key.runtimeType.toString() ==
                          //             'RawKeyDownEvent') {
                          //           if (key.logicalKey.keyLabel ==
                          //               'Arrow Down') {
                          //             print('Arrow Down Pressed');
                          //           }
                          //           if (key.logicalKey.keyLabel == 'Arrow Up') {
                          //             print('Arrow Up Pressed');
                          //           }
                          //           if (key.logicalKey.keyLabel == 'Escape') {
                          //             print('Escape Pressed');
                          //             focusGRNSupplierInvoiceIdButtonNode =
                          //             false;
                          //             focusGRNSupplierInvoiceAmountButtonNode =
                          //             false;
                          //             focusGRNStockInwardAmountButtonNode =
                          //             false;
                          //             focusGRNSupplierInvoiceDateButtonNode =
                          //             false;
                          //             focusGRNStockInwardDateButtonNode = true;
                          //             focusConfirmGRNDetailsButtonNode = false;
                          //
                          //             Navigator.of(context).pop(null);
                          //             Navigator.of(context).push<dynamic>(
                          //                 MaterialPageRoute<dynamic>(
                          //                     builder: (BuildContext context) {
                          //                       return const AddGRNStep1();
                          //                     }));
                          //           }
                          //         }
                          //       },
                          //       focusNode: confirmDateButtonContainerFocusNode,
                          //       child: TextButton(
                          //         focusNode: confirmDateButtonFocusNode,
                          //         onPressed: () {
                          //           print('Confirm Text Button -> onPressed');
                          //           print('Date Confirmed');
                          //           print('dd:' + day);
                          //           print('mm:' + month);
                          //           print('yyyy:' + year);
                          //         },
                          //         style: ButtonStyle(
                          //             backgroundColor: (confirmDateButtonFocusNode
                          //                 .hasFocus ? MaterialStateProperty.all(
                          //                 Colors.blue) : MaterialStateProperty
                          //                 .all(Colors.grey))
                          //         ),
                          //         child: Text('CONFIRM'),
                          //       )
                          //   ),
                          // ),
                        ]))));
    else if (Platform.isAndroid) {
      return
        Scaffold(
          body:
          Container(
            alignment: Alignment.center,
              child: SizedBox(
          width: MediaQuery
              .of(context)
              .size
              .width,
          height: appBar.preferredSize.height,
          child:
              TextField(
            key: textFieldKey,
            controller: _supplierInvoiceDateTextController,
            textAlign: TextAlign.center,
            readOnly: true,
            onTap: () async {
              final pickedDate = await showWebDatePicker(
                context: textFieldKey.currentContext!,
                initialDate: _selectedDate,
                firstDate: DateTime.now().subtract(const Duration(days: 365)),
                lastDate: DateTime.now().add(const Duration(days: 14000)),
                //width: 300,
                //withoutActionButtons: true,
                weekendDaysColor: Colors.red,
              );
              if (pickedDate != null) {
                _selectedDate = pickedDate;
                print(pickedDate.day);
                print(pickedDate.month);
                print(pickedDate.year);
                print(pickedDate.toString());
                print(DateFormat('dd-MMM-yyyy').format(pickedDate.toLocal())
                    .toString()
                    .toUpperCase());
                _supplierInvoiceDateTextController.text =
                    DateFormat('dd-MMM-yyyy').format(pickedDate.toLocal())
                        .toString()
                        .toUpperCase();
                setState(() {});
                grnSupplierInvoiceDate = DateFormat('dd-MMM-yyyy').format(pickedDate.toLocal())
                    .toString()
                    .toUpperCase();

                focusGRNSupplierInvoiceIdButtonNode =
                false;
                focusGRNSupplierInvoiceAmountButtonNode =
                false;
                focusGRNStockInwardAmountButtonNode =
                false;
                focusGRNStockInwardProductCountButtonNode =
                false;
                focusGRNSupplierInvoiceDateButtonNode =
                false;
                focusGRNStockInwardDateButtonNode =
                true;
                focusConfirmGRNDetailsButtonNode = false;

                Navigator.of(context).pop(null);
                Navigator.of(context).push<dynamic>(
                    MaterialPageRoute(builder: (
                        BuildContext context) {
                      return AddGRNStep1();
                    }));
              }
            },
          ),
        ),
      ));
    }
    else
      {
        return Scaffold(
        body:Container(
          alignment: Alignment.center,
          child:Text('Unsupported Platform')
        )
        );
      }
  }
}
