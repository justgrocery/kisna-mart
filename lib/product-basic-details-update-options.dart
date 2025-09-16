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
import 'package:ansimart/update-product-category.dart';
import 'package:ansimart/single-product-stock-inward.dart';
import 'package:ansimart/update-product-select-product-category.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';
import '../main.dart';
import 'add-product-select-product-category.dart';
import 'inventory-manager-text-based-product-lookup.dart';
import 'inventory-manager.dart';
import 'product-update-category-brand.dart';
import 'product-update-create-duplicate.dart';
import 'product-update-delete-product-2.dart';
import 'product-update-request-name.dart';
import 'retrieve-and-show-product-stock-inward-history.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:intl/intl.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';

class ProductBasicDetailsUpdateOptions extends StatefulWidget {
  @override
  _ProductBasicDetailsUpdateOptionsState createState() => _ProductBasicDetailsUpdateOptionsState();
}

class _ProductBasicDetailsUpdateOptionsState extends State<ProductBasicDetailsUpdateOptions> {

  FocusNode changeNameButtonFocusNode = new FocusNode();
  FocusNode changeImageButtonFocusNode = new FocusNode();
  FocusNode changePriceButtonFocusNode = new FocusNode();
  FocusNode createDuplicateButtonFocusNode = new FocusNode();
  FocusNode changeCategoryButtonFocusNode = new FocusNode();
  FocusNode changeBrandButtonFocusNode = new FocusNode();
  FocusNode deleteProductButtonFocusNode = new FocusNode();
  FocusNode stockInwardButtonFocusNode = new FocusNode();
  FocusNode showStockInwardHistoryButtonFocusNode = new FocusNode();
  FocusNode resetStockPositionButtonFocusNode = new FocusNode();

