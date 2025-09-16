import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:ansimart/add-grn-request-stock-inward-item-qty.dart';
import 'package:ansimart/add-grn-request-supplier-invoice-amount.dart';
import 'package:ansimart/add-grn-request-supplier-invoice-id.dart';
import 'package:ansimart/add-grn-step-1-show-upload-status.dart';
import 'package:ansimart/add-payment-request-stock-inward-amount.dart';
import 'package:ansimart/add-payment-select-supplier.dart';
import 'package:ansimart/add-supplier-request-name.dart';
import 'package:ansimart/request-date-object.dart';
import 'package:ansimart/request-grn-stock-inward-date-object.dart';
import 'package:ansimart/request-grn-supplier-invoice-date-object.dart';
import 'package:ansimart/select-supplier.dart';
import 'package:ansimart/show-grn-upload-status.dart';
import './../main.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:intl/intl.dart';

import 'package:ansimart/add-grn-request-stock-inward-amount.dart';
import 'package:ansimart/add-grn-request-stock-inward-product-count.dart';
import 'package:ansimart/add-grn-select-supplier.dart';
import 'package:ansimart/add-grn-step-1-request-stock-inward-amount.dart';
import 'add-grn-step-1-request-stock-inward-date.dart';
import 'add-grn-step-1-request-supplier-invoice-amount.dart';
import 'add-grn-step-1-request-supplier-invoice-date.dart';
import 'add-grn-step-1-request-supplier-invoice-id.dart';
import 'add-grn-step-1-select-supplier.dart';
import 'add-payment-request-stock-inward-date.dart';
import 'package:ansimart/add-payment-show-upload-status.dart';
import 'add-supplier-show-upload-status.dart';

class AddSupplier extends StatefulWidget {
  const AddSupplier({super.key});

  @override
  _AddSupplierState createState() => _AddSupplierState();
}

class _AddSupplierState extends State<AddSupplier> {

  TextEditingController supplierNameTextController = TextEditingController();

  GlobalKey _confirmSupplierNameButtonContainerKey = GlobalKey();
  GlobalKey _supplierNameButtonContainerKey = GlobalKey();

  FocusNode confirmNewSupplierNameButtonFocusNode = new FocusNode();
  FocusNode newSupplierNameButtonFocusNode = new FocusNode();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    supplierNameTextController.text =  newSupplierName;

