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
import 'package:ansimart/stock-position-admin.dart';
import 'package:ansimart/update-grn-payment-status.dart';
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

class InwardInvoiceUpdateOptions extends StatefulWidget {
  @override
  _InwardInvoiceUpdateOptionsState createState() => _InwardInvoiceUpdateOptionsState();
}

class _InwardInvoiceUpdateOptionsState extends State<InwardInvoiceUpdateOptions> {

  FocusNode updateProductCountButtonFocusNode = new FocusNode();
  FocusNode updateItemQtyButtonFocusNode = new FocusNode();
  FocusNode updatePaymentRemarksButtonFocusNode = new FocusNode();
  FocusNode updatePaymentStatusButtonFocusNode = new FocusNode();
  FocusNode updatePaymentModeButtonFocusNode = new FocusNode();
  FocusNode updateStockInwardRemarksButtonFocusNode = new FocusNode();
  FocusNode deleteInvoiceButtonFocusNode = new FocusNode();
  FocusNode stockInwardButtonFocusNode = new FocusNode();
  FocusNode showStockInwardHistoryButtonFocusNode = new FocusNode();
  FocusNode resetStockPositionButtonFocusNode = new FocusNode();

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
      FocusScope.of(context).requestFocus(updateProductCountButtonFocusNode);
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
        if (updateProductCountButtonFocusNode.hasFocus) {
          print('ShowProductOptions -> changeNameButtonFocusNode.hasFocus - > ' + updateProductCountButtonFocusNode.hasFocus.toString());
          print('Switching Focus To: changePriceButtonFocusNode');
          FocusScope.of(context).requestFocus(updateItemQtyButtonFocusNode);
          setState(() {

          });
        }
        if (updateItemQtyButtonFocusNode.hasFocus) {
          print('ShowProductOptions -> changePriceButtonFocusNode.hasFocus - > ' + updateItemQtyButtonFocusNode.hasFocus.toString());
          print('Switching Focus To: createDuplicateButtonFocusNode' );
          FocusScope.of(context).requestFocus(updateStockInwardRemarksButtonFocusNode);
          setState(() {

          });
        }
        if (updateStockInwardRemarksButtonFocusNode.hasFocus){
          print('ShowProductOptions -> createDuplicateButtonFocusNode.hasFocus - > ' + updateStockInwardRemarksButtonFocusNode.hasFocus.toString());
          print('Switching Focus To: changeImageButtonFocusNode');
          FocusScope.of(context).requestFocus(updatePaymentStatusButtonFocusNode);
          setState(() {

          });
        }
        if(updatePaymentStatusButtonFocusNode.hasFocus)
        {
          print('ShowProductOptions -> changeImageButtonFocusNode.hasFocus - > ' + updatePaymentStatusButtonFocusNode.hasFocus.toString());
          print('Switching Focus To: changeCategoryButtonFocusNode');
          FocusScope.of(context).requestFocus(updatePaymentModeButtonFocusNode);
          setState(() {

          });
        }
        if(updatePaymentModeButtonFocusNode.hasFocus)
          {
            print('ShowProductOptions -> changeNameButtonFocusNode.hasFocus - > ' + updatePaymentModeButtonFocusNode.hasFocus.toString());
            print('Switching Focus To: changeBrandButtonFocusNode');
            FocusScope.of(context).requestFocus(updatePaymentRemarksButtonFocusNode);
            setState(() {

            });
          }
        if(updatePaymentRemarksButtonFocusNode.hasFocus)
          {
            print('ShowProductOptions -> changeCategoryButtonFocusNode.hasFocus - > ' + updatePaymentRemarksButtonFocusNode.hasFocus.toString());
            print('Switching Focus To: showStockInwardHistoryButtonFocusNode');
            FocusScope.of(context).requestFocus(deleteInvoiceButtonFocusNode);
            setState(() {

            });
          }