  @override
  void initState() {
    // TODO: implement initState
    WidgetsFlutterBinding.ensureInitialized();
    super.initState();
    print('ProductUdpateOptions -> initState -> SKU To Update:' + stockPositionProductSearchResult.productSKU.toString());
    print('ProductUdpateOptions -> initState -> stockPositionProductSearchResult:(See Below);');
    print(stockPositionProductSearchResult);
    WidgetsBinding.instance?.addPostFrameCallback((_) {
      // print("Build Completed");
      FocusScope.of(context).requestFocus(changeNameButtonFocusNode);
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
        if (changeNameButtonFocusNode.hasFocus) {
          print('ShowProductOptions -> changeNameButtonFocusNode.hasFocus - > ' + changeNameButtonFocusNode.hasFocus.toString());
          print('Switching Focus To: changePriceButtonFocusNode');
          FocusScope.of(context).requestFocus(changePriceButtonFocusNode);
          setState(() {

          });
        }
        if (changePriceButtonFocusNode.hasFocus) {
          print('ShowProductOptions -> changePriceButtonFocusNode.hasFocus - > ' + changePriceButtonFocusNode.hasFocus.toString());
          print('Switching Focus To: createDuplicateButtonFocusNode' );
          FocusScope.of(context).requestFocus(createDuplicateButtonFocusNode);
          setState(() {

          });
        }
        if (createDuplicateButtonFocusNode.hasFocus){
          print('ShowProductOptions -> createDuplicateButtonFocusNode.hasFocus - > ' + createDuplicateButtonFocusNode.hasFocus.toString());
          print('Switching Focus To: changeImageButtonFocusNode');
          FocusScope.of(context).requestFocus(changeImageButtonFocusNode);
          setState(() {

          });
        }
        if(changeImageButtonFocusNode.hasFocus)
        {
          print('ShowProductOptions -> changeImageButtonFocusNode.hasFocus - > ' + changeImageButtonFocusNode.hasFocus.toString());
          print('Switching Focus To: changeCategoryButtonFocusNode');
          FocusScope.of(context).requestFocus(changeCategoryButtonFocusNode);
          setState(() {

          });
        }
        if(changeCategoryButtonFocusNode.hasFocus)
          {
            print('ShowProductOptions -> changeNameButtonFocusNode.hasFocus - > ' + changeCategoryButtonFocusNode.hasFocus.toString());
            print('Switching Focus To: changeBrandButtonFocusNode');
            FocusScope.of(context).requestFocus(changeBrandButtonFocusNode);
            setState(() {

            });
          }
        if(changeBrandButtonFocusNode.hasFocus)
          {
            print('ShowProductOptions -> changeCategoryButtonFocusNode.hasFocus - > ' + changeBrandButtonFocusNode.hasFocus.toString());
            print('Switching Focus To: showStockInwardHistoryButtonFocusNode');
            FocusScope.of(context).requestFocus(deleteProductButtonFocusNode);
            setState(() {

            });
          }

        if(deleteProductButtonFocusNode.hasFocus)
        {
          print('ShowProductOptions -> changeCategoryButtonFocusNode.hasFocus - > ' + changeBrandButtonFocusNode.hasFocus.toString());
          print('Switching Focus To: showStockInwardHistoryButtonFocusNode');
          FocusScope.of(context).requestFocus(showStockInwardHistoryButtonFocusNode);
          setState(() {

          });
        }

          if(showStockInwardHistoryButtonFocusNode.hasFocus)
          {
            print('ShowProductOptions -> changeNameButtonFocusNode.hasFocus - > ' + showStockInwardHistoryButtonFocusNode.hasFocus.toString());
            print('Switching Focus To: stockInwardButtonFocusNode');
            FocusScope.of(context).requestFocus(stockInwardButtonFocusNode);
            setState(() {

            });
          }
          if(stockInwardButtonFocusNode.hasFocus)
          {
            print('ShowProductOptions -> stockInwardButtonFocusNode.hasFocus - > ' + stockInwardButtonFocusNode.hasFocus.toString());
            print('Switching Focus To: resetStockPositionButtonFocusNode');
            FocusScope.of(context).requestFocus(resetStockPositionButtonFocusNode);
            setState(() {

            });
          }
        if(resetStockPositionButtonFocusNode.hasFocus)
        {
          print('ShowProductOptions -> resetStockPositionButtonFocusNode.hasFocus - > ' + resetStockPositionButtonFocusNode.hasFocus.toString());
          print('Switching Focus To: changeNameButtonFocusNode');
          FocusScope.of(context).requestFocus(changeNameButtonFocusNode);
          setState(() {

          });
        }

        print('FocusScope -> Focus ->arrowDown:Handled');
      return KeyEventResult.handled;
      }
      if (event.isKeyPressed(LogicalKeyboardKey.arrowUp)) {
        print('FocusScope:Arrow Key UP Pressed.');
        if (changeNameButtonFocusNode.hasFocus) {
          print('ShowProductOptions -> changeNameButtonFocusNode.hasFocus - > ' + changeNameButtonFocusNode.hasFocus.toString());
          print('Switching Focus To: stockInwardButtonFocusNode');
          FocusScope.of(context).requestFocus(resetStockPositionButtonFocusNode);
          setState(() {

          });
        }
        if (changePriceButtonFocusNode.hasFocus) {
          print('ShowProductOptions -> changePriceButtonFocusNode.hasFocus - > ' + changePriceButtonFocusNode.hasFocus.toString());
          print('Switching Focus To: changeNameButtonFocusNode' );
          FocusScope.of(context).requestFocus(changeNameButtonFocusNode);
          setState(() {

          });
        }
        if (createDuplicateButtonFocusNode.hasFocus){
          print('ShowProductOptions -> createDuplicateButtonFocusNode.hasFocus - > ' + createDuplicateButtonFocusNode.hasFocus.toString());
          print('Switching Focus To: changePriceButtonFocusNode');
          FocusScope.of(context).requestFocus(changePriceButtonFocusNode);
          setState(() {

          });
        }
        if(changeImageButtonFocusNode.hasFocus)
        {
          print('ShowProductOptions -> changeImageButtonFocusNode.hasFocus - > ' + changeImageButtonFocusNode.hasFocus.toString());
          print('Switching Focus To: createDuplicateButtonFocusNode');
          FocusScope.of(context).requestFocus(createDuplicateButtonFocusNode);
          setState(() {

          });
        }
        if(changeCategoryButtonFocusNode.hasFocus)
        {
          print('ShowProductOptions -> changeNameButtonFocusNode.hasFocus - > ' + changeCategoryButtonFocusNode.hasFocus.toString());
          print('Switching Focus To: changeImageButtonFocusNode');
          FocusScope.of(context).requestFocus(changeImageButtonFocusNode);
          setState(() {

          });
        }
        if(changeBrandButtonFocusNode.hasFocus)
        {
          print('ShowProductOptions -> changeCategoryButtonFocusNode.hasFocus - > ' + changeBrandButtonFocusNode.hasFocus.toString());
          print('Switching Focus To: changeCategoryButtonFocusNode');
          FocusScope.of(context).requestFocus(changeCategoryButtonFocusNode);
          setState(() {

          });
        }

        if(deleteProductButtonFocusNode.hasFocus)
        {
          print('ShowProductOptions -> changeCategoryButtonFocusNode.hasFocus - > ' + changeBrandButtonFocusNode.hasFocus.toString());
          print('Switching Focus To: changeBrandButtonFocusNode');
          FocusScope.of(context).requestFocus(changeBrandButtonFocusNode);
          setState(() {

          });
        }

        if(showStockInwardHistoryButtonFocusNode.hasFocus)
        {
          print('ShowProductOptions -> changeNameButtonFocusNode.hasFocus - > ' + showStockInwardHistoryButtonFocusNode.hasFocus.toString());
          print('Switching Focus To: deleteProductButtonFocusNode');
          FocusScope.of(context).requestFocus(deleteProductButtonFocusNode);
          setState(() {

          });
        }
        if(stockInwardButtonFocusNode.hasFocus)
        {
          print('ShowProductOptions -> stockInwardButtonFocusNode.hasFocus - > ' + stockInwardButtonFocusNode.hasFocus.toString());
          print('Switching Focus To: showStockInwardHistoryButtonFocusNode');
          FocusScope.of(context).requestFocus(showStockInwardHistoryButtonFocusNode);
          setState(() {

          });
        }
        if(resetStockPositionButtonFocusNode.hasFocus)
        {
          print('ShowProductOptions -> resetStockPositionButtonFocusNode.hasFocus - > ' + resetStockPositionButtonFocusNode.hasFocus.toString());
          print('Switching Focus To: resetStockPositionButtonFocusNode');
          FocusScope.of(context).requestFocus(stockInwardButtonFocusNode);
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
        if(changeNameButtonFocusNode.hasFocus)
          {
            Navigator.of(context).pop(null);
          }
        else
          {
            FocusScope.of(context).requestFocus(changeNameButtonFocusNode);
            setState(() {
            });
          }
        return KeyEventResult.handled;
      }
      if (event.isKeyPressed(LogicalKeyboardKey.enter) ||
      event.isKeyPressed(LogicalKeyboardKey.numpadEnter)) {
        print('FocusScope -> Focus ->Enter:Pressed');
        if (changeNameButtonFocusNode.hasFocus) {
          print('ShowProductOptions -> changeNameButtonFocusNode.hasFocus - > ' + changeNameButtonFocusNode.hasFocus.toString());
          updateNameOptionEnabled = true;
          Navigator.of(context).pop(null);
        }
        if (changePriceButtonFocusNode.hasFocus) {
          print('ShowProductOptions -> changePriceButtonFocusNode.hasFocus - > ' + changePriceButtonFocusNode.hasFocus.toString());

          setState(() {
            productUpdateInProgress = true;
          });

          Navigator.of(context).push<dynamic>(
              MaterialPageRoute<dynamic>(
                  builder:(BuildContext context){
                    return ProductUpdateOverwritePrice();
                  }
              )
          ).then((dynamic newPrice) {
            print('Product Update Options -> New Price ->' +  newPrice.toString());

            if (newPrice != null &&
                newPrice.toString().length > 0) {
              FirebaseDatabase.instance
                  .ref()
                  .child('products')
                  .child(stockPositionProductSearchResult.productSKU.toString())
                  .update(<String, dynamic>{
                'barcode': stockPositionProductSearchResult
                    .productBarCode.toString(),
                'productcode': stockPositionProductSearchResult.productSKU,
                'title': stockPositionProductSearchResult
                    .productName.toUpperCase(),
                'price': num.parse(newPrice.toString()),
                'category': stockPositionProductSearchResult
                    .productCategory.toUpperCase(),
                'brand': stockPositionProductSearchResult
                    .productBrand.toUpperCase(),
                'imageurl': stockPositionProductSearchResult
                    .productImageURL,
                'stockposition': 0,
                'productStatus': 'ACTIVE',
                'creationTimeStamp': DateFormat(
                    'yyyy-mm-dd HHmmss.SSS').format(
                    DateTime.now()).toString(),
                'parentStore': 'N/A',
                'milliSecondsSinceEpoch': DateTime
                    .now()
                    .millisecondsSinceEpoch / 1000
              }).then((value) {
                // FirebaseFirestore
                //     .instance
                //     .collection('stores')
                //     .doc('KIRANAWALA_STORE_11')
                //     .collection('PRODUCTS')
                //     .doc(stockPositionProductSearchResult.productSKU.toString())
                //     .set(
                //     <String, dynamic>
                //     {
                //       'name': stockPositionProductSearchResult
                //           .productName.toUpperCase(),
                //       'price': double.parse(
                //           newPrice.toString()),
                //       'barcode': stockPositionProductSearchResult
                //           .productBarCode.toString(),
                //       'productcode': stockPositionProductSearchResult.productSKU,
                //       'category': stockPositionProductSearchResult
                //           .productCategory.toString()
                //           .toUpperCase(),
                //       'brand': stockPositionProductSearchResult
                //           .productBrand.toUpperCase(),
                //       'imageurl': stockPositionProductSearchResult
                //           .productImageURL,
                //     }
                // );

                String recentStockOutwardDate = 'N/A';
                String recentStockOutwardTime = 'N/A';
                String recentStockOutwardTimeStamp = 'N/A';
                int recentStockOutwardTimeAsMilliSecondsSinceEpoch = 0;

                num stockInwardTillDate = 0;
                num stockOutwardTillDate = 0;
                String recentStockInwardDate = 'N/A';
                String recentStockInwardTime = 'N/A';
                String recentStockInwardTimeStamp = 'N/A';
                String recentStockInwardTimeAsMilliSecondsSinceEpoch = 'N/A';
                String recentStockPositionResetDate = 'N/A';
                String recentStockPositionResetTime = 'N/A';
                String recentStockPositionResetTimeStamp = 'N/A';
                num recentStockInwardQty = 0;
                num recentStockOutwardQty = 0;

                FirebaseDatabase.instance
                    .ref()
                    .child('stores')
                    .child('KIRANAWALA_STORE_11')
                    .child('stockPosition')
                    .child(stockPositionProductSearchResult.productSKU.toString())
                    .once()
                    .then((stockPositionSnapshot) {
                  if (stockPositionSnapshot != null &&
                      stockPositionSnapshot.snapshot !=
                          null &&
                      stockPositionSnapshot.snapshot.value !=
                          null) {
                    Map<dynamic,
                        dynamic> productStockPositionSnapshotMap = stockPositionSnapshot
                        .snapshot.value as Map;
                    if (productStockPositionSnapshotMap['stockInwardTillDate'] !=
                        null) {
                      stockInwardTillDate = num.parse(
                          productStockPositionSnapshotMap['stockInwardTillDate']
                              .toString());
                    }

                    if (productStockPositionSnapshotMap['stockOutwardTillDate'] !=
                        null) {
                      stockOutwardTillDate =
                          num.parse(
                              productStockPositionSnapshotMap['stockOutwardTillDate']
                                  .toString());
                    }

                    if (productStockPositionSnapshotMap['recentStockInwardDate'] !=
                        null) {
                      recentStockInwardDate =
                          productStockPositionSnapshotMap['recentStockInwardDate']
                              .toString()
                              .toUpperCase();
                    }
                    if (productStockPositionSnapshotMap['recentStockInwardTime'] !=
                        null) {
                      recentStockInwardTime =
                          productStockPositionSnapshotMap['recentStockInwardTime']
                              .toString()
                              .toUpperCase();
                    }
                    if (productStockPositionSnapshotMap['recentStockPositionResetDate'] !=
                        null) {
                      recentStockPositionResetDate =
                          productStockPositionSnapshotMap['recentStockPositionResetDate']
                              .toString()
                              .toUpperCase();
                    }
                    if (productStockPositionSnapshotMap['recentStockPositionResetTime'] !=
                        null) {
                      recentStockPositionResetTime =
                          productStockPositionSnapshotMap['recentStockPositionResetTime']
                              .toString()
                              .toUpperCase();
                    }


                    if (productStockPositionSnapshotMap['recentStockOutwardDate'] !=
                        null) {
                      recentStockOutwardDate =
                          productStockPositionSnapshotMap['recentStockOutwardDate']
                              .toString()
                              .toUpperCase();
                    }

                    if (productStockPositionSnapshotMap['recentStockOutwardTime'] !=
                        null) {
                      recentStockOutwardTime =
                          productStockPositionSnapshotMap['recentStockOutwardTime']
                              .toString()
                              .toUpperCase();
                    }

                    if (productStockPositionSnapshotMap['recentStockOutwardTimeStamp'] !=
                        null) {
                      recentStockOutwardTimeStamp =
                          productStockPositionSnapshotMap['recentStockOutwardTimeStamp']
                              .toString()
                              .toUpperCase();
                    }

                    if (productStockPositionSnapshotMap['recentStockOutwardTimeAsMilliSecondsSinceEpoch'] !=
                        null &&
                        productStockPositionSnapshotMap['recentStockOutwardTimeAsMilliSecondsSinceEpoch'] !=
                            'N/A') {
                      recentStockOutwardTimeAsMilliSecondsSinceEpoch =
                          int.parse(
                              productStockPositionSnapshotMap['recentStockOutwardTimeAsMilliSecondsSinceEpoch']
                                  .toString());
                    }

                    if (productStockPositionSnapshotMap['recentStockInwardQty'] !=
                        null &&
                        productStockPositionSnapshotMap['recentStockInwardQty'] !=
                            'N/A') {
                      recentStockInwardQty =
                          int.parse(
                              productStockPositionSnapshotMap['recentStockInwardQty']
                                  .toString());
                    }
                  }

                  stockPositionProductDetails l_stockPositionProductDetails = stockPositionProductDetails
                    (
                      stockPositionProductSearchResult
                          .productName.toUpperCase(),
                      double.parse(newPrice.toString()),
                      int.parse(
                          stockPositionProductSearchResult.productSKU.toString()),
                      stockPositionProductSearchResult
                          .productBarCode.toString(),
                      stockPositionProductSearchResult
                          .productImageURL,
                      stockPositionProductSearchResult.productCategory
                          .toUpperCase(),
                      stockPositionProductSearchResult
                          .productBrand.toUpperCase(),
                      recentStockOutwardDate,
                      recentStockOutwardTime,
                      recentStockOutwardTimeStamp,
                      recentStockOutwardTimeAsMilliSecondsSinceEpoch,
                      stockInwardTillDate,
                      stockOutwardTillDate,
                      recentStockInwardDate,
                      recentStockInwardTime,
                      recentStockPositionResetDate,
                      recentStockPositionResetTime,
                      recentStockInwardQty,
                      0,
                      'N/A',
                      'N/A',
                    stockPositionProductSearchResult
                        .productStatus.toUpperCase(),
                    stockPositionProductSearchResult
                        .productStatus.toUpperCase(),
                  );
                  stockPositionBarCodeSearchResultsMap[
                  int.parse(
                      stockPositionProductSearchResult.productSKU.toString())] =
                      l_stockPositionProductDetails;

                  FirebaseDatabase.instance
                      .ref()
                      .child('stores')
                      .child('KIRANAWALA_STORE_11')
                      .child('stockPosition')
                      .child(stockPositionProductSearchResult.productSKU.toString())
                      .set({
                    'milliSecondsSinceEpoch': recentStockOutwardTimeAsMilliSecondsSinceEpoch,
                    'productBarCode': stockPositionProductSearchResult
                        .productBarCode.toString(),
                    'productBrand': stockPositionProductSearchResult
                        .productBrand.toString(),
                    'productCategory': stockPositionProductSearchResult
                        .productCategory.toString(),
                    'productImageURL': 'https://firebasestorage.googleapis.com/v0/b/oshop-21421.appspot.com/o/organization%2Fkiranawala.jpg?alt=media&token=07614d66-6dbc-4e09-a2c5-7db7bf4efdad',
                    'productName': stockPositionProductSearchResult
                        .productName.toUpperCase(),
                    'productPrice': double.parse(
                        newPrice.toString()),
                    'productSKU': stockPositionProductSearchResult.productSKU,
                    'recentStockInwardDate': recentStockInwardDate,
                    'recentStockInwardQty': recentStockInwardQty,
                    'recentStockInwardTime': recentStockInwardTime,
                    'recentStockInwardTimeAsMilliSecondsSinceEpoch': recentStockOutwardTimeAsMilliSecondsSinceEpoch,
                    'recentStockInwardTimeStamp': recentStockInwardTimeStamp,
                    'recentStockOutwardDate': recentStockOutwardDate,
                    'recentStockOutwardQty': recentStockOutwardQty,
                    'recentStockOutwardTime': recentStockOutwardTime,
                    'recentStockOutwardTimeAsMilliSecondsSinceEpoch': recentStockOutwardTimeAsMilliSecondsSinceEpoch,
                    'recentStockOutwardTimeStamp': recentStockOutwardTimeStamp,
                    'recentStockPositionResetDate': recentStockPositionResetDate,
                    'recentStockPositionResetTime': recentStockPositionResetTime,
                    'recentStockPositionResetTimeStamp': recentStockPositionResetTimeStamp,
                    'stockInwardTillDate': stockInwardTillDate,
                  })
                      .then((value) {
                    print(
                        'stockPosition Node udpated successfully with New Price.');
                    imProductBasicDetails l_imProductBasicDetails = new imProductBasicDetails(
                      imProductSearchResult
                          .productName.toUpperCase(),
                      double.parse(newPrice.toString()),
                      imSKUToUpdate,
                      imProductSearchResult
                          .productBarCode,
                      imProductSearchResult
                          .productImageURL,
                      imProductSearchResult
                          .productCategory.toString(),
                      imProductSearchResult
                          .productBrand,
                      'ACTIVE',
                      imProductSearchResult
                          .productParentStore,
                      imProductSearchResult
                          .productCreationTimeStamp,
                      'NA',
                      'NA',
                      'NA',
                      'NA',
                      'NA',
                      imProductSearchResult.productRecentAccessTimeStamp
                    );


                    print(
                        'ProductUpdateOverwritePrice -> imProductCodeToProductBasicDetailsMap -> Size ->' +
                            imProductCodeToProductBasicDetailsMap
                                .length.toString());
                    imProductCodeToProductBasicDetailsMap
                        .remove(imSKUToUpdate);
                    print(
                        'ProductUpdateOverwritePrice -> imProductCodeToProductBasicDetailsMap -> Size ->' +
                            imProductCodeToProductBasicDetailsMap
                                .length.toString());
                    imProductCodeToProductBasicDetailsMap[imSKUToUpdate] =
                        l_imProductBasicDetails;
                    print(
                        'ProductUpdateOverwritePrice -> imProductCodeToProductBasicDetailsMap -> Size ->' +
                            imProductCodeToProductBasicDetailsMap
                                .length.toString());

                    imBarCodeSearchResultsMap[imSKUToUpdate] =
                        l_imProductBasicDetails;

                    imBarCodeSearchResults = [];
                    imBarCodeSearchResultsMap.forEach((key,
                        value) {
                      imBarCodeSearchResults.add(value);
                    });

                    imProductSearchResult =
                        l_imProductBasicDetails;

                    print(l_imProductBasicDetails);
                    print(imProductSearchResult);

                    imProductCodeToProductBasicDetailsMap
                        .remove(imSKUToUpdate);
                    imProductCodeToProductBasicDetailsMap[imSKUToUpdate] =
                        l_imProductBasicDetails;

                    imProductBasicDetailsList.clear();
                    imProductCodeToProductBasicDetailsMap
                        .forEach((key, value) {
                      imProductBasicDetailsList.add(value);
                    });

                    textBasedSearchResultMap[imSKUToUpdate]
                        ?.productCategory =
                        selectedCategory.toString();
                    textBasedSearchResultList.clear();
                    textBasedSearchResultMap.forEach((key,
                        value) {
                      textBasedSearchResultList.add(value);
                    });

                    print(
                        'Product Update Options -> stockPositionProductSearchResult -> Category ->' +
                            stockPositionProductSearchResult
                                .productPrice.toString());
                    print(
                        'Product Update Options -> Change Category ->' +
                            newProductPrice.toString());
                    stockPositionProductSearchResult
                        .productPrice =
                        num.parse(newPrice.toString());
                    print(
                        'Product Update Options -> Change Category ->' +
                            stockPositionProductSearchResult
                                .productPrice.toString());
                    // stockPositionProductSearchResult  = l_stockPositionProductDetails;
                    print(stockPositionProductSearchResult);
                    imProductFound = true;
                    // Navigator.of(context).pop('SUCCESS');

                    stockPositionSKUToProductDetailsMap.remove(stockPositionProductSearchResult.productSKU);
                    stockPositionSKUToProductDetailsMap[stockPositionProductSearchResult.productSKU] = l_stockPositionProductDetails;

                    stockPositionBarCodeToProductDetailsMap.remove(stockPositionProductSearchResult.productSKU);
                    stockPositionBarCodeToProductDetailsMap[stockPositionProductSearchResult.productBarCode] = l_stockPositionProductDetails;

                    stockPositionProductDetailsList = [];
                    stockPositionSKUToProductDetailsMap.forEach((key, value) {
                      stockPositionProductDetailsList.add(value);
                    });

                    setState(() {
                      productUpdateInProgress = false;
                    });

                    imProductFound = true;
                    Navigator.of(context).push<dynamic>(
                        MaterialPageRoute<dynamic>(
                            builder: (BuildContext context) {
                              return InventoryManager();
                            }
                        )
                    );

                    // if(textBasedSearchResultList.length > 0)
                    // {
                    //   Navigator.of(context).pop();
                    //   Navigator.of(context).push<dynamic>(
                    //       MaterialPageRoute<dynamic>(
                    //           builder:(BuildContext context){
                    //             return InventoryManagerTextBasedProductLookup();
                    //           }
                    //       )
                    //   );
                    // }
                    // else {
                    //   imProductFound = true;
                    //   Navigator.of(context).pop();
                    //   Navigator.of(context).push<dynamic>(
                    //       MaterialPageRoute<dynamic>(
                    //           builder: (BuildContext context) {
                    //             return ShowProductDetails();
                    //           }
                    //       )
                    //   );
                    // }


                    // imBarCodeSearchResultsMap = Map<int, imProductBasicDetails>();
                    // imBarCodeSearchResultsMap[imSKUToUpdate] = l_productBasicDetails;
                    //
                    // imBarCodeSearchResults = [];
                    // imBarCodeSearchResultsMap.forEach((key, value) {
                    //   imBarCodeSearchResults.add(value);
                    // });
                    //
                    // imProductSearchResult = l_productBasicDetails;
                    // productUpdateInProgress = false;
                    //
                    // Navigator.of(context).pop();
                    // Navigator.of(context).push<dynamic>(
                    //     MaterialPageRoute<dynamic>(
                    //         builder: (BuildContext context) {
                    //           return ShowProductDetails();
                    //         }
                    //     )
                    // );
                  });
                });
              });
            }
          });
        }
        if (createDuplicateButtonFocusNode.hasFocus){
          print('ShowProductOptions -> createDuplicateButtonFocusNode.hasFocus - > ' + createDuplicateButtonFocusNode.hasFocus.toString());
          Navigator.of(context).pop();
          Navigator.of(context).push<dynamic>(
              MaterialPageRoute<dynamic>(
                  builder:(BuildContext context){
                    return ProductUpdateCreateDuplicate();
                  }
              )
          );
        }
        if(changeImageButtonFocusNode.hasFocus)
        {
          print('ShowProductOptions -> changeImageButtonFocusNode.hasFocus - > ' + changeImageButtonFocusNode.hasFocus.toString());
          Navigator.of(context).pop();
          Navigator.of(context).push<dynamic>(
              MaterialPageRoute<dynamic>(
                  builder:(BuildContext context){
                    return ProductUpdateChangeImage();
                  }
              )
          );
        }
        if(changeCategoryButtonFocusNode.hasFocus)
        {
          print('ShowProductOptions -> changeNameButtonFocusNode.hasFocus - > ' + changeCategoryButtonFocusNode.hasFocus.toString());
        Navigator.of(context).pop();
        Navigator.of(context).push<dynamic>(
        MaterialPageRoute<dynamic>(
        builder:(BuildContext context){
        return UpdateProductCategory();
        }
        )
        );
        }
        if(changeBrandButtonFocusNode.hasFocus)
        {
          print('ShowProductOptions -> changeCategoryButtonFocusNode.hasFocus - > ' + changeBrandButtonFocusNode.hasFocus.toString());
          print('Switching Focus To: changeCategoryButtonFocusNode');
          Navigator.of(context).pop();
          Navigator.of(context).push<dynamic>(
              MaterialPageRoute<dynamic>(
                  builder:(BuildContext context){
                    return ProductUpdateCategoryBrand();
                  }
              )
          );
        }

        if(deleteProductButtonFocusNode.hasFocus)
        {
          print('ShowProductOptions -> changeCategoryButtonFocusNode.hasFocus - > ' + changeBrandButtonFocusNode.hasFocus.toString());
          print('Switching Focus To: changeBrandButtonFocusNode');
          Navigator.of(context).pop();
          Navigator.of(context).push<dynamic>(
              MaterialPageRoute<dynamic>(
                  builder:(BuildContext context){
                    return ProductUpdateDeleteProduct();
                  }
              )
          );
        }

        if(showStockInwardHistoryButtonFocusNode.hasFocus)
        {
          print('ShowProductOptions -> changeNameButtonFocusNode.hasFocus - > ' + showStockInwardHistoryButtonFocusNode.hasFocus.toString());
          Navigator.of(context).pop();
          Navigator.of(context).push<dynamic>(
              MaterialPageRoute<dynamic>(
                  builder:(BuildContext context){
                    return RetrieveAndShowProductStockInwardHistory();
                  }
              )
          );
        }
        if(stockInwardButtonFocusNode.hasFocus)
        {
          print('ShowProductOptions -> stockInwardButtonFocusNode.hasFocus - > ' + stockInwardButtonFocusNode.hasFocus.toString());
          print('Switching Focus To: showStockInwardHistoryButtonFocusNode');
          Navigator.of(context).pop();
          Navigator.of(context).push<dynamic>(MaterialPageRoute(builder: (BuildContext context){
            return SingleProductStockInward();
          }));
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
                  // Container(
                  //   padding: EdgeInsets.all(8.0),
                  //   width:MediaQuery.of(context).size.width,
                  //   child: Text(
                  //     barCodeSearchResultsMap[skuToUpdate].productName.toString(),
                  //     maxLines: 3,
                  //     textAlign: TextAlign.center,
                  //     style: TextStyle(
                  //         color: Colors.black,
                  //         fontSize: 16.0,
                  //         fontWeight: FontWeight.bold,
                  //         fontFamily: "Montserrat"),
                  //   ),
                  // ),
                  // Container(
                  //   padding: EdgeInsets.all(8.0),
                  //   width:MediaQuery.of(context).size.width,
                  //   child: Text(
                  //     barCodeSearchResultsMap[skuToUpdate].productPrice.toString(),
                  //     maxLines: 2,
                  //     textAlign: TextAlign.center,
                  //     style: TextStyle(
                  //         color: Colors.black,
                  //         fontSize: 16.0,
                  //         fontWeight: FontWeight.bold,
                  //         fontFamily: "Montserrat"),
                  //   ),
                  // ),
                  RawKeyboardListener(
                    focusNode: changeNameButtonFocusNode,
                    onKey: null,
                    child: Container(
                    padding: EdgeInsets.all(8.0),
                    decoration: BoxDecoration(color:(changeNameButtonFocusNode.hasFocus?Colors.blueGrey:Colors.white)),
                    width:MediaQuery.of(context).size.width,
                    child: ElevatedButton(
                    // color:Colors.blue,
                      onPressed:(){
                        // Navigator.of(context).pop(null);
                        Navigator.of(context).push<dynamic>(
                            MaterialPageRoute<dynamic>(
                                builder:(BuildContext context){
                                  return ProductUpdateRequestName();
                                }
                            )
                        );
                      },
                      child: Text(
                        'CHANGE NAME',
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
                focusNode:changePriceButtonFocusNode,
                onKey: null,
                child: Container(
                  padding: EdgeInsets.all(8.0),
                  decoration: BoxDecoration(color:(changePriceButtonFocusNode.hasFocus?Colors.blueGrey:Colors.white)),
                    width:MediaQuery.of(context).size.width,
                    child: ElevatedButton(
                      // color:Colors.blue,
                      onPressed:(){

                        setState(() {
                          productUpdateInProgress = true;
                        });

                          Navigator.of(context).push<dynamic>(
                              MaterialPageRoute<dynamic>(
                                  builder:(BuildContext context){
                                    return ProductUpdateOverwritePrice();
                                  }
                              )
                          ).then((dynamic newPrice) {
                            print('Product Update Options -> New Price ->' +  newPrice.toString());

                            if (newPrice != null &&
                                newPrice.toString().length > 0) {
                                FirebaseDatabase.instance
                                    .ref()
                                    .child('products')
                                    .child(stockPositionProductSearchResult.productSKU.toString())
                                    .update(<String, dynamic>{
                                  'barcode': stockPositionProductSearchResult
                                      .productBarCode.toString(),
                                  'productcode': stockPositionProductSearchResult.productSKU,
                                  'title': stockPositionProductSearchResult
                                      .productName.toUpperCase(),
                                  'price': num.parse(newPrice.toString()),
                                  'category': stockPositionProductSearchResult
                                      .productCategory.toUpperCase(),
                                  'brand': stockPositionProductSearchResult
                                      .productBrand.toUpperCase(),
                                  'imageurl': stockPositionProductSearchResult
                                      .productImageURL,
                                  'stockposition': 0,
                                  'productStatus': 'ACTIVE',
                                  'creationTimeStamp': DateFormat(
                                      'yyyy-mm-dd HHmmss.SSS').format(
                                      DateTime.now()).toString(),
                                  'parentStore': 'KIRANAWALA_STORE_11',
                                  'milliSecondsSinceEpoch': DateTime
                                      .now()
                                      .millisecondsSinceEpoch / 1000
                                }).then((value) {
                                  // FirebaseFirestore
                                  //     .instance
                                  //     .collection('PRODUCTS')
                                  //     .doc(stockPositionProductSearchResult.productSKU.toString())
                                  //     .set(
                                  //     <String, dynamic>
                                  //     {
                                  //       'name': stockPositionProductSearchResult
                                  //           .productName.toUpperCase(),
                                  //       'price': double.parse(
                                  //           newPrice.toString()),
                                  //       'barcode': stockPositionProductSearchResult
                                  //           .productBarCode.toString(),
                                  //       'productcode': stockPositionProductSearchResult.productSKU,
                                  //       'category': stockPositionProductSearchResult
                                  //           .productCategory.toString()
                                  //           .toUpperCase(),
                                  //       'brand': stockPositionProductSearchResult
                                  //           .productBrand.toUpperCase(),
                                  //       'imageurl': stockPositionProductSearchResult
                                  //           .productImageURL,
                                  //     }
                                  // );

                                  String recentStockOutwardDate = 'N/A';
                                  String recentStockOutwardTime = 'N/A';
                                  String recentStockOutwardTimeStamp = 'N/A';
                                  int recentStockOutwardTimeAsMilliSecondsSinceEpoch = 0;

                                  num stockInwardTillDate = 0;
                                  num stockOutwardTillDate = 0;
                                  String recentStockInwardDate = 'N/A';
                                  String recentStockInwardTime = 'N/A';
                                  String recentStockInwardTimeStamp = 'N/A';
                                  String recentStockInwardTimeAsMilliSecondsSinceEpoch = 'N/A';
                                  String recentStockPositionResetDate = 'N/A';
                                  String recentStockPositionResetTime = 'N/A';
                                  String recentStockPositionResetTimeStamp = 'N/A';
                                  num recentStockInwardQty = 0;
                                  num recentStockOutwardQty = 0;

                                  FirebaseDatabase.instance
                                      .ref()
                                      .child('stores')
                                      .child('KIRANAWALA_STORE_11')
                                      .child('stockPosition')
                                      .child(stockPositionProductSearchResult.productSKU.toString())
                                      .once()
                                      .then((stockPositionSnapshot) {
                                    if (stockPositionSnapshot != null &&
                                        stockPositionSnapshot.snapshot !=
                                            null &&
                                        stockPositionSnapshot.snapshot.value !=
                                            null) {
                                      Map<dynamic,
                                          dynamic> productStockPositionSnapshotMap = stockPositionSnapshot
                                          .snapshot.value as Map;
                                      if (productStockPositionSnapshotMap['stockInwardTillDate'] !=
                                          null) {
                                        stockInwardTillDate = num.parse(
                                            productStockPositionSnapshotMap['stockInwardTillDate']
                                                .toString());
                                      }

                                      if (productStockPositionSnapshotMap['stockOutwardTillDate'] !=
                                          null) {
                                        stockOutwardTillDate =
                                            num.parse(
                                                productStockPositionSnapshotMap['stockOutwardTillDate']
                                                    .toString());
                                      }

                                      if (productStockPositionSnapshotMap['recentStockInwardDate'] !=
                                          null) {
                                        recentStockInwardDate =
                                            productStockPositionSnapshotMap['recentStockInwardDate']
                                                .toString()
                                                .toUpperCase();
                                      }
                                      if (productStockPositionSnapshotMap['recentStockInwardTime'] !=
                                          null) {
                                        recentStockInwardTime =
                                            productStockPositionSnapshotMap['recentStockInwardTime']
                                                .toString()
                                                .toUpperCase();
                                      }
                                      if (productStockPositionSnapshotMap['recentStockPositionResetDate'] !=
                                          null) {
                                        recentStockPositionResetDate =
                                            productStockPositionSnapshotMap['recentStockPositionResetDate']
                                                .toString()
                                                .toUpperCase();
                                      }
                                      if (productStockPositionSnapshotMap['recentStockPositionResetTime'] !=
                                          null) {
                                        recentStockPositionResetTime =
                                            productStockPositionSnapshotMap['recentStockPositionResetTime']
                                                .toString()
                                                .toUpperCase();
                                      }


                                      if (productStockPositionSnapshotMap['recentStockOutwardDate'] !=
                                          null) {
                                        recentStockOutwardDate =
                                            productStockPositionSnapshotMap['recentStockOutwardDate']
                                                .toString()
                                                .toUpperCase();
                                      }

                                      if (productStockPositionSnapshotMap['recentStockOutwardTime'] !=
                                          null) {
                                        recentStockOutwardTime =
                                            productStockPositionSnapshotMap['recentStockOutwardTime']
                                                .toString()
                                                .toUpperCase();
                                      }

                                      if (productStockPositionSnapshotMap['recentStockOutwardTimeStamp'] !=
                                          null) {
                                        recentStockOutwardTimeStamp =
                                            productStockPositionSnapshotMap['recentStockOutwardTimeStamp']
                                                .toString()
                                                .toUpperCase();
                                      }

                                      if (productStockPositionSnapshotMap['recentStockOutwardTimeAsMilliSecondsSinceEpoch'] !=
                                          null &&
                                          productStockPositionSnapshotMap['recentStockOutwardTimeAsMilliSecondsSinceEpoch'] !=
                                              'N/A') {
                                        recentStockOutwardTimeAsMilliSecondsSinceEpoch =
                                            int.parse(
                                                productStockPositionSnapshotMap['recentStockOutwardTimeAsMilliSecondsSinceEpoch']
                                                    .toString());
                                      }

                                      if (productStockPositionSnapshotMap['recentStockInwardQty'] !=
                                          null &&
                                          productStockPositionSnapshotMap['recentStockInwardQty'] !=
                                              'N/A') {
                                        recentStockInwardQty =
                                            int.parse(
                                                productStockPositionSnapshotMap['recentStockInwardQty']
                                                    .toString());
                                      }
                                    }

                                    stockPositionProductDetails l_stockPositionProductDetails = stockPositionProductDetails
                                      (
                                        stockPositionProductSearchResult
                                            .productName.toUpperCase(),
                                        double.parse(newPrice.toString()),
                                        int.parse(
                                            stockPositionProductSearchResult.productSKU.toString()),
                                        stockPositionProductSearchResult
                                            .productBarCode.toString(),
                                        stockPositionProductSearchResult
                                            .productImageURL,
                                        stockPositionProductSearchResult.productCategory
                                            .toUpperCase(),
                                        stockPositionProductSearchResult
                                            .productBrand.toUpperCase(),
                                        recentStockOutwardDate,
                                        recentStockOutwardTime,
                                        recentStockOutwardTimeStamp,
                                        recentStockOutwardTimeAsMilliSecondsSinceEpoch,
                                        stockInwardTillDate,
                                        stockOutwardTillDate,
                                        recentStockInwardDate,
                                        recentStockInwardTime,
                                        recentStockPositionResetDate,
                                        recentStockPositionResetTime,
                                        recentStockInwardQty,
                                        0,
                                        'N/A',
                                        'N/A',
                                      stockPositionProductSearchResult
                                          .productStatus.toUpperCase(),
                                      stockPositionProductSearchResult
                                          .productOnlineStatus.toUpperCase(),
                                    );
                                    stockPositionBarCodeSearchResultsMap[
                                    int.parse(
                                        stockPositionProductSearchResult.productSKU.toString())] =
                                        l_stockPositionProductDetails;

                                    FirebaseDatabase.instance
                                        .ref()
                                        .child('stores')
                                        .child('KIRANAWALA_STORE_11')
                                        .child('stockPosition')
                                        .child(stockPositionProductSearchResult.productSKU.toString())
                                        .set({
                                      'milliSecondsSinceEpoch': recentStockOutwardTimeAsMilliSecondsSinceEpoch,
                                      'productBarCode': stockPositionProductSearchResult
                                          .productBarCode.toString(),
                                      'productBrand': stockPositionProductSearchResult
                                          .productBrand.toString(),
                                      'productCategory': stockPositionProductSearchResult
                                          .productCategory.toString(),
                                      'productImageURL': 'https://firebasestorage.googleapis.com/v0/b/oshop-21421.appspot.com/o/organization%2Fkiranawala.jpg?alt=media&token=07614d66-6dbc-4e09-a2c5-7db7bf4efdad',
                                      'productName': stockPositionProductSearchResult
                                          .productName.toUpperCase(),
                                      'productPrice': double.parse(
                                          newPrice.toString()),
                                      'productSKU': stockPositionProductSearchResult.productSKU,
                                      'recentStockInwardDate': recentStockInwardDate,
                                      'recentStockInwardQty': recentStockInwardQty,
                                      'recentStockInwardTime': recentStockInwardTime,
                                      'recentStockInwardTimeAsMilliSecondsSinceEpoch': recentStockOutwardTimeAsMilliSecondsSinceEpoch,
                                      'recentStockInwardTimeStamp': recentStockInwardTimeStamp,
                                      'recentStockOutwardDate': recentStockOutwardDate,
                                      'recentStockOutwardQty': recentStockOutwardQty,
                                      'recentStockOutwardTime': recentStockOutwardTime,
                                      'recentStockOutwardTimeAsMilliSecondsSinceEpoch': recentStockOutwardTimeAsMilliSecondsSinceEpoch,
                                      'recentStockOutwardTimeStamp': recentStockOutwardTimeStamp,
                                      'recentStockPositionResetDate': recentStockPositionResetDate,
                                      'recentStockPositionResetTime': recentStockPositionResetTime,
                                      'recentStockPositionResetTimeStamp': recentStockPositionResetTimeStamp,
                                      'stockInwardTillDate': stockInwardTillDate,
                                    })
                                        .then((value) {
                                      print(
                                          'stockPosition Node udpated successfully with New Price.');
                                      imProductBasicDetails l_imProductBasicDetails = new imProductBasicDetails(
                                        imProductSearchResult
                                            .productName.toUpperCase(),
                                        double.parse(newPrice.toString()),
                                        stockPositionProductSearchResult.productSKU,
                                        imProductSearchResult
                                            .productBarCode,
                                        imProductSearchResult
                                            .productImageURL,
                                        imProductSearchResult
                                            .productCategory.toString(),
                                        imProductSearchResult
                                            .productBrand,
                                        'ACTIVE',
                                        imProductSearchResult
                                            .productParentStore,
                                        imProductSearchResult
                                            .productCreationTimeStamp,
                                        'NA',
                                        'NA',
                                        'NA',
                                        'NA',
                                        'NA',
                                        imProductSearchResult.productRecentAccessTimeStamp
                                      );


                                      print(
                                          'ProductUpdateOverwritePrice -> imProductCodeToProductBasicDetailsMap -> Size ->' +
                                              imProductCodeToProductBasicDetailsMap
                                                  .length.toString());
                                      imProductCodeToProductBasicDetailsMap
                                          .remove(stockPositionProductSearchResult.productSKU);
                                      print(
                                          'ProductUpdateOverwritePrice -> imProductCodeToProductBasicDetailsMap -> Size ->' +
                                              imProductCodeToProductBasicDetailsMap
                                                  .length.toString());
                                      imProductCodeToProductBasicDetailsMap[stockPositionProductSearchResult.productSKU] =
                                          l_imProductBasicDetails;
                                      print(
                                          'ProductUpdateOverwritePrice -> imProductCodeToProductBasicDetailsMap -> Size ->' +
                                              imProductCodeToProductBasicDetailsMap
                                                  .length.toString());

                                      imBarCodeSearchResultsMap[stockPositionProductSearchResult.productSKU] =
                                          l_imProductBasicDetails;

                                      imBarCodeSearchResults = [];
                                      imBarCodeSearchResultsMap.forEach((key,
                                          value) {
                                        imBarCodeSearchResults.add(value);
                                      });

                                      imProductSearchResult =
                                          l_imProductBasicDetails;

                                      print(l_imProductBasicDetails);
                                      print(imProductSearchResult);

                                      imProductCodeToProductBasicDetailsMap
                                          .remove(stockPositionProductSearchResult.productSKU);
                                      imProductCodeToProductBasicDetailsMap[stockPositionProductSearchResult.productSKU] =
                                          l_imProductBasicDetails;

                                      imProductBasicDetailsList.clear();
                                      imProductCodeToProductBasicDetailsMap
                                          .forEach((key, value) {
                                        imProductBasicDetailsList.add(value);
                                      });

                                      textBasedSearchResultMap[imSKUToUpdate]
                                          ?.productCategory =
                                          selectedCategory.toString();
                                      textBasedSearchResultList.clear();
                                      textBasedSearchResultMap.forEach((key,
                                          value) {
                                        textBasedSearchResultList.add(value);
                                      });

                                      print(
                                          'Product Update Options -> stockPositionProductSearchResult -> Category ->' +
                                              stockPositionProductSearchResult
                                                  .productPrice.toString());
                                      print(
                                          'Product Update Options -> Change Category ->' +
                                              newProductPrice.toString());
                                      stockPositionProductSearchResult
                                          .productPrice =
                                          num.parse(newPrice.toString());
                                      print(
                                          'Product Update Options -> Change Category ->' +
                                              stockPositionProductSearchResult
                                                  .productPrice.toString());
                                      // stockPositionProductSearchResult  = l_stockPositionProductDetails;
                                      print(stockPositionProductSearchResult);

                                      stockPositionSKUToProductDetailsMap.remove(stockPositionProductSearchResult.productSKU);
                                      stockPositionSKUToProductDetailsMap[stockPositionProductSearchResult.productSKU] = stockPositionProductSearchResult;
                                      stockPositionProductDetailsList.clear();

                                      stockPositionSKUToProductDetailsMap.forEach((key, value) {
                                        stockPositionProductDetailsList.add(value);
                                      });

                                      setState(() {
                                        productUpdateInProgress = false;
                                      });

                                      imProductFound = true;
                                      // Navigator.of(context).pop('SUCCESS');
                                      Navigator.of(context).push<dynamic>(
                                          MaterialPageRoute<dynamic>(
                                              builder: (BuildContext context) {
                                                return InventoryManager();
                                              }
                                          )
                                      );

                                      // if(textBasedSearchResultList.length > 0)
                                      // {
                                      //   Navigator.of(context).pop();
                                      //   Navigator.of(context).push<dynamic>(
                                      //       MaterialPageRoute<dynamic>(
                                      //           builder:(BuildContext context){
                                      //             return InventoryManagerTextBasedProductLookup();
                                      //           }
                                      //       )
                                      //   );
                                      // }
                                      // else {
                                      //   imProductFound = true;
                                      //   Navigator.of(context).pop();
                                      //   Navigator.of(context).push<dynamic>(
                                      //       MaterialPageRoute<dynamic>(
                                      //           builder: (BuildContext context) {
                                      //             return ShowProductDetails();
                                      //           }
                                      //       )
                                      //   );
                                      // }


                                      // imBarCodeSearchResultsMap = Map<int, imProductBasicDetails>();
                                      // imBarCodeSearchResultsMap[imSKUToUpdate] = l_productBasicDetails;
                                      //
                                      // imBarCodeSearchResults = [];
                                      // imBarCodeSearchResultsMap.forEach((key, value) {
                                      //   imBarCodeSearchResults.add(value);
                                      // });
                                      //
                                      // imProductSearchResult = l_productBasicDetails;
                                      // productUpdateInProgress = false;
                                      //
                                      // Navigator.of(context).pop();
                                      // Navigator.of(context).push<dynamic>(
                                      //     MaterialPageRoute<dynamic>(
                                      //         builder: (BuildContext context) {
                                      //           return ShowProductDetails();
                                      //         }
                                      //     )
                                      // );
                                    });
                                  });
                                });
                            }
                          });
                      },
                      child: Text(
                        'OVERWRITE PRICE',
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
                focusNode:createDuplicateButtonFocusNode,
                onKey: null,
                child: Container(
                  padding: EdgeInsets.all(8.0),
                  decoration: BoxDecoration(color:(createDuplicateButtonFocusNode.hasFocus?Colors.blueGrey:Colors.white)),
                    width:MediaQuery.of(context).size.width,
                    child: ElevatedButton(
                      // color:Colors.blue,
                      onPressed:(){
                        productUpdateInProgress = true;
                        Navigator.of(context).pop();
                        Navigator.of(context).push<dynamic>(
                            MaterialPageRoute<dynamic>(
                                builder:(BuildContext context){
                                  return ProductUpdateCreateDuplicate();
                                }
                            )
                        );
                      },
                      child: Text(
                        'CREATE DUPLICATE',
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
                      focusNode:changeImageButtonFocusNode,
                      onKey:null,
                      child: Container(
                        padding: EdgeInsets.all(8.0),
                        decoration: BoxDecoration(color:(changeImageButtonFocusNode.hasFocus?Colors.blueGrey:Colors.white)),
                        width:MediaQuery.of(context).size.width,
                        child: ElevatedButton(
                          // color:Colors.blue,
                          onPressed:(){
                            Navigator.of(context).pop();
                            Navigator.of(context).push<dynamic>(
                                MaterialPageRoute<dynamic>(
                                    builder:(BuildContext context){
                                      return ProductUpdateChangeImage();
                                    }
                                )
                            );
                          },
                          child: Text(
                              'CHANGE IMAGE',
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
              focusNode:changeCategoryButtonFocusNode,
              onKey:null,
              child: Container(
                padding: EdgeInsets.all(8.0),
                decoration: BoxDecoration(color:(changeCategoryButtonFocusNode.hasFocus?Colors.blueGrey:Colors.white)),
                width:MediaQuery.of(context).size.width,
                child: ElevatedButton(
                    // color:Colors.blue,
                    onPressed:(){
                      Navigator.of(context).push<dynamic>(
                        MaterialPageRoute<dynamic>(
                          builder:(BuildContext context){
                            return UpdateProductSelectProductCategory();
                          }
                        )
                      ).then((dynamic selectedCategory) {
                        print('Product Update Options -> Selected Category ->' +  selectedCategory.toString());

                          if (selectedCategory != null &&
                              selectedCategory.toString().length > 0) {
    FirebaseDatabase.instance
        .ref()
        .child('products')
        .child(stockPositionProductSearchResult.productSKU.toString())
        .update(<String, dynamic>{
    'barcode': stockPositionProductSearchResult
        .productBarCode.toString(),
    'productcode': stockPositionProductSearchResult.productSKU,
    'title': stockPositionProductSearchResult
        .productName.toUpperCase(),
    'price': num.parse(stockPositionProductSearchResult
        .productPrice.toString()),
    'category': selectedCategory.toString().toUpperCase(),
    'brand': stockPositionProductSearchResult
        .productBrand.toUpperCase(),
    'imageurl': stockPositionProductSearchResult
        .productImageURL,
    'stockposition': 0,
    'productStatus': 'ACTIVE',
    'creationTimeStamp': DateFormat(
    'yyyy-mm-dd HHmmss.SSS').format(
    DateTime.now()).toString(),
    'parentStore': 'KIRANAWALA_STORE_11',
    'milliSecondsSinceEpoch': DateTime
        .now()
        .millisecondsSinceEpoch / 1000
    }).then((value) {
        FirebaseDatabase.instance
            .ref()
            .child('stores')
            .child('KIRANAWALA_STORE_11')
            .child('stockPosition')
            .child(stockPositionProductSearchResult.productSKU.toString())
            .set({
          'milliSecondsSinceEpoch': stockPositionProductSearchResult.productRecentStockOutwardTimeAsMilliSecondsSinceEpoch,
          'productBarCode': stockPositionProductSearchResult.productBarCode.toString(),
          'productBrand': stockPositionProductSearchResult.productBrand.toString(),
          'productCategory': selectedCategory.toString(),
          'productImageURL': stockPositionProductSearchResult.productImageURL.toString(),
          'productName': stockPositionProductSearchResult.productName.toUpperCase(),
          'productPrice': stockPositionProductSearchResult.productPrice,
          'productSKU': stockPositionProductSearchResult.productSKU ,
          'recentStockInwardDate': stockPositionProductSearchResult.productRecentStockInwardDate,
          'recentStockInwardQty': stockPositionProductSearchResult.productRecentStockInwardQty,
          'recentStockInwardTime': stockPositionProductSearchResult.productRecentStockInwardTime,
          'recentStockInwardTimeAsMilliSecondsSinceEpoch': stockPositionProductSearchResult.productRecentStockInwardTime,
          'recentStockInwardTimeStamp': stockPositionProductSearchResult.productRecentStockOutwardTimeAsMilliSecondsSinceEpoch,
          'recentStockOutwardDate': stockPositionProductSearchResult.productRecentStockOutwardDate,
          'recentStockOutwardQty': stockPositionProductSearchResult.productRecentStockOutwardQty,
          'recentStockOutwardTime': stockPositionProductSearchResult.productRecentStockOutwardTime,
          'recentStockOutwardTimeAsMilliSecondsSinceEpoch': stockPositionProductSearchResult.productRecentStockOutwardTimeAsMilliSecondsSinceEpoch,
          'recentStockOutwardTimeStamp': stockPositionProductSearchResult.productRecentStockOutwardTimeStamp,
          'recentStockPositionResetDate': stockPositionProductSearchResult.productRecentStockPositionResetDate,
          'recentStockPositionResetTime': stockPositionProductSearchResult.productRecentStockPositionResetTime,
          'recentStockPositionResetTimeStamp': stockPositionProductSearchResult.productRecentUpdateTimeStamp,
          'stockInwardTillDate': stockPositionProductSearchResult.productStockInwardTillDate,
          'stockOutwardTillDate': stockPositionProductSearchResult.productStockOutwardTillDate,
        })
            .then((value) {
          print('stockPosition Node udpated successfully with New Price.');

          print(
              'Product Update Options -> stockPositionProductSearchResult -> Category ->' +
                  stockPositionProductSearchResult.productCategory);
          print('Product Update Options -> Change Category ->' +
              selectedCategory.toString());
          stockPositionProductSearchResult.productCategory =
              selectedCategory.toString();
          print('Product Update Options -> Change Category ->' +
              stockPositionProductSearchResult.productCategory);

          stockPositionSKUToProductDetailsMap.remove(stockPositionProductSearchResult.productSKU);
          stockPositionSKUToProductDetailsMap[stockPositionProductSearchResult.productSKU] = stockPositionProductSearchResult;

          stockPositionProductDetailsList = [];
          stockPositionSKUToProductDetailsMap.forEach((key, value) {
            stockPositionProductDetailsList.add(value);
          });

          imProductFound = true;
          Navigator.of(context).pop('SUCCESS');
          Navigator.of(context).push<dynamic>(
              MaterialPageRoute<dynamic>(
                  builder: (BuildContext context) {
                    return InventoryManager();
                  }
              )
          );
        });
    });
                        }
                      });
                    },
                    child: Text(
                      'CHANGE CATEGORY',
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
                      focusNode:changeBrandButtonFocusNode,
                      child: Container(
                        padding: EdgeInsets.all(8.0),
                        decoration: BoxDecoration(color:(changeBrandButtonFocusNode.hasFocus?Colors.blueGrey:Colors.white)),
                        width:MediaQuery.of(context).size.width,
                        child: ElevatedButton(
                          // color:Colors.blue,
                          onPressed:(){
                            Navigator.of(context).pop();
                            Navigator.of(context).push<dynamic>(
                                MaterialPageRoute<dynamic>(
                                    builder:(BuildContext context){
                                      return ProductUpdateCategoryBrand();
                                    }
                                )
                            );
                          },
                          child: Text(
                            'CHANGE BRAND',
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
                focusNode: deleteProductButtonFocusNode,
                onKey: null,
                child: Container(
                  padding: EdgeInsets.all(8.0),
                  decoration: BoxDecoration(color:(deleteProductButtonFocusNode.hasFocus?Colors.blueGrey:Colors.white)),
                    width:MediaQuery.of(context).size.width,
                    child: ElevatedButton(
                      // color:Colors.blue,
                      onPressed:(){
                        Navigator.of(context).pop(null);
                        Navigator.of(context).push<dynamic>(
                            MaterialPageRoute<dynamic>(
                                builder:(BuildContext context){
                                  return const ProductUpdateDeleteProduct();
                                }
                            )
                        );
                      },
                      child: Text(
                        'DELETE PRODUCT',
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
                      focusNode: showStockInwardHistoryButtonFocusNode,
                      onKey: null,
                      child: Container(
                        padding: EdgeInsets.all(8.0),
                        decoration: BoxDecoration(color:(showStockInwardHistoryButtonFocusNode.hasFocus?Colors.blueGrey:Colors.white)),
                        width:MediaQuery.of(context).size.width,
                        child: ElevatedButton(
                          // color:Colors.blue,
                          onPressed:(){
                            if(kDebugMode)
                            {
                              print('ProductUpdateOptions -> Calling Stock Inward History ->' + stockPositionProductSearchResult.productSKU.toString());
                            }
                            selectedSKUForStockInwardHistory =
                                stockPositionProductSearchResult.productSKU;
                            Navigator.of(context).pop();
                            Navigator.of(context).push<dynamic>(
                                MaterialPageRoute<dynamic>(
                                    builder: (BuildContext context) {
                                      return const RetrieveAndShowProductStockInwardHistory();
                                    }));
                          },
                          child: const Text(
                            'STOCK INWARD HISTORY',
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
                      focusNode:stockInwardButtonFocusNode,
                      onKey:null,
                      child: Container(
                        padding: EdgeInsets.all(8.0),
                        decoration: BoxDecoration(color:(stockInwardButtonFocusNode.hasFocus?Colors.blueGrey:Colors.white)),
                        width:MediaQuery.of(context).size.width,
                        child: ElevatedButton(
                          // color:Colors.blue,
                          onPressed:(){
                                Navigator.of(context).pop();
                                Navigator.of(context).push<dynamic>(MaterialPageRoute(builder: (BuildContext context){
                                  return SingleProductStockInward();
                                }));
                          },
                          child: const Text(
                            'STOCK INWARD',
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
                      focusNode:resetStockPositionButtonFocusNode,
                      onKey:null,
                      child: Container(
                        padding: EdgeInsets.all(8.0),
                        decoration: BoxDecoration(color:(resetStockPositionButtonFocusNode.hasFocus?Colors.blueGrey:Colors.white)),
                        width:MediaQuery.of(context).size.width,
                        child: ElevatedButton(
                          // color:Colors.blue,
                          onPressed:(){
                            Navigator.of(context).pop();
                            Navigator.of(context).push<dynamic>(
                            MaterialPageRoute(builder: (
                            BuildContext context) {
                            return ResetProductStockPosition();
                            }
                            ));
                            // .then((value) {
                            //   Navigator.of(context).pop();
                            // // setState(() {
                            // // productStockPositionResetInProgress = false;
                            // // });
                            // // retrieveStockPosition();
                            // });

    // FirebaseDatabase
    //     .instance
    //     .ref('stores/' + 'KIRANAWALA_STORE_11' +  '/stockPosition/' + stockPositionCategoryProductSKUToUpdate.toString())
    //     .update({
    //         'stockInwardTillDate':0,
    //         'stockOutwardTillDate':0,
    //         'recentStockPositionResetDate':DateFormat('dd-MMM-yyyy').format(DateTime.now()),
    //         'recentStockPositionResetTime':DateFormat('HH:mm:ss:SSS').format(DateTime.now()),
    //         'recentStockPositionResetTimeStamp':DateFormat('dd-MMM-yyyy:HH:mm:ss:SSS').format(DateTime.now()),
    //         'recentStockPositionResetTimeAsMilliSecondsSinceEpoch':DateTime.now().millisecondsSinceEpoch,
    //         'recentStockOutwardTimeAsMilliSecondsSinceEpoch': 0,
    //         'recentStockOutwardDate':'N/A',
    //         'recentStockOutwardTime':'N/A',
    //         'recentStockOutwardTimeStamp':'N/A',
    //     })
    //     .then((dynamic value) {
    //       FirebaseDatabase
    //           .instance
    //           .ref('stores/' + 'KIRANAWALA_STORE_11' + '/stockPosition/' +
    //           stockPositionCategoryProductSKUToUpdate.toString() +
    //           '/stockPositionResetHistory/' + DateTime
    //           .now()
    //           .millisecondsSinceEpoch
    //           .toString())
    //           .update({
    //             'stockInwardTillDate': 0,
    //             'stockOutwardTillDate': 0,
    //             'recentStockPositionResetDate': DateFormat('dd-MMM-yyyy').format(
    //                 DateTime.now()),
    //             'recentStockPositionResetTime': DateFormat('HH:mm:ss:SSS').format(
    //                 DateTime.now()),
    //             'recentStockPositionResetTimeStamp': DateFormat(
    //                 'dd-MMM-yyyy:HH:mm:ss:SSS').format(DateTime.now()),
    //             'recentStockOutwardTimeAsMilliSecondsSinceEpoch': 0,
    //             'recentStockOutwardDate': 'N/A',
    //             'recentStockOutwardTime': 'N/A',
    //             'recentStockOutwardTimeStamp': 'N/A',
    //           })
    //           .then((dynamic value) {
    //               print('Stock Position Reset Successful');
    //               // productStockPositionResetInProgress = false;
    //               print('Go Back & Show Latest Stock Position');
    //               // dynamic _stockPosition = stockPositionMap[int.parse(skuToReset['productSKU'])];
    //               // print(stockPositionItemToReset);
    //               // print(_stockPosition);
    //               // STOCK
    //               print(stockPositionCategoryProductToUpdate.productSKU.toString());
    //
    //               stockPositionCategoryProductToUpdate.productStockInwardTillDate = 0;
    //               stockPositionCategoryProductToUpdate.productStockOutwardTillDate = 0;
    //               stockPositionCategoryProductToUpdate
    //                   .productRecentStockPositionResetDate =
    //                   DateFormat('dd-MMM-yyyy').format(
    //                       DateTime.now());
    //               stockPositionCategoryProductToUpdate
    //                   .productRecentStockPositionResetTime =
    //                   DateFormat('HH:mm:ss:SSS').format(
    //                       DateTime.now());
    //               stockPositionCategoryProductToUpdate
    //                   .productRecentStockOutwardTimeAsMilliSecondsSinceEpoch =
    //               0;
    //               stockPositionCategoryProductToUpdate.productRecentStockOutwardDate =
    //               'N/A';
    //               stockPositionCategoryProductToUpdate.productRecentStockOutwardTime =
    //               'N/A';
    //               stockPositionCategoryProductToUpdate
    //                   .productRecentStockOutwardTimeStamp =
    //               'N/A';
    //
    //               stockPositionCategoryProductMap[stockPositionCategoryProductSKUToUpdate] =
    //                   stockPositionCategoryProductToUpdate;
    //
    //               Navigator.of(context).pop();
    //             });
    // });
                          },
                          child: const Text(
                            'RESET STOCK POSITION',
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
                    // Container(
                    //   // padding: EdgeInsets.all(8.0),
                    //   width:MediaQuery.of(context).size.width,
                    //   child: ElevatedButton(
                    //     // color:Colors.blue,
                    //     onPressed:(){
                    //       Navigator.of(context).pop();
                    //       Navigator.of(context).push<dynamic>(MaterialPageRoute(builder: (BuildContext context){
                    //         return const SingleProductStockOutward();
                    //       }));
                    //     },
                    //     child: const Text(
                    //         'STOCK OUTWARD',
                    //       maxLines: 2,
                    //       textAlign: TextAlign.center,
                    //       style: TextStyle(
                    //           color: Colors.white,
                    //           fontSize: 16.0,
                    //           fontWeight: FontWeight.bold,
                    //           fontFamily: "Montserrat"),
                    //     ),
                    //   ),
                    // ),

                    // Container(
                    //   // padding: EdgeInsets.all(8.0),
                    //   width:MediaQuery.of(context).size.width,
                    //   child: ElevatedButton(
                    //     // color:Colors.blue,
                    //     onPressed:(){
                    //       // if(kDebugMode)
                    //       // {
                    //       //   print('Calling SingleProductStockOutward:$skuToUpdate');
                    //       // }
                    //       // selectedSKUForStockInwardHistory = skuToUpdate;
                    //       //
                    //       // Navigator.of(context).pop();
                    //       // Navigator.of(context).push<dynamic>(MaterialPageRoute(builder: (BuildContext context){
                    //       //   return const ProductStockInwardHistory();
                    //       // }));
                    //     },
                    //     child: const Text(
                    //       'STOCK INWARD HISTORY',
                    //       maxLines: 2,
                    //       textAlign: TextAlign.center,
                    //       style: TextStyle(
                    //           color: Colors.black,
                    //           fontSize: 16.0,
                    //           fontWeight: FontWeight.bold,
                    //           fontFamily: "Montserrat"),
                    //     ),
                    //   ),
                    // ),
        // Container(
        //         // padding:EdgeInsets.all(8.0),
        //         width:MediaQuery.of(context).size.width,
        //         child: ElevatedButton(
        //           color:Colors.blue,
        //           onPressed:(){
        //             Navigator.of(context).pop();
        //             Navigator.of(context).push<dynamic>(
        //                 MaterialPageRoute<dynamic>(
        //                     builder:(BuildContext context){
        //                       return ProductUpdateStatus();
        //                     }
        //                 )
        //             );
        //           },
        //
        //
        //           child: Text(
        //             'CHANGE PRODUCT STATUS IN STORE',
        //             textAlign: TextAlign.center,
        //             style: TextStyle(
        //                 color: Colors.white,
        //                 fontSize: 16.0,
        //                 fontWeight: FontWeight.bold,
        //                 fontFamily: "Montserrat"),
        //           ),
        //         ),
        //       ),
              // Container(
              //   // padding:EdgeInsets.all(8.0),
              //   width:MediaQuery.of(context).size.width,
              //   child: ElevatedButton(
              //     color:Colors.blue,
              //     onPressed:(){
              //       Navigator.of(context).pop();
              //       Navigator.of(context).push<dynamic>(
              //           MaterialPageRoute<dynamic>(
              //               builder:(BuildContext context){
              //                 return InventoryManagerUpdateProductLookupImage();
              //               }
              //           )
              //       );
              //     },
              //
              //
              //     child: Text(
              //       'CHANGE PRODUCT IMAGE',
              //       textAlign: TextAlign.center,
              //       style: TextStyle(
              //           color: Colors.white,
              //           fontSize: 16.0,
              //           fontWeight: FontWeight.bold,
              //           fontFamily: "Montserrat"),
              //     ),
              //   ),
              // ),
              // Container(
              //   // padding:EdgeInsets.all(8.0),
              //   width:MediaQuery.of(context).size.width,
              //   child: ElevatedButton(
              //     color:Colors.blue,
              //     onPressed:(){
              //       Navigator.of(context).pop();
              //       Navigator.of(context).push<dynamic>(
              //           MaterialPageRoute<dynamic>(
              //               builder:(BuildContext context){
              //                 return InventoryManagerChangeDiscount();
              //               }
              //           )
              //       );
              //     },
              //
              //
              //     child: Text(
              //       'CHANGE DISCOUNT DETAILS',
              //       textAlign: TextAlign.center,
              //       style: TextStyle(
              //           color: Colors.white,
              //           fontSize: 16.0,
              //           fontWeight: FontWeight.bold,
              //           fontFamily: "Montserrat"),
              //     ),
              //   ),
              // ),
          ]),
        ),
                ),
      ),
    ),
    ),);
  }
}