import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:ansimart/add-grn-request-stock-inward-item-qty.dart';
import 'package:ansimart/add-grn-request-supplier-invoice-amount.dart';
import 'package:ansimart/add-grn-request-supplier-invoice-id.dart';
import 'package:ansimart/request-grn-stock-inward-date-object.dart';
import 'package:ansimart/request-grn-supplier-invoice-date-object.dart';
import 'package:ansimart/show-grn-upload-status.dart';
import 'package:ansimart/main.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:intl/intl.dart';

import 'package:ansimart/add-grn-request-stock-inward-amount.dart';
import 'package:ansimart/add-grn-request-stock-inward-product-count.dart';
import 'package:ansimart/add-grn-select-supplier.dart';

class AddSupplierInvoiceId extends StatefulWidget {
  const AddSupplierInvoiceId({super.key});

  @override
  _AddSupplierInvoiceIdState createState() => _AddSupplierInvoiceIdState();
}

class _AddSupplierInvoiceIdState extends State<AddSupplierInvoiceId> {
  TextEditingController supplierInvoiceIdTextController = TextEditingController();
  TextEditingController supplierInvoiceAmountTextController = TextEditingController();
  TextEditingController stockInwardAmountTextController = TextEditingController();
  TextEditingController stockInwardProductCountTextController = TextEditingController();
  TextEditingController stockInwardItemQtyTextController = TextEditingController();
  TextEditingController supplierNameTextController = TextEditingController();

  String inputValue = '';

  String supplierInvoiceId = DateFormat('yyyyMMMddHHmmss').format(DateTime.now()).toString();
  String supplierInvoiceDate = DateFormat('dd-MMM-yyyy').format(DateTime.now()).toString().toUpperCase();
  String stockInwardDate = DateFormat('dd-MMM-yyyy').format(DateTime.now()).toString().toUpperCase();

  FocusNode supplierInvoiceIdTextFormFieldFocusNode = new FocusNode();
  FocusNode supplierInvoiceIdTextInputFieldFocusNode = new FocusNode();

  FocusNode supplierInvoiceAmountTextFormFieldFocusNode = new FocusNode();
  FocusNode supplierInvoiceAmountTextInputFieldFocusNode = new FocusNode();

  FocusNode stockInwardAmountTextFormFieldFocusNode = new FocusNode();
  FocusNode stockInwardAmountTextInputFieldFocusNode = new FocusNode();

  FocusNode stockInwardProductCountTextFormFieldFocusNode = new FocusNode();
  FocusNode stockInwardProductCountTextInputFieldFocusNode = new FocusNode();

  FocusNode stockInwardItemQtyTextFormFieldFocusNode = new FocusNode();
  FocusNode stockInwardItemQtyTextInputFieldFocusNode = new FocusNode();

  FocusNode supplierInvoiceDateTextFormFieldFocusNode = new FocusNode();
  FocusNode supplierInvoiceDateInputFieldFocusNode = new FocusNode();

  FocusNode supplierInvoiceAmountButtonFocusNode = new FocusNode();
  GlobalKey _supplierInvoiceAmountButtonContainerKey = GlobalKey();

  FocusNode stockInwardAmountButtonFocusNode = new FocusNode();
  GlobalKey _stockInwardAmountButtonContainerKey = GlobalKey();

  FocusNode stockInwardProductCountButtonFocusNode = new FocusNode();
  GlobalKey _stockInwardProductCountContainerKey = GlobalKey();

  FocusNode stockInwardItemQtyButtonFocusNode = new FocusNode();
  GlobalKey _stockInwardItemQtyButtonContainerKey = GlobalKey();

  GlobalKey _stockInwardDateContainerKey = GlobalKey();
  GlobalKey _supplierInvoiceDateContainerKey = GlobalKey();
  GlobalKey _supplierNameButtonContainerKey = GlobalKey();
  GlobalKey _supplierInvoiceIdContainerKey = GlobalKey();
  GlobalKey _confirmGRNDetailsContainerKey = GlobalKey();


  FocusNode stockInwardDateButtonFocusNode = new FocusNode();
  FocusNode supplierInvoiceDateButtonFocusNode = new FocusNode();
  FocusNode supplierNameButtonFocusNode = new FocusNode();
  FocusNode supplierInvoiceIdButtonFocusNode = new FocusNode();
  FocusNode stockInwardQtyFocusNode = new FocusNode();
  FocusNode confirmGRNDetailsButtonFocusNode = new FocusNode();
  FocusNode requestLandingPriceButtonFocusNode = new FocusNode();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    supplierInvoiceIdTextController.text = grnSupplierInvoiceId;
    supplierNameTextController.text =  grnSupplierName;
    supplierInvoiceAmountTextController.text = grnSupplierInvoiceAmount.toString();
    stockInwardAmountTextController.text = grnStockInwardAmount.toString();
    stockInwardProductCountTextController.text = grnStockInwardProductCount.toString();
    stockInwardItemQtyTextController.text = grnStockInwardItemQty.toString();


    // focusGRNSupplierInvoiceIdNode = true;
    // focusGRNSupplierInvoiceAmountNode = false;
    // focusGRNStockInwardAmountNode = false;
    // focusGRNStockInwardProductCountNode = false;
    // focusGRNStockInwardItemQtyNode = false;
    // focusGRNSupplierNameButtonNode = false;
    // focusGRNSupplierInvoiceDateButtonNode = false;
    // focusGRNStockInwardDateButtonNode = false;
    // focusConfirmGRNDetailsButtonNode = false;

    print('focusGRNSupplierNameButtonNode:' + focusGRNSupplierNameButtonNode.toString());
    print('focusGRNSupplierInvoiceIdNode:' + focusGRNSupplierInvoiceIdButtonNode.toString());
    print('focusGRNSupplierInvoiceAmountNode:' + focusGRNSupplierInvoiceAmountButtonNode.toString());
    print('focusGRNStockInwardAmountNode:' + focusGRNStockInwardAmountButtonNode.toString());
    print('focusGRNStockInwardProductCountNode:' + focusGRNStockInwardProductCountButtonNode.toString());
    print('focusGRNStockInwardItemQtyNode:' + focusGRNStockInwardItemQtyButtonNode.toString());
    print('focusGRNSupplierInvoiceDateButtonNode:' + focusGRNSupplierInvoiceDateButtonNode.toString());
    print('focusGRNStockInwardDateButtonNode:' + focusGRNStockInwardDateButtonNode.toString());
    print('focusConfirmGRNDetailsButtonNode:' + focusConfirmGRNDetailsButtonNode.toString());

    // if(focusProductPriceButton) {
    //   WidgetsBinding.instance?.addPostFrameCallback((_) {
    //     // do something
    //     print("Build Completed");
    //     FocusScope.of(context).requestFocus(supplierInvoiceIdButtonFocusNode);
    //   });
    // }


    supplierInvoiceIdTextInputFieldFocusNode.addListener(() {
      if(supplierInvoiceIdTextInputFieldFocusNode.hasFocus) {
        supplierInvoiceIdTextController.selection = TextSelection(baseOffset: 0, extentOffset: supplierInvoiceIdTextController.text.length);
      }
    });

    supplierInvoiceAmountTextInputFieldFocusNode.addListener(() {
      if(supplierInvoiceAmountTextInputFieldFocusNode.hasFocus) {
        supplierInvoiceAmountTextController.selection = TextSelection(baseOffset: 0, extentOffset: supplierInvoiceAmountTextController.text.length);
      }
    });

    stockInwardAmountTextInputFieldFocusNode.addListener(() {
      if(stockInwardAmountTextInputFieldFocusNode.hasFocus) {
        stockInwardAmountTextController.selection = TextSelection(baseOffset: 0, extentOffset: stockInwardAmountTextController.text.length);
      }
    });

    stockInwardProductCountTextInputFieldFocusNode.addListener(() {
      if(stockInwardProductCountTextInputFieldFocusNode.hasFocus) {
        stockInwardProductCountTextController.selection = TextSelection(baseOffset: 0, extentOffset: stockInwardProductCountTextController.text.length);
      }
    });

    stockInwardItemQtyTextInputFieldFocusNode.addListener(() {
      if(stockInwardItemQtyTextInputFieldFocusNode.hasFocus) {
        stockInwardItemQtyTextController.selection = TextSelection(baseOffset: 0, extentOffset: stockInwardItemQtyTextController.text.length);
      }
    });

