import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:ansimart/inventory-manager.dart';
import 'package:ansimart/request-date-object.dart';
import 'package:ansimart/request-datetime.dart';
import 'package:ansimart/request-im-product-qty.dart';
import 'package:ansimart/request-landing-price.dart';
import 'package:ansimart/request-quantity.dart';
import 'package:ansimart/retrieve-and-show-product-stock-inward-history.dart';
import 'package:ansimart/select-supplier-invoice-id.dart';
import 'package:ansimart/select-supplier.dart';
import 'package:ansimart/show-product-details.dart';
import 'package:ansimart/single-product-stock-inward--request-stock-inward-date.dart';
import 'package:ansimart/single-product-stock-inward-request-qty.dart';
import 'package:ansimart/stock-inward-confirm-date.dart';
import 'package:ansimart/text-based-product-lookup.dart';

import 'add-grn-request-stock-inward-item-qty.dart';
import 'customer-details.dart';
import 'inventory-manager-show-product-details.dart';
import 'main.dart';
import 'package:intl/intl.dart';

class SingleProductStockInward extends StatefulWidget {
  const SingleProductStockInward({super.key});

  @override
  _SingleProductStockInwardState createState() =>
      _SingleProductStockInwardState();
}

class _SingleProductStockInwardState extends State<SingleProductStockInward> {

  GlobalKey _stockInwardDateContainerKey = GlobalKey();
  GlobalKey _stockInwardSupplierContainerKey = GlobalKey();
  GlobalKey _stockInwardSupplierInvoiceIdContainerKey = GlobalKey();
  GlobalKey _stockInwardQtyContainerKey = GlobalKey();
  GlobalKey _stockInwardRequestLandingPriceContainerKey = GlobalKey();
  GlobalKey _stockInwardConfirmStockInwardContainerKey = GlobalKey();

  FocusNode stockInwardDateButtonFocusNode = new FocusNode();
  FocusNode supplierButtonFocusNode = new FocusNode();
  FocusNode supplierInvoiceIdButtonFocusNode = new FocusNode();
  FocusNode stockInwardQtyFocusNode = new FocusNode();
  FocusNode confirmStockinwardFocusNode = new FocusNode();
  FocusNode requestLandingPriceButtonFocusNode = new FocusNode();

  bool addingProduct = true;



  void getProductStockInwardDetailsForProductCode(String productCode) {
    stockInwardTillDate = 0;
    recentStockInwardQty = 0;
    recentStockInwardDate = 'N/A';
    recentStockInwardTime = 'N/A';
    stockInwardInvoiceList = {};
    setState(() {
      retrievingStockInwardDetails = true;
    });

    FirebaseDatabase.instance
        .ref()
        .child('stores')
        .child('KIRANAWALA_STORE_11')
        .child('products')
        .child(stockPositionProductSearchResult.productSKU.toString())
        .child('stockInwards')
        .once()
        .then((productStockInwardDatabaseEvent) {
      if (productStockInwardDatabaseEvent.snapshot.value != null) {
        Map<dynamic, dynamic> productStockInwardSnapshotMap =
            productStockInwardDatabaseEvent.snapshot.value as Map;
        if (productStockInwardSnapshotMap['stockInwardTillDate'] != null &&
            productStockInwardSnapshotMap['recentStockInwardDate'] != null &&
            productStockInwardSnapshotMap['recentStockInwardTime'] != null &&
            productStockInwardSnapshotMap['recentStockInwardQty'] != null &&
            productStockInwardSnapshotMap['invoices'] != null) {
          stockInwardInvoiceList = productStockInwardSnapshotMap['invoices'];
          stockInwardTillDate = double.parse(
              productStockInwardSnapshotMap['stockInwardTillDate'].toString());
          recentStockInwardDate =
              productStockInwardSnapshotMap['recentStockInwardDate'].toString();
          recentStockInwardTime =
              productStockInwardSnapshotMap['recentStockInwardTime'].toString();
          recentStockInwardQty = double.parse(
              productStockInwardSnapshotMap['recentStockInwardQty'].toString());

          if (productStockInwardSnapshotMap['recentStockInwardSupplier'] !=
              null) {
            recentStockInwardSupplier =
                productStockInwardSnapshotMap['recentStockInwardSupplier'];
          }

          if (kDebugMode) {
            print(stockInwardTillDate);
            print(recentStockInwardDate);
            print(recentStockInwardTime);
            print(recentStockInwardQty);
            print(stockInwardInvoiceList);
            print(recentStockInwardSupplier);
          }
        }
      }
      setState(() {
        retrievingStockInwardDetails = false;
      });
    });
  }

