import 'dart:io';

import 'package:ansimart/algolia-search-android.dart';
import 'package:ansimart/point-of-sale-2.dart';
import 'package:ansimart/point-of-sale-android-ver3.dart';
import 'package:ansimart/point-of-sale-android-ver2.dart';
import 'package:ansimart/point-of-sale-android-ver1.dart';
import 'package:ansimart/point-of-sale-4.dart';
import 'package:ansimart/point-of-sale-5.dart';
import 'package:ansimart/point-of-sale-android-ver1.dart';
import 'package:ansimart/point-of-sale/pos-android.dart';
import 'package:ansimart/printers-and-status.dart';
import 'package:ansimart/select-supplier-and-show-payments.dart';
import 'package:ansimart/show-customer-invoices.dart';
import 'package:ansimart/show-customers-and-retrieve-invoices.dart';
import 'package:ansimart/show-customers-and-retrieve-wallet-history.dart';
import 'package:ansimart/show-daily-payments.dart';
import 'package:ansimart/show-log.dart';
import 'package:ansimart/show-stock-outward-invoices-2.dart';
import 'package:ansimart/show-stock-outward-invoices-live.dart';
import 'package:ansimart/show-stock-outward-invoices-pos.dart';
import 'package:ansimart/show-stock-outward-products-between-dates.dart';
import 'package:ansimart/show-stock-outward-products-invoices-standalone.dart';
import 'package:ansimart/stock-outward-between-dates-invoiced-products.dart';
import 'package:ansimart/stock-outward-between-dates.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:ansimart/product-update-select-image.dart';
import 'package:ansimart/product-update-overwrite-price.dart';
import 'package:ansimart/reset-product-stock-position.dart';
import 'package:ansimart/text-based-product-lookup.dart';
import 'package:ansimart/update-product-category.dart';
import 'package:ansimart/single-product-stock-inward.dart';
import 'package:ansimart/update-product-select-product-category.dart';
import '../main.dart';
import 'add-payment.dart';
import 'confirm-product-status-update.dart';
import 'inventory-manager-show-product-details.dart';
import 'inventory-manager.dart';
import 'product-update-category-brand.dart';
import 'product-update-create-duplicate.dart';
import 'product-update-delete-product-2.dart';
import 'product-update-request-name.dart';
import 'retrieve-and-show-product-stock-inward-history.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:intl/intl.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:print_bluetooth_thermal/print_bluetooth_thermal.dart';
import 'package:esc_pos_utils_plus/esc_pos_utils_plus.dart';


class AdminHomePage extends StatefulWidget {
  @override
  _AdminHomePageState createState() => _AdminHomePageState();
}

class _AdminHomePageState extends State<AdminHomePage> {

  FocusNode addPaymentButtonFocusNode = new FocusNode();
  FocusNode changeImageButtonFocusNode = new FocusNode();
  FocusNode showPaymentsButtonFocusNode = new FocusNode();
  FocusNode showSupplierPaymentsButtonFocusNode = new FocusNode();
  FocusNode showPOSButtonFocusNode = new FocusNode();
  FocusNode changeCategoryButtonFocusNode = new FocusNode();
  FocusNode changeBrandButtonFocusNode = new FocusNode();
  FocusNode deleteProductButtonFocusNode = new FocusNode();
  FocusNode stockInwardButtonFocusNode = new FocusNode();
  FocusNode showStockInwardHistoryButtonFocusNode = new FocusNode();
  FocusNode resetStockPositionButtonFocusNode = new FocusNode();
  FocusNode changeProductStatusButtonFocusNode = new FocusNode();
  double newPrice = 0.0;

  bool retrievingCategories = false;

  void getProductCategories() async {
    retrievingCategories = true;
    categorySearchResults = <String>[];
    productCategories = <String>[];

    FirebaseDatabase
        .instance
        .ref()
    // .child('stores')
    // .child('KIRANAWALA_STORE_11')
        .child('categories')
        .once()
        .then((productCategoriesDatabaseEvent) {
      if (productCategoriesDatabaseEvent.snapshot.value != null) {
        if (kDebugMode) {
          print('Product Categories Child Node Available');
          print(productCategoriesDatabaseEvent.snapshot.value);
        }
        Map<dynamic,
            dynamic> categoryListSnapshotMap = productCategoriesDatabaseEvent
            .snapshot.value as Map;
        categoryListSnapshotMap.forEach((dynamic key, dynamic value) {
          if (kDebugMode) {
            print(key.toString());
            print(value['name']);
          }
          productCategories.add(value['name'].toString());
        });

        productCategories.sort((a, b) {
          return (
              a.compareTo(b)
          );
        });

        setState(() {
          retrievingCategories = false;
          categorySearchResults = productCategories;
        });
      }
      else {
        if (kDebugMode) {
          print(
              'UpdateProductSelectProductCategory -> Product Categories Child Not Available');
        }
        setState(() {
          retrievingCategories = false;
        });
      }
    });
  }