    if(focusGRNSupplierInvoiceIdButtonNode) {
      WidgetsBinding.instance?.addPostFrameCallback((_) {
        // do something
        print("Build Completed");
        FocusScope.of(context).requestFocus(supplierInvoiceIdButtonFocusNode);
      });
    }
    if(focusGRNSupplierNameButtonNode) {
      WidgetsBinding.instance?.addPostFrameCallback((_) {
        // do something
        print("Build Completed");
        FocusScope.of(context).requestFocus(supplierNameButtonFocusNode);
      });
    }
    if(focusGRNSupplierInvoiceAmountButtonNode) {
      WidgetsBinding.instance?.addPostFrameCallback((_) {
        // do something
        print("Build Completed");
        FocusScope.of(context).requestFocus(supplierInvoiceAmountButtonFocusNode);
      });
    }
    if(focusGRNStockInwardAmountButtonNode) {
      WidgetsBinding.instance?.addPostFrameCallback((_) {
        // do something
        print("Build Completed");
        FocusScope.of(context).requestFocus(stockInwardAmountButtonFocusNode);
      });
    }
    if(focusGRNStockInwardProductCountButtonNode) {
      WidgetsBinding.instance?.addPostFrameCallback((_) {
        // do something
        print("Build Completed");
        FocusScope.of(context).requestFocus(
            stockInwardProductCountButtonFocusNode);
      });
    }
    if(focusGRNStockInwardItemQtyButtonNode) {
      WidgetsBinding.instance?.addPostFrameCallback((_) {
        // do something
        print("Build Completed");
        FocusScope.of(context).requestFocus(stockInwardItemQtyButtonFocusNode);
      });
    }

    if(focusGRNSupplierInvoiceDateButtonNode) {
      WidgetsBinding.instance?.addPostFrameCallback((_) {
        // do something
        print("Build Completed");
        FocusScope.of(context).requestFocus(supplierInvoiceDateButtonFocusNode);
      });
    }

    if(focusGRNStockInwardDateButtonNode) {
      WidgetsBinding.instance?.addPostFrameCallback((_) {
        // do something
        print("Build Completed");
        FocusScope.of(context).requestFocus(stockInwardDateButtonFocusNode);
      });
    }