  @override
  void initState() {
    WidgetsFlutterBinding.ensureInitialized();

    // TODO: implement initState
    super.initState();

    print('SingleProductStockInward -> InitState -> singleProductStockInwardInProgress -> ' + singleProductStockInwardInProgress.toString());
    print('SingleProductStockInward -> InitState -> imSKUToUpdate -> ' + stockPositionProductSearchResult.productSKU.toString());
    print('SingleProductStockInward -> InitState -> stockPositionProductSearchResult -> (See Below)');
    print(stockPositionProductSearchResult);

    sgstSlab = '0';
    cgstSlab = '0';
    igstSlab = '0';
    cessSlab = '0';

    singleProductStockInwardSGSTSlab  = 0;
    singleProductStockInwardCGSTSlab  = 0;
    singleProductStockInwardIGSTSlab  = 0;
    singleProductStockInwardCESSSlab  = 0;

    singleProductStockInwardSGSTAmount = 0;
    singleProductStockInwardCGSTAmount = 0;
    singleProductStockInwardIGSTAmount = 0;
    singleProductStockInwardCESSAmount = 0;

    singleProductStockInwardSGSTUnitAmount = 0;
    singleProductStockInwardCGSTUnitAmount = 0;
    singleProductStockInwardIGSTUnitAmount = 0;
    singleProductStockInwardCESSUnitAmount = 0;

    singleProductStockInwardTaxableAmount = 0;
    singleProductStockInwardTaxableUnitPrice = 0;

    singleProductStockInwardGrossTotalAmount = 0;
    singleProductStockInwardGrossUnitPrice = 0;

    singleProductStockInwardSchemeDiscount = 0;
    singleProductStockInwardSchemeDiscountAsPercentage = 0;

    singleProductStockInwardLandingPrice = 0;
    singleProductStockInwardUnitLandingPrice = 0;

    singleProductStockInwardTotalGSTAmount = 0;
    singleProductStockInwardTotalGSTUnitAmount = 0;

    singleProductStockInwardQuantity = 0;

    inwardQuantity = '1.0';
    grossUnitPriceEntered = false;

    stockInwardTime = DateFormat('HH:mm:ss').format(DateTime.now()).toString();
    singleProductStockInwardStockInwardDate = DateFormat('dd-MMM-yyyy').format(DateTime.now()).toString().toUpperCase();
    stockInwardDateTimeStamp = DateFormat('yyyyMMdd').format(DateTime.now()).toString() + DateFormat('HmsS').format(DateTime.now()).toString();
    if(kDebugMode)
      {
        print(stockInwardDateTimeStamp);
      }
    singleProductStockInwardSelectedSupplier = 'KIRANAWALA';
    singleProductStockInwardUnitLandingPrice = double.parse(stockPositionProductSearchResult.productPrice.toString());
    getProductStockInwardDetailsForProductCode(stockPositionProductSearchResult.productSKU.toString());

    WidgetsBinding.instance?.addPostFrameCallback((_) {
      // do something
      print("Build Completed");
      FocusScope.of(context).requestFocus(stockInwardDateButtonFocusNode);
    });
  }
  // void initState() {
  //   super.initState();
  //   getProductStockInwardDetailsForProductCode(skuToUpdate.toString());
  //   {
  //     if(kDebugMode)
  //       {
  //         print('SingleProductStockInwardState:SKU$skuToUpdate');
  //         print('SingleProductStockInwardState:SKU$skuToUpdate');
  //         print('SingleProductStockInwardState:Stock Inward Qty:$singleProductStockInwardQuantity');
  //       }
  //     singleProductStockInwardUploading = true;
  //     singleProductStockInwardUploadSuccessful = false;
  //
  //     var stockInwardTime = DateFormat('HH:mm:ss').format(
  //         DateTime.now()).toString();
  //     var stockInwardDate = DateFormat('yyyy-MM-dd').format(
  //         DateTime.now()).toString();
  //     var stockInwardInvoiceId = DateFormat('yyyyMMddHHmmss').format(
  //         DateTime.now()).toString();
  //     var stockInwardQty = singleProductStockInwardQuantity;
  //     var stockInwardTillDate = 0.0;
  //
  //     FirebaseDatabase.instance
  //         .ref()
  //         .child('stores')
  //         .child('KIRANAWALA_STORE_11')
  //         .child('products')
  //         .child(skuToUpdate.toString())
  //         .child('stockInwards')
  //         .child('stockInwardTillDate')
  //         .once()
  //         .then((stockInwardTillDateDatabaseEvent) {
  //       if (
  //       stockInwardTillDateDatabaseEvent.snapshot.value !=
  //           null) {
  //         if (kDebugMode) {
  //           print(stockInwardTillDateDatabaseEvent.snapshot.value);
  //         }
  //         stockInwardTillDate =
  //             double.parse(stockInwardTillDateDatabaseEvent.snapshot.value
  //                 .toString());
  //         if (kDebugMode) {
  //           print(stockInwardTillDate);
  //         }
  //       }
  //       stockInwardTillDate = stockInwardTillDate +
  //           stockInwardQty;
  //
  //       FirebaseDatabase.instance
  //           .ref()
  //           .child('stores')
  //           .child('KIRANAWALA_STORE_11')
  //           .child('products')
  //           .child(skuToUpdate.toString())
  //           .child('stockInwards')
  //           .child('invoices')
  //           .child(
  //           stockInwardInvoiceId)
  //           .update(<String, dynamic>
  //       {
  //         'qty': stockInwardQty,
  //         'mode': 'Manual',
  //         'invoiceId': stockInwardInvoiceId,
  //         'date': stockInwardDate,
  //         'time': stockInwardTime,
  //         'timeStamp': DateTime.now().toString()
  //       }).then((value) {
  //         if (kDebugMode) {
  //           print(
  //               'Stock Inward Updated Successfully.');
  //         }
  //         FirebaseDatabase.instance
  //             .ref()
  //             .child('stores')
  //             .child('KIRANAWALA_STORE_11')
  //             .child('products')
  //             .child(skuToUpdate.toString())
  //             .child('stockInwards')
  //             .child(DateFormat('yyyy').format(
  //             DateTime.now()).toString())
  //             .child(DateFormat('MM')
  //             .format(DateTime.now())
  //             .toString())
  //             .child(DateFormat('dd')
  //             .format(DateTime.now())
  //             .toString())
  //             .set(<String, dynamic>
  //         {
  //           'invoiceId': stockInwardInvoiceId,
  //           'qty': stockInwardQty,
  //         }).then((value) {
  //           if (kDebugMode) {
  //             print(
  //                 'Stock Inward Updated Successfully.');
  //           }
  //           FirebaseDatabase.instance
  //               .ref()
  //               .child('stores')
  //               .child('KIRANAWALA_STORE_11')
  //               .child('products')
  //               .child(skuToUpdate.toString())
  //               .child('stockInwards')
  //               .update(<String, dynamic>
  //           {
  //             'recentStockInwardTime': stockInwardTime,
  //             'recentStockInwardDate': stockInwardDate,
  //             'recentStockInwardInvoiceId': stockInwardInvoiceId,
  //             'recentStockInwardQty': stockInwardQty,
  //             'stockInwardTillDate': stockInwardTillDate
  //           }).then((value) {
  //             if (kDebugMode) {
  //               print(
  //                   'Stock Inward Updated Successfully.');
  //             }
  //             productStockInwardUpdateStatus = 'SUCCESS';
  //             setState(() {
  //               singleProductStockInwardUploadSuccessful =  true;
  //               singleProductStockInwardUploading = false;
  //             });
  //           }).catchError((dynamic error) {
  //             productUpdateStatus = 'FAILURE';
  //             if (kDebugMode) {
  //               print('STOCK INWARD UPDATE FAILED:$skuToUpdate');
  //             }
  //             setState(() {
  //               singleProductStockInwardUploadSuccessful = false;
  //               singleProductStockInwardUploading = false;
  //             });
  //           });
  //         });
  //
  //       });
  //     });
  //
  //
  //     FirebaseDatabase.instance.ref()
  //         .child('stores')
  //         .child('KIRANAWALA_STORE_11')
  //         .child('stockInwards')
  //         .child(DateFormat('ddMMyyyy').format(DateTime.now()).toString())
  //         .child(productSearchResult.productID.toString())
  //         .child('stockInwardQty')
  //         .once()
  //         .then((stockInwardQtyDatabaseEvent){
  //       double stockInwardQty = 0;
  //       if(stockInwardQtyDatabaseEvent.snapshot.value != null) {
  //         stockInwardQty = double.parse(
  //             stockInwardQtyDatabaseEvent.snapshot.value.toString());
  //       }
  //       stockInwardQty = stockInwardQty + singleProductStockInwardQuantity;
  //
  //       FirebaseDatabase.instance.ref()
  //           .child('stores')
  //           .child('KIRANAWALA_STORE_11')
  //           .child('stockInwards')
  //           .child(DateFormat('ddMMyyyy').format(DateTime.now()).toString())
  //           .child(productSearchResult.productID.toString())
  //           .set(<String,dynamic>{
  //         'productCode': productSearchResult.productID,
  //         'productBarCode':productSearchResult.productBarCode,
  //         'productName': productSearchResult.productName,
  //         'productPrice': productSearchResult.productPrice,
  //         'stockInwardQty': stockInwardQty
  //       });
  //     });
  //
  //     FirebaseDatabase.instance.ref()
  //         .child('stores')
  //         .child('KIRANAWALA_STORE_11')
  //         .child('products')
  //         .child(productSearchResult.productID.toString())
  //         .child('stockInwards')
  //         .child('invoices')
  //         .child('KIRANAWALA_STORE_11_${DateFormat('ddMMyyyy_HHmmss_SSS').format(DateTime.now())}')
  //         .update(<String, dynamic>{
  //       'stockInwardQty':singleProductStockInwardQuantity,
  //       'date':DateFormat('ddMMyyyy').format(DateTime.now()).toString(),
  //       'time':DateFormat('HHmmss-SSS').format(DateTime.now()).toString(),
  //       'mode':'manual',
  //       'invoiceId':'KIRANAWALA_STORE_11' + '_' + DateFormat('ddMMyyyy_HHmmss_SSS').format(DateTime.now()).toString()
  //     }).then((dynamic stockInwardsUpdateStatus){
  //       if (kDebugMode) {
  //         print('stockInward updated successfully.');
  //       }
  //       FirebaseDatabase.instance.ref()
  //           .child('stores')
  //           .child('KIRANAWALA_STORE_11')
  //           .child('products')
  //           .child(productSearchResult.productID.toString())
  //           .child('stockInwards')
  //           .update(<String, dynamic>{
  //         'recentStockInwardDate':DateFormat('ddMMyyyy').format(DateTime.now()).toString(),
  //         'recentStockInwardTime':DateFormat('HHmmss-SSS').format(DateTime.now()).toString(),
  //         'recentStockInwardQty':singleProductStockInwardQuantity,
  //         'recentStockInwardInvoiceId':'KIRANAWALA_STORE_11' + '_' + DateFormat('ddMMyyyy_HHmmss_SSS').format(DateTime.now()).toString()
  //       });
  //       // FirebaseDatabase
  //       //     .instance
  //       //     .ref()
  //       //     .child('stores')
  //       //     .child('KIRANAWALA_STORE_11')
  //       //     .child('products')
  //       //     .child(skuToUpdate.toString())
  //       //     .child('stockInwards')
  //       //     .child('stockInwardTillDate')
  //       //     .runTransaction((mutableData) async{
  //       //   mutableData.value =(mutableData.value??0) + singleProductStockInwardQuantity;
  //       //   return mutableData;
  //       // } as TransactionHandler);
  //     });
  //     FirebaseDatabase.instance.ref()
  //         .child('stores')
  //         .child('KIRANAWALA_STORE_11')
  //         .child('products')
  //         .child(productSearchResult.productID.toString())
  //         .child('basicDetails')
  //         .update(<String, dynamic>{
  //       'productCode':productSearchResult.productID,
  //       'productBarcode':productSearchResult.productBarCode,
  //       'productName':productSearchResult.productName,
  //       'productPrice':productSearchResult.productPrice,
  //       'productImageURL':productSearchResult.productImageURL,
  //       'productCategory':productSearchResult.productCategory,
  //       'productBrand':productSearchResult.productBrand,
  //     });
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    if (retrievingStockInwardDetails) {
      return WillPopScope(
        onWillPop: () async {
          // singleProductStockInwardQuantity = 0;
          // stockInwardQuantityAvailable = false;
          imProductFound = true;
          Navigator.pop(context);
          Navigator.of(context).push<dynamic>(
              MaterialPageRoute<dynamic>(builder: (BuildContext context) {
            return const InventoryManager();
          }));
          return true;
        },
        child: Scaffold(
          resizeToAvoidBottomInset: false,
          appBar: AppBar(
            centerTitle: true,
            title: const Text('STOCK INWARD',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: 'Montserrat',
                  fontSize: 14.0,
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                )),
            automaticallyImplyLeading: false,
            leading: IconButton(
              icon: const Icon(Icons.keyboard_backspace),
              onPressed: () {
                singleProductStockInwardQuantity = 0;
                stockInwardQuantityAvailable = false;

                imProductFound = false;
                Navigator.of(context).push<dynamic>(
                    MaterialPageRoute<dynamic>(builder: (BuildContext context) {
                  return const InventoryManager();
                }));
              },
            ),
          ),
          body: SingleChildScrollView(
            child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Center(
                      child: Image.network(stockPositionProductSearchResult.productImageURL,
                          width: MediaQuery.of(context).size.width,
                          height: MediaQuery.of(context).size.height / 3,
                          fit: BoxFit.contain)),
                  Center(
                      child: Text(stockPositionProductSearchResult.productName.toString())),
                  Padding(
                      padding: const EdgeInsets.fromLTRB(
                        8,
                        2,
                        8,
                        2,
                      ),
                      child: Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.rectangle,
                          color: const Color(0xFFFFFFFF),
                          border: Border.all(color: Colors.blueGrey),
                        ),
                        child: Row(
                          children: [
                            const Expanded(
                              child: Text(
                                'SKU:',
                                textAlign: TextAlign.left,
                              ),
                            ),
                            Expanded(
                                child: Text(stockPositionProductSearchResult.productSKU.toString(),
                                    textAlign: TextAlign.left,
                                    style: const TextStyle(
                                        fontWeight: FontWeight.bold)))
                          ],
                        ),
                      )),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(8, 2, 8, 2),
                    child: Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.rectangle,
                        color: const Color(0xFFFFFFFF),
                        border: Border.all(color: Colors.blueGrey),
                      ),
                      child: Row(
                        children: [
                          const Expanded(
                            child: Text(
                              'BARCODE:',
                              textAlign: TextAlign.left,
                            ),
                          ),
                          Expanded(
                              child: Text(
                                  stockPositionProductSearchResult.productBarCode
                                      .toString()
                                      .toUpperCase(),
                                  textAlign: TextAlign.left,
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold)))
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(8, 2, 8, 2),
                    child: Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.rectangle,
                        color: const Color(0xFFFFFFFF),
                        border: Border.all(color: Colors.blueGrey),
                      ),
                      child: Row(
                        children: [
                          const Expanded(
                            child: Text(
                              'PRICE:',
                              textAlign: TextAlign.left,
                            ),
                          ),
                          Expanded(
                              child: Text(
                                  'Rs.${stockPositionProductSearchResult.productPrice}/-',
                                  textAlign: TextAlign.left,
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold)))
                        ],
                      ),
                    ),
                  ),
                  const Center(child: Text('RETRIEVING STOCK INWARD DETAILS')),
                  const LinearProgressIndicator(),
                ]),
          ),
        ),
      );
    } else {

      return WillPopScope(
        onWillPop: () async {
          singleProductStockInwardQuantity = 0;
          stockInwardQuantityAvailable = false;

          imProductFound = false;
          Navigator.of(context).pop(null);
          Navigator.of(context).push<dynamic>(
              MaterialPageRoute<dynamic>(builder: (BuildContext context) {
                return const InventoryManager();
              }));
          return true;
        },
        child:
        FocusScope(
        // autofocus: true,
        child: Focus(
        // autofocus: true,
        canRequestFocus: true,
        onKey: (data, event) {
          print(data);
          print(event);
          // if (event.runtimeType.toString() == 'RawKeyDownEvent') {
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
              print('stockInwardDateButtonFocusNode has Focus :' +
                  stockInwardDateButtonFocusNode.hasFocus.toString());
              print('supplierButtonFocusNode has Focus :' +
                  supplierButtonFocusNode.hasFocus.toString());
              print('stockInwardQtyFocusNode has Focus :' +
                  stockInwardQtyFocusNode.hasFocus.toString());
              print('supplierInvoiceIdButtonFocusNode has Focus :' +
                  supplierInvoiceIdButtonFocusNode.hasFocus.toString());
              print('confirmStockinwardFocusNode has Focus :' +
                  confirmStockinwardFocusNode.hasFocus.toString());
              print('stockInwardQtyAvailable:' +
                  stockInwardQuantityAvailable.toString());


              if (stockInwardDateButtonFocusNode.hasFocus) {
                FocusScope.of(context).requestFocus(supplierButtonFocusNode);
                Scrollable.ensureVisible(
                  _stockInwardSupplierContainerKey.currentContext!,
                  duration: Duration(milliseconds: 500),
                  curve: Curves.easeInOut,
                );
              }
              if (supplierButtonFocusNode.hasFocus) {
                FocusScope.of(context).requestFocus(supplierInvoiceIdButtonFocusNode);
                Scrollable.ensureVisible(
                  _stockInwardSupplierInvoiceIdContainerKey.currentContext!,
                  duration: Duration(milliseconds: 500),
                  curve: Curves.easeInOut,
                );
              }
              if (supplierInvoiceIdButtonFocusNode.hasFocus) {
                FocusScope.of(context).requestFocus(stockInwardQtyFocusNode);
                Scrollable.ensureVisible(
                  _stockInwardQtyContainerKey.currentContext!,
                  duration: Duration(milliseconds: 500),
                  curve: Curves.easeInOut,
                );
              }
              if (stockInwardQtyFocusNode.hasFocus) {
                // if(stockInwardQuantityAvailable)
                // {
                FocusScope.of(context).requestFocus(
                    requestLandingPriceButtonFocusNode);
                Scrollable.ensureVisible(
                  _stockInwardRequestLandingPriceContainerKey.currentContext!,
                  duration: Duration(milliseconds: 500),
                  curve: Curves.easeInOut,
                );
                // }
                // else
                //  {
                //     FocusScope.of(context).requestFocus(stockInwardDateButtonFocusNode);
                //  }
              }
              if (requestLandingPriceButtonFocusNode.hasFocus) {
                FocusScope.of(context).requestFocus(
                    confirmStockinwardFocusNode);
                Scrollable.ensureVisible(
                  _stockInwardConfirmStockInwardContainerKey.currentContext!,
                  duration: Duration(milliseconds: 500),
                  curve: Curves.easeInOut,
                );
              }
              if (confirmStockinwardFocusNode.hasFocus) {
                FocusScope.of(context).requestFocus(
                    stockInwardDateButtonFocusNode);
                Scrollable.ensureVisible(
                  _stockInwardDateContainerKey.currentContext!,
                  duration: Duration(milliseconds: 500),
                  curve: Curves.easeInOut,
                );
              }

              setState(() {});
              print('FocusScope -> Focus ->arrowDown:Handled');
              return KeyEventResult.handled;
            }
            if (event.isKeyPressed(LogicalKeyboardKey.arrowUp)) {
              print('FocusScope:Arrow Key Down Pressed.');
              print('stockInwardDateButtonFocusNode has Focus :' +
                  stockInwardDateButtonFocusNode.hasFocus.toString());
              print('supplierButtonFocusNode has Focus :' +
                  supplierButtonFocusNode.hasFocus.toString());
              print('stockInwardQtyFocusNode has Focus :' +
                  stockInwardQtyFocusNode.hasFocus.toString());
              print('confirmStockinwardFocusNode has Focus :' +
                  confirmStockinwardFocusNode.hasFocus.toString());
              print('stockInwardQtyAvailable:' +
                  stockInwardQuantityAvailable.toString());


              if (stockInwardDateButtonFocusNode.hasFocus) {
                FocusScope.of(context).requestFocus(
                    confirmStockinwardFocusNode);
                Scrollable.ensureVisible(
                  _stockInwardConfirmStockInwardContainerKey.currentContext!,
                  duration: Duration(milliseconds: 500),
                  curve: Curves.easeInOut,
                );
              }
              if (supplierButtonFocusNode.hasFocus) {
                FocusScope.of(context).requestFocus(
                    stockInwardDateButtonFocusNode);
                Scrollable.ensureVisible(
                  _stockInwardDateContainerKey.currentContext!,
                  duration: Duration(milliseconds: 500),
                  curve: Curves.easeInOut,
                );
              }
              if (supplierInvoiceIdButtonFocusNode.hasFocus) {
                FocusScope.of(context).requestFocus(
                    supplierButtonFocusNode);
                Scrollable.ensureVisible(
                  _stockInwardSupplierContainerKey.currentContext!,
                  duration: Duration(milliseconds: 500),
                  curve: Curves.easeInOut,
                );
              }
              if (stockInwardQtyFocusNode.hasFocus) {
                // if(stockInwardQuantityAvailable)
                // {
                FocusScope.of(context).requestFocus(supplierButtonFocusNode);
                Scrollable.ensureVisible(
                  _stockInwardSupplierInvoiceIdContainerKey.currentContext!,
                  duration: Duration(milliseconds: 500),
                  curve: Curves.easeInOut,
                );
                // }
                // else
                //  {
                //     FocusScope.of(context).requestFocus(stockInwardDateButtonFocusNode);
                //  }
              }
              if (requestLandingPriceButtonFocusNode.hasFocus) {
                FocusScope.of(context).requestFocus(stockInwardQtyFocusNode);
                Scrollable.ensureVisible(
                  _stockInwardQtyContainerKey.currentContext!,
                  duration: Duration(milliseconds: 500),
                  curve: Curves.easeInOut,
                );
              }
              if (confirmStockinwardFocusNode.hasFocus) {
                FocusScope.of(context).requestFocus(
                    requestLandingPriceButtonFocusNode);
                Scrollable.ensureVisible(
                  _stockInwardRequestLandingPriceContainerKey.currentContext!,
                  duration: Duration(milliseconds: 500),
                  curve: Curves.easeInOut,
                );
              }

              setState(() {});
              print('FocusScope -> Focus ->arrowDown:Handled');
              return KeyEventResult.handled;
            }
            if (event.isKeyPressed(LogicalKeyboardKey.tab)) {
              print('FocusScope -> Focus ->Tab:Handled');
              return KeyEventResult.handled;
            }
            if (event.isKeyPressed(LogicalKeyboardKey.escape)) {
              print('FocusScope -> Focus -> Escape: Handled');
              singleProductStockInwardQuantity = 0;
              stockInwardQuantityAvailable = false;

              imProductFound = false;
              Navigator.of(context).pop(null);
              Navigator.of(context).push<dynamic>(
                  MaterialPageRoute<dynamic>(builder: (BuildContext context) {
                    return const InventoryManager();
                  }));
              print('FocusScope -> Focus ->Escape:Handled');
              return KeyEventResult.handled;
            }
            if (event.isKeyPressed(LogicalKeyboardKey.enter) ||
                event.isKeyPressed(LogicalKeyboardKey.numpadEnter)) {
              print('FocusScope -> Focus ->Enter:Pressed');

              print('FocusScope:Arrow Key Down Pressed.');
              print('stockInwardDateButtonFocusNode has Focus :' +
                  stockInwardDateButtonFocusNode.hasFocus.toString());
              print('supplierButtonFocusNode has Focus :' +
                  supplierButtonFocusNode.hasFocus.toString());
              print('stockInwardQtyFocusNode has Focus :' +
                  stockInwardQtyFocusNode.hasFocus.toString());
              print('confirmStockinwardFocusNode has Focus :' +
                  confirmStockinwardFocusNode.hasFocus.toString());

              if (stockInwardDateButtonFocusNode.hasFocus) {
                Navigator.of(context).push<dynamic>(
                    MaterialPageRoute(builder: (BuildContext context) {
                      return RequestDate();
                    })).then((value) {
                  print(
                      'SingleProductStockInward->RequestDate->Returned Date:' +
                          value.toString());
                  singleProductStockInwardStockInwardDate = value.toString().substring(6, 8) + '-' +
                      monthNumtoString[value.toString().substring(4, 6)]! + '-' +
                      value.toString().substring(0, 4);
                  print(
                      'SingleProductStockInward->RequestDate->stockInwardDate:' +
                          singleProductStockInwardStockInwardDate.toString());
                  // FocusScope.of(context).requestFocus(supplierButtonFocusNode);
                  setState(() {

                  });
                });

                // showDatePickerDialog(
                //   context: context,
                //   minDate: DateTime(2024, 06, 01),
                //   maxDate: DateTime.now(),
                // ).then((value){
                //   print(value);
                //   DateTime? selectedDate = value;
                //   print(selectedDate.toString());
                //
                //   stockInwardDate = selectedDate.toString().substring(8,10) + '-' + months[selectedDate.toString().substring(5,7)]! + '-' + selectedDate.toString().substring(0,4);
                //   print('SingleProductStockInward -> stockInwardDate ->');
                //   stockInwardDateTimeStamp = DateFormat('yyyyMMdd')
                //       .format(selectedDate!) + DateFormat('HHmmssSSS').format(DateTime.now());
                //   if (kDebugMode) {
                //     print('SingleProductStockInward - > Selected Date:$stockInwardDate');
                //     print('SingleProductStockInward - > Selected DateSelected Date TimeStamp:$stockInwardDateTimeStamp');
                //   }
                //   setState(() {});
                // });
              }
              if (supplierButtonFocusNode.hasFocus) {
                Navigator.of(context).push<dynamic>(
                    MaterialPageRoute<dynamic>(
                        builder: (BuildContext context) {
                          return const SelectSupplier();
                        })).then((dynamic returnedSupplier) {
                  if (returnedSupplier != null) {
                    singleProductStockInwardSelectedSupplier =
                        returnedSupplier.toString();
                    singleProductStockInwardSupplierInvoiceId = DateFormat('ddMMMyyyyHHmmssSSS').format(DateTime.now()).toUpperCase();
                    if (kDebugMode) {
                      print(
                          'Selected Supplier:$singleProductStockInwardSelectedSupplier');
                    }
                    // FocusScope.of(context).requestFocus(
                    //     stockInwardQtyFocusNode);
                    setState(() {});
                  }
                });
              }
              if (supplierInvoiceIdButtonFocusNode.hasFocus) {
                Navigator.of(context).push<dynamic>(
                    MaterialPageRoute<dynamic>(
                        builder: (BuildContext context) {
                          return const SelectSupplierInvoiceId();
                        })).then((dynamic returnedSupplierInvoiceId) {
                  if (returnedSupplierInvoiceId != null) {
                    singleProductStockInwardSupplierInvoiceId =
                        returnedSupplierInvoiceId.toString();
                    if (kDebugMode) {
                      print(
                          'Selected Supplier Invoice Id:$singleProductStockInwardSupplierInvoiceId');
                    }
                    // FocusScope.of(context).requestFocus(
                    //     stockInwardQtyFocusNode);
                    setState(() {});
                  }
                });
              }
              if (stockInwardQtyFocusNode.hasFocus) {
                Navigator.of(context).push<dynamic>(
                    MaterialPageRoute<dynamic>(
                        builder: (BuildContext context) {
                          return SingleProductStockInwardRequestQty();
                        })).then((dynamic value) {
                  if (kDebugMode) {
                    print(value);
                  }
                  if (value != null) {
                    singleProductStockInwardQuantity =
                        double.parse(value.toString());
                    stockInwardQuantityAvailable = true;
                    // FocusScope.of(context).requestFocus(
                    //     requestLandingPriceButtonFocusNode);
                    setState(() {

                    });
                  }
                });
                return KeyEventResult.handled;
              }
              if (requestLandingPriceButtonFocusNode.hasFocus) {
                if (stockInwardQuantityAvailable) {
                  Navigator.of(context).push<dynamic>(
                      MaterialPageRoute<dynamic>(
                          builder: (BuildContext context) {
                            return RequestLandingPrice();
                          })).then((dynamic returnedUnitLandingPrice) {
                    if (returnedUnitLandingPrice != null) {
                      singleProductStockInwardUnitLandingPrice = double.parse(
                          returnedUnitLandingPrice.toString());
                      singleProductStockInwardMargin = (double.parse(
                          stockPositionProductSearchResult.productPrice.toString())
                          - double.parse(
                              singleProductStockInwardUnitLandingPrice
                                  .toString()));
                      singleProductStockInwardMarginAsPercentage =
                          (singleProductStockInwardMargin /
                              singleProductStockInwardUnitLandingPrice) * 100;

                      singleProductStockInwardCGSTAmount =
                          singleProductStockInwardCGSTSlab *
                              singleProductStockInwardQuantity *
                              singleProductStockInwardTaxableUnitPrice / 100;
                      singleProductStockInwardCGSTUnitAmount =
                          singleProductStockInwardCGSTSlab *
                              singleProductStockInwardTaxableUnitPrice / 100;

                      singleProductStockInwardSGSTUnitAmount =
                          singleProductStockInwardSGSTSlab *
                              singleProductStockInwardTaxableUnitPrice / 100;
                      singleProductStockInwardSGSTAmount =
                          singleProductStockInwardSGSTSlab *
                              singleProductStockInwardQuantity *
                              singleProductStockInwardTaxableUnitPrice / 100;

                      singleProductStockInwardIGSTUnitAmount =
                          singleProductStockInwardIGSTSlab *
                              singleProductStockInwardTaxableUnitPrice / 100;
                      singleProductStockInwardIGSTAmount =
                          singleProductStockInwardIGSTSlab *
                              singleProductStockInwardQuantity *
                              singleProductStockInwardTaxableUnitPrice / 100;

                      singleProductStockInwardCESSUnitAmount =
                          singleProductStockInwardCESSSlab *
                              singleProductStockInwardTaxableUnitPrice / 100;
                      singleProductStockInwardCESSAmount =
                          singleProductStockInwardCESSSlab *
                              singleProductStockInwardQuantity *
                              singleProductStockInwardTaxableUnitPrice / 100;

                      singleProductStockInwardTotalGSTAmount =
                          singleProductStockInwardCGSTAmount +
                              singleProductStockInwardSGSTAmount +
                              singleProductStockInwardIGSTAmount +
                              singleProductStockInwardCESSAmount;

                      singleProductStockInwardTotalGSTUnitAmount =
                          singleProductStockInwardCGSTUnitAmount +
                              singleProductStockInwardSGSTUnitAmount +
                              singleProductStockInwardIGSTUnitAmount +
                              singleProductStockInwardCESSUnitAmount;


                      if (kDebugMode) {
                        print('Margin Value:' +
                            singleProductStockInwardMargin.toStringAsFixed(2));
                        print('Gross Unit Price (After Discount):' +
                            singleProductStockInwardGrossUnitPrice
                                .toStringAsFixed(2));
                        print('Landing Price:' +
                            singleProductStockInwardUnitLandingPrice
                                .toStringAsFixed(2));
                        print('Margin Percentage:' +
                            singleProductStockInwardMarginAsPercentage
                                .toStringAsFixed(2));
                        print('CGST Slab:' +
                            singleProductStockInwardCGSTSlab.toString());
                        print('SGST Slab:' +
                            singleProductStockInwardSGSTSlab.toString());
                        print('IGST Slab:' +
                            singleProductStockInwardIGSTSlab.toString());
                        print('CESS Slab:' +
                            singleProductStockInwardCESSSlab.toString());

                        print('CGST Amount:' +
                            singleProductStockInwardCGSTAmount.toString());
                        print('SGST Amount:' +
                            singleProductStockInwardCGSTAmount.toString());
                        print('IGST Amount:' +
                            singleProductStockInwardIGSTAmount.toString());
                        print('CESS Amount:' +
                            singleProductStockInwardCESSAmount.toString());
                        print('Total GST Amount:' +
                            singleProductStockInwardTotalGSTAmount.toString());
                      }
                      FocusScope.of(context).requestFocus(
                          confirmStockinwardFocusNode);
                      setState(() {});
                    }
                  });
                }
              }
              if (confirmStockinwardFocusNode.hasFocus) {
                Navigator.of(context).pop();
                Navigator.of(context).push<dynamic>(
                    MaterialPageRoute<dynamic>(
                        builder: (BuildContext context) {
                          return const SingleProductStockInwardConfirmDate();
                        }));
              }
              print('FocusScope -> Focus ->Enter:Handled');
              return KeyEventResult.handled;
            }
          // }
          // else {
          //   return KeyEventResult.ignored;
          // }
          return KeyEventResult.ignored;
        },
        child: Scaffold(
          resizeToAvoidBottomInset: false,
          appBar: AppBar(
            centerTitle: true,
            title: const Text('SINGLE PRODUCT STOCK INWARD',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: 'Montserrat',
                  fontSize: 14.0,
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                )),
            automaticallyImplyLeading: false,
            leading: IconButton(
              icon: const Icon(Icons.keyboard_backspace),
              onPressed: () {
                singleProductStockInwardQuantity = 0;
                stockInwardQuantityAvailable = false;

                imProductFound = false;
                Navigator.of(context).push<dynamic>(
                    MaterialPageRoute<dynamic>(builder: (BuildContext context) {
                  return const InventoryManager();
                }));
              },
            ),
          ),
          body: SingleChildScrollView(
            child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Center(
                      child: Image.network(stockPositionProductSearchResult.productImageURL,
                          width: MediaQuery.of(context).size.width,
                          height: MediaQuery.of(context).size.height / 3,
                          fit: BoxFit.contain)),
                  Center(
                      child: Text(stockPositionProductSearchResult.productName.toString())),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(8, 2, 8, 2),
                    child: Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.rectangle,
                        color: const Color(0xFFFFFFFF),
                        border: Border.all(color: Colors.blueGrey),
                      ),
                      child: Row(
                        children: [
                          const Expanded(
                            child: Text(
                              'SKU:',
                              textAlign: TextAlign.left,
                            ),
                          ),
                          Expanded(
                              child: Text(stockPositionProductSearchResult.productSKU.toString(),
                                  textAlign: TextAlign.left,
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold)))
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(8, 2, 8, 2),
                    child: Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.rectangle,
                        color: const Color(0xFFFFFFFF),
                        border: Border.all(color: Colors.blueGrey),
                      ),
                      child: Row(
                        children: [
                          const Expanded(
                            child: Text(
                              'BARCODE:',
                              textAlign: TextAlign.left,
                            ),
                          ),
                          Expanded(
                              child: Text(
                                  stockPositionProductSearchResult.productBarCode
                                      .toString()
                                      .toUpperCase(),
                                  textAlign: TextAlign.left,
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold)))
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(8, 2, 8, 2),
                    child: Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.rectangle,
                        color: const Color(0xFFFFFFFF),
                        border: Border.all(color: Colors.blueGrey),
                      ),
                      child: Row(
                        children: [
                          const Expanded(
                            child: Text(
                              'PRICE:',
                              textAlign: TextAlign.left,
                            ),
                          ),
                          Expanded(
                              child: Text(
                                  'Rs.${stockPositionProductSearchResult.productPrice}/-',
                                  textAlign: TextAlign.left,
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold)))
                        ],
                      ),
                    ),
                  ),
                  InkWell(
                    onTap: () {
                      print(stockInwardInvoiceList);
                      selectedSKUForStockInwardHistory =
                          stockPositionProductSearchResult.productSKU;
                      Navigator.of(context).push<dynamic>(
                          MaterialPageRoute<dynamic>(
                              builder: (BuildContext context) {
                        return const RetrieveAndShowProductStockInwardHistory();
                      }));
                    },
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(8, 2, 8, 2),
                      child: Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.rectangle,
                          color: Colors.grey,
                          border: Border.all(color: Colors.blueGrey),
                        ),
                        child: Row(
                          children: [
                            const Expanded(
                              child: Text(
                                'STOCK INWARD TILL DATE:',
                                textAlign: TextAlign.left,
                              ),
                            ),
                            Expanded(
                                child: Text('$stockInwardTillDate',
                                    textAlign: TextAlign.left,
                                    style: const TextStyle(
                                        fontWeight: FontWeight.bold)))
                          ],
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(8, 2, 8, 2),
                    child: Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.rectangle,
                        color: const Color(0xFFFFFFFF),
                        border: Border.all(color: Colors.blueGrey),
                      ),
                      child: Row(
                        children: [
                          const Expanded(
                            child: Text(
                              'PREVIOUS STOCK INWARD DATE:',
                              textAlign: TextAlign.left,
                            ),
                          ),
                          Expanded(
                              child: Text(recentStockInwardDate,
                                  textAlign: TextAlign.left,
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold)))
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(8, 2, 8, 2),
                    child: Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.rectangle,
                        color: const Color(0xFFFFFFFF),
                        border: Border.all(color: Colors.blueGrey),
                      ),
                      child: Row(
                        children: [
                          const Expanded(
                            flex: 8,
                            child: Text(
                              'PREVIOUS STOCK INWARD TIME:',
                              textAlign: TextAlign.left,
                            ),
                          ),
                          Expanded(
                              flex: 4,
                              child: Text(recentStockInwardTime,
                                  textAlign: TextAlign.left,
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold)))
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(8, 2, 8, 2),
                    child: Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.rectangle,
                        color: const Color(0xFFFFFFFF),
                        border: Border.all(color: Colors.blueGrey),
                      ),
                      child: Row(
                        children: [
                          const Expanded(
                            flex: 8,
                            child: Text(
                              'PREVIOUS STOCK INWARD QUANTITY:',
                              textAlign: TextAlign.left,
                            ),
                          ),
                          Expanded(
                              flex: 4,
                              child: Text(recentStockInwardQty.toString(),
                                  textAlign: TextAlign.left,
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold)))
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(8, 2, 8, 2),
                    child: Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.rectangle,
                        color: const Color(0xFFFFFFFF),
                        border: Border.all(color: Colors.blueGrey),
                      ),
                      child: Row(
                        children: [
                          const Expanded(
                            flex: 8,
                            child: Text(
                              'PREVIOUS SUPPLIER:',
                              textAlign: TextAlign.left,
                            ),
                          ),
                          Expanded(
                              flex: 4,
                              child: Text(recentStockInwardSupplier.toString(),
                                  textAlign: TextAlign.left,
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold)))
                        ],
                      ),
                    ),
                  ),
                  SizedBox(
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
                              Navigator.of(context).push<dynamic>(MaterialPageRoute(builder: (BuildContext context){
                                return RequestDate();
                              })).then((value){
                                singleProductStockInwardStockInwardDate = value;
                                print('SingleProductStockInward->RequestDate->Returned Date Object:' + stockInwardDate);
                                setState(() {

                                });
                              });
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
                            child: Text(singleProductStockInwardStockInwardDate.toString(),
                                textAlign: TextAlign.left,
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold))),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(8, 2, 8, 2),
                    child: RawKeyboardListener(
                      focusNode:supplierButtonFocusNode,
                      onKey: null,
                      child: Container(
                        key:_stockInwardSupplierContainerKey,
                        child: Row(
                          children: [
                            Expanded(
                                child: ElevatedButton(
                                    style: ButtonStyle(
                                        backgroundColor: (supplierButtonFocusNode.hasFocus)?MaterialStatePropertyAll(Colors.greenAccent):MaterialStatePropertyAll(Colors.blueGrey)
                                    ),
                                    onPressed: () {
                                      Navigator.of(context).push<dynamic>(
                                          MaterialPageRoute<dynamic>(
                                              builder: (BuildContext context) {
                                        return const SelectSupplier();
                                      })).then((dynamic returnedSupplier) {
                                        if (returnedSupplier != null) {
                                          singleProductStockInwardSelectedSupplier =
                                              returnedSupplier.toString();
                                          singleProductStockInwardSupplierInvoiceId = DateFormat('ddMMMyyyyHHmmssSSS').format(DateTime.now()).toUpperCase();
                                          if (kDebugMode) {
                                            print(
                                                'Selected Supplier:$singleProductStockInwardSelectedSupplier');
                                          }
                                          setState(() {});
                                        }
                                        // FocusScope.of(context).requestFocus(stockInwardQtyFocusNode);
                                      });
                                    },
                                    child: Text(singleProductStockInwardSelectedSupplier.toString(),
                                        textAlign: TextAlign.left,
                                        style: const TextStyle(
                                            color:Colors.white,
                                            fontWeight: FontWeight.bold))))
                          ],
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(8, 2, 8, 2),
                    child: RawKeyboardListener(
                      focusNode:supplierInvoiceIdButtonFocusNode,
                      onKey: null,
                      child: Container(
                        key:_stockInwardSupplierInvoiceIdContainerKey,
                        child: Row(
                          children: [
                            Expanded(
                                child: ElevatedButton(
                                    style: ButtonStyle(
                                        backgroundColor: (supplierInvoiceIdButtonFocusNode.hasFocus)?MaterialStatePropertyAll(Colors.greenAccent):MaterialStatePropertyAll(Colors.blueGrey)
                                    ),
                                    onPressed: () {
                                      Navigator.of(context).push<dynamic>(
                                          MaterialPageRoute<dynamic>(
                                              builder: (BuildContext context) {
                                                return const SelectSupplierInvoiceId();
                                              })).then((dynamic returnedSupplierInvoiceId) {
                                        if (returnedSupplierInvoiceId != null) {
                                          singleProductStockInwardSupplierInvoiceId =
                                              returnedSupplierInvoiceId.toString();
                                          if (kDebugMode) {
                                            print(
                                                'Selected Supplier Invoice Id:$singleProductStockInwardSupplierInvoiceId');
                                          }
                                          setState(() {});
                                        }
                                        // FocusScope.of(context).requestFocus(stockInwardQtyFocusNode);
                                      });
                                    },
                                    child: Text(singleProductStockInwardSupplierInvoiceId.toString(),
                                        textAlign: TextAlign.left,
                                        style: const TextStyle(
                                            fontWeight: FontWeight.bold))))
                          ],
                        ),
                      ),
                    ),
                  ),
                  SizedBox(
                      width: MediaQuery.of(context).size.width,
                      child: Column(
                        children: [
                          RawKeyboardListener(
                            focusNode:stockInwardQtyFocusNode,
                            onKey: null,
                            child: Container(
                              key:_stockInwardQtyContainerKey,
                              width: MediaQuery.of(context).size.width,
                              padding: const EdgeInsets.all(8.0),
                              child: ElevatedButton(
                                  style: ButtonStyle(
                                      backgroundColor: (stockInwardQtyFocusNode.hasFocus)?MaterialStatePropertyAll(Colors.greenAccent):MaterialStatePropertyAll(Colors.blueGrey)
                                  ),
                                  onPressed: () {
                                    Navigator.of(context).push<dynamic>(
                                        MaterialPageRoute<dynamic>(
                                            builder: (BuildContext context) {
                                              return SingleProductStockInwardRequestQty();
                                            })).then((dynamic value) {
                                      if (kDebugMode) {
                                        print(value);
                                      }
                                      if (value != null) {
                                        singleProductStockInwardQuantity =
                                            double.parse(value.toString());
                                        stockInwardQuantityAvailable = true;
                                        // FocusScope.of(context).requestFocus(requestLandingPriceButtonFocusNode);
                                        setState(() {
                                          // FocusScope.of(context).requestFocus(confirmStockinwardFocusNode);
                                        });
                                      }
                                    });
                                  },
                                  child: Text('QTY:' +
                                      singleProductStockInwardQuantity
                                          .toString())),
                            ),
                          ),
                          // Container(
                          //   width:MediaQuery.of(context).size.width,
                          //   padding: const EdgeInsets.all(8.0),
                          //   child: ElevatedButton(
                          //       onPressed: (){
                          //         Navigator.of(context).push<dynamic>(
                          //             MaterialPageRoute<dynamic>(
                          //                 builder:(BuildContext context){
                          //                   return const RequestQuantity();
                          //                 }
                          //             )
                          //         ).then((dynamic value) {
                          //           if (kDebugMode) {
                          //             print(value);
                          //           }
                          //           if (value != null) {
                          //             singleProductStockInwardQuantity =
                          //                 double.parse(value.toString());
                          //             stockInwardQuantityAvailable = true;
                          //           }
                          //         });
                          //       },
                          //       child: const Text('PROCEED')
                          //   ),
                          // ),
                        ],
                      )),
                  SizedBox(
                    width: MediaQuery.of(context).size.width,
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(8, 2, 8, 2),
                      child:
                      RawKeyboardListener(
                        focusNode:requestLandingPriceButtonFocusNode,
                        onKey: null,
                        child:Container(
                          key:_stockInwardRequestLandingPriceContainerKey,
                          decoration: BoxDecoration(
                            shape: BoxShape.rectangle,
                            color: (requestLandingPriceButtonFocusNode.hasFocus)?Colors.greenAccent:Colors.blueGrey,
                            border: Border.all(color:(requestLandingPriceButtonFocusNode.hasFocus)?Colors.greenAccent:Colors.blueGrey),
                          ),
                          child: ElevatedButton(
                              style: ButtonStyle(
                                  backgroundColor: (requestLandingPriceButtonFocusNode.hasFocus)?MaterialStatePropertyAll(Colors.greenAccent):MaterialStatePropertyAll(Colors.blueGrey)
                              ),
                              onPressed: () {
                                if(stockInwardQuantityAvailable)
                                {
                                  Navigator.of(context).push<dynamic>(
                                      MaterialPageRoute<dynamic>(
                                          builder: (BuildContext context) {
                                            return RequestLandingPrice();
                                          })).then((dynamic returnedUnitLandingPrice) {
                                    if (returnedUnitLandingPrice != null) {
                                      singleProductStockInwardUnitLandingPrice = double.parse(
                                          returnedUnitLandingPrice.toString());
                                      singleProductStockInwardMargin = (double.parse(stockPositionProductSearchResult.productPrice.toString())
                                          -  double.parse(singleProductStockInwardUnitLandingPrice.toString()));
                                      singleProductStockInwardMarginAsPercentage = (singleProductStockInwardMargin / singleProductStockInwardUnitLandingPrice) * 100;

                                      singleProductStockInwardCGSTAmount = singleProductStockInwardCGSTSlab * singleProductStockInwardQuantity * singleProductStockInwardTaxableUnitPrice / 100;
                                      singleProductStockInwardCGSTUnitAmount = singleProductStockInwardCGSTSlab * singleProductStockInwardTaxableUnitPrice / 100;
                                      singleProductStockInwardSGSTUnitAmount = singleProductStockInwardSGSTSlab * singleProductStockInwardTaxableUnitPrice / 100;
                                      singleProductStockInwardIGSTUnitAmount = singleProductStockInwardIGSTSlab * singleProductStockInwardTaxableUnitPrice / 100;
                                      singleProductStockInwardCESSUnitAmount = singleProductStockInwardCESSSlab * singleProductStockInwardTaxableUnitPrice / 100;
                                      singleProductStockInwardSGSTAmount = singleProductStockInwardSGSTSlab * singleProductStockInwardQuantity * singleProductStockInwardTaxableUnitPrice / 100;
                                      singleProductStockInwardIGSTAmount = singleProductStockInwardIGSTSlab * singleProductStockInwardQuantity * singleProductStockInwardTaxableUnitPrice / 100;
                                      singleProductStockInwardCESSAmount = singleProductStockInwardCESSSlab * singleProductStockInwardQuantity * singleProductStockInwardTaxableUnitPrice / 100;
                                      singleProductStockInwardTotalGSTAmount = singleProductStockInwardCGSTAmount + singleProductStockInwardSGSTAmount +  singleProductStockInwardIGSTAmount;
                                      singleProductStockInwardTotalGSTUnitAmount = singleProductStockInwardCGSTUnitAmount + singleProductStockInwardSGSTUnitAmount +  singleProductStockInwardIGSTUnitAmount;


                                      if (kDebugMode) {
                                        print('Margin Value:' + singleProductStockInwardMargin.toStringAsFixed(2));
                                        print('Gross Unit Price (After Discount):' + singleProductStockInwardGrossUnitPrice.toStringAsFixed(2));
                                        print('Landing Price:' + singleProductStockInwardUnitLandingPrice.toStringAsFixed(2));
                                        print('Margin Percentage:' + singleProductStockInwardMarginAsPercentage.toStringAsFixed(2));
                                        print('CGST Slab:' + singleProductStockInwardCGSTSlab.toString());
                                        print('SGST Slab:' + singleProductStockInwardSGSTSlab.toString());
                                        print('IGST Slab:' + singleProductStockInwardIGSTSlab.toString());
                                        print('CESS Slab:' + singleProductStockInwardCESSSlab.toString());

                                        print('CGST Amount:' + singleProductStockInwardCGSTAmount.toString());
                                        print('SGST Amount:' + singleProductStockInwardCGSTAmount.toString());
                                        print('IGST Amount:' + singleProductStockInwardIGSTAmount.toString());
                                        print('CESS Amount:' + singleProductStockInwardCESSAmount.toString());
                                        print('Total GST Amount:' + singleProductStockInwardTotalGSTAmount.toString());
                                      }
                                      // FocusScope.of(context).requestFocus(confirmStockinwardFocusNode);
                                      setState(() {});
                                    }
                                  });
                                }
                              },
                              child:
                              Row(children: [
                                Expanded(
                                  child: Text(
                                      singleProductStockInwardQuantity
                                          .toStringAsFixed(2),
                                      textAlign: TextAlign.left,
                                      style: const TextStyle(
                                          fontWeight: FontWeight.bold)),
                                ),
                                Expanded(
                                    child: Text('@',
                                        textAlign: TextAlign.left,
                                        style: const TextStyle(
                                            fontWeight: FontWeight.bold))),
                                Expanded(
                                  child: Text(
                                      '\u20B9' +
                                          singleProductStockInwardUnitLandingPrice.toStringAsFixed(2) +
                                          '/-',
                                      textAlign: TextAlign.left,
                                      style: const TextStyle(
                                          fontWeight: FontWeight.bold)),
                                ),
                                Expanded(
                                    child: Text(
                                        '\u20B9' +
                                            (singleProductStockInwardUnitLandingPrice *
                                                singleProductStockInwardQuantity)
                                                .toStringAsFixed(2) +
                                            '/-',
                                        textAlign: TextAlign.left,
                                        style: const TextStyle(
                                            fontWeight: FontWeight.bold))),


                              ]
                              )),
                        ),
                      ),
                    ),
                  ),
                  Column(
                    children: [
                      Row(
                        children: [
                          Expanded(
                              child:Text('Inward Qty')
                          ),
                          Expanded(
                              child:Text(singleProductStockInwardQuantity.toString())
                          )
                        ],
                      ),
                      Row(
                        children: [
                          Expanded(
                              child:Text('Gross Unit Price')
                          ),
                          Expanded(
                              child:Text('\u20B9' + singleProductStockInwardGrossUnitPrice.toStringAsFixed(2) + '/-')
                          )
                        ],
                      ),
                      Row(
                        children: [
                          Expanded(
                              child:Text('Gross Total Amount')
                          ),
                          Expanded(
                              child:Text('\u20B9' + singleProductStockInwardGrossTotalAmount.toStringAsFixed(2) + '/-')
                          )
                        ],
                      ),
                      Row(
                        children: [
                          Expanded(
                              child:Text('Scheme Discount:')
                          ),
                          Expanded(
                              child:Text('\u20B9' + singleProductStockInwardSchemeDiscount.toStringAsFixed(2) + '/-')
                          )
                        ],
                      ),
                      Row(
                        children: [
                          Expanded(
                              child:Text('Taxable Unit Price:')
                          ),
                          Expanded(
                              child:Text('\u20B9' + singleProductStockInwardTaxableUnitPrice.toStringAsFixed(2) + '/-')
                          )
                        ],
                      ),
                      Row(
                        children: [
                          Expanded(
                              child:Text('Taxable Amount:')
                          ),
                          Expanded(
                              child:Text('\u20B9' + singleProductStockInwardTaxableAmount.toStringAsFixed(2))
                          )
                        ],
                      ),
                      Row(
                        children: [
                          Expanded(
                            child:Text('CGST Slab:')
                          ),
                          Expanded(
                              child:Text(singleProductStockInwardCGSTSlab.toString() + '%')
                          )
                        ],
                      ),
                      Row(
                        children: [
                          Expanded(
                              child:Text('CGST Amount:')
                          ),
                          Expanded(
                              child:Text('\u20B9' + singleProductStockInwardCGSTAmount.toStringAsFixed(2) + '/-')
                          )
                        ],
                      ),

                      Row(
                        children: [
                          Expanded(
                              child:Text('SGST Slab:')
                          ),
                          Expanded(
                              child:Text(singleProductStockInwardSGSTSlab.toString() + '%')
                          )
                        ],
                      ),
                      Row(
                        children: [
                          Expanded(
                              child:Text('SGST Amount:')
                          ),
                          Expanded(
                              child:Text('\u20B9' +singleProductStockInwardSGSTAmount.toStringAsFixed(2) + '/')
                          )
                        ],
                      ),
                      Row(
                        children: [
                          Expanded(
                              child:Text('IGST Slab:')
                          ),
                          Expanded(
                              child:Text('\u20B9' +singleProductStockInwardIGSTSlab.toString() + '%')
                          )
                        ],
                      ),
                      Row(
                        children: [
                          Expanded(
                              child:Text('CGST Amount:')
                          ),
                          Expanded(
                              child:Text('\u20B9' +singleProductStockInwardIGSTAmount.toStringAsFixed(2) + '/-')
                          )
                        ],
                      ),
                      Row(
                        children: [
                          Expanded(
                              child:Text('CESS Slab:')
                          ),
                          Expanded(
                              child:Text(singleProductStockInwardCESSSlab.toString() + '%')
                          )
                        ],
                      ),
                      Row(
                        children: [
                          Expanded(
                              child:Text('CESS Amount:')
                          ),
                          Expanded(
                              child:Text('\u20B9' + singleProductStockInwardCESSAmount.toStringAsFixed(2) +'/-')
                          )
                        ],
                      ),
                      Row(
                        children: [
                          Expanded(
                              child:Text('UNIT GST Amount:')
                          ),
                          Expanded(
                              child:Text('\u20B9' + singleProductStockInwardTotalGSTUnitAmount.toStringAsFixed(2) +'/-')
                          )
                        ],
                      ),
                      Row(
                        children: [
                          Expanded(
                              child:Text('TOTAL GST Amount:')
                          ),
                          Expanded(
                              child:Text('\u20B9' + singleProductStockInwardTotalGSTAmount.toStringAsFixed(2) +'/-')
                          )
                        ],
                      ),
                      Row(
                        children: [
                          Expanded(
                              child:Text('UNIT LANDING PRICE:')
                          ),
                          Expanded(
                              child:Text('\u20B9' + singleProductStockInwardUnitLandingPrice.toStringAsFixed(2) +'/-')
                          )
                        ],
                      ),
                      Row(
                        children: [
                          Expanded(
                              child:Text('TOTAL LANDING AMOUNT:')
                          ),
                          Expanded(
                              child:Text('\u20B9' + singleProductStockInwardLandingPrice.toStringAsFixed(2) +'/-')
                          )
                        ],
                      ),
                      Row(
                        children: [
                          Expanded(
                              child:Text('MARGIN (AMT)')
                          ),
                          Expanded(
                              child:Text('\u20B9' + singleProductStockInwardMargin.toStringAsFixed(2) +'/-')
                          )
                        ],
                      ),
                      Row(
                        children: [
                          Expanded(
                              child:Text('MARGIN(%)')
                          ),
                          Expanded(
                              child:Text(singleProductStockInwardMarginAsPercentage.toStringAsFixed(2) +'%')
                          )
                        ],
                      ),
                    ],

                  ),
                  // if (stockInwardQuantityAvailable)
                    SizedBox(
                      width: MediaQuery.of(context).size.width,
                      child: Column(children: [
                        RawKeyboardListener(
                          focusNode:confirmStockinwardFocusNode,
                          onKey:null,
                          child: Container(
                            key:_stockInwardConfirmStockInwardContainerKey,
                            width: MediaQuery.of(context).size.width,
                            padding: const EdgeInsets.all(8.0),
                            child: ElevatedButton(
                                style: ButtonStyle(
                                    backgroundColor: (confirmStockinwardFocusNode.hasFocus)?MaterialStatePropertyAll(Colors.greenAccent):MaterialStatePropertyAll(Colors.blueGrey)
                                ),
                                onPressed: () {
                                  Navigator.of(context).pop();
                                  Navigator.of(context).push<dynamic>(
                                      MaterialPageRoute<dynamic>(
                                          builder: (BuildContext context) {
                                            return const SingleProductStockInwardConfirmDate();
                                          }));
                                },
                                child: Text('CONFIRM STOCK INWARD')),
                          ),
                        ),
                      ]),
                    )
                ]),
          ),
        ),
      )
       ));
    }
  }
}