    if(focusAddNewSupplierButtonNode) {
      WidgetsBinding.instance?.addPostFrameCallback((_) {
        // do something
        print("Build Completed");
        FocusScope.of(context).requestFocus(confirmNewSupplierNameButtonFocusNode);
      });
    }
    if(focusNewSupplierNameButtonNode) {
      WidgetsBinding.instance?.addPostFrameCallback((_) {
        // do something
        print("Build Completed");
        FocusScope.of(context).requestFocus(newSupplierNameButtonFocusNode);
      });
    }
  }

  bool supplierInvoiceGRNUploadSuccessful = false;
  bool supplierInvoiceGRNUploading = false;


  @override
  Widget build(BuildContext context) {
    AppBar appBar=  AppBar(
      automaticallyImplyLeading: false,
      leading: IconButton(
        icon: Icon(Icons.keyboard_backspace),
        tooltip: 'Go Back',
        onPressed: () {
          Navigator.of(context).pop(null);
        },
      ),
    );

        return FocusScope(
            autofocus: true,
            child: Focus(
              autofocus: true,
              canRequestFocus: true,
              onKey: (data, event) {
                print('addProductWithBarCode:data');
                print(data);
                print('addProductWithBarCode:event');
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
                  print('FocusScope -> Focus -> F5 -> Captured');
                  print('FocusScope -> Focus -> F5 -> Handled');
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

                  if (newSupplierNameButtonFocusNode.hasFocus) {
                    print(
                        'ShowProductOptions -> supplierNameButtonFocusNode.hasFocus - > ' +
                            newSupplierNameButtonFocusNode.hasFocus.toString());
                    print(
                        'Switching Focus To: supplierInvoiceIdButtonFocusNode');

                    focusNewSupplierNameButtonNode = false;
                    focusAddNewSupplierButtonNode = true;

                    FocusScope.of(context).requestFocus(
                        confirmNewSupplierNameButtonFocusNode);
                    setState(() {

                    });
                  }


                  if (confirmNewSupplierNameButtonFocusNode.hasFocus) {
                    print(
                        'ShowProductOptions -> confirmGRNDetailsButtonFocusNode.hasFocus - > ' +
                            confirmNewSupplierNameButtonFocusNode.hasFocus.toString());
                    print(
                        'Switching Focus To: supplierNameButtonFocusNode');

                    focusNewSupplierNameButtonNode = true;
                    focusAddNewSupplierButtonNode = false;

                    FocusScope.of(context).requestFocus(
                        newSupplierNameButtonFocusNode);
                    setState(() {

                    });
                  }

                  print('FocusScope -> Focus ->arrowDown:Handled');
                  return KeyEventResult.handled;
                }
                if (event.isKeyPressed(LogicalKeyboardKey.arrowUp)) {
                  print('FocusScope:Arrow Key Down Pressed.');

                  if (newSupplierNameButtonFocusNode.hasFocus) {
                    print(
                        'ShowProductOptions -> supplierNameButtonFocusNode.hasFocus - > ' +
                            newSupplierNameButtonFocusNode.hasFocus.toString());
                    print(
                        'Switching Focus To: confirmGRNDetailsButtonFocusNode');

                   focusAddNewSupplierButtonNode = true;
                   focusNewSupplierNameButtonNode = false;

                    FocusScope.of(context).requestFocus(
                        confirmNewSupplierNameButtonFocusNode);
                    setState(() {

                    });
                  }

                  if (confirmNewSupplierNameButtonFocusNode.hasFocus) {
                    print(
                        'ShowProductOptions -> stockInwardAmountButtonFocusNode.hasFocus - > ' +
                            confirmNewSupplierNameButtonFocusNode.hasFocus
                                .toString());
                    print(
                        'Switching Focus To: supplierInvoiceAmountButtonFocusNode');

                    focusAddNewSupplierButtonNode = false;
                    focusNewSupplierNameButtonNode = true;

                    FocusScope.of(context).requestFocus(
                        newSupplierNameButtonFocusNode);
                    setState(() {

                    });
                  }

                  print('FocusScope -> Focus ->arrowDown:Handled');
                  return KeyEventResult.handled;
                }

                if (event.isKeyPressed(LogicalKeyboardKey.tab)) {
                  print('FocusScope -> Focus ->Tab:Handled');

                  return KeyEventResult.handled;
                }
                if (event.isKeyPressed(LogicalKeyboardKey.escape)) {
                  Navigator.of(context).pop();
                  return KeyEventResult.handled;
                }
                if (event.isKeyPressed(LogicalKeyboardKey.enter) ||
                    event.isKeyPressed(LogicalKeyboardKey.numpadEnter)) {
                  print('FocusScope -> Focus ->Enter:Pressed');

                  if(newSupplierNameButtonFocusNode.hasFocus)
                    {
                      Navigator.of(context).pop(null);
                      Navigator.of(context).push<dynamic>(
                          MaterialPageRoute<dynamic>(
                              builder: (BuildContext context) {
                                return const AddSupplierRequestName();
                              }));
                      return KeyEventResult.handled;
                    }

                  if (confirmNewSupplierNameButtonFocusNode.hasFocus) {
                    if(newSupplierNameAvailable) {
                      print('New Supplier Name:' +
                          newSupplierName.toUpperCase());

                      FirebaseDatabase
                          .instance
                          .ref()
                          .child('stores')
                          .child('KIRANAWALA_STORE_11')
                          .child('supplierNames')
                          .push()
                          .set({
                        'supplierName': newSupplierName
                            .toUpperCase(),
                        'supplierId': DateFormat('yyyyMMddHHmmss').format(DateTime.now()).toString().toUpperCase()
                      }).then((value) {
                        print('Supplier Name Added Successfully');
                        Navigator.of(context).pop(null);
                        Navigator.of(context).push<dynamic>(
                            MaterialPageRoute<dynamic>(
                                builder: (BuildContext context) {
                                  return AddSupplierShowUploadStatus();
                                }));
                      });
                    }
                    return KeyEventResult.handled;
                  }
                }
                return KeyEventResult.ignored;
              },
              child:
              Scaffold(
            appBar: AppBar(
              automaticallyImplyLeading: false,
              leading: IconButton(
                icon: Icon(Icons.keyboard_backspace),
                tooltip: 'Go Back',
                onPressed: () {
                  Navigator.of(context).pop(null);
                },
              ),
            ),
            body: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  Container(
                    child: Text('SUPPLIER NAME'),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: SizedBox(
                      width: MediaQuery.of(context).size.width,
                      child: RawKeyboardListener(
                        focusNode:newSupplierNameButtonFocusNode,
                        onKey: null,
                        child: Container(
                          key:_supplierNameButtonContainerKey,
                          decoration: BoxDecoration(
                            shape: BoxShape.rectangle,
                            color: (newSupplierNameButtonFocusNode.hasFocus)?Colors.greenAccent:Colors.blueGrey,
                            border: Border.all(color:(newSupplierNameButtonFocusNode.hasFocus)?Colors.greenAccent:Colors.blueGrey),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                  child: ElevatedButton(
                                      style: ButtonStyle(
                                          backgroundColor: (newSupplierNameButtonFocusNode.hasFocus)?MaterialStatePropertyAll(Colors.greenAccent):MaterialStatePropertyAll(Colors.blueGrey)
                                      ),
                                      onPressed: () {
                                        Navigator.of(context).pop();
                                        Navigator.of(context).push<dynamic>(
                                            MaterialPageRoute<dynamic>(
                                                builder: (BuildContext context) {
                                                  return const AddSupplierRequestName();
                                                }));
                                      },
                                      child: Text(newSupplierName.toString(),
                                          textAlign: TextAlign.left,
                                          style: const TextStyle(
                                              color: Colors.white,
                                              fontWeight: FontWeight.bold))))
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  Container(
                    height: appBar.preferredSize.height,

                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: SizedBox(
                        width: MediaQuery.of(context).size.width,
                        child: RawKeyboardListener(
                          focusNode:confirmNewSupplierNameButtonFocusNode,
                          onKey: null,
                          child: Container(
                            key:_confirmSupplierNameButtonContainerKey,
                            decoration: BoxDecoration(
                              shape: BoxShape.rectangle,
                              color: (confirmNewSupplierNameButtonFocusNode.hasFocus)?Colors.greenAccent:Colors.blueGrey,
                              border: Border.all(color:(confirmNewSupplierNameButtonFocusNode.hasFocus)?Colors.greenAccent:Colors.blueGrey),
                            ),
                            child: ElevatedButton(
                                style: ButtonStyle(
                                    backgroundColor: (confirmNewSupplierNameButtonFocusNode.hasFocus)?MaterialStatePropertyAll(Colors.greenAccent):MaterialStatePropertyAll(Colors.blueGrey)
                                ),
                                onPressed: () {
                                  if(newSupplierNameAvailable) {
                                    print('New Supplier Name:' +
                                        newSupplierName.toUpperCase());

                                    FirebaseDatabase
                                        .instance
                                        .ref()
                                        .child('stores')
                                        .child('KIRANAWALA_STORE_11')
                                        .child('supplierNames')
                                        .push()
                                        .set({
                                      'supplierName': newSupplierName
                                          .toUpperCase(),
                                      'supplierId': DateFormat('yyyyMMddHHmmss').format(DateTime.now()).toString().toUpperCase()
                                    }).then((value) {
                                      print('Supplier Name Added Successfully');
                                      Navigator.of(context).pop(null);
                                      Navigator.of(context).push<dynamic>(
                                          MaterialPageRoute<dynamic>(
                                              builder: (BuildContext context) {
                                                return AddSupplierShowUploadStatus();
                                              }));
                                    });
                                  }
                                },
                                child: Text('ADD SUPPLIER',
                                    textAlign: TextAlign.left,
                                    style: const TextStyle(
                                        color:Colors.white,
                                        fontWeight: FontWeight.bold))),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ))));
  }
}
