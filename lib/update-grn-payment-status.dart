import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:ansimart/product-update-select-image.dart';
import 'package:ansimart/product-update-overwrite-price.dart';
import 'package:ansimart/product-update-select-category.dart';
import 'package:ansimart/reset-product-stock-position.dart';
import 'package:ansimart/retrieve-and-show-product-stock-outward-for-date.dart';
import 'package:ansimart/show-category-products-2.dart';
import 'package:ansimart/show-product-details.dart';
import 'package:ansimart/show-stock-inward-invoice-details.dart';
import 'package:ansimart/stock-position-admin.dart';
import 'package:ansimart/update-grn-request-stock-item-qty.dart';
import 'package:ansimart/update-grn-request-stock-product-count.dart';
import 'package:ansimart/update-product-category.dart';
import 'package:ansimart/single-product-stock-inward.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';
import '../main.dart';
import 'add-product-select-product-category.dart';
import 'inventory-manager-text-based-product-lookup.dart';
import 'product-update-category-brand.dart';
import 'product-update-create-duplicate.dart';
import 'product-update-delete-product-2.dart';
import 'product-update-request-name.dart';
import 'retrieve-and-show-product-stock-inward-history.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:intl/intl.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
import 'dart:io' show Platform;

class GRNPaymentStatusUpdateOptions extends StatefulWidget {
  @override
  _GRNPaymentStatusUpdateOptionsState createState() => _GRNPaymentStatusUpdateOptionsState();
}

class _GRNPaymentStatusUpdateOptionsState extends State<GRNPaymentStatusUpdateOptions> {

  FocusNode paidButtonFocusNode = new FocusNode();
  FocusNode pendingButtonFocusNode = new FocusNode();

