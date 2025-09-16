import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:ansimart/add-grn-request-stock-inward-item-qty.dart';
import 'package:ansimart/add-grn-request-supplier-invoice-amount.dart';
import 'package:ansimart/add-grn-request-supplier-invoice-id.dart';
import 'package:ansimart/add-grn-step-1.dart';
import 'package:ansimart/add-payment.dart';
import 'package:ansimart/request-date-object.dart';
import 'package:ansimart/request-grn-stock-inward-date-object.dart';
import 'package:ansimart/request-grn-supplier-invoice-date-object.dart';
import 'package:ansimart/select-supplier.dart';
import 'package:ansimart/main.dart';
import 'add-supplier.dart';


class AddSupplierShowUploadStatus extends StatefulWidget {
  const AddSupplierShowUploadStatus({super.key});

  @override
  _AddSupplierShowUploadStatusState createState() => _AddSupplierShowUploadStatusState();
}

class _AddSupplierShowUploadStatusState extends State<AddSupplierShowUploadStatus> {


  FocusNode uploadAnotherSupplierButtonFocusNode = new FocusNode();
  GlobalKey _uploadAnotherSupplierButtonContainerKey = GlobalKey();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

      WidgetsBinding.instance?.addPostFrameCallback((_) {
        // do something
        print("Build Completed");
        FocusScope.of(context).requestFocus(uploadAnotherSupplierButtonFocusNode);
      });
  }
  @override
  Widget build(BuildContext context) {

      return  FocusScope(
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
            print('FocusScope -> Focus ->arrowDown:Handled');
            return KeyEventResult.handled;
          }
          if (event.isKeyPressed(LogicalKeyboardKey.arrowUp)) {
            print('FocusScope:Arrow Key Down Pressed.');
            print('FocusScope -> Focus ->arrowDown:Handled');
            return KeyEventResult.handled;
          }

          if (event.isKeyPressed(LogicalKeyboardKey.tab)) {
            print('FocusScope -> Focus ->Tab:Handled');

            return KeyEventResult.handled;
          }
          if (event.isKeyPressed(LogicalKeyboardKey.escape)) {
            print('FocusScope -> Focus ->Escape Handled');

            return KeyEventResult.handled;
          }
          if (event.isKeyPressed(LogicalKeyboardKey.enter) ||
              event.isKeyPressed(LogicalKeyboardKey.numpadEnter)) {

            focusGRNStockInwardAmountButtonNode = false;
            focusGRNSupplierNameButtonNode = true;
            focusGRNStockInwardDateButtonNode = false;
            focusConfirmGRNDetailsButtonNode = false;


            grnSupplierInvoiceAmount = 0.0;
            grnStockInwardAmount = 0.0;
            grnStockInwardProductCount = 0;
            grnStockInwardItemQty = 0.0;
            grnSupplierName = 'N/A';
            grnSupplierInvoiceId = 'N/A';
            grnSupplierInvoiceDate = 'N/A';
            grnStockInwardDate = 'N/A';
            grnStockInwardId = 'N/A';

              Navigator.of(context).pop(null);
              Navigator.of(context).push<dynamic>(
                  MaterialPageRoute<dynamic>(
                      builder: (BuildContext context) {
                        return const AddPayment();
                      }));

              print('FocusScope -> Focus ->Enter:Pressed');

          }
        return KeyEventResult.ignored;
      },
    child:Scaffold(
      appBar :  AppBar(
      automaticallyImplyLeading: false,
      leading: IconButton(
        icon: Icon(Icons.keyboard_backspace),
        tooltip: 'Go Back',
        onPressed: () {
          focusGRNStockInwardAmountButtonNode = false;
          focusGRNSupplierNameButtonNode = true;
          focusGRNStockInwardDateButtonNode = false;
          focusConfirmGRNDetailsButtonNode = false;

          grnSupplierInvoiceAmount = 0.0;
          grnStockInwardAmount = 0.0;
          grnStockInwardProductCount = 0;
          grnStockInwardItemQty = 0.0;
          grnSupplierName = 'N/A';
          grnSupplierInvoiceId = 'N/A';
          grnSupplierInvoiceDate = 'N/A';
          grnStockInwardDate = 'N/A';
          grnStockInwardId = 'N/A';

          Navigator.of(context).pop(null);
          Navigator.of(context).push<dynamic>(
              MaterialPageRoute<dynamic>(
                  builder: (BuildContext context)
                  {
                    return const AddPayment();
                  }));
        },
      ),
    ),
          body: SingleChildScrollView(
    child: Column(
    crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          Padding(
              padding: const EdgeInsets.all(8.0),
              child: SizedBox(
                  width: MediaQuery.of(context).size.width,
                  child:Text(grnSupplierName.toUpperCase())
              ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: SizedBox(
              width: MediaQuery.of(context).size.width,
              child: RawKeyboardListener(
                focusNode:uploadAnotherSupplierButtonFocusNode,
                onKey: null,
                child: Container(
                  key:_uploadAnotherSupplierButtonContainerKey,
                  decoration: BoxDecoration(
                    shape: BoxShape.rectangle,
                    color: (uploadAnotherSupplierButtonFocusNode.hasFocus)?Colors.greenAccent:Colors.blueGrey,
                    border: Border.all(color:(uploadAnotherSupplierButtonFocusNode.hasFocus)?Colors.greenAccent:Colors.blueGrey),
                  ),
                  child: ElevatedButton(
                      style: ButtonStyle(
                          backgroundColor: (uploadAnotherSupplierButtonFocusNode.hasFocus)?MaterialStatePropertyAll(Colors.greenAccent):MaterialStatePropertyAll(Colors.blueGrey)
                      ),
                      onPressed: () {

                        focusGRNStockInwardAmountButtonNode = false;
                        focusGRNSupplierNameButtonNode = true;
                        focusGRNStockInwardDateButtonNode = false;
                        focusConfirmGRNDetailsButtonNode = false;


                        grnStockInwardAmount = 0.0;
                        grnStockInwardItemQty = 0.0;
                        grnSupplierName = 'N/A';
                        grnStockInwardDate = 'N/A';
                        grnStockInwardId = 'N/A';

                        Navigator.of(context).pop(null);
                        Navigator.of(context).push<dynamic>(
                            MaterialPageRoute<dynamic>(
                                builder: (BuildContext context) {
                                  return AddPayment();
                                }));

                      },
                        child: Text('ADD PAYMENT',
                          textAlign: TextAlign.left,
                          style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold))),
                ),
              ),
            ),)
            ],
              ))
    )));

  }
}