class SingleProductStockInwardUploading extends StatefulWidget {
  const SingleProductStockInwardUploading({super.key});

  @override
  _SingleProductStockInwardUploadingState createState() =>
      _SingleProductStockInwardUploadingState();
}

class _SingleProductStockInwardUploadingState
    extends State<SingleProductStockInwardUploading> {

  FocusNode backToProductDetailsButtonFocusNode = new FocusNode();
  Future getBarCode() async {
    setState(() {
      searchingBarCode = true;
      barCodeSearchResults = <ProductBasicDetails>[];
      barCodeSearchResultsMap = <int, ProductBasicDetails>{};
    });

    // Navigator.of(context).push<dynamic>(
    //     MaterialPageRoute<dynamic>(builder: (BuildContext context) {
    //   return const AddProductRequestBarCode();
    // })).then((dynamic value) {
    //   barCodeToSearch = value.toString();
    //   if (barCodeToSearch.isNotEmpty) {
    //     Navigator.push<dynamic>(context,
    //         MaterialPageRoute<dynamic>(builder: (BuildContext context) {
    //       return const RetrieveAndShowBarCodeResults();
    //     }));
    //   } else {
    //     setState(() {
    //       retrievingProductDetails = false;
    //       Navigator.of(context).pop();
    //     });
    //   }
    // });
  }

  updateFirebaseWithProductStockInward(double stockInwardQty)
  {
    FirebaseDatabase
        .instance
        .ref()
        .child('stores')
        .child('KIRANAWALA_STORE_11')
        .child('stockPosition')
        .child(stockPositionProductSearchResult.productSKU.toString())
        .get()
        .then((databaseSnapshot){
          print(databaseSnapshot);
          Map<dynamic, dynamic> stockPositionSnapshot = {};
          double stocktInwardTillDate = stockInwardQty;
          double stockOutwardTillDate = 0;
          if(databaseSnapshot != null && databaseSnapshot.value != null) {
            stockPositionSnapshot = databaseSnapshot.value as Map;
            if(stockPositionSnapshot['stockInwardTillDate'] != null)
              {
                stocktInwardTillDate = stocktInwardTillDate + double.parse(stockPositionSnapshot['stockInwardTillDate'].toString());
              }
            if(stockPositionSnapshot['stockOutwardTillDate'] != null)
            {
              stockOutwardTillDate = double.parse(stockPositionSnapshot['stockOutwardTillDate'].toString());
            }
          }


          FirebaseDatabase
              .instance
              .ref()
              .child('stores')
              .child('KIRANAWALA_STORE_11')
              .child('stockPosition')
              .child(stockPositionProductSearchResult.productSKU.toString())
              .update(
              {
                'productBarCode': stockPositionProductSearchResult.productBarCode,
                'productSKU': stockPositionProductSearchResult.productSKU,
                'productName': stockPositionProductSearchResult.productName,
                'productPrice': stockPositionProductSearchResult.productPrice,
                'productImageURL': stockPositionProductSearchResult.productImageURL,
                'productCategory': stockPositionProductSearchResult.productCategory,
                'productBrand': stockPositionProductSearchResult.productBrand,
                'stockInwardTillDate': stocktInwardTillDate.toStringAsFixed(2),
                'stockOutwardTillDate': stockOutwardTillDate.toStringAsFixed(2),
                'recentStockInwardDate':DateFormat('dd-MMM-yyyy').format(DateTime.now()),
                'recentStockInwardTime':DateFormat('HH:mm:mm:SSS').format(DateTime.now()),
                'recentStockInwardTimeStamp': DateFormat('dd-MMM-yyyy HH:mm:ss:SSS').format(DateTime.now()),
                'recentStockInwardQty': stockInwardQty,
                'recentStockInwardTimeAsMilliSecondsSinceEpoch':DateTime.now().millisecondsSinceEpoch,
                'supplierInvoiceId':singleProductStockInwardSupplierInvoiceId,
                'supplier':singleProductStockInwardSelectedSupplier
              }).then((result){
            print('Stock Inward Till Date Updated Successfully!!');

            stockPositionProductSearchResult.productStockInwardTillDate = num.parse(stocktInwardTillDate.toStringAsFixed(2));
            stockPositionProductSearchResult.productStockOutwardTillDate = num.parse(stockOutwardTillDate.toStringAsFixed(2));
            stockPositionProductSearchResult.productRecentStockInwardDate = singleProductStockInwardStockInwardDate.toUpperCase();
            stockPositionProductSearchResult.productRecentStockInwardTime = DateFormat('HH:mm:mm:SSS').format(DateTime.now());
            stockPositionProductSearchResult.productRecentStockInwardQty = stockInwardQty;
            stockPositionProductSearchResult.productRecentStockOutwardTimeStamp = DateTime.now().millisecondsSinceEpoch.toString();

            stockPositionBarCodeSearchResultsMap[
            int.parse(
                stockPositionProductSearchResult.productSKU.toString())] =
                stockPositionProductSearchResult;
          }).catchError((onError){
            print('Stock Inward Till Date Could NOT be updated. Try Again Later!!');
          });
    });
  }

  @override
  void initState() {
    WidgetsFlutterBinding.ensureInitialized();
    super.initState();
    if (kDebugMode) {
      print('SingleProductStockInwardState:SKU$stockPositionProductSearchResult.productSKU');
      print(
          'SingleProductStockInwardState:Stock Inward Qty:$singleProductStockInwardQuantity');
      WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
        FocusScope.of(context).requestFocus(backToProductDetailsButtonFocusNode);
      });
    }
    singleProductStockInwardUploading = true;
    singleProductStockInwardUploadSuccessful = false;

    stockInwardTime = DateFormat('HH:mm:ss').format(DateTime.now()).toString();
    // stockInwardDate = DateFormat('yyyy-MM-dd').format(
    //     DateTime.now()).toString();
    var stockInwardInvoiceId =
        DateFormat('yyyyMMddHHmmss').format(DateTime.now()).toString();
    stockInwardQty = singleProductStockInwardQuantity;
    var stockInwardTillDate = 0.0;

    FirebaseDatabase.instance
        .ref()
        .child('stores')
        .child('KIRANAWALA_STORE_11')
        .child('products')
        .child(stockPositionProductSearchResult.productSKU.toString())
        .child('stockInwards')
        .child('stockInwardTillDate')
        .once()
        .then((stockInwardTillDateDatabaseEvent) {
      if (stockInwardTillDateDatabaseEvent.snapshot.value != null) {
        if (kDebugMode) {
          print(stockInwardTillDateDatabaseEvent.snapshot.value);
        }
        stockInwardTillDate = double.parse(
            stockInwardTillDateDatabaseEvent.snapshot.value.toString());
        if (kDebugMode) {
          print(stockInwardTillDate);
        }
      }
      stockInwardTillDate = stockInwardTillDate + stockInwardQty;

      updateFirebaseWithProductStockInward(stockInwardQty);

      FirebaseDatabase.instance
          .ref()
          .child('stores')
          .child('KIRANAWALA_STORE_11')
          .child('products')
          .child(stockPositionProductSearchResult.productSKU.toString())
          .child('stockInwards')
          .child('invoices')
          .child(stockInwardInvoiceId)
          .update(<String, dynamic>{
            'stockInwardQty': singleProductStockInwardQuantity,
            'landingPrice': singleProductStockInwardUnitLandingPrice,
            'mode': 'Manual',
            'invoiceId': stockInwardInvoiceId,
            'supplierInvoiceId': singleProductStockInwardSupplierInvoiceId,
            'date': singleProductStockInwardStockInwardDate,
            'time': stockInwardTime,
            'timeStamp': DateTime.now().toString(),
            'supplier': singleProductStockInwardSelectedSupplier
      }).then((value) {
        if (kDebugMode) {
          print('Stock Inward Updated Successfully.');
        }
        FirebaseDatabase.instance
            .ref()
            .child('stores')
            .child('KIRANAWALA_STORE_11')
            .child('products')
            .child(stockPositionProductSearchResult.productSKU.toString())
            .child('stockInwards')
            .child(DateFormat('yyyy').format(DateTime.now()).toString())
            .child(DateFormat('MM').format(DateTime.now()).toString())
            .child(DateFormat('dd').format(DateTime.now()).toString())
            .set(<String, dynamic>{
          'invoiceId': stockInwardInvoiceId,
          'qty': stockInwardQty,
        }).then((value) {
          if (kDebugMode) {
            print('Stock Inward Updated Successfully.');
          }
          FirebaseDatabase.instance
              .ref()
              .child('stores')
              .child('KIRANAWALA_STORE_11')
              .child('products')
              .child(stockPositionProductSearchResult.productSKU.toString())
              .child('stockInwards')
              .update(<String, dynamic>{
            'recentStockInwardTime': stockInwardTime,
            'recentStockInwardDate': singleProductStockInwardStockInwardDate,
            'recentStockInwardInvoiceId': stockInwardInvoiceId,
            'recentStockInwardQty': stockInwardQty,
            'stockInwardTillDate': stockInwardTillDate,
            'recentStockInwardSupplier': singleProductStockInwardSelectedSupplier
          }).then((value) {
            if (kDebugMode) {
              print('Stock Inward Updated Successfully.');
            }

            FirebaseDatabase.instance
                .ref()
                .child('stores')
                .child('KIRANAWALA_STORE_11')
                .child('stockInwards')
                // .child(DateFormat('ddMMyyyy').format(DateTime.now()).toString())
                .child(singleProductStockInwardStockInwardDate)
                .child(stockPositionProductSearchResult.productSKU.toString())
                // .child('stockInwardQty')
                .once()
                .then((stockInwardForProductDatabaseEvent) {
              double stockInwardQty = 0;
              // if (stockInwardForProductDatabaseEvent.snapshot.value != null) {
              //   Map<dynamic, dynamic> stockInwardForProductSnapshotMap =
              //       stockInwardForProductDatabaseEvent.snapshot.value as Map;
              //   stockInwardQty = double.parse(
              //       stockInwardForProductSnapshotMap['stockInwardQty']
              //           .toString());
              // }

              stockInwardQty =
                  stockInwardQty + singleProductStockInwardQuantity;

              FirebaseDatabase.instance
                  .ref()
                  .child('stores')
                  .child('KIRANAWALA_STORE_11')
                  .child('stockInwards')
                  .child(singleProductStockInwardStockInwardDate)
                  .child(stockInwardInvoiceId)
                  .set(<String, dynamic>{
                    'productCode': stockPositionProductSearchResult.productSKU,
                    'productBarCode': stockPositionProductSearchResult.productBarCode,
                    'productName': stockPositionProductSearchResult.productName,
                    'productPrice': stockPositionProductSearchResult.productPrice.toStringAsFixed(2),
                    'productImageURL': stockPositionProductSearchResult.productImageURL,
                    'stockInwardQty': stockInwardQty,
                    'supplier': singleProductStockInwardSelectedSupplier,
                    'supplierInvoiceId':singleProductStockInwardSupplierInvoiceId,
                    'landingPrice': singleProductStockInwardUnitLandingPrice.toStringAsFixed(2),
                    'productCategory': stockPositionProductSearchResult.productCategory,
                    'productBrand': stockPositionProductSearchResult.productBrand,
                    'cGSTSlab':singleProductStockInwardCGSTSlab,
                    'sGSTSlab':singleProductStockInwardSGSTSlab,
                    'iGSTSlab':singleProductStockInwardIGSTSlab,
                    'cessSlab':singleProductStockInwardCESSSlab,
                    'cGSTAmount':singleProductStockInwardCGSTAmount.toStringAsFixed(2),
                    'sGSTAmount':singleProductStockInwardSGSTAmount.toStringAsFixed(2),
                    'iGSTAmount':singleProductStockInwardIGSTAmount.toStringAsFixed(2),
                    'cessAmount':singleProductStockInwardCESSAmount.toStringAsFixed(2),
                    'totalGSTAmount':singleProductStockInwardTotalGSTAmount.toStringAsFixed(2),
                    'cGSTUnitAmount':singleProductStockInwardCGSTUnitAmount.toStringAsFixed(2),
                    'sGSTUnitAmount':singleProductStockInwardSGSTUnitAmount.toStringAsFixed(2),
                    'iGSTUnitAmount':singleProductStockInwardIGSTUnitAmount.toStringAsFixed(2),
                    'cessUnitAmount':singleProductStockInwardCESSUnitAmount.toStringAsFixed(2),
                    'totalGSTUnitAmount':singleProductStockInwardTotalGSTUnitAmount.toStringAsFixed(2),
                    'margin':singleProductStockInwardMargin.toStringAsFixed(2),
                    'marginAsPercentage':singleProductStockInwardMarginAsPercentage.toStringAsFixed(2),
                    'grossUnitPrice':singleProductStockInwardGrossUnitPrice.toStringAsFixed(2),
                    'schemeDiscount':singleProductStockInwardSchemeDiscount.toStringAsFixed(2),
                    'schemeDiscountAsPercentage':singleProductStockInwardSchemeDiscountAsPercentage.toStringAsFixed(2),
                    'taxableAmount':singleProductStockInwardTaxableAmount.toStringAsFixed(2),
                    'taxableUnitPrice':singleProductStockInwardTaxableUnitPrice.toStringAsFixed(2),
                    'stockInwardDate':singleProductStockInwardStockInwardDate,
                    'stockInwardInvoiceId':stockInwardInvoiceId,
                    'stockInwardTimeAsMilliSecondsSinceEpoch':DateTime.now().millisecondsSinceEpoch,
              })
                  .then((dynamic result){
                        FirebaseDatabase.instance
                            .ref()
                            .child('stores')
                            .child('KIRANAWALA_STORE_11')
                            .child('products')
                            .child(stockPositionProductSearchResult.productSKU.toString())
                            .child('basicDetails')
                            .set(<String, dynamic>{
                          'productCode': stockPositionProductSearchResult.productSKU,
                          'productBarcode': stockPositionProductSearchResult.productBarCode,
                          'productName': stockPositionProductSearchResult.productName,
                          'productPrice': stockPositionProductSearchResult.productPrice,
                          'productImageURL':
                          stockPositionProductSearchResult.productImageURL,
                          'productCategory':
                          stockPositionProductSearchResult.productCategory,
                          'productBrand': stockPositionProductSearchResult.productBrand,
                        }).then((dynamic value) {
                          FirebaseDatabase.instance
                              .ref()
                              .child('stores')
                              .child('KIRANAWALA_STORE_11')
                              .child('singleProductStockInwardInvoices')
                              .child(stockInwardInvoiceId)
                              .set(<String, dynamic>{
                                    'productCode': stockPositionProductSearchResult.productSKU,
                                    'productBarCode': stockPositionProductSearchResult.productBarCode,
                                    'productName': stockPositionProductSearchResult.productName,
                                    'productPrice': stockPositionProductSearchResult.productPrice.toStringAsFixed(2),
                                    'productImageURL': stockPositionProductSearchResult.productImageURL,
                                    'stockInwardQty': singleProductStockInwardQuantity,
                                    'supplier': singleProductStockInwardSelectedSupplier,
                                    'supplierInvoiceId':singleProductStockInwardSupplierInvoiceId,
                                    'landingPrice': singleProductStockInwardUnitLandingPrice.toStringAsFixed(2),
                                    'productCategory': productSearchResult.productCategory,
                                    'productBrand': stockPositionProductSearchResult.productBrand,
                                    'cGSTSlab':singleProductStockInwardCGSTSlab,
                                    'sGSTSlab':singleProductStockInwardSGSTSlab,
                                    'iGSTSlab':singleProductStockInwardIGSTSlab,
                                    'cessSlab':singleProductStockInwardCESSSlab,
                                    'cGSTAmount':singleProductStockInwardCGSTAmount.toStringAsFixed(2),
                                    'sGSTAmount':singleProductStockInwardSGSTAmount.toStringAsFixed(2),
                                    'iGSTAmount':singleProductStockInwardIGSTAmount.toStringAsFixed(2),
                                    'cessAmount':singleProductStockInwardCESSAmount.toStringAsFixed(2),
                                    'totalGSTAmount':singleProductStockInwardTotalGSTAmount.toStringAsFixed(2),
                                    'cGSTUnitAmount':singleProductStockInwardCGSTUnitAmount.toStringAsFixed(2),
                                    'sGSTUnitAmount':singleProductStockInwardSGSTUnitAmount.toStringAsFixed(2),
                                    'iGSTUnitAmount':singleProductStockInwardIGSTUnitAmount.toStringAsFixed(2),
                                    'cessUnitAmount':singleProductStockInwardCESSUnitAmount.toStringAsFixed(2),
                                    'totalGSTUnitAmount':singleProductStockInwardTotalGSTUnitAmount.toStringAsFixed(2),
                                    'margin':singleProductStockInwardMargin.toStringAsFixed(2),
                                    'marginAsPercentage':singleProductStockInwardMarginAsPercentage.toStringAsFixed(2),
                                    'grossUnitPrice':singleProductStockInwardGrossUnitPrice.toStringAsFixed(2),
                                    'schemeDiscount':singleProductStockInwardSchemeDiscount.toStringAsFixed(2),
                                    'schemeDiscountAsPercentage':singleProductStockInwardSchemeDiscountAsPercentage.toStringAsFixed(2),
                                    'taxableAmount':singleProductStockInwardTaxableAmount.toStringAsFixed(2),
                                    'taxableUnitPrice':singleProductStockInwardTaxableUnitPrice.toStringAsFixed(2),
                                    'stockInwardDate':singleProductStockInwardStockInwardDate,
                                    'stockInwardInvoiceId':stockInwardInvoiceId,
                                    'stockInwardTimeAsMilliSecondsSinceEpoch':DateTime.now().millisecondsSinceEpoch,
                                  })
                              .then((dynamic result) {
                              productStockInwardUpdateStatus = 'SUCCESS';
                              setState(() {
                                singleProductStockInwardUploadSuccessful = true;
                                singleProductStockInwardUploading = false;
                                stockInwardQuantityAvailable = false;
                                singleProductStockInwardQuantity = 0;
                              });
                          }).catchError((dynamic error) {
                            productUpdateStatus = 'FAILURE';
                            if (kDebugMode) {
                              print('STOCK INWARD UPDATE FAILED @ singleProductStockInwardInvoices -> stockInwardInvoiceId:' + stockPositionProductSearchResult.productSKU.toString());
                            }
                            setState(() {
                              singleProductStockInwardUploadSuccessful = false;
                              singleProductStockInwardUploading = false;
                            });
                          });
                        }).catchError((dynamic error) {
                          print(error.toString());
                          productUpdateStatus = 'FAILURE';
                          if (kDebugMode) {
                            print('STOCK INWARD UPDATE FAILED @ products -> basicDetails:' + stockPositionProductSearchResult.productSKU.toString());
                          }
                          setState(() {
                            singleProductStockInwardUploadSuccessful = false;
                            singleProductStockInwardUploading = false;
                          });
                        });
                      }).catchError((dynamic error) {
                    productUpdateStatus = 'FAILURE';
                    if (kDebugMode) {
                      print('STOCK INWARD UPDATE FAILED @ stockInwards -> singleProductStockInwardStockInwardDate -> stockInwardInvoiceId :' + stockPositionProductSearchResult.productSKU.toString());
                    }
                    setState(() {
                      singleProductStockInwardUploadSuccessful = false;
                      singleProductStockInwardUploading = false;
                    });
                  });
            }).catchError((dynamic error) {
              productUpdateStatus = 'FAILURE';
              if (kDebugMode) {
                print('STOCK INWARD UPDATE FAILED @' + stockPositionProductSearchResult.productSKU.toString());
              }
              setState(() {
                singleProductStockInwardUploadSuccessful = false;
                singleProductStockInwardUploading = false;
              });
            });
          }).catchError((dynamic error) {
            productUpdateStatus = 'FAILURE';
            if (kDebugMode) {
              print('STOCK INWARD UPDATE FAILED:$stockPositionProductSearchResult.productSKU');
            }
            setState(() {
              singleProductStockInwardUploadSuccessful = false;
              singleProductStockInwardUploading = false;
            });
          });
        }).catchError((dynamic error) {
          productUpdateStatus = 'FAILURE';
          if (kDebugMode) {
            print('STOCK INWARD UPDATE FAILED:$stockPositionProductSearchResult.productSKU');
          }
          setState(() {
            singleProductStockInwardUploadSuccessful = false;
            singleProductStockInwardUploading = false;
          });
        });

        // FirebaseDatabase.instance.ref()
        //     .child('stores')
        //     .child('KIRANAWALA_STORE_11')
        //     .child('products')
        //     .child(productSearchResult.productID.toString())
        //     .child('stockInwards')
        //     .child('invoices')
        //     .child(DateFormat('ddMMyyyy_HHmmss_SSS').format(DateTime.now()))
        //     .update(<String, dynamic>{
        //   'stockInwardQty':singleProductStockInwardQuantity,
        //   'date':stockInwardDate,
        //   'time':DateFormat('HHmmss-SSS').format(DateTime.now()).toString(),
        //   'mode':'manual',
        //   'invoiceId':DateFormat('ddMMyyyy_HHmmss_SSS').format(DateTime.now()).toString(),
        //   'supplier':selectedSupplier.toString()
        // }).then((dynamic stockInwardsUpdateStatus){
        //   if (kDebugMode) {
        //     print('stockInward updated successfully.');
        //   }
        //   FirebaseDatabase.instance.ref()
        //       .child('stores')
        //       .child('KIRANAWALA_STORE_11')
        //       .child('products')
        //       .child(productSearchResult.productID.toString())
        //       .child('stockInwards')
        //       .update(<String, dynamic>{
        //     'recentStockInwardDate':DateFormat('ddMMyyyy').format(DateTime.now()).toString(),
        //     'recentStockInwardTime':DateFormat('HHmmss-SSS').format(DateTime.now()).toString(),
        //     'recentStockInwardQty':singleProductStockInwardQuantity,
        //     'recentStockInwardInvoiceId':'KIRANAWALA_STORE_11' + '_' + DateFormat('ddMMyyyy_HHmmss_SSS').format(DateTime.now()).toString(),
        //     'recentStockInwardSupplier':selectedSupplier
        //   });
        // FirebaseDatabase
        //     .instance
        //     .ref()
        //     .child('stores')
        //     .child('KIRANAWALA_STORE_11')
        //     .child('products')
        //     .child(skuToUpdate.toString())
        //     .child('stockInwards')
        //     .child('stockInwardTillDate')
        //     .runTransaction((mutableData) async{
        //   mutableData.value =(mutableData.value??0) + singleProductStockInwardQuantity;
        //   return mutableData;
        // } as TransactionHandler);
        // });
      }).catchError((dynamic error) {
        productUpdateStatus = 'FAILURE';
        if (kDebugMode) {
          print('STOCK INWARD UPDATE FAILED:$stockPositionProductSearchResult.productSKU');
        }
        setState(() {
          singleProductStockInwardUploadSuccessful = false;
          singleProductStockInwardUploading = false;
        });
      });
    }).catchError((dynamic error) {
      productUpdateStatus = 'FAILURE';
      if (kDebugMode) {
        print('STOCK INWARD UPDATE FAILED @ stockInward -> stockInwardTillDate ' + stockPositionProductSearchResult.productSKU.toString());
      }
      setState(() {
        singleProductStockInwardUploadSuccessful = false;
        singleProductStockInwardUploading = false;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    AppBar appBar = AppBar(
      centerTitle: true,
      title: const Text('STOCK INWARD',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontFamily: 'Montserrat',
            fontSize: 14.0,
            color: Colors.black,
            fontWeight: FontWeight.bold,
          )),
      automaticallyImplyLeading: false,
      leading: IconButton(
        icon: const Icon(Icons.keyboard_backspace),
        onPressed: () {
          singleProductStockInwardQuantity = 0;
          stockInwardQuantityAvailable = false;

          imProductFound = false;
          Navigator.of(context).pop(null);
          Navigator.of(context).push<dynamic>(
              MaterialPageRoute<dynamic>(builder: (BuildContext context) {
            return const InventoryManager();
          }));
        },
      ),
    );

    if (singleProductStockInwardUploading) {
      return WillPopScope(
        onWillPop: () async {
          singleProductStockInwardQuantity = 0;
          stockInwardQuantityAvailable = false;

          imProductFound = false;
          Navigator.of(context).pop(null);
          Navigator.of(context).push<dynamic>(
              MaterialPageRoute<dynamic>(builder: (BuildContext context) {
            return const InventoryManager();
          }));
          return true;
        },
        child: Scaffold(
          resizeToAvoidBottomInset: false,
          appBar: appBar,
          body: SingleChildScrollView(
            child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Center(
                      child: Image.network(stockPositionProductSearchResult.productImageURL,
                          width: MediaQuery.of(context).size.width,
                          height: MediaQuery.of(context).size.height / 3,
                          fit: BoxFit.contain)),
                  Center(
                      child: Text(stockPositionProductSearchResult.productName.toString())),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(8, 2, 8, 2),
                    child: Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.rectangle,
                        color: const Color(0xFFFFFFFF),
                        border: Border.all(color: Colors.blueGrey),
                      ),
                      child: Row(
                        children: [
                          const Expanded(
                            child: Text(
                              'SKU:',
                              textAlign: TextAlign.left,
                            ),
                          ),
                          Expanded(
                              child: Text(stockPositionProductSearchResult.productSKU.toString(),
                                  textAlign: TextAlign.left,
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold)))
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(8, 2, 8, 2),
                    child: Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.rectangle,
                        color: const Color(0xFFFFFFFF),
                        border: Border.all(color: Colors.blueGrey),
                      ),
                      child: Row(
                        children: [
                          const Expanded(
                            child: Text(
                              'BARCODE:',
                              textAlign: TextAlign.left,
                            ),
                          ),
                          Expanded(
                              child: Text(
                                  stockPositionProductSearchResult.productBarCode
                                      .toString()
                                      .toUpperCase(),
                                  textAlign: TextAlign.left,
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold)))
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(8, 2, 8, 2),
                    child: Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.rectangle,
                        color: const Color(0xFFFFFFFF),
                        border: Border.all(color: Colors.blueGrey),
                      ),
                      child: Row(
                        children: [
                          const Expanded(
                            child: Text(
                              'PRICE:',
                              textAlign: TextAlign.left,
                            ),
                          ),
                          Expanded(
                              child: Text(
                                  'Rs.${stockPositionProductSearchResult.productPrice}/-',
                                  textAlign: TextAlign.left,
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold)))
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(8, 2, 8, 2),
                    child: Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.rectangle,
                        color: const Color(0xFFFFFFFF),
                        border: Border.all(color: Colors.blueGrey),
                      ),
                      child: Row(
                        children: [
                          const Expanded(
                            child: Text(
                              'Recent Stock Inward Date:',
                              textAlign: TextAlign.left,
                            ),
                          ),
                          Expanded(
                              child: Text(recentStockInwardDate,
                                  textAlign: TextAlign.left,
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold)))
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(8, 2, 8, 2),
                    child: Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.rectangle,
                        color: const Color(0xFFFFFFFF),
                        border: Border.all(color: Colors.blueGrey),
                      ),
                      child: Row(
                        children: [
                          const Expanded(
                            child: Text(
                              'Recent Stock Inward Time:',
                              textAlign: TextAlign.left,
                            ),
                          ),
                          Expanded(
                              child: Text(recentStockInwardTime,
                                  textAlign: TextAlign.left,
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold)))
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(8, 2, 8, 2),
                    child: Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.rectangle,
                        color: const Color(0xFFFFFFFF),
                        border: Border.all(color: Colors.blueGrey),
                      ),
                      child: Row(
                        children: [
                          const Expanded(
                            child: Padding(
                              padding: EdgeInsets.fromLTRB(8.0, 0.0, 0.0, 0.0),
                              child: Text(
                                'INWARD QTY:',
                                textAlign: TextAlign.left,
                              ),
                            ),
                          ),
                          Expanded(
                              child: Text(
                                  singleProductStockInwardQuantity.toString(),
                                  textAlign: TextAlign.left,
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold)))
                        ],
                      ),
                    ),
                  ),
                  const Center(child: Text('UPLOADING STOCK INWARD')),
                  const LinearProgressIndicator(),
                ]),
          ),
        ),
      );
    } else {
      return FocusScope(
        autofocus: true,
        child: Focus(
            autofocus: true,
            canRequestFocus: true,
            onKey: (data, event) {
              if (event.isKeyPressed(LogicalKeyboardKey.escape)) {
                print('FocusScope -> Focus ->Escape:Handled');
                singleProductStockInwardQuantity = 0;
                stockInwardQuantityAvailable = false;

                imProductFound = false;
                Navigator.of(context).pop(null);
                Navigator.of(context).push<dynamic>(
                    MaterialPageRoute<dynamic>(builder: (BuildContext context) {
                      return const InventoryManager();
                    }));
                return KeyEventResult.handled;
              }
              if (event.isKeyPressed(LogicalKeyboardKey.enter) || event.isKeyPressed(LogicalKeyboardKey.numpadEnter)) {
                print('FocusScope -> Focus ->Enter:Captured');
                if(inventoryManagerSearchMode)
                {
                  Navigator.of(context).pop();
                  Navigator.of(context).push<dynamic>(
                      MaterialPageRoute<dynamic>(
                          builder: (BuildContext context) {
                            return const TextBasedProductLookup();
                          })
                  );
                }
                if(inventoryManagerSingleProductMode)
                {
                  singleProductStockInwardQuantity = 0;
                  stockInwardQuantityAvailable = false;
                  Navigator.of(context).pop(null);
                  Navigator.of(context).push<dynamic>(
                      MaterialPageRoute(builder: (BuildContext context) {
                        return InventoryManagerShowProductDetails();
                      }));
                }
                print('FocusScope -> Focus ->Enter:Handled');
                 return KeyEventResult.handled;
              }

              return KeyEventResult.ignored;
            },
            child:
      WillPopScope(
        onWillPop: () async {
          singleProductStockInwardQuantity = 0;
          stockInwardQuantityAvailable = false;

          imProductFound = false;
          Navigator.of(context).pop(null);
          Navigator.of(context).push<dynamic>(
              MaterialPageRoute<dynamic>(builder: (BuildContext context) {
            return const InventoryManager();
          }));
          return true;
        },
        child: Scaffold(
          resizeToAvoidBottomInset: false,
          appBar: AppBar(
            centerTitle: true,
            title: const Text('STOCK INWARD',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: 'Montserrat',
                  fontSize: 14.0,
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                )),
            automaticallyImplyLeading: false,
            leading: IconButton(
              icon: const Icon(Icons.keyboard_backspace),
              onPressed: () {
                singleProductStockInwardQuantity = 0;
                stockInwardQuantityAvailable = false;

                imProductFound = false;
                Navigator.of(context).pop(null);
                Navigator.of(context).push<dynamic>(
                    MaterialPageRoute<dynamic>(builder: (BuildContext context) {
                      return const InventoryManager();
                    })
                );
              },
            ),
          ),
          body: GestureDetector(
            onTap: () {
            },
            child: SingleChildScrollView(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    if (singleProductStockInwardUploadSuccessful)
                      Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Center(
                                child: Image.network(
                                    stockPositionProductSearchResult.productImageURL,
                                    width: MediaQuery.of(context).size.width,
                                    height:
                                        MediaQuery.of(context).size.height / 3,
                                    fit: BoxFit.contain)),
                            Center(
                                child: Text(stockPositionProductSearchResult.productName
                                    .toString())),
                            Padding(
                              padding: const EdgeInsets.fromLTRB(8, 2, 8, 2),
                              child: Container(
                                decoration: BoxDecoration(
                                  shape: BoxShape.rectangle,
                                  color: const Color(0xFFFFFFFF),
                                  border: Border.all(color: Colors.blueGrey),
                                ),
                                child: Row(
                                  children: [
                                    const Expanded(
                                      child: Text(
                                        'SKU:',
                                        textAlign: TextAlign.left,
                                      ),
                                    ),
                                    Expanded(
                                        child: Text(stockPositionProductSearchResult.productSKU.toString(),
                                            textAlign: TextAlign.left,
                                            style: const TextStyle(
                                                fontWeight: FontWeight.bold)))
                                  ],
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.fromLTRB(8, 2, 8, 2),
                              child: Container(
                                decoration: BoxDecoration(
                                  shape: BoxShape.rectangle,
                                  color: const Color(0xFFFFFFFF),
                                  border: Border.all(color: Colors.blueGrey),
                                ),
                                child: Row(
                                  children: [
                                    const Expanded(
                                      child: Text(
                                        'BARCODE:',
                                        textAlign: TextAlign.left,
                                      ),
                                    ),
                                    Expanded(
                                        child: Text(
                                            stockPositionProductSearchResult.productBarCode
                                                .toString()
                                                .toUpperCase(),
                                            textAlign: TextAlign.left,
                                            style: const TextStyle(
                                                fontWeight: FontWeight.bold)))
                                  ],
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.fromLTRB(8, 2, 8, 2),
                              child: Container(
                                decoration: BoxDecoration(
                                  shape: BoxShape.rectangle,
                                  color: const Color(0xFFFFFFFF),
                                  border: Border.all(color: Colors.blueGrey),
                                ),
                                child: Row(
                                  children: [
                                    const Expanded(
                                      child: Text(
                                        'PRICE:',
                                        textAlign: TextAlign.left,
                                      ),
                                    ),
                                    Expanded(
                                        child: Text(
                                            'Rs.${stockPositionProductSearchResult.productPrice}/-',
                                            textAlign: TextAlign.left,
                                            style: const TextStyle(
                                                fontWeight: FontWeight.bold)))
                                  ],
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.fromLTRB(8, 2, 8, 2),
                              child: Container(
                                decoration: BoxDecoration(
                                  shape: BoxShape.rectangle,
                                  color: const Color(0xFFFFFFFF),
                                  border: Border.all(color: Colors.blueGrey),
                                ),
                                child: Row(
                                  children: [
                                    const Expanded(
                                      child: Text(
                                        'RECENT STOCK INWARD DATE:',
                                        textAlign: TextAlign.left,
                                      ),
                                    ),
                                    Expanded(
                                        child: Text(recentStockInwardDate,
                                            textAlign: TextAlign.left,
                                            style: const TextStyle(
                                                fontWeight: FontWeight.bold)))
                                  ],
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.fromLTRB(8, 2, 8, 2),
                              child: Container(
                                decoration: BoxDecoration(
                                  shape: BoxShape.rectangle,
                                  color: const Color(0xFFFFFFFF),
                                  border: Border.all(color: Colors.blueGrey),
                                ),
                                child: Row(
                                  children: [
                                    const Expanded(
                                      child: Text(
                                        'RECENT STOCK INWARD TIME:',
                                        textAlign: TextAlign.left,
                                      ),
                                    ),
                                    Expanded(
                                        child: Text(recentStockInwardTime,
                                            textAlign: TextAlign.left,
                                            style: const TextStyle(
                                                fontWeight: FontWeight.bold)))
                                  ],
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.fromLTRB(8, 2, 8, 2),
                              child: Container(
                                decoration: BoxDecoration(
                                  shape: BoxShape.rectangle,
                                  color: const Color(0xFFFFFFFF),
                                  border: Border.all(color: Colors.blueGrey),
                                ),
                                child: Row(
                                  children: [
                                    const Expanded(
                                      child: Text(
                                        'RECENT STOCK INWARD QUANTITY:',
                                        textAlign: TextAlign.left,
                                      ),
                                    ),
                                    Expanded(
                                        child: Text(recentStockInwardQty.toString(),
                                            textAlign: TextAlign.left,
                                            style: const TextStyle(
                                                fontWeight: FontWeight.bold)))
                                  ],
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.fromLTRB(8, 2, 8, 2),
                              child: Container(
                                decoration: BoxDecoration(
                                  shape: BoxShape.rectangle,
                                  color: const Color(0xFFFFFFFF),
                                  border: Border.all(color: Colors.blueGrey),
                                ),
                                child: Row(
                                  children: [
                                    const Expanded(
                                      child: Text(
                                        'RECENT SUPPLIER:',
                                        textAlign: TextAlign.left,
                                      ),
                                    ),
                                    Expanded(
                                        child: Text(recentStockInwardSupplier.toString(),
                                            textAlign: TextAlign.left,
                                            style: const TextStyle(
                                                fontWeight: FontWeight.bold)))
                                  ],
                                ),
                              ),
                            ),
            SizedBox(
              width:MediaQuery.of(context).size.width,
              child: RawKeyboardListener(
                focusNode:backToProductDetailsButtonFocusNode,
                onKey:null,
                child: Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.rectangle,
                    color: (backToProductDetailsButtonFocusNode.hasFocus)?Colors.greenAccent:Colors.blueGrey,
                    border: Border.all(color:(backToProductDetailsButtonFocusNode.hasFocus)?Colors.greenAccent:Colors.blueGrey),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(8.0,0.0,0.0,0.0),
                    child: ElevatedButton(
                        style: ButtonStyle(
                            backgroundColor: (backToProductDetailsButtonFocusNode.hasFocus)?MaterialStatePropertyAll(Colors.greenAccent):MaterialStatePropertyAll(Colors.blueGrey)
                        ),
                        onPressed: (){
                          if(inventoryManagerSearchMode)
                            {
                              Navigator.of(context).pop();
                              Navigator.of(context).push<dynamic>(
                                  MaterialPageRoute<dynamic>(
                                      builder: (BuildContext context) {
                                        return const TextBasedProductLookup();
                                      })
                              );
                            }
                          if(inventoryManagerSingleProductMode)
                            {
                              singleProductStockInwardQuantity = 0;
                              stockInwardQuantityAvailable = false;
                              Navigator.of(context).pop(null);
                              Navigator.of(context).push<dynamic>(
                                  MaterialPageRoute(builder: (BuildContext context) {
                                    return InventoryManagerShowProductDetails();
                                  }));
                            }
                          },
                      child: const Center(
                          child: Text(
                            'STOCK INWARD UPLOADED SUCCESSFULLY.',
                            style: TextStyle(color: Colors.black),
                          )),
                    ),
                  ),
                ),
              ),
            ),
                            // Padding(
                            //   padding: const EdgeInsets.fromLTRB(8, 2, 8, 2),
                            //   child: Container(
                            //       width: MediaQuery.of(context).size.width,
                            //       decoration: BoxDecoration(
                            //         shape: BoxShape.rectangle,
                            //         color: Colors.grey,
                            //         borderRadius: BorderRadius.circular(4.0),
                            //         border: Border.all(color: Colors.blueGrey),
                            //       ),
                            //       child: ElevatedButton(
                            //         style:ButtonStyle(
                            //           backgroundColor: Colors.white,
                            //           foregroundColor: Colors.black
                            //         )
                            //         child: const Center(
                            //             child: Text(
                            //           'STOCK INWARD UPLOADED SUCCESSFULLY.',
                            //           style: TextStyle(color: Colors.black),
                            //         )),
                            //       )),
                            // ),
                          ])
                    else
                      const Text('STOCK INWARD UPLOAD FAILED.')
                  ]),
            ),
          ),
          // bottomNavigationBar: BottomNavigationBar(
          //   unselectedItemColor: Colors.white,
          //   backgroundColor: Colors.blue,
          //   selectedItemColor: Colors.white,
          //   items: const [
          //     BottomNavigationBarItem(
          //       icon: Icon(Icons.home, color: Colors.white),
          //     ),
          //     BottomNavigationBarItem(
          //       icon: Icon(Icons.barcode_reader, color: Colors.white),
          //     ),
          //     BottomNavigationBarItem(
          //       icon: Icon(Icons.edit_note, color: Colors.white),
          //     ),
          //     BottomNavigationBarItem(
          //       icon: Icon(Icons.text_snippet_outlined, color: Colors.white),
          //     ),
          //   ],
          //   onTap: (index) {
          //     switch (index) {
          //       case 0:
          //         // Navigator.of(context).push<dynamic>(
          //         //     MaterialPageRoute<dynamic>(
          //         //         builder: (BuildContext context) {
          //         //   return const BarCodeScanner();
          //         // })).then((dynamic value) {
          //         //   if (kDebugMode) {
          //         //     print(value);
          //         //     print(value.rawContent);
          //         //   }
          //         //   if (value.type != ResultType.Error) {
          //         //     barCodeToSearch =
          //         //         value.rawContent.toString().toLowerCase();
          //         //     if (barCodeToSearch.isNotEmpty) {
          //         //       Navigator.push<dynamic>(context,
          //         //           MaterialPageRoute<dynamic>(
          //         //               builder: (BuildContext context) {
          //         //         return const RetrieveAndShowBarCodeResults();
          //         //       }));
          //         //     } else {
          //         //       setState(() {
          //         //         retrievingProductDetails = false;
          //         //         Navigator.of(context).pop();
          //         //       });
          //         //     }
          //         //   } else {
          //         //     setState(() {
          //         //       retrievingProductDetails = false;
          //         //       Navigator.of(context).pop();
          //         //     });
          //         //   }
          //         // });
          //         break;
          //       case 1:
          //         getBarCode();
          //         break;
          //       case 2:
          //         // Navigator.of(context).pop();
          //         // Navigator.of(context).push<dynamic>(
          //         //     MaterialPageRoute<dynamic>(builder: (BuildContext context) {
          //         //       return const AlgoliaSearch(title:'KIRANAWALA');
          //         //     })
          //         // );
          //         break;
          //       case 3:
          //       // Navigator.of(context).pop();
          //       // Navigator.of(context).push<dynamic>(
          //       //     MaterialPageRoute<dynamic>(builder: (BuildContext context) {
          //       //       return const AlgoliaSearch(title:'KIRANAWALA');
          //       //     })
          //       // );
          //         break;
          //     }
          //   },
          // ),
          bottomNavigationBar: BottomNavigationBar(
            type: BottomNavigationBarType.fixed,
            unselectedItemColor: Colors.white,
            backgroundColor: Colors.blue,
            selectedItemColor: Colors.white,
            items: const [
              BottomNavigationBarItem(
                icon: Icon(Icons.barcode_reader, color: Colors.white),
                label: 'SCAN BARCODE',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.edit_note, color: Colors.white),
                label: 'ENTER BARCODE',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.text_snippet_outlined, color: Colors.white),
                label: 'TEXT SEARCH',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.home_outlined, color: Colors.white),
                label: 'HOME',
              ),
            ],
            onTap: (index) {
              switch (index) {
                case 0:
                  break;
                case 1:
                  break;
                case 2:
                  break;
                case 3:
                  break;
              }
            },
          ),

        ),
      )));
    }
  }
}