  @override
  void initState() {
    // TODO: implement initState
    WidgetsFlutterBinding.ensureInitialized();
    super.initState();

    getProductCategories();

    print('Retrieving Paired Bluetooth Devices');

    // List<BluetoothInfo> pairedBluetoothDeviceList = [];
    // PrintBluetoothThermal.pairedBluetooths.then((List<BluetoothInfo> bluetoothDeviceList){
    //   pairedBluetoothDeviceList = bluetoothDeviceList;
    //   print('Received List of Paired Bluetooth Devices');
    //   print('No. Of Paired Bluetooth Devices:');
    //   print(pairedBluetoothDeviceList.length);
    //   pairedBluetoothDeviceList.forEach((pairedBluetoothDevice) {
    //     print(pairedBluetoothDevice);
    //     print(pairedBluetoothDevice.macAdress);
    //     print(pairedBluetoothDevice.name);
    //     pairedBluetoothDevice.connectionStatus
    //   });
    // });

    final audioPlayer = AudioPlayer();
    audioPlayer.play(AssetSource('sounds/beep-02.mp3'));


    // availableCameras().then((value){
    //   cameras = value;
    //   // Get a specific camera from the list of available cameras.
    //   firstCamera = cameras.first;
    // });


    // print('ProductUdpateOptions -> initState -> SKU To Update:' + stockPositionProductSearchResult.productSKU.toString());
    // print('ProductUdpateOptions -> initState -> stockPositionProductSearchResult:(See Below);');
    // print(stockPositionProductSearchResult);
    WidgetsBinding.instance?.addPostFrameCallback((_) {
      // print("Build Completed");
      FocusScope.of(context).requestFocus(addPaymentButtonFocusNode);
    });
  }


  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    AppBar appBar = AppBar(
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
      // actions: [
      //   IconButton(
      //    icon: Icon(Icons.clear),
      //     onPressed: () {
      //       Navigator.of(context).pop();
      //       // Navigator.of(context).push<dynamic>(MaterialPageRoute(builder: (context){
      //       //   return ShowCategoryProducts();
      //       // }));
      //     }
      //   )
      // ],
    );
    return WillPopScope(
      onWillPop: () async {
        imProductFound = false;
        Navigator.of(context).pop('SUCCESS');
        Navigator.of(context).push<dynamic>(
            MaterialPageRoute<dynamic>(
                builder: (BuildContext context) {
                  return InventoryManager();
                }
            )
        );
        return true;
      },
      child:
      FocusScope(
        autofocus: true,
        child: Focus(
          autofocus: true,
          canRequestFocus: true,
          onKey: (data, event) {
            // print(data);
            // print(event);
            if (event.isKeyPressed(LogicalKeyboardKey.f1)) {
              // print('FocusScope -> Focus ->F1:Handled');
              return KeyEventResult.handled;
            }
            if (event.isKeyPressed(LogicalKeyboardKey.f2)) {
              // print('FocusScope -> Focus ->F2:Handled');
              return KeyEventResult.handled;
            }
            if (event.isKeyPressed(LogicalKeyboardKey.f3)) {
              // print('FocusScope -> Focus ->F3:Handled');
              return KeyEventResult.handled;
            }
            if (event.isKeyPressed(LogicalKeyboardKey.f4)) {
              // print('FocusScope -> Focus ->F4:Handled');
              return KeyEventResult.handled;
            }
            if (event.isKeyPressed(LogicalKeyboardKey.f5)) {
              // print('FocusScope -> Focus -> F5 -> Captured');
              // print('FocusScope -> Focus -> F5 -> Handled');
              return KeyEventResult.handled;
            }
            if (event.isKeyPressed(LogicalKeyboardKey.f6)) {
              // print('FocusScope -> Focus ->F6:Handled');
              return KeyEventResult.handled;
            }
            if (event.isKeyPressed(LogicalKeyboardKey.f7)) {
              // print('FocusScope -> Focus ->F7:Handled');
              return KeyEventResult.handled;
            }
            if (event.isKeyPressed(LogicalKeyboardKey.f8)) {
              // print('FocusScope -> Focus ->F8:Handled');
              return KeyEventResult.handled;
            }
            if (event.isKeyPressed(LogicalKeyboardKey.f9)) {
              // print('FocusScope -> Focus ->F9:Handled');
              return KeyEventResult.handled;
            }
            if (event.isKeyPressed(LogicalKeyboardKey.f10)) {
              // print('FocusScope -> Focus ->F10:Handled');
              return KeyEventResult.handled;
            }
            if (event.isKeyPressed(LogicalKeyboardKey.f11)) {
              // print('FocusScope -> Focus ->F11:Handled');
              return KeyEventResult.handled;
            }
            if (event.isKeyPressed(LogicalKeyboardKey.f12)) {
              // print('FocusScope -> Focus ->F12:Handled');
              return KeyEventResult.handled;
            }
            if (event.isKeyPressed(LogicalKeyboardKey.arrowDown)) {
              // print('FocusScope:Arrow Key Down Pressed.');
              if (addPaymentButtonFocusNode.hasFocus) {
                print(
                    'ShowProductOptions -> changeNameButtonFocusNode.hasFocus - > ' +
                        addPaymentButtonFocusNode.hasFocus.toString());
                print('Switching Focus To: showPaymentsButtonFocusNode');
                FocusScope.of(context).requestFocus(
                    showPaymentsButtonFocusNode);
                setState(() {

                });
              }
              if (showPaymentsButtonFocusNode.hasFocus) {
                print(
                    'ShowProductOptions -> showPaymentsButtonFocusNode.hasFocus - > ' +
                        showPaymentsButtonFocusNode.hasFocus.toString());
                print('Switching Focus To: showPOSButtonFocusNode');
                FocusScope.of(context).requestFocus(showPOSButtonFocusNode);
                setState(() {

                });
              }
              if (showPOSButtonFocusNode.hasFocus) {
                print(
                    'ShowProductOptions -> showPOSButtonFocusNode.hasFocus - > ' +
                        showPOSButtonFocusNode.hasFocus.toString());
                print('Switching Focus To: changeImageButtonFocusNode');
                FocusScope.of(context).requestFocus(changeImageButtonFocusNode);
                setState(() {

                });
              }
              if (changeImageButtonFocusNode.hasFocus) {
                print(
                    'ShowProductOptions -> changeImageButtonFocusNode.hasFocus - > ' +
                        changeImageButtonFocusNode.hasFocus.toString());
                print('Switching Focus To: changeCategoryButtonFocusNode');
                FocusScope.of(context).requestFocus(
                    changeCategoryButtonFocusNode);
                setState(() {

                });
              }
              if (changeCategoryButtonFocusNode.hasFocus) {
                print(
                    'ShowProductOptions -> changeNameButtonFocusNode.hasFocus - > ' +
                        changeCategoryButtonFocusNode.hasFocus.toString());
                print('Switching Focus To: changeBrandButtonFocusNode');
                FocusScope.of(context).requestFocus(changeBrandButtonFocusNode);
                setState(() {

                });
              }
              if (changeBrandButtonFocusNode.hasFocus) {
                print(
                    'ShowProductOptions -> changeCategoryButtonFocusNode.hasFocus - > ' +
                        changeBrandButtonFocusNode.hasFocus.toString());
                print(
                    'Switching Focus To: showStockInwardHistoryButtonFocusNode');
                FocusScope.of(context).requestFocus(
                    deleteProductButtonFocusNode);
                setState(() {

                });
              }

              if (deleteProductButtonFocusNode.hasFocus) {
                print(
                    'ShowProductOptions -> changeCategoryButtonFocusNode.hasFocus - > ' +
                        changeBrandButtonFocusNode.hasFocus.toString());
                print(
                    'Switching Focus To: showStockInwardHistoryButtonFocusNode');
                FocusScope.of(context).requestFocus(
                    showStockInwardHistoryButtonFocusNode);
                setState(() {

                });
              }

              if (showStockInwardHistoryButtonFocusNode.hasFocus) {
                print(
                    'ShowProductOptions -> changeNameButtonFocusNode.hasFocus - > ' +
                        showStockInwardHistoryButtonFocusNode.hasFocus
                            .toString());
                print('Switching Focus To: stockInwardButtonFocusNode');
                FocusScope.of(context).requestFocus(stockInwardButtonFocusNode);
                setState(() {

                });
              }
              if (stockInwardButtonFocusNode.hasFocus) {
                print(
                    'ShowProductOptions -> stockInwardButtonFocusNode.hasFocus - > ' +
                        stockInwardButtonFocusNode.hasFocus.toString());
                print('Switching Focus To: resetStockPositionButtonFocusNode');
                FocusScope.of(context).requestFocus(
                    resetStockPositionButtonFocusNode);
                setState(() {

                });
              }
              if (resetStockPositionButtonFocusNode.hasFocus) {
                print(
                    'ShowProductOptions -> resetStockPositionButtonFocusNode.hasFocus - > ' +
                        resetStockPositionButtonFocusNode.hasFocus.toString());
                print('Switching Focus To: changeProductStatusButtonFocusNode');
                FocusScope.of(context).requestFocus(
                    changeProductStatusButtonFocusNode);
                setState(() {

                });
              }
              if (changeProductStatusButtonFocusNode.hasFocus) {
                print(
                    'ShowProductOptions -> changeProductStatusButtonNode.hasFocus - > ' +
                        changeProductStatusButtonFocusNode.hasFocus.toString());
                print('Switching Focus To: changeNameButtonFocusNode');
                FocusScope.of(context).requestFocus(addPaymentButtonFocusNode);
                setState(() {

                });
              }

              print('FocusScope -> Focus ->arrowDown:Handled');
              return KeyEventResult.handled;
            }
            if (event.isKeyPressed(LogicalKeyboardKey.arrowUp)) {
              print('FocusScope:Arrow Key UP Pressed.');
              if (addPaymentButtonFocusNode.hasFocus) {
                print(
                    'ShowProductOptions -> changeNameButtonFocusNode.hasFocus - > ' +
                        addPaymentButtonFocusNode.hasFocus.toString());
                print('Switching Focus To: stockInwardButtonFocusNode');
                FocusScope.of(context).requestFocus(
                    resetStockPositionButtonFocusNode);
                setState(() {

                });
              }
              if (showPaymentsButtonFocusNode.hasFocus) {
                print(
                    'ShowProductOptions -> showPaymentsButtonFocusNode.hasFocus - > ' +
                        showPaymentsButtonFocusNode.hasFocus.toString());
                print('Switching Focus To: changeNameButtonFocusNode');
                FocusScope.of(context).requestFocus(addPaymentButtonFocusNode);
                setState(() {

                });
              }
              if (showPOSButtonFocusNode.hasFocus) {
                print(
                    'ShowProductOptions -> showPOSButtonFocusNode.hasFocus - > ' +
                        showPOSButtonFocusNode.hasFocus.toString());
                print('Switching Focus To: showPaymentsButtonFocusNode');
                FocusScope.of(context).requestFocus(
                    showPaymentsButtonFocusNode);
                setState(() {

                });
              }
              if (changeImageButtonFocusNode.hasFocus) {
                print(
                    'ShowProductOptions -> changeImageButtonFocusNode.hasFocus - > ' +
                        changeImageButtonFocusNode.hasFocus.toString());
                print('Switching Focus To: showPOSButtonFocusNode');
                FocusScope.of(context).requestFocus(showPOSButtonFocusNode);
                setState(() {

                });
              }
              if (changeCategoryButtonFocusNode.hasFocus) {
                print(
                    'ShowProductOptions -> changeNameButtonFocusNode.hasFocus - > ' +
                        changeCategoryButtonFocusNode.hasFocus.toString());
                print('Switching Focus To: changeImageButtonFocusNode');
                FocusScope.of(context).requestFocus(changeImageButtonFocusNode);
                setState(() {

                });
              }
              if (changeBrandButtonFocusNode.hasFocus) {
                print(
                    'ShowProductOptions -> changeCategoryButtonFocusNode.hasFocus - > ' +
                        changeBrandButtonFocusNode.hasFocus.toString());
                print('Switching Focus To: changeCategoryButtonFocusNode');
                FocusScope.of(context).requestFocus(
                    changeCategoryButtonFocusNode);
                setState(() {

                });
              }

              if (deleteProductButtonFocusNode.hasFocus) {
                print(
                    'ShowProductOptions -> changeCategoryButtonFocusNode.hasFocus - > ' +
                        changeBrandButtonFocusNode.hasFocus.toString());
                print('Switching Focus To: changeBrandButtonFocusNode');
                FocusScope.of(context).requestFocus(changeBrandButtonFocusNode);
                setState(() {

                });
              }

              if (showStockInwardHistoryButtonFocusNode.hasFocus) {
                print(
                    'ShowProductOptions -> changeNameButtonFocusNode.hasFocus - > ' +
                        showStockInwardHistoryButtonFocusNode.hasFocus
                            .toString());
                print('Switching Focus To: deleteProductButtonFocusNode');
                FocusScope.of(context).requestFocus(
                    deleteProductButtonFocusNode);
                setState(() {

                });
              }
              if (stockInwardButtonFocusNode.hasFocus) {
                print(
                    'ShowProductOptions -> stockInwardButtonFocusNode.hasFocus - > ' +
                        stockInwardButtonFocusNode.hasFocus.toString());
                print(
                    'Switching Focus To: showStockInwardHistoryButtonFocusNode');
                FocusScope.of(context).requestFocus(
                    showStockInwardHistoryButtonFocusNode);
                setState(() {

                });
              }
              if (resetStockPositionButtonFocusNode.hasFocus) {
                print(
                    'ShowProductOptions -> resetStockPositionButtonFocusNode.hasFocus - > ' +
                        resetStockPositionButtonFocusNode.hasFocus.toString());
                print('Switching Focus To: stockInwardButtonFocusNode');
                FocusScope.of(context).requestFocus(stockInwardButtonFocusNode);
                setState(() {

                });
              }
              if (changeProductStatusButtonFocusNode.hasFocus) {
                print(
                    'ShowProductOptions -> changeProductStatusButtonFocusNode.hasFocus - > ' +
                        changeProductStatusButtonFocusNode.hasFocus.toString());
                print('Switching Focus To: resetStockPositionButtonFocusNode');
                FocusScope.of(context).requestFocus(
                    resetStockPositionButtonFocusNode);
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
              return KeyEventResult.handled;
            }
            if (event.isKeyPressed(LogicalKeyboardKey.enter) ||
                event.isKeyPressed(LogicalKeyboardKey.numpadEnter)) {
              print('FocusScope -> Focus ->Enter:Pressed');
              if (addPaymentButtonFocusNode.hasFocus) {
                print(
                    'ShowProductOptions -> changeNameButtonFocusNode.hasFocus - > ' +
                        addPaymentButtonFocusNode.hasFocus.toString());
              }
              if (showPaymentsButtonFocusNode.hasFocus) {
                print(
                    'ShowProductOptions -> showPaymentsButtonFocusNode.hasFocus - > ' +
                        showPaymentsButtonFocusNode.hasFocus.toString());
              }
              if (showPOSButtonFocusNode.hasFocus) {
                print(
                    'ShowProductOptions -> showPOSButtonFocusNode.hasFocus - > ' +
                        showPOSButtonFocusNode.hasFocus.toString());
              }
              if (changeImageButtonFocusNode.hasFocus) {
                print(
                    'ShowProductOptions -> changeImageButtonFocusNode.hasFocus - > ' +
                        changeImageButtonFocusNode.hasFocus.toString());
              }
              if (changeCategoryButtonFocusNode.hasFocus) {
                print(
                    'ShowProductOptions -> changeNameButtonFocusNode.hasFocus - > ' +
                        changeCategoryButtonFocusNode.hasFocus.toString());
              }
              if (changeBrandButtonFocusNode.hasFocus) {
                print(
                    'ShowProductOptions -> changeCategoryButtonFocusNode.hasFocus - > ' +
                        changeBrandButtonFocusNode.hasFocus.toString());
                print('Switching Focus To: changeCategoryButtonFocusNode');
              }

              if (deleteProductButtonFocusNode.hasFocus) {
                print(
                    'ShowProductOptions -> changeCategoryButtonFocusNode.hasFocus - > ' +
                        changeBrandButtonFocusNode.hasFocus.toString());
                print('Switching Focus To: changeBrandButtonFocusNode');
              }

              if (showStockInwardHistoryButtonFocusNode.hasFocus) {
                print(
                    'ShowProductOptions -> changeNameButtonFocusNode.hasFocus - > ' +
                        showStockInwardHistoryButtonFocusNode.hasFocus
                            .toString());
              }
              if (stockInwardButtonFocusNode.hasFocus) {
                print(
                    'ShowProductOptions -> stockInwardButtonFocusNode.hasFocus - > ' +
                        stockInwardButtonFocusNode.hasFocus.toString());
                print(
                    'Switching Focus To: showStockInwardHistoryButtonFocusNode');
              }
              if (changeProductStatusButtonFocusNode.hasFocus) {
                print(
                    'ShowProductOptions -> changeProductStatusButtonFocusNode.hasFocus - > ' +
                        changeProductStatusButtonFocusNode.hasFocus.toString());
                print('Switching Focus To: changeProductStatusButtonFocusNode');
              }
              return KeyEventResult.handled;
            }
            return KeyEventResult.ignored;
          },
          child:
          Scaffold(
            appBar: appBar,
            body: SingleChildScrollView(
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
                    SizedBox(
                      height:appBar.preferredSize.height,
                      child: RawKeyboardListener(
                        focusNode: addPaymentButtonFocusNode,
                        onKey: null,
                        child: Container(
                          padding: EdgeInsets.all(8.0),
                          decoration: BoxDecoration(
                              color: (addPaymentButtonFocusNode.hasFocus
                                  ? Colors.blueGrey
                                  : Colors.white)),
                          width: MediaQuery
                              .of(context)
                              .size
                              .width,
                          child: ElevatedButton(
                            onPressed: () {
                              Navigator.of(context).push<dynamic>(
                                  MaterialPageRoute<dynamic>(
                                      builder: (BuildContext context) {
                                        return const PrintersAndStatus();
                                      }
                                  )
                              );
                            },
                            child: Text(
                              'PRINTERS & STATUS',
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
                    ),
                    SizedBox(
                      height:appBar.preferredSize.height,
                      child: RawKeyboardListener(
                        focusNode: addPaymentButtonFocusNode,
                        onKey: null,
                        child: Container(
                          padding: EdgeInsets.all(8.0),
                          decoration: BoxDecoration(
                              color: (addPaymentButtonFocusNode.hasFocus
                                  ? Colors.blueGrey
                                  : Colors.white)),
                          width: MediaQuery
                              .of(context)
                              .size
                              .width,
                          child: ElevatedButton(
                            onPressed: () {
                              paymentReceiver = 'N/A';
                              paymentMode = 'CASH';
                              paymentDate = DateFormat('dd-MMM-yyyy').format(
                                  DateTime.now()).toString().toUpperCase();
                              amountPaid = 0.0;

                              imageFileListForPaymentUpload = [];
                              imagePathListForPaymentUpload = [];
                              imageFileListForPaymentUpload = [];

                              // Navigator.pop(context);
                              Navigator.of(context).push<dynamic>(
                                  MaterialPageRoute<dynamic>(
                                      builder: (BuildContext context) {
                                        return const AddPayment();
                                      }
                                  )
                              );
                            },
                            child: Text(
                              'ADD PAYMENT',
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
                    ),
                    SizedBox(
                      height:appBar.preferredSize.height,
                      child: RawKeyboardListener(
                        focusNode: showPaymentsButtonFocusNode,
                        onKey: null,
                        child: Container(
                          padding: EdgeInsets.all(8.0),
                          decoration: BoxDecoration(
                              color: (showPaymentsButtonFocusNode.hasFocus
                                  ? Colors.blueGrey
                                  : Colors.white)),
                          width: MediaQuery
                              .of(context)
                              .size
                              .width,
                          child: ElevatedButton(
                            // color:Colors.blue,
                            onPressed: () {
                              Navigator.of(context).push<dynamic>(
                                  MaterialPageRoute<dynamic>(
                                      builder: (BuildContext context) {
                                        return const ShowDailyPayments();
                                      }
                                  )
                              );
                            },
                            child: Text(
                              'SHOW PAYMENTS',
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
                    ),
                    SizedBox(
                      height:appBar.preferredSize.height,
                      child: RawKeyboardListener(
                        focusNode: showSupplierPaymentsButtonFocusNode,
                        onKey: null,
                        child: Container(
                          padding: EdgeInsets.all(8.0),
                          decoration: BoxDecoration(
                              color: (showPaymentsButtonFocusNode.hasFocus
                                  ? Colors.blueGrey
                                  : Colors.white)),
                          width: MediaQuery
                              .of(context)
                              .size
                              .width,
                          child: ElevatedButton(
                            // color:Colors.blue,
                            onPressed: () {
                              Navigator.of(context).push<dynamic>(
                                  MaterialPageRoute<dynamic>(
                                      builder: (BuildContext context) {
                                        return const SelectSupplierAndShowPayments();
                                      }
                                  )
                              );
                            },
                            child: Text(
                              'SHOW SUPPLIER PAYMENTS',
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
                    ),
                    SizedBox(
                      height:appBar.preferredSize.height,
                      child: RawKeyboardListener(
                        focusNode: showPOSButtonFocusNode,
                        onKey: null,
                        child: Container(
                          padding: EdgeInsets.all(8.0),
                          decoration: BoxDecoration(
                              color: (showPOSButtonFocusNode.hasFocus ? Colors
                                  .blueGrey : Colors.white)),
                          width: MediaQuery
                              .of(context)
                              .size
                              .width,
                          child: ElevatedButton(
                            // color:Colors.blue,
                            onPressed: () {
                              Navigator.pop(context);
                              Navigator.of(context).push<dynamic>(
                                  MaterialPageRoute<dynamic>(
                                      builder: (BuildContext context) {
                                        return const POSAndroid();
                                      }
                                  )
                              );
                            },
                            child: Text(
                              'POINT-OF-SALE',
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
                    ),
                    SizedBox(
                      height:appBar.preferredSize.height,
                      child: RawKeyboardListener(
                        focusNode: showPOSButtonFocusNode,
                        onKey: null,
                        child: Container(
                          padding: EdgeInsets.all(8.0),
                          decoration: BoxDecoration(
                              color: (showPOSButtonFocusNode.hasFocus ? Colors
                                  .blueGrey : Colors.white)),
                          width: MediaQuery
                              .of(context)
                              .size
                              .width,
                          child: ElevatedButton(
                            // color:Colors.blue,
                            onPressed: () {
                              Navigator.pop(context);
                              Navigator.of(context).push<dynamic>(
                                  MaterialPageRoute<dynamic>(
                                      builder: (BuildContext context) {
                                        return const ShowCustomersAndRetrieveInvoices();
                                      }
                                  )
                              );
                            },
                            child: Text(
                                'CUSTOMER INVOICES',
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
                    ),
                    SizedBox(
                      height:appBar.preferredSize.height,
                      child: RawKeyboardListener(
                        focusNode: showPOSButtonFocusNode,
                        onKey: null,
                        child: Container(
                          padding: EdgeInsets.all(8.0),
                          decoration: BoxDecoration(
                              color: (showPOSButtonFocusNode.hasFocus ? Colors
                                  .blueGrey : Colors.white)),
                          width: MediaQuery
                              .of(context)
                              .size
                              .width,
                          child: ElevatedButton(
                            // color:Colors.blue,
                            onPressed: () {
                              Navigator.pop(context);
                              Navigator.of(context).push<dynamic>(
                                  MaterialPageRoute<dynamic>(
                                      builder: (BuildContext context) {
                                        return const ShowCustomersAndRetrieveWalletHistory();
                                      }
                                  )
                              );
                            },
                            child: Text(
                              'CUSTOMER PAYMENT HISTORY',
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
                    ),
                    SizedBox(
                      height:appBar.preferredSize.height,
                      child: RawKeyboardListener(
                        focusNode: showPOSButtonFocusNode,
                        onKey: null,
                        child: Container(
                          padding: EdgeInsets.all(8.0),
                          decoration: BoxDecoration(
                              color: (showPOSButtonFocusNode.hasFocus ? Colors
                                  .blueGrey : Colors.white)),
                          width: MediaQuery
                              .of(context)
                              .size
                              .width,
                          child: ElevatedButton(
                            // color:Colors.blue,
                            onPressed: () {
                              Navigator.pop(context);
                              Navigator.of(context).push<dynamic>(
                                  MaterialPageRoute<dynamic>(
                                      builder: (BuildContext context) {
                                        return  ShowLog();
                                      }
                                  )
                              );
                            },
                            child: Text(
                              'SHOW LOG',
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
                    ),
                    SizedBox(
                      height:appBar.preferredSize.height,
                      child: RawKeyboardListener(
                        focusNode: changeImageButtonFocusNode,
                        onKey: null,
                        child: Container(
                          padding: EdgeInsets.all(8.0),
                          decoration: BoxDecoration(
                              color: (changeImageButtonFocusNode.hasFocus
                                  ? Colors.blueGrey
                                  : Colors.white)),
                          width: MediaQuery
                              .of(context)
                              .size
                              .width,
                          child: ElevatedButton(
                            // color:Colors.blue,
                            onPressed: () {
                              Navigator.of(context).pop();
                              Navigator.of(context).push<dynamic>(
                                  MaterialPageRoute<dynamic>(
                                      builder: (BuildContext context) {
                                        return const InventoryManager();
                                      }
                                  )
                              );
                            },
                            child: Text(
                              'INVENTORY MANAGER',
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
                    ),
                    SizedBox(
                      height:appBar.preferredSize.height,
                      child: RawKeyboardListener(
                        focusNode: changeCategoryButtonFocusNode,
                        onKey: null,
                        child: Container(
                          padding: EdgeInsets.all(8.0),
                          decoration: BoxDecoration(
                              color: (changeCategoryButtonFocusNode.hasFocus
                                  ? Colors.blueGrey
                                  : Colors.white)),
                          width: MediaQuery
                              .of(context)
                              .size
                              .width,
                          child: ElevatedButton(
                            // color:Colors.blue,
                            onPressed: () {
                              Navigator.of(context).pop();
                              Navigator.of(context).push<dynamic>(
                                  MaterialPageRoute<dynamic>(
                                      builder: (BuildContext context) {
                                        return const ShowStockOutwardBetweenDates();
                                      }
                                  )
                              );
                            },
                            child: Text(
                              'STOCK OUTWARD SUMMARY',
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
                    ),
                    SizedBox(
                      height:appBar.preferredSize.height,
                      child: RawKeyboardListener(
                        focusNode: changeCategoryButtonFocusNode,
                        onKey: null,
                        child: Container(
                          padding: EdgeInsets.all(8.0),
                          decoration: BoxDecoration(
                              color: (changeCategoryButtonFocusNode.hasFocus
                                  ? Colors.blueGrey
                                  : Colors.white)),
                          width: MediaQuery
                              .of(context)
                              .size
                              .width,
                          child: ElevatedButton(
                            // color:Colors.blue,
                            onPressed: () {
                              Navigator.of(context).pop();
                              Navigator.of(context).push<dynamic>(
                                  MaterialPageRoute<dynamic>(
                                      builder: (BuildContext context) {
                                        return const ShowStockOutwardProductsBetweenDates();
                                      }
                                  )
                              );
                            },
                            child: Text(
                              'STOCK OUTWARD BETWEEN DATES',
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
                    ),
                    SizedBox(
                      height:appBar.preferredSize.height,
                      child: RawKeyboardListener(
                        focusNode:changeCategoryButtonFocusNode,
                        onKey:null,
                        child: Container(
                          padding: EdgeInsets.all(8.0),
                          decoration: BoxDecoration(color:(changeCategoryButtonFocusNode.hasFocus?Colors.blueGrey:Colors.white)),
                          width:MediaQuery.of(context).size.width,
                          child: ElevatedButton(
                            // color:Colors.blue,
                            onPressed:(){

                              Navigator.of(context).pop();
                              Navigator.of(context).push<dynamic>(
                                  MaterialPageRoute<dynamic>(
                                      builder:(BuildContext context){
                                        return POSAndroid();
                                      }
                                  )
                              );
                            },
                            child: Text(
                              'REQUEST BARCODE',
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
                    ),
                    SizedBox(
                      height:appBar.preferredSize.height,
                      child: RawKeyboardListener(
                        onKey: null,
                        focusNode: changeBrandButtonFocusNode,
                        child: Container(
                          padding: EdgeInsets.all(8.0),
                          decoration: BoxDecoration(
                              color: (changeBrandButtonFocusNode.hasFocus
                                  ? Colors.blueGrey
                                  : Colors.white)),
                          width: MediaQuery
                              .of(context)
                              .size
                              .width,
                          child: ElevatedButton(
                            // color:Colors.blue,
                            onPressed: () {
                              showingStockOutwardInvoices = true;
                              Navigator.of(context).pop();
                              Navigator.of(context).push<dynamic>(
                                  MaterialPageRoute<dynamic>(
                                      builder: (BuildContext context) {
                                        return const ShowStockOutwardInvoicesLive();
                                      }
                                  )
                              );
                            },
                            child: Text(
                              'INVOICES - LIVE',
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
                    ),
                    SizedBox(
                      height:appBar.preferredSize.height,
                      child: RawKeyboardListener(
                        focusNode: deleteProductButtonFocusNode,
                        onKey: null,
                        child: Container(
                          padding: EdgeInsets.all(8.0),
                          decoration: BoxDecoration(
                              color: (deleteProductButtonFocusNode.hasFocus
                                  ? Colors.blueGrey
                                  : Colors.white)),
                          width: MediaQuery
                              .of(context)
                              .size
                              .width,
                          child: ElevatedButton(
                            // color:Colors.blue,
                            onPressed: () {
                              Navigator.of(context).pop();
                              Navigator.of(context).push<dynamic>(
                                  MaterialPageRoute<dynamic>(
                                      builder: (BuildContext context) {
                                        return AlgoliaSearchAndroid();
                                      }
                                  )
                              );
                            },
                            child: Text(
                              'ALGOLIA SEARCH',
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
                    ),
                    SizedBox(
                      height:appBar.preferredSize.height,
                      child: RawKeyboardListener(
                        focusNode: deleteProductButtonFocusNode,
                        onKey: null,
                        child: Container(
                          padding: EdgeInsets.all(8.0),
                          decoration: BoxDecoration(
                              color: (deleteProductButtonFocusNode.hasFocus
                                  ? Colors.blueGrey
                                  : Colors.white)),
                          width: MediaQuery
                              .of(context)
                              .size
                              .width,
                          child: ElevatedButton(
                            // color:Colors.blue,
                            onPressed: () {
                              SyncProductList();
                              // getProductsForCategory('NOCATEGORY');
                            },
                            child: Text(
                              'SYNC DATA TO FIRESTORE',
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
                    ),
                    SizedBox(
                      height:appBar.preferredSize.height,
                      child: RawKeyboardListener(
                        focusNode: showStockInwardHistoryButtonFocusNode,
                        onKey: null,
                        child: Container(
                          padding: EdgeInsets.all(8.0),
                          decoration: BoxDecoration(
                              color: (showStockInwardHistoryButtonFocusNode
                                  .hasFocus ? Colors.blueGrey : Colors
                                  .white)),
                          width: MediaQuery
                              .of(context)
                              .size
                              .width,
                          child: ElevatedButton(
                            // color:Colors.blue,
                            onPressed: () {},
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
                    ),
                    SizedBox(
                      height:appBar.preferredSize.height,
                      child: RawKeyboardListener(
                        focusNode: stockInwardButtonFocusNode,
                        onKey: null,
                        child:
                        Container(
                          padding: EdgeInsets.all(8.0),
                          decoration: BoxDecoration(
                              color: (stockInwardButtonFocusNode.hasFocus
                                  ? Colors.blueGrey
                                  : Colors.white)),
                          width: MediaQuery
                              .of(context)
                              .size
                              .width,
                          child: ElevatedButton(
                            // color:Colors.blue,
                            onPressed: () {},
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
                    ),
                    SizedBox(
                      height:appBar.preferredSize.height,
                      child: RawKeyboardListener(
                        focusNode: resetStockPositionButtonFocusNode,
                        onKey: null,
                        child: Container(
                          padding: EdgeInsets.all(8.0),
                          decoration: BoxDecoration(
                              color: (resetStockPositionButtonFocusNode
                                  .hasFocus ? Colors.blueGrey : Colors
                                  .white)),
                          width: MediaQuery
                              .of(context)
                              .size
                              .width,
                          child: ElevatedButton(
                            // color:Colors.blue,
                            onPressed: () {},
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
                    ),
                    SizedBox(
                      height:appBar.preferredSize.height,
                      child: KeyboardListener(
                        focusNode: resetStockPositionButtonFocusNode,
                        onKeyEvent: null,
                        child: Container(
                          padding: EdgeInsets.all(8.0),
                          decoration: BoxDecoration(
                              color: (resetStockPositionButtonFocusNode
                                  .hasFocus ? Colors.blueGrey : Colors
                                  .white)),
                          width: MediaQuery
                              .of(context)
                              .size
                              .width,
                          child: ElevatedButton(
                            // color:Colors.blue,
                            onPressed: () {
                              Navigator.of(context).pop(null);
                              Navigator.of(context).push<dynamic>(MaterialPageRoute(builder:(BuildContext context){
                                return ShowCustomersAndRetrieveInvoices();
                              }
                              ));
                            },
                            child: const Text(
                              'SHOW CUSTOMERS',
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
                    ),
                    SizedBox(
                      height:appBar.preferredSize.height,
                      child: KeyboardListener(
                        focusNode: resetStockPositionButtonFocusNode,
                        onKeyEvent: null,
                        child: Container(
                          padding: EdgeInsets.all(8.0),
                          decoration: BoxDecoration(
                              color: (resetStockPositionButtonFocusNode
                                  .hasFocus ? Colors.blueGrey : Colors
                                  .white)),
                          width: MediaQuery
                              .of(context)
                              .size
                              .width,
                          child: ElevatedButton(
                            // color:Colors.blue,
                            onPressed: () {},
                            child: const Text(
                              'CHANGE PRODUCT STATUS',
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
                    ),
                  ]),
            ),
          ),
        ),
      ),);
  }

  // I/flutter (15250): Processing Category : ADHESIVES
  // I/flutter (15250): Processing Category : AFTER WASH
  // I/flutter (15250): Processing Category : AFTER-SHAVE
  // I/flutter (15250): Processing Category : AGARBATHI
  // I/flutter (15250): Processing Category : AIR FRESHENERS
  // I/flutter (15250): Processing Category : ALUMINIUM FOIL
  // I/flutter (15250): Processing Category : ANTISEPTIC LIQUIDS
  // I/flutter (15250): Processing Category : ATTA
  // I/flutter (15250): Processing Category : ATTA, RICE & RAVA
  // I/flutter (15250): Processing Category : BABY BATH
  // I/flutter (15250): Processing Category : BABY DIAPERS
  // I/flutter (15250): Processing Category : BABY FOOD
  // I/flutter (15250): Processing Category : BABY HEALTH
  // I/flutter (15250): Processing Category : BABY LOTION
  // I/flutter (15250): Processing Category : BABY OIL
  // I/flutter (15250): Processing Category : BABY POWDERS
  // I/flutter (15250): Processing Category : BABY SHAMPOOS
  // I/flutter (15250): Processing Category : BABY SOAPS
  // I/flutter (15250): Processing Category : BAKING
  // I/flutter (15250): Processing Category : BAKING FLOURS
  // I/flutter (15250): Processing Category : BALLOONS
  // I/flutter (15250): Processing Category : BANNERS
  // I/flutter (15250): Processing Category : BATH POWDERS
  // I/flutter (15250): Processing Category : BATH SOAPS
  // I/flutter (15250): Processing Category : BATHROOM CLEANERS
  // I/flutter (15250): Processing Category : BATTERIES
  // I/flutter (15250): Processing Category : BIRIYANI
  // I/flutter (15250): Processing Category : BIRTHDAY CANDLES
  // I/flutter (15250): Processing Category : BISCUITS
  // I/flutter (15250): Processing Category : BISCUITS & CAKES
  // I/flutter (15250): Processing Category : BLENDED SPICES
  // I/flutter (15250): Processing Category : BODY LOTION
  // I/flutter (15250): Processing Category : BODY WASH
  // I/flutter (15250): Processing Category : BREAD
  // I/flutter (15250): Processing Category : BREAKFAST
  // I/flutter (15250): Processing Category : BREAKFAST , BREAD & EGGS
  // I/flutter (15250): Processing Category : BREAKFAST CEREALS&OATS
  // I/flutter (15250): Processing Category : BUFFALO GHEE
  // I/flutter (15250): Processing Category : BUTTER
  // I/flutter (15250): Processing Category : BUTTER , CHEESE & FRESH CREAM
  // I/flutter (15250): Processing Category : BUTTERMILK
  // I/flutter (15250): Processing Category : CAKES
  // I/flutter (15250): Processing Category : CAMPHOR
  // I/flutter (15250): Processing Category : CANDLES
  // I/flutter (15250): Processing Category : CHEESE
  // I/flutter (15250): Processing Category : CHICKEN
  // I/flutter (15250): Processing Category : CHINESE
  // I/flutter (15250): Processing Category : CHIPS
  // I/flutter (15250): Processing Category : CHOCOLATES
  // I/flutter (15250): Processing Category : CHUTNEY POWDERS
  // I/flutter (15250): Processing Category : CIGARETTES
  // I/flutter (15250): Processing Category : CLING FILM
  // I/flutter (15250): Processing Category : CLOTH BRUSH
  // I/flutter (15250): Processing Category : CLOTH CLIPS
  // I/flutter (15250): Processing Category : COCKROACH CONTROL
  // I/flutter (15250): Processing Category : COFFEE
  // I/flutter (15250): Processing Category : COLORS
  // I/flutter (15250): Processing Category : CONDENSED MILK
  // I/flutter (15250): Processing Category : CONDOMS
  // I/flutter (15250): Processing Category : COOKING OILS
  // I/flutter (15250): Processing Category : COOKING OILS , GHEE & DALDA
  // I/flutter (15250): Processing Category : COOKING PASTES
  // I/flutter (15250): Processing Category : COW GHEE
  // I/flutter (15250): Processing Category : CURD
  // I/flutter (15250): Processing Category : CURRY POINT
  // I/flutter (15250): Processing Category : DAIRY PRODUCTS
  // I/flutter (15250): Processing Category : DAIRY WHITENERS
  // I/flutter (15250): Processing Category : DALS
  // I/flutter (15250): Processing Category : DEODORANTS
  // I/flutter (15250): Processing Category : DETERGENT BARS
  // I/flutter (15250): Processing Category : DETERGENT LIQUIDS
  // I/flutter (15250): Processing Category : DETERGENT POWDERS
  // I/flutter (15250): Processing Category : DISH WASH
  // I/flutter (15250): Processing Category : DISHWASH BARS
  // I/flutter (15250): Processing Category : DISHWASH LIQUIDS
  // I/flutter (15250): Processing Category : DISHWASH SCRUBS
  // I/flutter (15250): Processing Category : DISPOSABLE CUTLERY
  // I/flutter (15250): Processing Category : DISPOSABLE ITEMS
  // I/flutter (15250): Processing Category : DIWALI GIFTS
  // I/flutter (15250): Processing Category : DRY FRUITS & NUTS
  // I/flutter (15250): Processing Category : DRY FRUITS, NUTS, SPICES & HERBS
  // I/flutter (15250): Processing Category : EGGS
  // I/flutter (15250): Processing Category : ELECTRICAL ACCESSORIES
  // I/flutter (15250): Processing Category : FABRIC STAIN REMOVER
  // I/flutter (15250): Processing Category : FACE BLEACH
  // I/flutter (15250): Processing Category : FACE CREAM
  // I/flutter (15250): Processing Category : FACEWASH
  // I/flutter (15250): Processing Category : FLAVORINGS
  // I/flutter (15250): Processing Category : FLOOR CLEANERS
  // I/flutter (15250): Processing Category : FLOSS & TONGUE CLEANERS
  // I/flutter (15250): Processing Category : FOLDERS
  // I/flutter (15250): Processing Category : FOOD COLORS
  // I/flutter (15250): Processing Category : FRESH CREAM
  // I/flutter (15250): Processing Category : FRESH DAIRY
  // I/flutter (15250): Processing Category : FRESH MEAT
  // I/flutter (15250): Processing Category : FROZEN FOOD
  // I/flutter (15250): Processing Category : FROZEN MEAT
  // I/flutter (15250): Processing Category : FROZEN SNACKS
  // I/flutter (15250): Processing Category : FROZEN VEG
  // I/flutter (15250): Processing Category : FRUIT JUICES
  // I/flutter (15250): Processing Category : FRUITS
  // I/flutter (15250): Processing Category : FRYUMS
  // I/flutter (15250): Processing Category : GARBAGE BAGS
  // I/flutter (15250): Processing Category : GIFT PACKS
  // I/flutter (15250): Processing Category : GROUNDNUT OILS
  // I/flutter (15250): Processing Category : GULAB JAMUN MIX
  // I/flutter (15250): Processing Category : HAIR COLOR
  // I/flutter (15250): Processing Category : HAIR CREAM
  // I/flutter (15250): Processing Category : HAIR OILS
  // I/flutter (15250): Processing Category : HAIR REMOVER
  // I/flutter (15250): Processing Category : HAND-SANITIZER
  // I/flutter (15250): Processing Category : HANDWASH
  // I/flutter (15250): Processing Category : HEALTH CARE
  // I/flutter (15250): Processing Category : HEALTH PRODUCTS & MALT DRINKS
  // I/flutter (15250): Processing Category : HOME
  // I/flutter (15250): Processing Category : HOME CARE
  // I/flutter (15250): Processing Category : HONEY
  // I/flutter (15250): Processing Category : ICE CREAMS
  // I/flutter (15250): Processing Category : INSTANT BREAKFAST
  // I/flutter (15250): Processing Category : INSTANT MEALS
  // I/flutter (15250): Processing Category : INSTANT NOODLES
  // I/flutter (15250): Processing Category : INSTANT PASTA
  // I/flutter (15250): Processing Category : INSTANT SWEET MIX
  // I/flutter (15250): Processing Category : INTIMATE HYGIENE
  // I/flutter (15250): Processing Category : JAGGERY
  // I/flutter (15250): Processing Category : JAMS
  // I/flutter (15250): Processing Category : JAMS, SAUCES & KETCHUPS
  // I/flutter (15250): Processing Category : KETCHUPS
  // I/flutter (15250): Processing Category : KUMKUM(ETC)
  // I/flutter (15250): Processing Category : LASSI
  // I/flutter (15250): Processing Category : LEAFY VEG
  // I/flutter (15250): Processing Category : LIGHTINGS & DIYAS
  // I/flutter (15250): Processing Category : LIP BALM
  // I/flutter (15250): Processing Category : LOBAN
  // I/flutter (15250): Processing Category : LOCKS
  // I/flutter (15250): Processing Category : LOOSE KIRANA
  // I/flutter (15250): Processing Category : MAKE-UP
  // I/flutter (15250): Processing Category : MALT DRINKS
  // I/flutter (15250): Processing Category : MILK
  // I/flutter (15250): Processing Category : MILK , CURD & PANEER
  // I/flutter (15250): Processing Category : MILK SHAKES
  // I/flutter (15250): Processing Category : MOISTURIZER
  // I/flutter (15250): Processing Category : MOSQUITO&FLY CONTROL
  // I/flutter (15250): Processing Category : MOUTHWASH
  // I/flutter (15250): Processing Category : MULTI-SURFACE CLEANERS
  // I/flutter (15250): Processing Category : MUSTARD OILS
  // I/flutter (15250): Processing Category : MUTTON
  // I/flutter (15250): Processing Category : NAMKEENS
  // I/flutter (15250): Processing Category : NOCATEGORY
  // I/flutter (15250): Processing Category : NON-LEAFY VEG
  // I/flutter (15250): Processing Category : NOODLES & VERMICELLI
  // I/flutter (15250): Processing Category : NOTEBOOKS
  // I/flutter (15250): Processing Category : OLIVE OILS
  // I/flutter (15250): Processing Category : OTC Medicines
  // I/flutter (15250): Processing Category : PAIN RELIEVERS
  // I/flutter (15250): Processing Category : PALM OILS
  // I/flutter (15250): Processing Category : PANEER
  // I/flutter (15250): Processing Category : PAPAPS
  // I/flutter (15250): Processing Category : PARTY HATS
  // I/flutter (15250): Processing Category : PARTY POPPERS
  // I/flutter (15250): Processing Category : PEANUT BUTTER
  // I/flutter (15250): Processing Category : PENS&PENCILS
  // I/flutter (15250): Processing Category : PERFUMES
  // I/flutter (15250): Processing Category : PERSONAL CARE
  // I/flutter (15250): Processing Category : PET FOOD
  // I/flutter (15250): Processing Category : PICKLES
  // I/flutter (15250): Processing Category : PICKLES & CHUTNEY POWDERS
  // I/flutter (15250): Processing Category : PLASTIC HOME NEEDS
  // I/flutter (15250): Processing Category : POOJA OILS
  // I/flutter (15250): Processing Category : POPCORN
  // I/flutter (15250): Processing Category : POWDERED SPICES
  // I/flutter (15250): Processing Category : POWDERED SPICES & HERBS
  // I/flutter (15250): Processing Category : PULSES , CEREALS & MILLETS
  // I/flutter (15250): Processing Category : RAVA
  // I/flutter (15250): Processing Category : RICE
  // I/flutter (15250): Processing Category : RICEBRAN OILS
  // I/flutter (15250): Processing Category : RODENT CONTROL
  // I/flutter (15250): Processing Category : ROLL-ONS
  // I/flutter (15250): Processing Category : SALT
  // I/flutter (15250): Processing Category : SALT&SUGAR
  // I/flutter (15250): Processing Category : SALT, SUGAR & JAGGERY
  // I/flutter (15250): Processing Category : SANITARY PADS
  // I/flutter (15250): Processing Category : SAUCES
  // I/flutter (15250): Processing Category : SEAFOOD
  // I/flutter (15250): Processing Category : SESAME OILS
  // I/flutter (15250): Processing Category : SHAMPOOS & CONDITIONERS
  // I/flutter (15250): Processing Category : SHARBATS
  // I/flutter (15250): Processing Category : SHAVING BLADES & RAZORS
  // I/flutter (15250): Processing Category : SHAVING CREAMS & FOAMS
  // I/flutter (15250): Processing Category : SHOE CARE
  // I/flutter (15250): Processing Category : SOFT DRINKS
  // I/flutter (15250): Processing Category : SOUPS
  // I/flutter (15250): Processing Category : SPICES
  // I/flutter (15250): Processing Category : SPREADS & SYRUPS
  // I/flutter (15250): Processing Category : SQUASHES
  // I/flutter (15250): Processing Category : STAPLES
  // I/flutter (15250): Processing Category : STATIONERY
  // I/flutter (15250): Processing Category : STEEL HOME NEEDS
  // I/flutter (15250): Processing Category : SUGAR
  // I/flutter (15250): Processing Category : SUGAR FREE
  // I/flutter (15250): Processing Category : SUN SCREEN
  // I/flutter (15250): Processing Category : SUNFLOWER OILS
  // I/flutter (15250): Processing Category : SURFACE CLEANERS
  // I/flutter (15250): Processing Category : SWEETS
  // I/flutter (15250): Processing Category : TALCUM POWDERS
  // I/flutter (15250): Processing Category : TEA
  // I/flutter (15250): Processing Category : TEA & COFFEE MIXES
  // I/flutter (15250): Processing Category : TIFFIN CENTER
  // I/flutter (15250): Processing Category : TISSUES
  // I/flutter (15250): Processing Category : TOILET CLEANERS
  // I/flutter (15250): Processing Category : TOOTHBRUSHES
  // I/flutter (15250): Processing Category : TOOTHPASTES
  // I/flutter (15250): Processing Category : TOPPINGS
  // I/flutter (15250): Processing Category : UTENSIL CLEANERS
  // I/flutter (15250): Processing Category : VANASPATI
  // I/flutter (15250): Processing Category : VEGETABLE OILS
  // I/flutter (15250): Processing Category : VEGETABLES
  // I/flutter (15250): Processing Category : VINEGARS
  // I/flutter (15250): Processing Category : WAFERS
  // I/flutter (15250): Processing Category : WATER
  // I/flutter (15250): Processing Category : WHOLE SPICES
  // I/flutter (15250): Processing Category : WICKS

  List<dynamic> productSnapshotList = [];
  void SyncProductList() {
    if (!retrievingCategories) {
      productCategories.forEach((_category) {
        print('Processing Category : ' + _category.toString());
        print('Calling Function to Sync productList To Firestore');

        if(_category != 'NOCATEGORY' && _category != 'NO CATEGORY') {
          getProductsForCategory(_category);
        }
//         categoryProductImportFutures.add(FirebaseDatabase.instance
//             .ref()
//             .child('stores')
//             .child('KIRANAWALA_STORE_11')
//             .child('products')
//             .orderByChild('category')
//             .equalTo(_category)
//             .once());
//       });
//
//       Future.wait<dynamic>(categoryProductImportFutures).then((
//           List<dynamic> categoryProductImportResponses) {
//         categoryProductImportResponses.forEach((
//             dynamic categoryProductImportResponse) {
//           // print(response);
//           DatabaseEvent databaseEvent = categoryProductImportResponse;
//           // print(databaseEvent.snapshot.value);
//           // DataSnapshot snapshot = response.;
//           if (databaseEvent.snapshot.value != null) {
//             // Map<dynamic, dynamic> values = databaseEvent.snapshot.value as Map;
//             Map<dynamic, dynamic> productSnapshotList = databaseEvent.snapshot.value as Map;
// //             int validProductCount = 0;
// //             productSnapshotList.forEach((dynamic key, dynamic value) {
//             // print(values);
//
//             // Map<String?, dynamic> databaseEventSnapshotMap = databaseEvent.snapshot.value as Map<String?, dynamic>;
//             // print(databaseEventSnapshotMap);
//             // print(databaseEventSnapshotMap.length.toString());
//             productSnapshotList.forEach((dynamic key, dynamic value) {
//               if (
//               value['title'] != null &&
//                   value['price'] != null &&
//                   value['productcode'] != null &&
//                   value['barcode'] != null &&
//                   value['imageurl'] != null &&
//                   value['category'] != null &&
//                   value['brand'] != null
//               ) {
//                 print(value['productcode'].toString());
//                 categoryProductExportFutures.add(FirebaseFirestore.instance
//                     .collection('stores')
//                     .doc('KIRANAWALA_STORE_11')
//                     .collection('PRODUCTS')
//                     .doc(value['productcode'].toString())
//                     .set(<String, dynamic>{
//                   'name': value['title'].toString(),
//                   'price': num.parse(value['price'].toString()),
//                   'barcode': value['barcode'].toString(),
//                   'productcode': value['productcode'].toString(),
//                   'category': value['category'].toString(),
//                   'brand': value['brand'].toString(),
//                   'imageurl': value['imageurl'].toString()
//                 }));
//
//                 // FirebaseFirestore.instance
//                 //     .collection('stores')
//                 //     .doc('KIRANAWALA_STORE_11')
//                 //     .collection('PRODUCTS')
//                 //     .doc(value['productcode'].toString())
//                 //     .set(<String, dynamic>{
//                 //   'name': value['title'].toString(),
//                 //   'price': num.parse(value['price'].toString()),
//                 //   'barcode': value['barcode'].toString(),
//                 //   'productcode': value['productcode'].toString(),
//                 //   'category': value['category'].toString(),
//                 //   'brand': value['brand'].toString(),
//                 //   'imageurl': value['imageurl'].toString()
//                 // }).then((result) {
//                 //   print('SKU:' + value['productcode'].toString() +
//                 //       ' of Category: ' + value['category'].toString() +
//                 //       '. Sync Successful');
//                 // });
//               }
//             });
//           }
//         });
      });

    }
  }

  void getProductsForCategory(_category) {
    List<Future> categoryProductImportFutures = [];

    categoryProductImportFutures.add(FirebaseDatabase.instance
        .ref()
        .child('stores')
        .child('KIRANAWALA_STORE_11')
        .child('products')
        .orderByChild('category')
        .equalTo(_category)
        .once());

    Future.wait<dynamic>(categoryProductImportFutures).then((
        List<dynamic> categoryProductImportResponses) {
      categoryProductImportResponses.forEach((
          dynamic categoryProductImportResponse) {
        // print(response);
        DatabaseEvent databaseEvent = categoryProductImportResponse;
        // print(databaseEvent.snapshot.value);
        // DataSnapshot snapshot = response.;
        if (databaseEvent.snapshot.value != null) {
          // Map<dynamic, dynamic> values = databaseEvent.snapshot.value as Map;
          Map<dynamic, dynamic> productSnapshotMap = databaseEvent.snapshot
              .value as Map;
//             int validProductCount = 0;
//             productSnapshotList.forEach((dynamic key, dynamic value) {
          // print(values);

          // Map<String?, dynamic> databaseEventSnapshotMap = databaseEvent.snapshot.value as Map<String?, dynamic>;
          // print(databaseEventSnapshotMap);
          // print(databaseEventSnapshotMap.length.toString());
          productSnapshotMap.forEach((dynamic key, dynamic value) {
            if (
            value['title'] != null &&
                value['price'] != null &&
                value['productcode'] != null &&
                value['barcode'] != null &&
                value['imageurl'] != null &&
                value['category'] != null &&
                value['brand'] != null
            ) {
              print(_category + ':' + value['productcode'].toString());
              productSnapshotList.add(value);


              // FirebaseFirestore.instance
              //     .collection('stores')
              //     .doc('KIRANAWALA_STORE_11')
              //     .collection('PRODUCTS')
              //     .doc(value['productcode'].toString())
              //     .set(<String, dynamic>{
              //   'name': value['title'].toString(),
              //   'price': num.parse(value['price'].toString()),
              //   'barcode': value['barcode'].toString(),
              //   'productcode': value['productcode'].toString(),
              //   'category': value['category'].toString(),
              //   'brand': value['brand'].toString(),
              //   'imageurl': value['imageurl'].toString()
              // }).then((result) {
              //   print('SKU:' + value['productcode'].toString() +
              //       ' of Category: ' + value['category'].toString() +
              //       '. Sync Successful');
              // });
            }
          });
          print('No. Of Products to be Synced to Firestore From Firebase:' + productSnapshotList.length.toString());
        }
      });
      List<Future> categoryProductExportFutures = [];
      productSnapshotList.forEach((dynamic _product){
        print(_product['productcode'].toString());
        categoryProductExportFutures.add(FirebaseFirestore.instance
            .collection('stores')
            .doc('KIRANAWALA_STORE_11')
            .collection('PRODUCTS')
            .doc(_product['productcode'].toString())
            .set(<String, dynamic>{
          'name': _product['title'].toString(),
          'price': num.parse(_product['price'].toString()),
          'barcode': _product['barcode'].toString(),
          'productcode': _product['productcode'].toString(),
          'category': _product['category'].toString(),
          'brand': _product['brand'].toString(),
          'imageurl': _product['imageurl'].toString()
        }));
      });

      Future.wait<dynamic>(categoryProductExportFutures).then((List<dynamic> categoryProductExportResponses) {
        categoryProductExportResponses.forEach((dynamic categoryProductExportResponse) {
              print(categoryProductExportResponse);
        });
      });

    });
  }

//   void getProductsFromStore() {
//   print('getProductsFromStore:');
//   retrievingProductsNode = true;
//   categoryProductListMap = {};
//   categoryProductNameMap = {};
//   allProducts = [];
//   productMap = {};
//   productNames = [];
//
//   categoryNameCategoryDetailsMap.forEach((dynamic key, dynamic value) {
//     categoryProductsAvailable[key] = false;
//   });
//
//   List<Future> futures = [];
//   storeLoadingSuccessful = true;
//   retrievingProductsNode = false;
//
//   homeCategories.forEach((homeCategory){
//     // print('homeCategories');
//     print('Adding Category to the Futures List' + homeCategory['categoryName']);
//     futures.add(FirebaseDatabase.instance
//         .ref()
//         .child('stores')
//         .child('KIRANAWALA_STORE_11')
//         .child('products')
//         .orderByChild('category')
//         .equalTo(homeCategory['categoryName'])
//         .once());
//   });
//
//
//   productCategories.forEach((String category) {
//     // productsForCategory.clear();
//     print('Adding Category to the Futures List : ' + category);
//     futures.add(FirebaseDatabase.instance
//         .ref()
//         .child('stores')
//         .child('KIRANAWALA_STORE_11')
//         .child('products')
//         .orderByChild('category')
//         .equalTo(category)
//         .once());
//   });
//
//   futures.add(FirebaseDatabase.instance
//       .ref()
//       .child('stores')
//       .child('KIRANAWALA_STORE_11')
//       .child('products')
//       .orderByChild('category')
//       .equalTo('POWDERED SPICES')
//       .once());
//   Future.wait<dynamic>(futures).then((List<dynamic> responses) {
//     responses.forEach((dynamic response) {
//       // print(response);
//       String category = '';
//       DatabaseEvent databaseEvent = response;
//       // print(databaseEvent.snapshot.value);
//       // DataSnapshot snapshot = response.;
//       if (databaseEvent.snapshot.value != null) {
//         Map<dynamic, dynamic> values = databaseEvent.snapshot.value as Map;
//         List<imProductBasicDetails> prodsForCategory = <imProductBasicDetails>[];
//         Map<String, ProductDetails> prodCodeProdDetailsMap = {};
//         Map<int,imProductBasicDetails> productMapForCategory = {};
//         // print(values);
//
//         // Map<String?, dynamic> databaseEventSnapshotMap = databaseEvent.snapshot.value as Map<String?, dynamic>;
//         // print(databaseEventSnapshotMap);
//         // print(databaseEventSnapshotMap.length.toString());
//         imProductSnapshotList = [];
//         values.forEach((key, value) {
//           if (value['title'] != null && value['imageurl'] != null ) {
//             // print(value);
//             imProductSnapshotList.add(value);
//             imProductSnapshotMap[int.parse(value['productcode'].toString())] =
//                 value;
//             String recentStockOutwardDate = 'N/A';
//             String recentStockOutwardTime = 'N/A';
//             String recentStockOutwardTimeStamp = 'N/A';
//             String recentStockOutwardTimeAsMilliSecondsSinceEpoch = 'N/A';
//             String productStatus = 'N/A';
//             String productParentStore = 'N/A';
//             String productCreationTimeStamp = 'N/A';
//
//             if(value['recentStockOutwardDate'] != null)
//               recentStockOutwardDate = value['recentStockOutwardDate'];
//
//             if(value['recentStockOutwardTime'] != null)
//               {
//                 recentStockOutwardTime = value['recentStockOutwardTime'].toString();
//               }
//
//             if(value['status'] != null) {
//               productStatus =
//               value['status'].toString();
//             }
//
//             if(value['parentStore'] != null) {
//               productStatus =
//                   value['parentStore'].toString();
//             }
//
//             if(value['creationTimeStamp'] != null) {
//               productCreationTimeStamp =
//                   value['creationTimeStamp'].toString();
//             }
//
//             if(value['recentStockOutwardTimeStamp'] != null) {
//               recentStockOutwardTimeStamp =
//                   value['recentStockOutwardTimeStamp'].toString();
//             }
//
//             if(value['recentStockOutwardTimeAsMilliSecondsSinceEpoch'] != null) {
//               recentStockOutwardTimeAsMilliSecondsSinceEpoch =
//               value['recentStockOutwardTimeAsMilliSecondsSinceEpoch'].toString();
//             }
//
//           }
//         });
//         categoryProductListMap[category] = prodsForCategory;
//         categoryNameToProductMapForCategory[category] = productMapForCategory;
//       }
//     });
//     print(
//         'Total No. Of. Retrieved Products:' + imProductBasicDetailsList.length.toString());
//
//     // getStoreDetails();
//
//     // storeLoadingSuccessful = true;
//     // retrievingProductsNode = false;
//
// //       Navigator.push<dynamic>(context,
// // //          MaterialPageRoute<dynamic>(builder: (context) {
// // //        return LandingPage();
// //           MaterialPageRoute<dynamic>(builder: (context){
// //             return const HomePageListViewSearch();
// //       }));
// //       setState(() {
// //         storeLoadingSuccessful = true;
// //         retrievingProductsNode = false;
// //       });
//   });
// }
//
//   void SyncCategoryProductListToFirestore(String _category) {
//         // if (!retrievingCategories) {
//         //   productCategories.forEach((productCategory){
//         //     print('Processing Category : ' + productCategory.toString());
//         FirebaseDatabase.instance
//             .ref()
//             .child('stores')
//             .child('KIRANAWALA_STORE_11')
//             .child('products')
//             .orderByChild('category')
//             .equalTo(_category)
//         // .equalTo('VANASPATI')
//         // .equalTo('VEGETABLE OILS')
//         // .equalTo('TEA')
//         // .equalTo('VEGETABLES')
//         // .equalTo('TOPPINGS')
//         // .equalTo('WATER')
//         //     .equalTo('WICKS')
//         // .equalTo('WAFERS')
//         // .equalTo('VINEGARS')
//         // .equalTo('TISSUES')
//         // .equalTo('TOOTHPASTES')
//         // .equalTo('TOOTHBRUSHES')
//         // .equalTo('TOILET CLEANERS')
//         // .equalTo('TALCUM POWDERS')
//         // .equalTo('STATIONERY')
//         // .equalTo('GARBAGE BAGS')
//         // .equalTo('DRY FRUITS & NUTS')
//         // .equalTo('SHOE CARE')
//         // .equalTo('SANITARY PADS')
//         // .equalTo('BUTTER')
//         // .equalTo('CHEESE')
//         // .equalTo('BREAD')
//         // .equalTo('BATH&SHOWER')
//         // .equalTo('BEAUTY & MAKE-UP')
//         // .equalTo('FACE WASH')
//         // .equalTo('FACE CREAM')
//         // .equalTo('HAIR OILS')
//         // .equalTo('TALCUM POWDERS')
//         // .equalTo('BODY LOTION')
//         // .equalTo('FACEWASH')
//         //     .equalTo('CLEANING ACCESSORIES')
//         //     .equalTo('POWDERED SPICES')
//         //     .equalTo('WHOLE SPICES')
//         // .equalTo('BODY WASH')
//         // .equalTo('BATH SOAPS')
//         // .equalTo('AGARBATHI')
//         // .equalTo('INCENSE')
//         // .equalTo('POOJA ITEMS')
//         // .equalTo('POOJA OILS')
//         // .equalTo('NAMKEENS')
//         // .equalTo('SNACKS')
//         // .equalTo('CHIPS')
//         // .equalTo('COOKING OILS')
//         // .equalTo('PEANUT BUTTER')
//         // .equalTo('JAM')
//         // .equalTo('JAMS, SAUCES & KETCHUPS')
//         // .equalTo('SAUCES')
//         // .equalTo('JAMS')
//         // .equalTo('SPREADS & SAUCES')
//         // .equalTo('COOKING OILS').equalTo('MILK SHAKES')
//         // .equalTo('SOFT DRINKS')
//         // .equalTo('COOL DRINKS')
//         // .equalTo('EGGS')
//         // .equalTo('PANEER')
//         // .equalTo('MILK')
//         // .equalTo('CURD')
//         // .equalTo('DISHWASH LIQUIDS')
//         // .equalTo('DISHWASH')
//         // .equalTo('DETERGENT LIQUIDS')
//         // .equalTo('DETERGENT BARS')
//         // .equalTo('FABRIC CARE')
//         // .equalTo('BISCUITS')
//         // .equalTo('CHOCOLATES')
//         // .equalTo('COOKING OILS')
//         // .equalTo('MUSTARD OILS')
//         // .equalTo('GROUNDNUT OILS')
//         // .equalTo('RICEBRAN OILS')
//         // .equalTo('SUNFLOWER OILS')
//         // .equalTo('DALS')
//         // .equalTo('GHEE')
//         // .equalTo('ATTA')
//         // .equalTo('NO CATEGORY')
//         // .equalTo('LOOSE KIRANA')
//         // .equalTo('NOCATEGORY')
//         // .equalTo('LEAFY VEG')
//         // .equalTo('NON-LEAFY VEG')
//         //   .equalTo('NON-LEAFY VEG')
//             .once()
//             .then((databaseEvent) {
//           print(databaseEvent);
//           if (databaseEvent.snapshot.value != null) {
//             Map<dynamic, dynamic> productSnapshotList =
//             databaseEvent.snapshot.value as Map;
//             int validProductCount = 0;
//             productSnapshotList.forEach((dynamic key, dynamic value) {
//               if (
//               value['title'] != null &&
//                   value['price'] != null &&
//                   value['productcode'] != null &&
//                   value['barcode'] != null &&
//                   value['imageurl'] != null &&
//                   value['category'] != null &&
//                   value['brand'] != null
//               ) {
//                 validProductCount = validProductCount + 1;
//                 // print('Product Name : ' + value['title'].toString());
//                 // print('Product Price:' + value['price'].toString());
//                 print('Product Code:' + value['productcode'].toString());
//                 // print('Product BarCode:' + value['barcode'].toString());
//                 // print('Product Image URL:' + value['imageurl'].toString());
//                 // print('Product Category:' + value['category'].toString());
//                 // print('Product Brand:' + value['brand'].toString());
//               }
//             });
//             print('Valid Product Count : ' + validProductCount.toString());
//             int uploadedProductCount = 0;
//             productSnapshotList.forEach((dynamic key, dynamic value) {
//               if (
//               value['title'] != null &&
//                   value['price'] != null &&
//                   value['productcode'] != null &&
//                   value['barcode'] != null &&
//                   value['imageurl'] != null &&
//                   value['category'] != null &&
//                   value['brand'] != null
//               ) {
//                 FirebaseFirestore.instance
//                     .collection('stores')
//                     .doc('KIRANAWALA_STORE_11')
//                     .collection('PRODUCTS')
//                     .doc(value['productcode'].toString())
//                     .set(<String, dynamic>{
//                   'name': value['title'].toString(),
//                   'price': num.parse(value['price'].toString()),
//                   'barcode': value['barcode'].toString(),
//                   'productcode': value['productcode'].toString(),
//                   'category': value['category'].toString(),
//                   'brand': value['brand'].toString(),
//                   'imageurl': value['imageurl'].toString()
//                 }).then((result) {
//                   print('SKU:' + value['productcode'].toString() + ' of Category: ' + value['category'].toString() + '. Sync Successful');
//                   uploadedProductCount = uploadedProductCount + 1;
//                   print('Uploaded Product Count: ' +
//                       uploadedProductCount.toString());
//                   if(uploadedProductCount == validProductCount)
//                     {
//                       print(_category + ': Prouduct list sync from Firebase to Firestore successful');
//                     }
//                 });
//               }
//             });
//           }
//         });
//         // });
//
//         // }
//       }
  }