      if(focusConfirmGRNDetailsButtonNode) {
        WidgetsBinding.instance?.addPostFrameCallback((_) {
          // do something
          print("Build Completed");
          FocusScope.of(context).requestFocus(confirmGRNDetailsButtonFocusNode);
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

                  if (supplierNameButtonFocusNode.hasFocus) {
                    print(
                        'ShowProductOptions -> supplierNameButtonFocusNode.hasFocus - > ' +
                            supplierNameButtonFocusNode.hasFocus.toString());
                    print(
                        'Switching Focus To: supplierInvoiceIdButtonFocusNode');

                    focusGRNSupplierInvoiceIdButtonNode = true;
                    focusGRNSupplierInvoiceAmountButtonNode = false;
                    focusGRNStockInwardAmountButtonNode = false;
                    focusGRNStockInwardProductCountButtonNode = false;
                    focusGRNStockInwardItemQtyButtonNode = false;
                    focusGRNSupplierNameButtonNode = false;
                    focusGRNSupplierInvoiceDateButtonNode = false;
                    focusGRNStockInwardDateButtonNode = false;
                    focusConfirmGRNDetailsButtonNode = false;

                    FocusScope.of(context).requestFocus(
                        supplierInvoiceIdButtonFocusNode);
                    setState(() {

                    });
                  }



                  if (supplierInvoiceIdButtonFocusNode.hasFocus) {
                    print(
                        'ShowProductOptions -> supplierInvoiceIdButtonFocusNode.hasFocus - > ' +
                            supplierInvoiceIdButtonFocusNode.hasFocus.toString());
                    print(
                        'Switching Focus To: supplierInvoiceAmountButtonFocusNode');

                    focusGRNSupplierInvoiceIdButtonNode = false;
                    focusGRNSupplierInvoiceAmountButtonNode = true;
                    focusGRNStockInwardAmountButtonNode = false;
                    focusGRNStockInwardProductCountButtonNode = false;
                    focusGRNStockInwardItemQtyButtonNode = false;
                    focusGRNSupplierNameButtonNode = false;
                    focusGRNSupplierInvoiceDateButtonNode = false;
                    focusGRNStockInwardDateButtonNode = false;
                    focusConfirmGRNDetailsButtonNode = false;

                    FocusScope.of(context).requestFocus(
                        supplierInvoiceAmountButtonFocusNode);
                    setState(() {

                    });
                  }


                  if (supplierInvoiceAmountButtonFocusNode.hasFocus) {
                    print(
                        'ShowProductOptions -> supplierInvoiceAmountButtonFocusNode.hasFocus - > ' +
                            supplierInvoiceAmountButtonFocusNode
                                .hasFocus.toString());
                    print(
                        'Switching Focus To: stockInwardAmountButtonFocusNode');

                    focusGRNSupplierInvoiceIdButtonNode = true;
                    focusGRNSupplierInvoiceAmountButtonNode = false;
                    focusGRNStockInwardAmountButtonNode = false;
                    focusGRNStockInwardProductCountButtonNode = false;
                    focusGRNStockInwardItemQtyButtonNode = false;
                    focusGRNSupplierNameButtonNode = false;
                    focusGRNSupplierInvoiceDateButtonNode = false;
                    focusGRNStockInwardDateButtonNode = false;
                    focusConfirmGRNDetailsButtonNode = false;

                    FocusScope.of(context).requestFocus(
                        stockInwardAmountButtonFocusNode);
                    setState(() {

                    });
                  }

                  if (stockInwardAmountButtonFocusNode.hasFocus) {
                    print(
                        'ShowProductOptions -> stockInwardAmountButtonFocusNode.hasFocus - > ' +
                            stockInwardAmountButtonFocusNode.hasFocus
                                .toString());
                    print(
                        'Switching Focus To: stockInwardProductCountButtonFocusNode');

                    focusGRNSupplierInvoiceIdButtonNode = false;
                    focusGRNSupplierInvoiceAmountButtonNode = false;
                    focusGRNStockInwardAmountButtonNode = false;
                    focusGRNStockInwardProductCountButtonNode = true;
                    focusGRNStockInwardItemQtyButtonNode = false;
                    focusGRNSupplierNameButtonNode = false;
                    focusGRNSupplierInvoiceDateButtonNode = false;
                    focusGRNStockInwardDateButtonNode = false;
                    focusConfirmGRNDetailsButtonNode = false;

                    FocusScope.of(context).requestFocus(
                        stockInwardProductCountButtonFocusNode);
                    setState(() {

                    });
                  }
                  if (stockInwardProductCountButtonFocusNode.hasFocus) {
                    print(
                        'ShowProductOptions -> stockInwardProductCountButtonFocusNode.hasFocus - > ' +
                            stockInwardProductCountButtonFocusNode
                                .hasFocus.toString());
                    print(
                        'Switching Focus To: stockInwardItemQtyButtonFocusNode');

                    focusGRNSupplierInvoiceIdButtonNode = false;
                    focusGRNSupplierInvoiceAmountButtonNode = false;
                    focusGRNStockInwardAmountButtonNode = false;
                    focusGRNStockInwardProductCountButtonNode = false;
                    focusGRNStockInwardItemQtyButtonNode = true;
                    focusGRNSupplierNameButtonNode = false;
                    focusGRNSupplierInvoiceDateButtonNode = false;
                    focusGRNStockInwardDateButtonNode = false;
                    focusConfirmGRNDetailsButtonNode = false;

                    FocusScope.of(context).requestFocus(
                        stockInwardItemQtyButtonFocusNode);
                    setState(() {

                    });
                  }
                  if (stockInwardItemQtyButtonFocusNode.hasFocus) {
                    print(
                        'ShowProductOptions -> stockInwardItemQtyButtonFocusNode.hasFocus - > ' +
                            stockInwardItemQtyButtonFocusNode.hasFocus
                                .toString());
                    print('Switching Focus To: supplierInvoice');

                    focusGRNSupplierInvoiceIdButtonNode = false;
                    focusGRNSupplierInvoiceAmountButtonNode = false;
                    focusGRNStockInwardAmountButtonNode = false;
                    focusGRNStockInwardProductCountButtonNode = false;
                    focusGRNStockInwardItemQtyButtonNode = false;
                    focusGRNSupplierNameButtonNode = false;
                    focusGRNSupplierInvoiceDateButtonNode = true;
                    focusGRNStockInwardDateButtonNode = false;
                    focusConfirmGRNDetailsButtonNode = false;

                    FocusScope.of(context).requestFocus(
                        supplierInvoiceDateButtonFocusNode);
                    setState(() {

                    });
                  }
                  if (supplierInvoiceDateButtonFocusNode.hasFocus) {
                    print(
                        'ShowProductOptions -> supplierInvoiceDateButtonFocusNode.hasFocus - > ' +
                            supplierInvoiceDateButtonFocusNode.hasFocus.toString());
                    print(
                        'Switching Focus To: stockInwardDateButtonFocusNode');
                    focusGRNSupplierInvoiceIdButtonNode = false;
                    focusGRNSupplierInvoiceAmountButtonNode = false;
                    focusGRNStockInwardAmountButtonNode = false;
                    focusGRNStockInwardProductCountButtonNode = false;
                    focusGRNStockInwardItemQtyButtonNode = false;
                    focusGRNSupplierNameButtonNode = false;
                    focusGRNSupplierInvoiceDateButtonNode = false;
                    focusGRNStockInwardDateButtonNode = true;
                    focusConfirmGRNDetailsButtonNode = false;

                    FocusScope.of(context).requestFocus(
                        stockInwardDateButtonFocusNode);
                    setState(() {

                    });
                  }
                  if (stockInwardDateButtonFocusNode.hasFocus) {
                    print(
                        'ShowProductOptions -> stockInwardDateButtonFocusNode.hasFocus - > ' +
                            stockInwardDateButtonFocusNode.hasFocus
                                .toString());
                    print('Switching Focus To: confirmGRNDetailsButtonFocusNode');

                    focusGRNSupplierInvoiceIdButtonNode = false;
                    focusGRNSupplierInvoiceAmountButtonNode = false;
                    focusGRNStockInwardAmountButtonNode = false;
                    focusGRNStockInwardProductCountButtonNode = false;
                    focusGRNStockInwardItemQtyButtonNode = false;
                    focusGRNSupplierNameButtonNode = false;
                    focusGRNSupplierInvoiceDateButtonNode = false;
                    focusGRNStockInwardDateButtonNode = false;
                    focusConfirmGRNDetailsButtonNode = true;

                    FocusScope.of(context).requestFocus(
                        confirmGRNDetailsButtonFocusNode);
                    setState(() {

                    });
                  }

                  if (confirmGRNDetailsButtonFocusNode.hasFocus) {
                    print(
                        'ShowProductOptions -> confirmGRNDetailsButtonFocusNode.hasFocus - > ' +
                            confirmGRNDetailsButtonFocusNode.hasFocus
                                .toString());
                    print(
                        'Switching Focus To: supplierNameButtonFocusNode');

                    focusGRNSupplierInvoiceIdButtonNode = false;
                    focusGRNSupplierInvoiceAmountButtonNode = false;
                    focusGRNStockInwardAmountButtonNode = false;
                    focusGRNStockInwardProductCountButtonNode = false;
                    focusGRNStockInwardItemQtyButtonNode = false;
                    focusGRNSupplierNameButtonNode = true;
                    focusGRNSupplierInvoiceDateButtonNode = false;
                    focusGRNStockInwardDateButtonNode = false;
                    focusConfirmGRNDetailsButtonNode = false;

                    FocusScope.of(context).requestFocus(
                        supplierNameButtonFocusNode);
                    setState(() {

                    });
                  }


                  print('FocusScope -> Focus ->arrowDown:Handled');
                  return KeyEventResult.handled;
                }
                if (event.isKeyPressed(LogicalKeyboardKey.arrowUp)) {
                  print('FocusScope:Arrow Key Down Pressed.');

                  if (supplierNameButtonFocusNode.hasFocus) {
                    print(
                        'ShowProductOptions -> supplierNameButtonFocusNode.hasFocus - > ' +
                            supplierNameButtonFocusNode.hasFocus.toString());
                    print(
                        'Switching Focus To: confirmGRNDetailsButtonFocusNode');

                    focusGRNSupplierInvoiceIdButtonNode = false;
                    focusGRNSupplierInvoiceAmountButtonNode = false;
                    focusGRNStockInwardAmountButtonNode = false;
                    focusGRNStockInwardProductCountButtonNode = false;
                    focusGRNStockInwardItemQtyButtonNode = false;
                    focusGRNSupplierNameButtonNode = false;
                    focusGRNSupplierInvoiceDateButtonNode = false;
                    focusGRNStockInwardDateButtonNode = false;
                    focusConfirmGRNDetailsButtonNode = true;

                    FocusScope.of(context).requestFocus(
                        confirmGRNDetailsButtonFocusNode);
                    setState(() {

                    });
                  }

                  if (supplierInvoiceIdButtonFocusNode.hasFocus) {
                    print(
                        'ShowProductOptions -> supplierInvoiceIdButtonFocusNode.hasFocus - > ' +
                            supplierInvoiceIdButtonFocusNode.hasFocus
                                .toString());
                    print(
                        'Switching Focus To: supplierNameButtonFocusNode');

                    focusGRNSupplierInvoiceIdButtonNode = false;
                    focusGRNSupplierInvoiceAmountButtonNode = false;
                    focusGRNStockInwardAmountButtonNode = false;
                    focusGRNStockInwardProductCountButtonNode = false;
                    focusGRNStockInwardItemQtyButtonNode = false;
                    focusGRNSupplierNameButtonNode = true;
                    focusGRNSupplierInvoiceDateButtonNode = false;
                    focusGRNStockInwardDateButtonNode = false;
                    focusConfirmGRNDetailsButtonNode = false;

                    FocusScope.of(context).requestFocus(
                        supplierNameButtonFocusNode);
                    setState(() {

                    });
                  }


                  if (supplierInvoiceAmountButtonFocusNode.hasFocus) {
                    print(
                        'ShowProductOptions -> supplierInvoiceAmountTextInputFieldFocusNode.hasFocus - > ' +
                            supplierInvoiceAmountButtonFocusNode
                                .hasFocus.toString());
                    print(
                        'Switching Focus To: supplierInvoiceIdButtonFocusNode');

                    focusGRNSupplierInvoiceIdButtonNode = true;
                    focusGRNSupplierInvoiceAmountButtonNode = false;
                    focusGRNStockInwardAmountButtonNode = false;
                    focusGRNStockInwardProductCountButtonNode = false;
                    focusGRNStockInwardItemQtyButtonNode = false;
                    focusGRNSupplierNameButtonNode = false;
                    focusGRNSupplierInvoiceDateButtonNode = false;
                    focusGRNStockInwardDateButtonNode = false;
                    focusConfirmGRNDetailsButtonNode = false;

                    FocusScope.of(context).requestFocus(
                        supplierInvoiceIdButtonFocusNode);
                    setState(() {

                    });
                  }

                  if (stockInwardAmountButtonFocusNode.hasFocus) {
                    print(
                        'ShowProductOptions -> stockInwardAmountButtonFocusNode.hasFocus - > ' +
                            stockInwardAmountButtonFocusNode.hasFocus
                                .toString());
                    print(
                        'Switching Focus To: supplierInvoiceAmountButtonFocusNode');

                    focusGRNSupplierInvoiceIdButtonNode = false;
                    focusGRNSupplierInvoiceAmountButtonNode = true;
                    focusGRNStockInwardAmountButtonNode = false;
                    focusGRNStockInwardProductCountButtonNode = false;
                    focusGRNStockInwardItemQtyButtonNode = false;
                    focusGRNSupplierNameButtonNode = false;
                    focusGRNSupplierInvoiceDateButtonNode = false;
                    focusGRNStockInwardDateButtonNode = false;
                    focusConfirmGRNDetailsButtonNode = false;

                    FocusScope.of(context).requestFocus(
                        supplierInvoiceAmountButtonFocusNode);
                    setState(() {

                    });
                  }
                  if (stockInwardProductCountButtonFocusNode.hasFocus) {
                    print(
                        'ShowProductOptions -> stockInwardProductCountButtonFocusNode.hasFocus - > ' +
                            stockInwardProductCountButtonFocusNode
                                .hasFocus.toString());
                    print(
                        'Switching Focus To: stockInwardAmountButtonFocusNode');

                    focusGRNSupplierInvoiceIdButtonNode = false;
                    focusGRNSupplierInvoiceAmountButtonNode = false;
                    focusGRNStockInwardAmountButtonNode = true;
                    focusGRNStockInwardProductCountButtonNode = false;
                    focusGRNStockInwardItemQtyButtonNode = false;
                    focusGRNSupplierNameButtonNode = false;
                    focusGRNSupplierInvoiceDateButtonNode = false;
                    focusGRNStockInwardDateButtonNode = false;
                    focusConfirmGRNDetailsButtonNode = false;

                    FocusScope.of(context).requestFocus(
                        stockInwardAmountButtonFocusNode);
                    setState(() {

                    });
                  }
                  if (stockInwardItemQtyButtonFocusNode.hasFocus) {
                    print(
                        'ShowProductOptions -> stockInwardItemQtyButtonFocusNode.hasFocus - > ' +
                            stockInwardItemQtyButtonFocusNode.hasFocus
                                .toString());
                    print(
                        'Switching Focus To: stockInwardProductCountButtonFocusNode');

                    focusGRNSupplierInvoiceIdButtonNode = false;
                    focusGRNSupplierInvoiceAmountButtonNode = false;
                    focusGRNStockInwardAmountButtonNode = false;
                    focusGRNStockInwardProductCountButtonNode = true;
                    focusGRNStockInwardItemQtyButtonNode = false;
                    focusGRNSupplierNameButtonNode = false;
                    focusGRNSupplierInvoiceDateButtonNode = false;
                    focusGRNStockInwardDateButtonNode = false;
                    focusConfirmGRNDetailsButtonNode = false;



                    FocusScope.of(context).requestFocus(
                        stockInwardProductCountButtonFocusNode);
                    setState(() {

                    });
                  }

                  if (supplierInvoiceDateButtonFocusNode.hasFocus) {
                    print(
                        'ShowProductOptions -> supplierInvoiceDateButtonFocusNode.hasFocus - > ' +
                            supplierInvoiceDateButtonFocusNode.hasFocus
                                .toString());
                    print('Switching Focus To: stockInwardItemQtyButtonFocusNode');

                    focusGRNSupplierInvoiceIdButtonNode = false;
                    focusGRNSupplierInvoiceAmountButtonNode = false;
                    focusGRNStockInwardAmountButtonNode = false;
                    focusGRNStockInwardProductCountButtonNode = false;
                    focusGRNStockInwardItemQtyButtonNode = true;
                    focusGRNSupplierNameButtonNode = false;
                    focusGRNSupplierInvoiceDateButtonNode = false;
                    focusGRNStockInwardDateButtonNode = false;
                    focusConfirmGRNDetailsButtonNode = false;

                    FocusScope.of(context).requestFocus(
                        stockInwardItemQtyButtonFocusNode);
                    setState(() {

                    });
                  }

                  if (stockInwardDateButtonFocusNode.hasFocus) {
                    print(
                        'ShowProductOptions -> stockInwardDateButtonFocusNode.hasFocus - > ' +
                            stockInwardDateButtonFocusNode.hasFocus.toString());
                    print(
                        'Switching Focus To: supplierInvoiceDateButtonFocusNode');

                    focusGRNSupplierInvoiceIdButtonNode = false;
                    focusGRNSupplierInvoiceAmountButtonNode = false;
                    focusGRNStockInwardAmountButtonNode = false;
                    focusGRNStockInwardProductCountButtonNode = false;
                    focusGRNStockInwardItemQtyButtonNode = false;
                    focusGRNSupplierNameButtonNode = false;
                    focusGRNSupplierInvoiceDateButtonNode = false;
                    focusGRNStockInwardDateButtonNode = true;
                    focusConfirmGRNDetailsButtonNode = false;

                    FocusScope.of(context).requestFocus(
                        supplierInvoiceDateButtonFocusNode);
                    setState(() {

                    });
                  }
                  if (confirmGRNDetailsButtonFocusNode.hasFocus) {
                    print(
                        'ShowProductOptions -> confirmGRNDetailsButtonFocusNode.hasFocus - > ' +
                            confirmGRNDetailsButtonFocusNode.hasFocus
                                .toString());
                    print('Switching Focus To: stockInwardDateButtonFocusNode');

                    focusGRNSupplierInvoiceIdButtonNode = false;
                    focusGRNSupplierInvoiceAmountButtonNode = false;
                    focusGRNStockInwardAmountButtonNode = false;
                    focusGRNStockInwardProductCountButtonNode = false;
                    focusGRNStockInwardItemQtyButtonNode = false;
                    focusGRNSupplierNameButtonNode = false;
                    focusGRNSupplierInvoiceDateButtonNode = false;
                    focusGRNStockInwardDateButtonNode = true;
                    focusConfirmGRNDetailsButtonNode = false;


                    FocusScope.of(context).requestFocus(
                        stockInwardDateButtonFocusNode);
                    setState(() {

                    });
                  }


                  print('FocusScope -> Focus ->arrowDown:Handled');
                  return KeyEventResult.handled;
                }
                // if (event.isKeyPressed(LogicalKeyboardKey.arrowUp)) {
                //   print('FocusScope:Arrow Key UP Pressed.');
                //   if (getImageButtonFocusNode.hasFocus) {
                //     print(
                //         'ShowProductOptions -> getImageButtonFocusNode.hasFocus - > ' +
                //             getBarCodeButtonFocusNode.hasFocus.toString());
                //     print('Switching Focus To: stockInwardButtonFocusNode');
                //     FocusScope.of(context).requestFocus(addProductButtonFocusNode);
                //     setState(() {
                //
                //     });
                //   }
                //
                //   if (getBarCodeButtonFocusNode.hasFocus) {
                //     print(
                //         'ShowProductOptions -> getBarCodeButtonFocusNode.hasFocus - > ' +
                //             getBarCodeButtonFocusNode.hasFocus.toString());
                //     print('Switching Focus To: stockInwardButtonFocusNode');
                //     FocusScope.of(context).requestFocus(getImageButtonFocusNode);
                //     setState(() {
                //
                //     });
                //   }
                //   if (getNameButtonFocusNode.hasFocus) {
                //     print(
                //         'ShowProductOptions -> getNameButtonFocusNode.hasFocus - > ' +
                //             getNameButtonFocusNode.hasFocus.toString());
                //     print('Switching Focus To: changeNameButtonFocusNode');
                //     FocusScope.of(context).requestFocus(getBarCodeButtonFocusNode);
                //     setState(() {
                //
                //     });
                //   }
                //   if (getPriceButtonFocusNode.hasFocus) {
                //     print(
                //         'ShowProductOptions -> getPriceButtonFocusNode.hasFocus - > ' +
                //             getPriceButtonFocusNode.hasFocus.toString());
                //     print('Switching Focus To: changePriceButtonFocusNode');
                //     FocusScope.of(context).requestFocus(getNameButtonFocusNode);
                //     setState(() {
                //
                //     });
                //   }
                //   if (getCategoryButtonFocusNode.hasFocus) {
                //     print(
                //         'ShowProductOptions -> changeImageButtonFocusNode.hasFocus - > ' +
                //             getCategoryButtonFocusNode.hasFocus.toString());
                //     print('Switching Focus To: createDuplicateButtonFocusNode');
                //     FocusScope.of(context).requestFocus(getPriceButtonFocusNode);
                //     setState(() {
                //
                //     });
                //   }
                //   if (getBrandButtonFocusNode.hasFocus) {
                //     print(
                //         'ShowProductOptions -> changeNameButtonFocusNode.hasFocus - > ' +
                //             getBrandButtonFocusNode.hasFocus.toString());
                //     print('Switching Focus To: changeImageButtonFocusNode');
                //     FocusScope.of(context).requestFocus(getCategoryButtonFocusNode);
                //     setState(() {
                //
                //     });
                //   }
                //   if (addProductButtonFocusNode.hasFocus) {
                //     print(
                //         'ShowProductOptions -> changeCategoryButtonFocusNode.hasFocus - > ' +
                //             addProductButtonFocusNode.hasFocus.toString());
                //     print('Switching Focus To: changeCategoryButtonFocusNode');
                //     FocusScope.of(context).requestFocus(getBrandButtonFocusNode);
                //     setState(() {
                //
                //     });
                //   }
                //
                //   print('FocusScope -> Focus ->arrowDown:Handled');
                //   return KeyEventResult.handled;
                // }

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
                  if(supplierInvoiceIdButtonFocusNode.hasFocus)
                    {
                      Navigator.of(context).pop(null);
                      Navigator.of(context).push<dynamic>(
                          MaterialPageRoute<dynamic>(
                              builder: (BuildContext context) {
                                return const AddGRNRequestSupplierInvoiceId();
                              }));

                    }
                  if(supplierInvoiceAmountButtonFocusNode.hasFocus)
                  {
                    Navigator.of(context).pop(null);
                    Navigator.of(context).push<dynamic>(
                        MaterialPageRoute<dynamic>(
                            builder: (BuildContext context) {
                              return const AddGRNRequestSupplierInvoiceAmount();
                            }));
                  }
                  if(stockInwardAmountButtonFocusNode.hasFocus)
                    {
                      Navigator.of(context).pop(null);
                      Navigator.of(context).push<dynamic>(
                          MaterialPageRoute<dynamic>(
                              builder: (BuildContext context) {
                                return const AddGRNRequestStockInwardAmount();
                              }));

                    }
                  if(stockInwardProductCountButtonFocusNode.hasFocus)
                  {
                    Navigator.of(context).pop(null);
                    Navigator.of(context).push<dynamic>(
                        MaterialPageRoute<dynamic>(
                            builder: (BuildContext context) {
                              return const AddGRNRequestInwardProductCount();
                            }));

                  }
                  if(stockInwardItemQtyButtonFocusNode.hasFocus)
                  {
                    Navigator.of(context).pop(null);
                    Navigator.of(context).push<dynamic>(
                        MaterialPageRoute<dynamic>(
                            builder: (BuildContext context) {
                              return const AddGRNRequestInwardItemQty();
                            }));

                  }
                  if (stockInwardDateButtonFocusNode.hasFocus) {
                    print(
                        'ShowProductOptions -> supplierInvoiceDateButtonFocusNode.hasFocus - > ' +
                            stockInwardDateButtonFocusNode.hasFocus.toString());
                    Navigator.of(context).pop(null);
                    Navigator.of(context).push<dynamic>(
                        MaterialPageRoute<dynamic>(
                            builder: (BuildContext context) {
                              return const RequestGRNStockInwardDateObject();
                            }));
                  }

                  if (supplierInvoiceDateButtonFocusNode.hasFocus) {
                    print(
                        'ShowProductOptions -> supplierInvoiceDateButtonFocusNode.hasFocus - > ' +
                            supplierInvoiceDateButtonFocusNode.hasFocus
                                .toString());
                    Navigator.of(context).pop(null);
                    Navigator.of(context).push<dynamic>(
                        MaterialPageRoute<dynamic>(
                            builder: (BuildContext context) {
                              return const RequestGRNSupplierInvoiceDateObject();
                            }));
                  }

                  if (supplierNameButtonFocusNode.hasFocus) {
                    print(
                        'ShowProductOptions -> supplierNameButtonFocusNode.hasFocus - > ' +
                            supplierNameButtonFocusNode.hasFocus.toString());
                    Navigator.of(context).pop();
                    Navigator.of(context).push<dynamic>(
                        MaterialPageRoute<dynamic>(
                            builder: (BuildContext context) {
                              return const AddGRNSelectSupplier();
                            }));
                  }

                  if(confirmGRNDetailsButtonFocusNode.hasFocus)
                    {
                      print(
                          'ShowProductOptions -> confirmGRNDetailsButtonFocusNode.hasFocus - > ' +
                              confirmGRNDetailsButtonFocusNode.hasFocus
                                  .toString());
                      String stockInwardGRNId = DateFormat(
                          'ddMMMyyyy-HHmmss')
                          .format(DateTime.now())
                          .toString().toUpperCase();

                      print('Supplier Name:' + grnSupplierName.toString().toUpperCase());
                      print('Supplier Invoice Id:' + grnSupplierInvoiceId.toString());
                      print('Supplier Invoice Date:' + grnSupplierInvoiceDate.toString());
                      print('Stock Inward Date:' + grnStockInwardDate.toString());
                      print('Stock Inward GRN Id:' + stockInwardGRNId.toString());
                      print('Stock Inward Amount:' + grnStockInwardAmount.toString());
                      print('Supplier Invoice Amount:' + grnSupplierInvoiceAmount.toString());
                      print('Stock Inward Product Count:' + grnStockInwardProductCount.toString());
                      print('Stock Inward Item Qty:' + grnStockInwardItemQty.toString());


                      FirebaseDatabase
                          .instance
                          .ref()
                          .child('stores')
                          .child('KIRANAWALA_STORE_11')
                          .child('invoiceIds')
                          .child(stockInwardGRNId)
                          .set({
                            'supplierName': grnSupplierName.toUpperCase(),
                            'supplierInvoiceId': grnSupplierInvoiceId.toString().toUpperCase(),
                            'supplierInvoiceDate': grnSupplierInvoiceDate.toString().toUpperCase(),
                            'supplierInvoiceAmount':grnSupplierInvoiceAmount,
                            'stockInwardGRNId': stockInwardGRNId.toString().toUpperCase(),
                            'stockInwardDate':grnStockInwardDate.toString().toUpperCase(),
                            'stockInwardAmount':grnStockInwardAmount,
                            'stockInwardProductCount':grnStockInwardProductCount,
                            'stockInwardItemQty':grnStockInwardItemQty,
                            'microSecondsSinceEpoch': DateTime
                                .now()
                                .microsecondsSinceEpoch
                      }).then((value) {

                        print('Supplier Invoice Id uploaded successfully');
                        Navigator.of(context).pop(null);
                        Navigator.of(context).push<dynamic>(MaterialPageRoute<dynamic>(builder:(BuildContext context){
                          return ShowGRNUploadStatus();
                        }));
                      });
                    }
                }
                return KeyEventResult.ignored;
                  // if (getPriceButtonFocusNode.hasFocus) {
                  //   print(
                  //       'ShowProductOptions -> getPriceButtonFocusNode.hasFocus - > ' +
                  //           getPriceButtonFocusNode.hasFocus.toString());
                  //   Navigator.of(context).pop(null);
                  //   Navigator.of(context).push<dynamic>(
                  //       MaterialPageRoute<dynamic>(
                  //           builder: (BuildContext context) {
                  //             return const AddProductRequestPrice();
                  //           }));
                  // }
                  // if (getCategoryButtonFocusNode.hasFocus) {
                  //   print(
                  //       'ShowProductOptions -> getCategoryButtonFocusNode.hasFocus - > ' +
                  //           getCategoryButtonFocusNode.hasFocus.toString());
                  //   Navigator.of(context).pop(null);
                  //   Navigator.of(context).push<dynamic>(
                  //       MaterialPageRoute<dynamic>(
                  //           builder: (BuildContext context) {
                  //             return const AddProductSelectProductCategory();
                  //           }));
                  // }
                  // if (getBrandButtonFocusNode.hasFocus) {
                  //   print(
                  //       'ShowProductOptions -> getBrandButtonFocusNode.hasFocus - > ' +
                  //           getBrandButtonFocusNode.hasFocus.toString());
                  //
                  //   Navigator.of(context).pop(null);
                  //   Navigator.of(context).push<dynamic>(
                  //       MaterialPageRoute<dynamic>(
                  //           builder: (BuildContext context) {
                  //             return const AddProductSelectProductBrand();
                  //           }));
                  //
                  //   // Navigator.of(context).push<dynamic>(
                  //   //     MaterialPageRoute<dynamic>(
                  //   //         builder:(BuildContext context){
                  //   //           return AddProductSelectProductBrand();
                  //   //         }
                  //   //     )
                  //   // );
                  // }
                  // if (getImageButtonFocusNode.hasFocus) {
                  //   print(
                  //       'ShowProductOptions -> getImageButtonFocusNode.hasFocus - > ' +
                  //           getImageButtonFocusNode.hasFocus.toString());
                  //   print('Switching Focus To: getImageButtonFocusNode');
                  //   Navigator.of(context).push<dynamic>(
                  //       MaterialPageRoute<dynamic>(
                  //           builder: (BuildContext context) {
                  //             return AddProductWithBarcodeUploadImage();
                  //           }
                  //       )
                  //   );
                  // }
                  // if (addProductButtonFocusNode.hasFocus) {
                  //   print(
                  //       'ShowProductOptions -> addProductButtonFocusNode.hasFocus - > ' +
                  //           addProductButtonFocusNode.hasFocus.toString());
                  //   print('Switching Focus To: changeCategoryButtonFocusNode');
                  //   // Navigator.of(context).push<dynamic>(
                  //   //     MaterialPageRoute<dynamic>(
                  //   //         builder:(BuildContext context){
                  //   //           return AddProductWithBarcodeAdding();
                  //   //         }
                  //   //     )
                  //   // );
                  //
                  //   if (kDebugMode) {
                  //     print(nextProductCode.toString());
                  //     print(nextBarCode.toString());
                  //     print(newProductName);
                  //     print(newProductPrice);
                  //     print(newProductCategory);
                  //     print(newProductBrand);
                  //     print(newProductImageURL);
                  //   }
                  //
                  //   if (nextBarCode != 'GET BARCODE' &&
                  //       nextBarCode != '' &&
                  //       newProductName != '' &&
                  //       newProductPrice != '') {
                  //     if (newProductPrice > 0) {
                  //       if (kDebugMode) {
                  //         print(nextProductCode.toString());
                  //         print(nextBarCode.toString());
                  //         print(newProductName);
                  //         print(newProductPrice);
                  //         print(newProductCategory);
                  //         print(newProductBrand);
                  //         print(newProductImageURL);
                  //       }
                  //       // FirebaseFirestore.instance.collection('stores').doc('KIRANAWALA_STORE_11')
                  //       //     .collection('PRODUCTS').doc(nextProductCode.toString())
                  //       //     .set(<String, dynamic>{
                  //       //   'name': newProductName,
                  //       //   'price': num.parse(newProductPrice.toString()),
                  //       //   'barcode': nextBarCode.toString(),
                  //       //   'productcode': nextProductCode,
                  //       //   'category': selectedCategoryName.toUpperCase(),
                  //       //   'brand': selectedBrandName.toUpperCase(),
                  //       //   'imageurl': newProductImageURL,
                  //       // });
                  //       FirebaseDatabase.instance
                  //           .ref()
                  //           .child('stores')
                  //           .child('KIRANAWALA_STORE_11')
                  //           .child('products')
                  //           .child(nextProductCode.toString())
                  //           .update(<String, dynamic>
                  //       {
                  //         'barcode': nextBarCode,
                  //         'productcode': nextProductCode,
                  //         'title': newProductName.toUpperCase(),
                  //         'price': num.parse(newProductPrice.toString()),
                  //         'category': newProductCategory,
                  //         'brand': newProductBrand,
                  //         'imageurl': newProductImageURL,
                  //         'stockposition': 0,
                  //         'productStatus': 'ACTIVE',
                  //         'creationTimeStamp': DateFormat('yyyy-mm-dd HHmmss.SSS').format(
                  //             DateTime.now()).toString(),
                  //         'parentStore': 'KIRANAWALA_STORE_11',
                  //         'milliSecondsSinceEpoch': DateTime
                  //             .now()
                  //             .millisecondsSinceEpoch / 1000
                  //       }).then((value) {
                  //         if (kDebugMode) {
                  //           print('Product Added Successfully.');
                  //         }
                  //         imProductBasicDetails l_imProductBasicDetails = imProductBasicDetails(
                  //             newProductName.toUpperCase(),
                  //             num.parse(newProductPrice.toString()),
                  //             nextProductCode,
                  //             nextBarCode.toString(),
                  //             newProductImageURL,
                  //             newProductCategory,
                  //             newProductBrand,
                  //             'ACTIVE',
                  //             'KIRANAWALA_STORE_11',
                  //             DateFormat('dd-MMM-yyyy HH:mm:ss.SSS')
                  //                 .format(DateTime.now())
                  //                 .toString().toUpperCase(),
                  //             'N/A',
                  //             'N/A',
                  //             'N/A',
                  //             'N/A'
                  //         );
                  //         imBarCodeSearchResultsMap[nextProductCode] =
                  //             l_imProductBasicDetails;
                  //         imProductSearchResult = l_imProductBasicDetails;
                  //         imProductCodeToProductBasicDetailsMap[nextProductCode] = l_imProductBasicDetails;
                  //
                  //         String recentStockOutwardDate = 'N/A';
                  //         String recentStockOutwardTime = 'N/A';
                  //         String recentStockOutwardTimeStamp = 'N/A';
                  //         int recentStockOutwardTimeAsMilliSecondsSinceEpoch = 0;
                  //
                  //         num stockInwardTillDate = 0;
                  //         num stockOutwardTillDate = 0;
                  //         String recentStockInwardDate = 'N/A';
                  //         String recentStockInwardTime = 'N/A';
                  //         String recentStockPositionResetDate = 'N/A';
                  //         String recentStockPositionResetTime = 'N/A';
                  //         num recentStockInwardQty = 0;
                  //
                  //         stockPositionProductDetails l_stockPositionProductDetails = stockPositionProductDetails
                  //           (
                  //             newProductName.toUpperCase(),
                  //             newProductPrice,
                  //             nextProductCode,
                  //             nextBarCode,
                  //             newProductImageURL,
                  //             newProductCategory,
                  //             newProductBrand,
                  //             recentStockOutwardDate,
                  //             recentStockOutwardTime,
                  //             recentStockOutwardTimeStamp,
                  //             recentStockOutwardTimeAsMilliSecondsSinceEpoch,
                  //             stockInwardTillDate,
                  //             stockOutwardTillDate,
                  //             recentStockInwardDate,
                  //             recentStockInwardTime,
                  //             recentStockPositionResetDate,
                  //             recentStockPositionResetTime,
                  //             recentStockInwardQty
                  //         );
                  //         stockPositionBarCodeSearchResultsMap[int.parse(
                  //             nextProductCode.toString())] =
                  //             stockPositionProductDetails
                  //               (
                  //                 newProductName.toUpperCase(),
                  //                 newProductPrice,
                  //                 nextProductCode,
                  //                 nextBarCode,
                  //                 newProductImageURL,
                  //                 newProductCategory,
                  //                 newProductBrand,
                  //                 recentStockOutwardDate,
                  //                 recentStockOutwardTime,
                  //                 recentStockOutwardTimeStamp,
                  //                 recentStockOutwardTimeAsMilliSecondsSinceEpoch,
                  //                 stockInwardTillDate,
                  //                 stockOutwardTillDate,
                  //                 recentStockInwardDate,
                  //                 recentStockInwardTime,
                  //                 recentStockPositionResetDate,
                  //                 recentStockPositionResetTime,
                  //                 recentStockInwardQty
                  //             );
                  //
                  //
                  //         stockPositionBarCodeSearchResultsMap[int.parse(nextProductCode.toString())] = l_stockPositionProductDetails;
                  //         stockPositionBarCodeSearchResultsMap.forEach((key, value) {
                  //           stockPositionBarCodeSearchResultsList.add(value);
                  //         });
                  //
                  //         stockPositionProductSearchResult = l_stockPositionProductDetails;
                  //         print(stockPositionProductSearchResult);
                  //         print('Showing new Product:' + nextBarCode);
                  //
                  //         imProductFound = true;
                  //         Navigator.of(context).pop();
                  //         Navigator.of(context).push<dynamic>(
                  //             MaterialPageRoute<dynamic>(
                  //                 builder: (BuildContext context) {
                  //                   return ShowProductDetails();
                  //                 }
                  //             )
                  //         );
                  //
                  //       }).catchError((onError) {
                  //         print('Product Addition Failed. Please try again later');
                  //       });
                  //     }
                  //     else {
                  //       print('Invalid Price!!');
                  //     }
                  //   }
                  //   else {
                  //     print('Invalid Price/Name');
                  //   }
                  // }
                  // return KeyEventResult.handled;
                // },
                // }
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
                        focusNode:supplierNameButtonFocusNode,
                        onKey: null,
                        child: Container(
                          key:_supplierNameButtonContainerKey,
                          decoration: BoxDecoration(
                            shape: BoxShape.rectangle,
                            color: (supplierNameButtonFocusNode.hasFocus)?Colors.greenAccent:Colors.blueGrey,
                            border: Border.all(color:(supplierNameButtonFocusNode.hasFocus)?Colors.greenAccent:Colors.blueGrey),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                  child: ElevatedButton(
                                      style: ButtonStyle(
                                          backgroundColor: (supplierNameButtonFocusNode.hasFocus)?MaterialStatePropertyAll(Colors.greenAccent):MaterialStatePropertyAll(Colors.blueGrey)
                                      ),
                                      onPressed: () {
                                        Navigator.of(context).pop();
                                        Navigator.of(context).push<dynamic>(
                                            MaterialPageRoute<dynamic>(
                                                builder: (BuildContext context) {
                                                  return const AddGRNSelectSupplier();
                                                }));
                                      },
                                      child: Text(grnSupplierName.toString(),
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
                    child: Text('SUPPLIER INVOICE ID'),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: SizedBox(
                      width: MediaQuery.of(context).size.width,
                      child: RawKeyboardListener(
                        focusNode:supplierInvoiceIdButtonFocusNode,
                        onKey: null,
                        child: Container(
                          key:_supplierInvoiceIdContainerKey,
                          decoration: BoxDecoration(
                            shape: BoxShape.rectangle,
                            color: (supplierInvoiceIdButtonFocusNode.hasFocus)?Colors.greenAccent:Colors.blueGrey,
                            border: Border.all(color:(supplierInvoiceIdButtonFocusNode.hasFocus)?Colors.greenAccent:Colors.blueGrey),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                  child: ElevatedButton(
                                      style: ButtonStyle(
                                          backgroundColor: (supplierInvoiceIdButtonFocusNode.hasFocus)?MaterialStatePropertyAll(Colors.greenAccent):MaterialStatePropertyAll(Colors.blueGrey)
                                      ),
                                      onPressed: () {
                                        Navigator.of(context).pop();
                                        Navigator.of(context).push<dynamic>(
                                            MaterialPageRoute<dynamic>(
                                                builder: (BuildContext context) {
                                                  return const AddGRNRequestSupplierInvoiceId();
                                                }));
                                      },
                                      child: Text(grnSupplierInvoiceId.toString(),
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
                    child: Text('SUPPLIER INVOICE AMOUNT'),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: SizedBox(
                      width: MediaQuery.of(context).size.width,
                      child: RawKeyboardListener(
                        focusNode:supplierInvoiceAmountButtonFocusNode,
                        onKey: null,
                        child: Container(
                          key:_supplierInvoiceAmountButtonContainerKey,
                          decoration: BoxDecoration(
                            shape: BoxShape.rectangle,
                            color: (supplierInvoiceAmountButtonFocusNode.hasFocus)?Colors.greenAccent:Colors.blueGrey,
                            border: Border.all(color:(supplierInvoiceAmountButtonFocusNode.hasFocus)?Colors.greenAccent:Colors.blueGrey),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                  child: ElevatedButton(
                                      style: ButtonStyle(
                                          backgroundColor: (supplierInvoiceAmountButtonFocusNode.hasFocus)?MaterialStatePropertyAll(Colors.greenAccent):MaterialStatePropertyAll(Colors.blueGrey)
                                      ),
                                      onPressed: () {
                                        Navigator.of(context).pop();
                                        Navigator.of(context).push<dynamic>(
                                            MaterialPageRoute<dynamic>(
                                                builder: (BuildContext context) {
                                                  return const AddGRNRequestSupplierInvoiceAmount();
                                                }));
                                      },
                                      child: Text(grnSupplierInvoiceAmount.toString(),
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
                    child: Text('STOCK INWARD AMOUNT'),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: SizedBox(
                      width: MediaQuery.of(context).size.width,
                      child: RawKeyboardListener(
                        focusNode:stockInwardAmountButtonFocusNode,
                        onKey: null,
                        child: Container(
                          key:_stockInwardAmountButtonContainerKey,
                          decoration: BoxDecoration(
                            shape: BoxShape.rectangle,
                            color: (stockInwardAmountButtonFocusNode.hasFocus)?Colors.greenAccent:Colors.blueGrey,
                            border: Border.all(color:(stockInwardAmountButtonFocusNode.hasFocus)?Colors.greenAccent:Colors.blueGrey),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                  child: ElevatedButton(
                                      style: ButtonStyle(
                                          backgroundColor: (stockInwardAmountButtonFocusNode.hasFocus)?MaterialStatePropertyAll(Colors.greenAccent):MaterialStatePropertyAll(Colors.blueGrey)
                                      ),
                                      onPressed: () {
                                        Navigator.of(context).pop();
                                        Navigator.of(context).push<dynamic>(
                                            MaterialPageRoute<dynamic>(
                                                builder: (BuildContext context) {
                                                  return const AddGRNRequestStockInwardAmount();
                                                }));
                                      },
                                      child: Text(grnStockInwardAmount.toString(),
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
                    child: Text('INWARD PRODUCT COUNT'),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: SizedBox(
                      width: MediaQuery.of(context).size.width,
                      child: RawKeyboardListener(
                        focusNode:stockInwardProductCountButtonFocusNode,
                        onKey: null,
                        child: Container(
                          key:_stockInwardProductCountContainerKey,
                          decoration: BoxDecoration(
                            shape: BoxShape.rectangle,
                            color: (stockInwardProductCountButtonFocusNode.hasFocus)?Colors.greenAccent:Colors.blueGrey,
                            border: Border.all(color:(stockInwardProductCountButtonFocusNode.hasFocus)?Colors.greenAccent:Colors.blueGrey),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                  child: ElevatedButton(
                                      style: ButtonStyle(
                                          backgroundColor: (stockInwardProductCountButtonFocusNode.hasFocus)?MaterialStatePropertyAll(Colors.greenAccent):MaterialStatePropertyAll(Colors.blueGrey)
                                      ),
                                      onPressed: () {
                                        Navigator.of(context).pop();
                                        Navigator.of(context).push<dynamic>(
                                            MaterialPageRoute<dynamic>(
                                                builder: (BuildContext context) {
                                                  return const AddGRNRequestInwardProductCount();
                                                }));
                                      },
                                      child: Text(grnStockInwardProductCount.toString(),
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
                    child: Text('INWARD ITEM QTY'),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: SizedBox(
                      width: MediaQuery.of(context).size.width,
                      child: RawKeyboardListener(
                        focusNode:stockInwardItemQtyButtonFocusNode,
                        onKey: null,
                        child: Container(
                          key:_stockInwardItemQtyButtonContainerKey,
                          decoration: BoxDecoration(
                            shape: BoxShape.rectangle,
                            color: (stockInwardItemQtyButtonFocusNode.hasFocus)?Colors.greenAccent:Colors.blueGrey,
                            border: Border.all(color:(stockInwardItemQtyButtonFocusNode.hasFocus)?Colors.greenAccent:Colors.blueGrey),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                  child: ElevatedButton(
                                      style: ButtonStyle(
                                          backgroundColor: (stockInwardItemQtyButtonFocusNode.hasFocus)?MaterialStatePropertyAll(Colors.greenAccent):MaterialStatePropertyAll(Colors.blueGrey)
                                      ),
                                      onPressed: () {
                                        Navigator.of(context).pop();
                                        Navigator.of(context).push<dynamic>(
                                            MaterialPageRoute<dynamic>(
                                                builder: (BuildContext context) {
                                                  return const AddGRNRequestInwardItemQty();
                                                }));
                                      },
                                      child: Text(grnStockInwardItemQty.toString(),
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
                    child: Text('SUPPLIER INVOICE DATE'),
                  ),
                  Container(
                    height: appBar.preferredSize.height,

                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: SizedBox(
                        width: MediaQuery.of(context).size.width,
                        child: RawKeyboardListener(
                          focusNode:supplierInvoiceDateButtonFocusNode,
                          onKey: null,
                          child: Container(
                            key:_supplierInvoiceDateContainerKey,
                            decoration: BoxDecoration(
                              shape: BoxShape.rectangle,
                              color: (supplierInvoiceDateButtonFocusNode.hasFocus)?Colors.greenAccent:Colors.blueGrey,
                              border: Border.all(color:(supplierInvoiceDateButtonFocusNode.hasFocus)?Colors.greenAccent:Colors.blueGrey),
                            ),
                            child: ElevatedButton(
                                style: ButtonStyle(
                                    backgroundColor: (supplierInvoiceDateButtonFocusNode.hasFocus)?MaterialStatePropertyAll(Colors.greenAccent):MaterialStatePropertyAll(Colors.blueGrey)
                                ),
                                onPressed: () {
                                  // FocusScope.of(context).requestFocus(stockInwardDateButtonFocusNode);
                                  Navigator.of(context).push<dynamic>(MaterialPageRoute(builder: (BuildContext context){
                                    return RequestGRNSupplierInvoiceDateObject();
                                  }));
                                  //     showDatePickerDialog(
                                  //     context: context,
                                  //     minDate: DateTime(2024, 06, 01),
                                  //     maxDate: DateTime.now(),
                                  //     ).then((value){
                                  //     print(value);
                                  //     DateTime? selectedDate = value;
                                  //     print(selectedDate.toString());
                                  //
                                  //     stockInwardDate = selectedDate.toString().substring(8,10) + '-' + months[selectedDate.toString().substring(5,7)]! + '-' + selectedDate.toString().substring(0,4);
                                  //     print('SingleProductStockInward -> stockInwardDate ->');
                                  //     stockInwardDateTimeStamp = DateFormat('yyyyMMdd')
                                  //         .format(selectedDate!) + DateFormat('HHmmssSSS').format(DateTime.now());
                                  //     if (kDebugMode) {
                                  //       print('SingleProductStockInward - > Selected Date:$stockInwardDate');
                                  //       print('SingleProductStockInward - > Selected DateSelected Date TimeStamp:$stockInwardDateTimeStamp');
                                  //     }
                                  //     setState(() {});
                                  // });
                                },
                                child: Text(grnSupplierInvoiceDate.toString(),
                                    textAlign: TextAlign.left,
                                    style: const TextStyle(
                                        color:Colors.white,
                                        fontWeight: FontWeight.bold))),
                          ),
                        ),
                      ),
                    ),
                  ),
                  Container(
                    child: Text('STOCK INWARD DATE'),
                  ),
                  Container(
                    height: appBar.preferredSize.height,

                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: SizedBox(
                        width: MediaQuery.of(context).size.width,
                        child: RawKeyboardListener(
                          focusNode:stockInwardDateButtonFocusNode,
                          onKey: null,
                          child: Container(
                            key:_stockInwardDateContainerKey,
                            decoration: BoxDecoration(
                              shape: BoxShape.rectangle,
                              color: (stockInwardDateButtonFocusNode.hasFocus)?Colors.greenAccent:Colors.blueGrey,
                              border: Border.all(color:(stockInwardDateButtonFocusNode.hasFocus)?Colors.greenAccent:Colors.blueGrey),
                            ),
                            child: ElevatedButton(
                                style: ButtonStyle(
                                    backgroundColor: (stockInwardDateButtonFocusNode.hasFocus)?MaterialStatePropertyAll(Colors.greenAccent):MaterialStatePropertyAll(Colors.blueGrey)
                                ),
                                onPressed: () {
                                  // FocusScope.of(context).requestFocus(stockInwardDateButtonFocusNode);
                                  Navigator.of(context).pop(null);
                                  Navigator.of(context).push<dynamic>(MaterialPageRoute(builder: (BuildContext context){
                                    return RequestGRNStockInwardDateObject();
                                  }));
                                  //     showDatePickerDialog(
                                  //     context: context,
                                  //     minDate: DateTime(2024, 06, 01),
                                  //     maxDate: DateTime.now(),
                                  //     ).then((value){
                                  //     print(value);
                                  //     DateTime? selectedDate = value;
                                  //     print(selectedDate.toString());
                                  //
                                  //     stockInwardDate = selectedDate.toString().substring(8,10) + '-' + months[selectedDate.toString().substring(5,7)]! + '-' + selectedDate.toString().substring(0,4);
                                  //     print('SingleProductStockInward -> stockInwardDate ->');
                                  //     stockInwardDateTimeStamp = DateFormat('yyyyMMdd')
                                  //         .format(selectedDate!) + DateFormat('HHmmssSSS').format(DateTime.now());
                                  //     if (kDebugMode) {
                                  //       print('SingleProductStockInward - > Selected Date:$stockInwardDate');
                                  //       print('SingleProductStockInward - > Selected DateSelected Date TimeStamp:$stockInwardDateTimeStamp');
                                  //     }
                                  //     setState(() {});
                                  // });
                                },
                                child: Text(grnStockInwardDate.toString(),
                                    textAlign: TextAlign.left,
                                    style: const TextStyle(
                                        color:Colors.white,
                                        fontWeight: FontWeight.bold))),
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
                          focusNode:confirmGRNDetailsButtonFocusNode,
                          onKey: null,
                          child: Container(
                            key:_confirmGRNDetailsContainerKey,
                            decoration: BoxDecoration(
                              shape: BoxShape.rectangle,
                              color: (confirmGRNDetailsButtonFocusNode.hasFocus)?Colors.greenAccent:Colors.blueGrey,
                              border: Border.all(color:(confirmGRNDetailsButtonFocusNode.hasFocus)?Colors.greenAccent:Colors.blueGrey),
                            ),
                            child: ElevatedButton(
                                style: ButtonStyle(
                                    backgroundColor: (confirmGRNDetailsButtonFocusNode.hasFocus)?MaterialStatePropertyAll(Colors.greenAccent):MaterialStatePropertyAll(Colors.blueGrey)
                                ),
                                onPressed: () {


                                  String stockInwardGRNId = DateFormat(
                                      'ddMMMyyyy-HHmmss')
                                      .format(DateTime.now())
                                      .toString().toUpperCase();

                                  print('Supplier Name:' + grnSupplierName.toString().toUpperCase());
                                  print('Supplier Invoice Id:' + grnSupplierInvoiceId.toString());
                                  print('Supplier Invoice Date:' + grnSupplierInvoiceDate.toString());
                                  print('Stock Inward Date:' + grnStockInwardDate.toString());
                                  print('Stock Inward GRN Id:' + stockInwardGRNId.toString());
                                  print('Stock Inward Amount:' + grnStockInwardAmount.toString());
                                  print('Supplier Invoice Amount:' + grnSupplierInvoiceAmount.toString());
                                  print('Stock Inward Product Count:' + grnStockInwardProductCount.toString());
                                  print('Stock Inward Item Qty:' + grnStockInwardItemQty.toString());


                                  FirebaseDatabase
                                      .instance
                                      .ref()
                                      .child('stores')
                                      .child('KIRANAWALA_STORE_11')
                                      .child('invoiceIds')
                                      .child(stockInwardGRNId)
                                      .set({
                                    'supplierName': grnSupplierName.toUpperCase(),
                                    'supplierInvoiceId': grnSupplierInvoiceId.toString().toUpperCase(),
                                    'supplierInvoiceDate': grnSupplierInvoiceDate.toString().toUpperCase(),
                                    'supplierInvoiceAmount':grnSupplierInvoiceAmount,
                                    'stockInwardGRNId': stockInwardGRNId.toString().toUpperCase(),
                                    'stockInwardDate':grnStockInwardDate.toString().toUpperCase(),
                                    'stockInwardAmount':grnStockInwardAmount,
                                    'stockInwardProductCount':grnStockInwardProductCount,
                                    'stockInwardItemQty':grnStockInwardItemQty,
                                    'microSecondsSinceEpoch': DateTime
                                        .now()
                                        .microsecondsSinceEpoch
                                  }).then((value) {
                                    print('Supplier Invoice Id uploaded successfully');
                                    Navigator.of(context).pop(null);
                                    Navigator.of(context).push<dynamic>(MaterialPageRoute<dynamic>(builder:(BuildContext context){
                                      return ShowGRNUploadStatus();
                                    }));
                                  });
                                },
                                child: Text('Confirm GRN Details',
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