class ShowSingleProductStockInwardHistory extends StatefulWidget {
  const ShowSingleProductStockInwardHistory({super.key});

  @override
  _ShowSingleProductStockInwardHistoryState createState() =>
      _ShowSingleProductStockInwardHistoryState();
}

class _ShowSingleProductStockInwardHistoryState
    extends State<ShowSingleProductStockInwardHistory> {
  List<dynamic> invoiceList = [];

  @override
  void initState() {
    super.initState();
    print('Inventory Manager Search Mode:' + inventoryManagerSearchMode.toString());
    print(stockInwardInvoiceList);
    print(stockInwardInvoiceList);
    stockInwardInvoiceList.forEach((key, value) {
      if (value['invoiceId'] != null && value['qty'] != null) {
        invoiceList.add((value));
      }
    });

    invoiceList.sort((dynamic a, dynamic b) {
      return b['invoiceId'].compareTo(a['invoiceId']);
    });
  }

  @override
  Widget build(BuildContext context) {
    if (kDebugMode) {
      print(invoiceList);
    }
    return Scaffold(
        resizeToAvoidBottomInset: false,
        appBar: AppBar(
          centerTitle: true,
          title: const Text('STOCK INWARD HISTORY',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: 'Montserrat',
                fontSize: 14.0,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              )),
          automaticallyImplyLeading: false,
          leading: IconButton(
            icon: const Icon(Icons.keyboard_backspace),
            onPressed: () {
              singleProductStockInwardQuantity = 0;
              stockInwardQuantityAvailable = false;
              Navigator.of(context).push<dynamic>(
                  MaterialPageRoute<dynamic>(builder: (BuildContext context) {
                return const ShowProductDetails();
              }));
            },
          ),
        ),
        body: ListView.builder(
            itemCount: invoiceList.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.fromLTRB(8.0, 2.0, 8.0, 2.0),
                child: Container(
                  decoration: BoxDecoration(
                      color: Colors.grey,
                      borderRadius: BorderRadius.circular(2.0)),
                  child: Row(children: <Widget>[
                    Expanded(
                      child: Text(invoiceList[index]['date'].toString(),
                          style: const TextStyle(
                            fontFamily: 'Montserrat',
                            fontSize: 14.0,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          )),
                    ),
                    Expanded(
                        child: Text(invoiceList[index]['time'].toString(),
                            style: const TextStyle(
                              fontFamily: 'Montserrat',
                              fontSize: 14.0,
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ))),
                    Expanded(
                        child: Text(invoiceList[index]['qty'].toString(),
                            style: const TextStyle(
                              fontFamily: 'Montserrat',
                              fontSize: 14.0,
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            )))
                  ]),
                ),
              );
            }));
  }
}