        if(deleteInvoiceButtonFocusNode.hasFocus)
        {
          print('ShowProductOptions -> changeCategoryButtonFocusNode.hasFocus - > ' + deleteInvoiceButtonFocusNode.hasFocus.toString());
          print('Switching Focus To: showStockInwardHistoryButtonFocusNode');
          FocusScope.of(context).requestFocus(updateProductCountButtonFocusNode);
          setState(() {

          });
        }
        print('FocusScope -> Focus ->arrowDown:Handled');
      return KeyEventResult.handled;
      }
      if (event.isKeyPressed(LogicalKeyboardKey.arrowUp)) {
        print('FocusScope:Arrow Key UP Pressed.');
        if (updateProductCountButtonFocusNode.hasFocus) {
          print('ShowProductOptions -> changeNameButtonFocusNode.hasFocus - > ' + updateProductCountButtonFocusNode.hasFocus.toString());
          print('Switching Focus To: deleteInvoiceButtonFocusNode');
          FocusScope.of(context).requestFocus(deleteInvoiceButtonFocusNode);
          setState(() {

          });
        }
        if (updateItemQtyButtonFocusNode.hasFocus) {
          print('ShowProductOptions -> changePriceButtonFocusNode.hasFocus - > ' + updateItemQtyButtonFocusNode.hasFocus.toString());
          print('Switching Focus To: updateProductCountButtonFocusNode' );
          FocusScope.of(context).requestFocus(updateProductCountButtonFocusNode);
          setState(() {

          });
        }
        if (updateStockInwardRemarksButtonFocusNode.hasFocus){
          print('ShowProductOptions -> createDuplicateButtonFocusNode.hasFocus - > ' + updateStockInwardRemarksButtonFocusNode.hasFocus.toString());
          print('Switching Focus To: updateItemQtyButtonFocusNode');
          FocusScope.of(context).requestFocus(updateItemQtyButtonFocusNode);
          setState(() {

          });
        }
        if(updatePaymentStatusButtonFocusNode.hasFocus)
        {
          print('ShowProductOptions -> changeImageButtonFocusNode.hasFocus - > ' + updatePaymentStatusButtonFocusNode.hasFocus.toString());
          print('Switching Focus To: updateStockInwardRemarksButtonFocusNode');
          FocusScope.of(context).requestFocus(updateStockInwardRemarksButtonFocusNode);
          setState(() {

          });
        }
        if(updatePaymentModeButtonFocusNode.hasFocus)
        {
          print('ShowProductOptions -> changeNameButtonFocusNode.hasFocus - > ' + updatePaymentModeButtonFocusNode.hasFocus.toString());
          print('Switching Focus To: updatePaymentStatusButtonFocusNode');
          FocusScope.of(context).requestFocus(updatePaymentStatusButtonFocusNode);
          setState(() {

          });
        }
        if(updatePaymentRemarksButtonFocusNode.hasFocus)
        {
          print('ShowProductOptions -> changeCategoryButtonFocusNode.hasFocus - > ' + updatePaymentRemarksButtonFocusNode.hasFocus.toString());
          print('Switching Focus To: updatePaymentModeButtonFocusNode');
          FocusScope.of(context).requestFocus(updatePaymentModeButtonFocusNode);
          setState(() {

          });
        }

        if(deleteInvoiceButtonFocusNode.hasFocus)
        {
          print('ShowProductOptions -> deleteInvoiceButtonFocusNode.hasFocus - > ' + deleteInvoiceButtonFocusNode.hasFocus.toString());
          print('Switching Focus To: updatePaymentRemarksButtonFocusNode');
          FocusScope.of(context).requestFocus(updatePaymentRemarksButtonFocusNode);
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
                    focusNode: updateProductCountButtonFocusNode,
                    onKey: null,
                    child: Container(
                    padding: EdgeInsets.all(8.0),
                    decoration: BoxDecoration(color:(updateProductCountButtonFocusNode.hasFocus?Colors.blueGrey:Colors.white)),
                    width:MediaQuery.of(context).size.width,
                    child: ElevatedButton(
                    // color:Colors.blue,
                      onPressed:(){
                        Navigator.of(context).pop(null);
                        Navigator.of(context).push<dynamic>(
                          MaterialPageRoute<dynamic>(builder:(BuildContext context){
                            return UpdateGRNRequestProductCount();
                          })
                        );
                      },
                      child: Text(
                        'UPDATE PRODUCT COUNT',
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
                focusNode:updateItemQtyButtonFocusNode,
                onKey: null,
                child: Container(
                  padding: EdgeInsets.all(8.0),
                  decoration: BoxDecoration(color:(updateItemQtyButtonFocusNode.hasFocus?Colors.blueGrey:Colors.white)),
                    width:MediaQuery.of(context).size.width,
                    child: ElevatedButton(
                      // color:Colors.blue,
                      onPressed:(){
                        Navigator.of(context).pop(null);
                        Navigator.of(context).push<dynamic>(
                          MaterialPageRoute(builder:(BuildContext context){
                            return UpdateGRNRequestItemQty();
                          })
                        );
                      },
                      child: Text(
                        'UPDATE ITEM QTY',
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
                focusNode:updateStockInwardRemarksButtonFocusNode,
                onKey: null,
                child: Container(
                  padding: EdgeInsets.all(8.0),
                  decoration: BoxDecoration(color:(updateStockInwardRemarksButtonFocusNode.hasFocus?Colors.blueGrey:Colors.white)),
                    width:MediaQuery.of(context).size.width,
                    child: ElevatedButton(
                      // color:Colors.blue,
                      onPressed:(){
                      },
                      child: Text(
                        'UPDATE PAYMENT REMARKS',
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
                      focusNode:updatePaymentStatusButtonFocusNode,
                      onKey:null,
                      child: Container(
                        padding: EdgeInsets.all(8.0),
                        decoration: BoxDecoration(color:(updatePaymentStatusButtonFocusNode.hasFocus?Colors.blueGrey:Colors.white)),
                        width:MediaQuery.of(context).size.width,
                        child: ElevatedButton(
                          // color:Colors.blue,
                          onPressed:(){
                            Navigator.of(context).pop(null);
                            Navigator.of(context).push<dynamic>(
                                MaterialPageRoute<dynamic>(builder:(BuildContext context){
                                  return GRNPaymentStatusUpdateOptions();
                                })
                            );
                          },
                          child: Text(
                              'UPDATE PAYMENT STATUS',
                            maxLines: 2,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                                color: Colors.black ,
                                fontSize: 16.0,
                                fontWeight: FontWeight.bold,
                                fontFamily: "Montserrat"),
                          ),
                        ),
                      ),
                    ),
            RawKeyboardListener(
              focusNode:updatePaymentModeButtonFocusNode,
              onKey:null,
              child: Container(
                padding: EdgeInsets.all(8.0),
                decoration: BoxDecoration(color:(updatePaymentModeButtonFocusNode.hasFocus?Colors.blueGrey:Colors.white)),
                width:MediaQuery.of(context).size.width,
                child: ElevatedButton(
                    // color:Colors.blue,
                    onPressed:(){
                    },
                    child: Text(
                      'UPDATE PAYMENT MODE',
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
                      onKey: null,
                      focusNode:updatePaymentRemarksButtonFocusNode,
                      child: Container(
                        padding: EdgeInsets.all(8.0),
                        decoration: BoxDecoration(color:(updatePaymentRemarksButtonFocusNode.hasFocus?Colors.blueGrey:Colors.white)),
                        width:MediaQuery.of(context).size.width,
                        child: ElevatedButton(
                          // color:Colors.blue,
                          onPressed:(){
                          },
                          child: Text(
                            'UPDATE PAYMENT REMARKS',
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
                focusNode: deleteInvoiceButtonFocusNode,
                onKey: null,
                child: Container(
                  padding: EdgeInsets.all(8.0),
                  decoration: BoxDecoration(color:(deleteInvoiceButtonFocusNode.hasFocus?Colors.blueGrey:Colors.white)),
                    width:MediaQuery.of(context).size.width,
                    child: ElevatedButton(
                      // color:Colors.blue,
                      onPressed:(){
                      },
                      child: Text(
                        'DELETE INVOICE',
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