  @override
  void initState() {
    // TODO: implement initState
    WidgetsFlutterBinding.ensureInitialized();
    super.initState();

    print('ProductUdpateOptions -> initState -> imSKUToUpdate:' + imSKUToUpdate.toString());
    print('ProductUdpateOptions -> initState -> imProductSearchResults:(See Below);');
    print(imProductSearchResult);

    WidgetsBinding.instance?.addPostFrameCallback((_) {
      // print("Build Completed");
      FocusScope.of(context).requestFocus(paidButtonFocusNode);
    });
  }


  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        Navigator.of(context).pop();
        return true;
      },
      child:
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
        if (paidButtonFocusNode.hasFocus) {
          print('ShowProductOptions -> changeNameButtonFocusNode.hasFocus - > ' + paidButtonFocusNode.hasFocus.toString());
          print('Switching Focus To: changePriceButtonFocusNode');
          FocusScope.of(context).requestFocus(pendingButtonFocusNode);
          setState(() {

          });
        }
        if (pendingButtonFocusNode.hasFocus) {
          print('ShowProductOptions -> changePriceButtonFocusNode.hasFocus - > ' + pendingButtonFocusNode.hasFocus.toString());
          print('Switching Focus To: createDuplicateButtonFocusNode' );
          FocusScope.of(context).requestFocus(paidButtonFocusNode);
          setState(() {

          });
        }
        print('FocusScope -> Focus ->arrowDown:Handled');
      return KeyEventResult.handled;
      }
      if (event.isKeyPressed(LogicalKeyboardKey.arrowUp)) {
        print('FocusScope:Arrow Key UP Pressed.');
        if (paidButtonFocusNode.hasFocus) {
          print('ShowProductOptions -> changeNameButtonFocusNode.hasFocus - > ' + paidButtonFocusNode.hasFocus.toString());
          print('Switching Focus To: deleteInvoiceButtonFocusNode');
          FocusScope.of(context).requestFocus(pendingButtonFocusNode);
          setState(() {

          });
        }
        if (pendingButtonFocusNode.hasFocus) {
          print('ShowProductOptions -> changePriceButtonFocusNode.hasFocus - > ' + pendingButtonFocusNode.hasFocus.toString());
          print('Switching Focus To: updateProductCountButtonFocusNode' );
          FocusScope.of(context).requestFocus(paidButtonFocusNode);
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

            Navigator.of(context).pop(null);
        return KeyEventResult.handled;
      }
      if (event.isKeyPressed(LogicalKeyboardKey.enter) ||
      event.isKeyPressed(LogicalKeyboardKey.numpadEnter))
      {
        if(paidButtonFocusNode.hasFocus)
          {
            selectedStockInwardInvoiceDetails['paymentStatus'] = 'PAID';
            String _paymentDate = DateFormat('dd-MMM-yyyy').format(DateTime.now()).toString().toUpperCase();
            selectedStockInwardInvoiceDetails['paymentDate'] = _paymentDate;
            FirebaseDatabase
                .instance
                .ref()
                .child('stores')
                .child('KIRANAWALA_STORE_11')
                .child('invoiceIds')
                .child(selectedStockInwardInvoiceDetails['stockInwardGRNId'])
                .child('grnPaymentStatus')
                .set('PAID')
                .then((value) {
                  print('Payment Status Updated Successfully');
                  FirebaseDatabase
                      .instance
                      .ref()
                      .child('stores')
                      .child('KIRANAWALA_STORE_11')
                      .child('invoiceIds')
                      .child(selectedStockInwardInvoiceDetails['stockInwardGRNId'])
                      .child('grnPaymentStatus')
                      .set('PAID')
                      .then((value) {
                    print('Payment Status Updated Successfully');
                    selectedStockInwardInvoiceDetails['paymentStatus'] = 'PAID';
                    selectedStockInwardInvoiceDetails['paymentDate'] = _paymentDate;
                    Navigator.of(context).pop(null);
                    Navigator.of(context).push<dynamic>(
                        MaterialPageRoute(builder: (BuildContext context) {
                          return ShowStockInwardInvoiceDetails();
                        }));
                  });
                });
          }
        if(pendingButtonFocusNode.hasFocus)
          {
            selectedStockInwardInvoiceDetails['paymentStatus'] = 'PENDING';
            selectedStockInwardInvoiceDetails['paymentDate'] = 'N/A';
            FirebaseDatabase
                .instance
                .ref()
                .child('stores')
                .child('KIRANAWALA_STORE_11')
                .child('invoiceIds')
                .child(selectedStockInwardInvoiceDetails['stockInwardGRNId'])
                .child('grnPaymentStatus')
                .set('PENDING')
                .then((value) {
              print('Payment Status Updated Successfully');
              Navigator.of(context).pop(null);
              Navigator.of(context).push<dynamic>(
                  MaterialPageRoute(builder: (BuildContext context){
                    return ShowStockInwardInvoiceDetails();
                  }));
            });
          }
        return KeyEventResult.handled;
      }
      return KeyEventResult.ignored;
      },
      child:
      Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          // centerTitle:  true,
          // title:Text('UPDATE OPTIONS',
          //   style:TextStyle(
          //     fontFamily: 'Montserrat',
          //     fontSize:18.0,
          //     fontWeight:FontWeight.bold,
          //     color:Colors.white,
          //   )
          // ),
          // leading:IconButton(
          //   icon:Icon(Icons.keyboard_backspace),
          //   onPressed:(){
          //     Navigator.of(context).pop();
          //     Navigator.of(context).push<dynamic>(
          //         MaterialPageRoute<dynamic>(
          //             builder:(BuildContext context){
          //               return ProductLookUp();
          //             }
          //         )
          //     );
          //   }
          // )
          actions: [
            IconButton(
             icon: Icon(Icons.clear),
              onPressed: () {
                Navigator.of(context).pop();
                // Navigator.of(context).push<dynamic>(MaterialPageRoute(builder: (context){
                //   return ShowCategoryProducts();
                // }));
              }
            )
          ],
        ),
                body: SingleChildScrollView(
                  child: Container(
                  decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey, width: 2.0),
                  borderRadius: BorderRadius.all(Radius.circular(5.0))),
                  child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                  RawKeyboardListener(
                    focusNode: paidButtonFocusNode,
                    onKey: null,
                    child: Container(
                    padding: EdgeInsets.all(8.0),
                    decoration: BoxDecoration(color:(paidButtonFocusNode.hasFocus?Colors.blueGrey:Colors.white)),
                    width:MediaQuery.of(context).size.width,
                    child: ElevatedButton(
                    // color:Colors.blue,
                      onPressed:(){
                        selectedStockInwardInvoiceDetails['paymentStatus'] = 'PAID';
                        String _paymentDate = DateFormat('dd-MMM-yyyy').format(DateTime.now()).toString().toUpperCase();
                        selectedStockInwardInvoiceDetails['paymentDate'] = _paymentDate;
                        FirebaseDatabase
                            .instance
                            .ref()
                            .child('stores')
                            .child('KIRANAWALA_STORE_11')
                            .child('invoiceIds')
                            .child(selectedStockInwardInvoiceDetails['stockInwardGRNId'])
                            .child('grnPaymentStatus')
                            .set('PAID')
                            .then((value) {
                          print('Payment Status Updated Successfully');
                          FirebaseDatabase
                              .instance
                              .ref()
                              .child('stores')
                              .child('KIRANAWALA_STORE_11')
                              .child('invoiceIds')
                              .child(selectedStockInwardInvoiceDetails['stockInwardGRNId'])
                              .child('grnPaymentStatus')
                              .set('PAID')
                              .then((value) {
                            print('Payment Status Updated Successfully');
                            selectedStockInwardInvoiceDetails['paymentStatus'] = 'PAID';
                            selectedStockInwardInvoiceDetails['paymentDate'] = _paymentDate;
                            Navigator.of(context).pop(null);
                            Navigator.of(context).push<dynamic>(
                                MaterialPageRoute(builder: (BuildContext context) {
                                  return ShowStockInwardInvoiceDetails();
                                }));
                          });
                        });
                      },
                      child: Text(
                        'PAID',
                        maxLines: 2,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: 16.0,
                            fontWeight: FontWeight.bold,
                            fontFamily: "Montserrat"),
                      ),
                    ),
              ),
                  ),
              RawKeyboardListener(
                focusNode:pendingButtonFocusNode,
                onKey: null,
                child: Container(
                  padding: EdgeInsets.all(8.0),
                  decoration: BoxDecoration(color:(pendingButtonFocusNode.hasFocus?Colors.blueGrey:Colors.white)),
                    width:MediaQuery.of(context).size.width,
                    child: ElevatedButton(
                      // color:Colors.blue,
                      onPressed:(){
                        selectedStockInwardInvoiceDetails['paymentStatus'] = 'PENDING';
                        selectedStockInwardInvoiceDetails['paymentDate'] = 'N/A';
                        FirebaseDatabase
                            .instance
                            .ref()
                            .child('stores')
                            .child('KIRANAWALA_STORE_11')
                            .child('invoiceIds')
                            .child(selectedStockInwardInvoiceDetails['stockInwardGRNId'])
                            .child('grnPaymentStatus')
                            .set('PENDING')
                            .then((value) {
                          print('Payment Status Updated Successfully');
                          Navigator.of(context).pop(null);
                          Navigator.of(context).push<dynamic>(
                              MaterialPageRoute(builder: (BuildContext context){
                                return ShowStockInwardInvoiceDetails();
                              }));
                        });
                      },
                      child: Text(
                        'PENDING',
                        maxLines: 2,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: 16.0,
                            fontWeight: FontWeight.bold,
                            fontFamily: "Montserrat"),
                      ),
                    ),
                ),
              ),
          ]),
        ),
                ),
      ),
    ),
    ),);
  }
}