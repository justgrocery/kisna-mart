import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:ansimart/home-page-list-view-search.dart';
import 'package:ansimart/inventory-cleaner.dart';
import 'package:ansimart/inventory-manager.dart';
import 'package:ansimart/point-of-sale/barcode-scanner.dart';
import 'package:ansimart/point-of-sale/pos-request-qty.dart';
import 'package:ansimart/product-update-request-barcode.dart';
import 'package:ansimart/request-no-sku-product-price.dart';
import 'package:ansimart/request-number.dart';
import 'package:ansimart/retrieve-and-show-stock-inward-for-date-standalone2.dart';
import 'package:ansimart/show-barcode-duplicates.dart';
import 'package:ansimart/show-carts-on-hold-2.dart';
import 'package:ansimart/pos-android-show-customers.dart';
import 'package:ansimart/show-customers.dart';
import 'package:ansimart/show-payment-modes-2.dart';
import 'package:ansimart/show-stock-inward-invoices.dart';
import 'package:ansimart/show-stock-outward-invoices-pos.dart';
import 'package:ansimart/stock-outward-between-dates.dart';
import 'package:ansimart/store-admin.dart';
import 'package:ansimart/store-selection.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:intl/intl.dart';
import 'package:validators/validators.dart';
import 'add-grn-step-1.dart';
import 'admin-home-page.dart';
import 'algolia-search-android.dart';
import 'confirm-cart-delete.dart';
import 'dart:io' show File, Platform;
import 'package:truncate/truncate.dart';

import 'main.dart';
import 'online-store-home.dart';

// import 'package:print_bluetooth_thermal/print_bluetooth_thermal.dart';
import 'package:esc_pos_utils_plus/esc_pos_utils_plus.dart';

String posId = 'POS_12';
String storeId = 'KIRANAWALA_STORE_11';

saveInvoiceDetailsToStockOutwardInvoiceByDateAsYYYYMMDD(dynamic invoiceDetails) {
  FirebaseDatabase
      .instance
      .ref()
      .child('stores')
      .child('KIRANAWALA_STORE_11')
      .child('stockOutwardInvoicesByDateAsYYYYMMDD')
      .child(invoiceDetails['invoiceDate'])
      .child(invoiceDetails['invoiceId'].toString())
      .update(invoiceDetails)
      .then((result) {
    print(
        'Stock Outward Invoice Updated Successfully to Node: stockOutwardInvoicesByDateAsYYYYMMD. Invoice Id: ' +
            invoiceDetails['invoiceId'].toString());
  });
}

saveInvoiceDetailsToStockOutwardInvoices(dynamic invoiceDetails) {
  FirebaseDatabase
      .instance
      .ref()
      .child('stores')
      .child('KIRANAWALA_STORE_11')
      .child('stockOutwardInvoices')
      .child(invoiceDetails['invoiceId'].toString())
      .update(invoiceDetails)
      .then((result) {
    print('Stock Outward Invoice saved Successfully to Node: stockOutwardInvoices. Invoice Id:' + invoiceDetails['invoiceId'].toString().toString());
  });
}

saveInvoiceDetailsTostockOutwardCreditInvoicesByDateAsYYYYMMDD(dynamic invoiceDetails) {
  FirebaseDatabase
      .instance
      .ref()
      .child('stores')
      .child('KIRANAWALA_STORE_11')
      .child('stockOutwardCreditInvoicesByDateAsYYYYMMDD')
      .child(invoiceDetails['invoiceDate'])
      .child(invoiceDetails['invoiceId'].toString())
      .update(invoiceDetails)
      .then((result) {
    print(
        'Stock Outward Invoice saved Successfully to stockOutwardCreditInvoicesByDateAsYYYYMMDD. Invoice Id: ' +
            invoiceDetails['invoiceId'].toString()
    );
  });
}

removeInvoiceDetailsFromStockOutwardCreditInvoicesByDateAsYYYYMMDD(dynamic invoiceDetails) {
  FirebaseDatabase
      .instance
      .ref()
      .child('stores')
      .child('KIRANAWALA_STORE_11')
      .child('stockOutwardCreditInvoicesByDateAsYYYYMMDD')
      .child(invoiceDetails['invoiceDate'])
      .child(invoiceDetails['invoiceId'].toString())
      .remove()
      .then((result) {
    print(
        'Stock Outward Invoice Removed Successfully From stockOutwardCreditInvoicesByDateAsYYYYMMDD. Invoice Id: ' +
            invoiceDetails['invoiceId'].toString()
    );
  });
}

saveInvoiceDetailsToStockOutwardInvoicesByCustomer(dynamic invoiceDetails) {
  FirebaseDatabase
      .instance
      .ref()
      .child('stores')
      .child('KIRANAWALA_STORE_11')
      .child('stockOutwardInvoicesByCustomer')
      .child(invoiceDetails['customerId'].toString())
      .child(invoiceDetails['invoiceId'].toString())
      .update(invoiceDetails)
      .then((result) {
    print('Stock Outward Invoice saved Successfully to Node: stockOutwardInvoicesByCustomer. Invoice Id: ' + invoiceDetails['invoiceId'].toString());

  });
}

class PointOfSaleAndroidUploadCustomerInvoice extends StatefulWidget {

  const PointOfSaleAndroidUploadCustomerInvoice({super.key});

  @override
  _PointOfSaleAndroidUploadCustomerInvoiceState createState() =>
      _PointOfSaleAndroidUploadCustomerInvoiceState();
}

class _PointOfSaleAndroidUploadCustomerInvoiceState extends State<PointOfSaleAndroidUploadCustomerInvoice> {
  _PointOfSaleAndroidUploadCustomerInvoiceState() : super();

  // final GlobalKey<ScaffoldState> _pointOfSale2StateKey = GlobalKey();
  // List<GlobalKey> salePositionListItemKeys = [];

  late AppBar appBar;

  // Map<String, dynamic> stockOutwardProductMap = {};
  // Map<String, Map<String, dynamic>> stockOutwardMapByDate = new Map<String,
  //     Map<String, dynamic>>();
  // Map<String, Map<String, dynamic>> stockOutwardAggregatesByDate = new Map<
  //     String,
  //     Map<String, dynamic>>();
  // Map<String, dynamic> stockOutwardInvoiceMap = {};

  // String invoiceId = '';
  // String invoiceDate = '';
  // String invoiceTime = '';
  // String customerMobileNumber = '';
  // String customerName = '';







  saveStockOutwardInvoiceToFirebase(invoiceDetails) {
    // print('saveStockOutwardInvoiceToFirebase:invoiceDetails:');
    // print(invoiceDetails);
    FirebaseDatabase
        .instance
        .ref()
        .child('stores')
        .child('KIRANAWALA_STORE_11')
        .child('stockOutwardInvoices')
        .child(posAndroidInvoiceId)
        .set(invoiceDetails)
        .then((result) {
      print(
          'Stock Outward Invoice saved Successfully. Invoice Id: ' +
              posAndroidInvoiceId);
    });

    FirebaseDatabase
        .instance
        .ref()
        .child('stores')
        .child('KIRANAWALA_STORE_11')
        .child('stockOutwardInvoicesByDateAsYYYYMMDD')
        .child(invoiceDetails['invoiceDate'])
        .child(posAndroidInvoiceId)
        .set(invoiceDetails)
        .then((result) {
      print(
          'Stock Outward Invoice saved Successfully. Invoice Id: ' + posAndroidInvoiceId);
      // playSaveToCartSoundFromCache();
      // saveCartToFirebase(cartProducts);
      // clearCart();
    });
  }

  saveStockOutwardInvoiceToCreditInvoiceList(invoiceDetails) {
    // print('saveStockOutwardInvoiceToFirebase:invoiceDetails:');
    // print(invoiceDetails);
    FirebaseDatabase
        .instance
        .ref()
        .child('stores')
        .child('KIRANAWALA_STORE_11')
        .child('stockOutwardCreditInvoices')
        .child(posAndroidInvoiceId)
        .set(invoiceDetails)
        .then((result) {
      print(
          'Stock Outward Invoice saved Successfully. Invoice Ifd: ' +
              posAndroidInvoiceId);
    });


    FirebaseDatabase
        .instance
        .ref()
        .child('stores')
        .child('KIRANAWALA_STORE_11')
        .child('stockOutwardCreditInvoicesByDateAsYYYYMMDD')
        .child(invoiceDetails['invoiceDate'])
        .child(posAndroidInvoiceId)
        .set(invoiceDetails)
        .then((result) {
      print(
          'Stock Outward Invoice saved Successfully. Invoice Id: ' + posAndroidInvoiceId);
      // playSaveToCartSoundFromCache();
      // saveCartToFirebase(cartProducts);
      // clearCart();
    });

    FirebaseDatabase
        .instance
        .ref()
        .child('stores')
        .child('KIRANAWALA_STORE_11')
        .child('stockOutwardInvoicesByCustomer')
        .child(posAndroidCustomerMobileNumber)
        .child(posAndroidInvoiceId)
        .set(invoiceDetails)
        .then((result) {
      print(
          'Stock Outward Invoice saved Successfully. Invoice Id: ' + posAndroidInvoiceId);
      // playSaveToCartSoundFromCache();
      // saveCartToFirebase(cartProducts);
      // clearCart();
    });
  }

  updateFirebaseWithProductStockOutward(POSAndroidCartProduct cartProduct)
  {
    FirebaseDatabase
        .instance
        .ref('stores/' + storeId.toUpperCase() +  '/stockPosition/' + cartProduct.productSKU.toString())
        .get().then((databaseSnapshot){
      // print(databaseSnapshot);
      double stockOutwardTillDate = double.parse(cartProduct.qtyInCart.toString());
      double stockInwardTillDate = 0;
      if(databaseSnapshot != null && databaseSnapshot.value != null)
      {
        Map<dynamic, dynamic> stockPositionSnapshot = databaseSnapshot.value as Map;
        if(stockPositionSnapshot['stockOutwardTillDate'] != null)
        {
          stockOutwardTillDate = stockOutwardTillDate + double.parse(stockPositionSnapshot['stockOutwardTillDate'].toString());
        }
        if(stockPositionSnapshot['stockInwardTillDate'] != null)
        {
          stockInwardTillDate = double.parse(stockPositionSnapshot['stockInwardTillDate'].toString());
        }
      }

      FirebaseDatabase
          .instance
          .ref('stores/' + storeId.toUpperCase() + '/stockPosition/' + cartProduct.productSKU.toString())
          .update(
          {
            'productBarCode': cartProduct.productBarCode,
            'productSKU': cartProduct.productSKU,
            'productName': cartProduct.productName,
            'productPrice': cartProduct.productPrice,
            'productImageURL': cartProduct.productImageURL,
            'productCategory': cartProduct.productCategory,
            'productBrand': cartProduct.productBrand,
            'stockOutwardTillDate':stockOutwardTillDate.toStringAsFixed(2),
            'stockInwardTillDate':stockInwardTillDate.toStringAsFixed(2),
            'recentStockOutwardDate':DateFormat('dd-MMM-yyyy').format(DateTime.now()),
            'recentStockOutwardTime':DateFormat('HH:mm:mm:SSS').format(DateTime.now()),
            'recentStockOutwardTimeStamp': DateFormat('dd-MMM-yyyy HH:mm:ss:SSS').format(DateTime.now()),
            'recentStockOutwardQty': double.parse(cartProduct.qtyInCart.toString()),
            'recentStockOutwardTimeAsMilliSecondsSinceEpoch':DateTime.now().millisecondsSinceEpoch,
          }).then((result){
        print('Stock Inward/Outward Till Date Updated Successfully!!');
      }).catchError((onError){
        // print('Stock Inward/Outward Till Date Could NOT be updated. Try Again Later!!');
      });
    });
  }

  saveSingleProductStockOutwardToFirebase(POSAndroidCartProduct _cartProduct) {
    // String firebaseNodeId = DateFormat('yyyyMMddHHmmssSSS').format(
    //     DateTime.now());
    String firebaseNodeId = _cartProduct.timeStamp.toString();
    String stockOutwardDate = DateFormat('yyyyMMdd').format(DateTime.now());
    updateFirebaseWithProductStockOutward(_cartProduct);

    FirebaseDatabase
        .instance
        .ref()
        .child('stores')
        .child('KIRANAWALA_STORE_11')
        .child('singleProductStockOutward')
        .child(posId+'_' + _cartProduct.timeStamp.toString())
        .set(
        {
          'productBarCode': _cartProduct.productBarCode,
          'productCode': _cartProduct.productSKU,
          'productName': _cartProduct.productName,
          'productPrice': _cartProduct.productPrice,
          'productImageURL': _cartProduct.productImageURL,
          'productBilledQty': _cartProduct.qtyInCart,
          'productBilledTerminal': posId.toUpperCase(),
          'productBilledStoreId': storeId.toUpperCase(),
          'paymentMode': 'CASH',
          'productBillAmount': _cartProduct.productPrice *
              _cartProduct.qtyInCart,
          'customerId': 'CUSTID_1',
          'stockOutwardMode': 'WALKIN',
          'stockOutwardTimeStamp': _cartProduct.timeStamp.toString(),
          'stockOutwardDate': stockOutwardDate,
          'invoiceId': posAndroidInvoiceId,
          'productCategory': _cartProduct.productCategory,
          'productBrand': _cartProduct.productBrand
        }).then((result) {
      print('Stock Outward saved Successfully for ' +
          _cartProduct.productName);
    });

    FirebaseDatabase
        .instance
        .ref()
        .child('stores')
        .child('KIRANAWALA_STORE_11')
        .child('singleProductStockOutwardByDateAsYYYYMMDD')
        .child(stockOutwardDate)
        .child(posId+'_' + _cartProduct.timeStamp.toString())
        .set(
        {
          'productBarCode': _cartProduct.productBarCode,
          'productCode': _cartProduct.productSKU,
          'productName': _cartProduct.productName,
          'productPrice': _cartProduct.productPrice,
          'productImageURL': _cartProduct.productImageURL,
          'productBilledQty': _cartProduct.qtyInCart,
          'productBilledTerminal': posId.toUpperCase(),
          'productBilledStoreId': storeId.toUpperCase(),
          'paymentMode': 'CASH',
          'productBillAmount': _cartProduct.productPrice *
              _cartProduct.qtyInCart,
          'customerId': 'CUSTID_1',
          'stockOutwardMode': 'WALKIN',
          'stockOutwardTimeStamp': _cartProduct.timeStamp.toString(),
          'stockOutwardDate': stockOutwardDate,
          'invoiceId': posAndroidInvoiceId,
          'productCategory': _cartProduct.productCategory,
          'productBrand': _cartProduct.productBrand
        }).then((result) {
      print('Stock Outward saved Successfully for ' +
          _cartProduct.productName);
    });
  }

  saveInvoiceDetailsToFirebase(dynamic invoiceDetails) {
    FirebaseDatabase
        .instance
        .ref()
        .child('storeTerminals')
        .child('POS_11') //hardcoded for printing bill receipt on angular-pos.
        .child('sales')
        .child(DateFormat('yyyy').format(DateTime.now()))
        .child(DateFormat('MM').format(DateTime.now()))
        .child(DateFormat('dd').format(DateTime.now()))
        .child('bills')
        .child(posAndroidInvoiceId)
        .set(invoiceDetails)
        .then((result) {
      print('Invoice saved Successfully. Invoice Id:' + posAndroidInvoiceId);
    });
  }

  addToInventoryWatchList(CartProduct cartProduct){
    FirebaseDatabase
        .instance
        .ref()
        .child('Stores/KisnaMart/Inventory/ProductBasicDetails')
        .child(cartProduct.productSKU.toString())
        .set(<String, dynamic>{
            'BarCode': cartProduct.productBarCode.toString(),
            'SKU': int.parse(cartProduct.productSKU.toString()),
            'Name': cartProduct.productName.toUpperCase(),
            'Price': num.parse(cartProduct.productPrice.toString()),
            'Category': cartProduct.productCategory.toString()
                .toUpperCase(),
            'Brand': cartProduct.productBrand.toUpperCase(),
            'ImageURL': cartProduct.productImageURL,
            'Availability': 'IN-STOCK'
    }).then((value)
     {
          if(kDebugMode)
            {
              print('Added to Inventory Watchlist Successfully. SKU : ' + cartProduct.productSKU.toString());
            }
    });
  }

  saveCartToFirebase() {
    posAndroidBilledProducts = [];
    for (POSAndroidCartProduct _cartProduct in posAndroidBillDetails['cartProducts']) {
      // print(_cartProduct);
      saveSingleProductStockOutwardToFirebase(_cartProduct);
      // addToInventoryWatchList(_cartProduct);
      posAndroidBilledProducts.add(
          {
            'productBarCode': _cartProduct.productBarCode,
            'productCode': _cartProduct.productSKU,
            'productName': _cartProduct.productName,
            'productPrice': _cartProduct.productPrice.toStringAsFixed(2),
            'productImageURL': _cartProduct.productImageURL,
            'productBilledQty': _cartProduct.qtyInCart.toStringAsFixed(2),
            'productBrand': _cartProduct.productBrand,
            'productCategory': _cartProduct.productCategory,
            'productBilledTerminal': posId.toUpperCase(),
            'productBilledStoreId': storeId.toUpperCase(),
            'paymentMode': posAndroidBillDetails['paymentMode'],
            'productBillAmount': (_cartProduct.productPrice *
                _cartProduct.qtyInCart).toStringAsFixed(2),
            'customerId': posAndroidBillDetails['customerMobileNumber'],
            'saleMode': 'WALKIN',
            'saleTimeStamp': DateFormat('yyyyMMddHHmmssSSS').format(
                DateTime.now()),
            'invoiceId': posAndroidBillDetails['invoiceId'],
            'productDiscount': '0.0',
          });
    }
    // print(billedProducts);

    dynamic stockOutwardInvoiceDetails = {
      'invoiceId': posAndroidBillDetails['invoiceId'],
      'customerId': posAndroidBillDetails['customerMobileNumber'],
      'paymentMode': posAndroidBillDetails['paymentMode'],
      'paymentStatus': posAndroidBillDetails['paymentStatus'],
      'paymentDetails':{},
      'invoiceDate': DateFormat('yyyyMMdd').format(DateTime.now()),
      'billedProducts': posAndroidBillDetails['cartProducts'],
      'productCount': posAndroidBillDetails['cartProductCount'],
      'productBilledQty': posAndroidBillDetails,
      'stockOutwardValue': posAndroidCartTotal,
      'invoiceTime': DateFormat('HH:mm:ss:SSS').format(DateTime.now()),
      'invoiceTimeStamp': DateFormat('yyyyMMddHHmmssSSS').format(DateTime.now()),
      'milliSecondsSinceEpoch':DateTime.now().millisecondsSinceEpoch,
      'posId':posId.toUpperCase(),
      'storeId':storeId.toUpperCase()
    };

    saveStockOutwardInvoiceToFirebase(stockOutwardInvoiceDetails);
    if(posAndroidSelectedPaymentMode == 'CREDIT')
    {
      saveStockOutwardInvoiceToCreditInvoiceList(stockOutwardInvoiceDetails);

      print('Calling showBilledProducts:saveInvoiceDetailsToStockOutwardInvoicesByCustomer()');
      saveInvoiceDetailsToStockOutwardInvoicesByCustomer(stockOutwardInvoiceDetails);

      print('Calling ShowBilledProducts:saveInvoiceDetailsTostockOutwardCreditInvoicesByDateAsYYYYMMDD(invoiceDetails)');
      saveInvoiceDetailsTostockOutwardCreditInvoicesByDateAsYYYYMMDD(stockOutwardInvoiceDetails);
    }


    dynamic invoiceDetailsForAngularPOS = {
      'billAmount': posAndroidCartTotal.toStringAsFixed(2),
      'billDate': DateFormat('ddMMyyyy').format(DateTime.now()),
      'billID': posAndroidInvoiceId,
      'billTime': DateFormat('HHmmss').format(DateTime.now()),
      'billedProducts': posAndroidBilledProducts,
      'cardType': 'NA',
      'cashier': 'NA',
      'cashierMobileNumber': 'NA',
      'cusotmerDetails': {},
      'discount': 0,
      'itemCount': posAndroidCartItemQty.toStringAsFixed(2),
      'paymentMode': 'CASH',
      'posID': posId,
      'productCount': posAndroidCartProductCount.toStringAsFixed(0),
      'storeID': storeId.toUpperCase(),
    };
    // print(invoiceDetailsForAngularPOS);
    saveInvoiceDetailsToFirebase(invoiceDetailsForAngularPOS);

    // clearCart();
  }

saveCartToCreditInvoiceList(List<POSAndroidCartProduct> _cartProducts) {
    // playSaveToCartSoundFromCache(); 28052025
    // print(_cartProducts);
    posAndroidBilledProducts = [];
    // String invoiceId =  posId.toUpperCase() + '_' +
    //     DateFormat('ddMMyyyy').format(DateTime.now()) + '_' +
    //     DateFormat('HHmmss').format(DateTime.now());
    // print(invoiceId);

    for (POSAndroidCartProduct _cartProduct in _cartProducts) {
      // print(_cartProduct);
      saveSingleProductStockOutwardToFirebase(_cartProduct);
      posAndroidBilledProducts.add(
          {
            'productBarCode': _cartProduct.productBarCode,
            'productCode': _cartProduct.productSKU,
            'productName': _cartProduct.productName,
            'productPrice': _cartProduct.productPrice.toStringAsFixed(2),
            'productImageURL': _cartProduct.productImageURL,
            'productBilledQty': _cartProduct.qtyInCart.toStringAsFixed(2),
            'productBrand': _cartProduct.productBrand,
            'productCategory': _cartProduct.productCategory,
            'productBilledTerminal': posId.toUpperCase(),
            'productBilledStoreId': storeId.toUpperCase(),
            'paymentMode': posAndroidPaymentModeList[posAndroidSelectedPaymentModeIndex],
            'productBillAmount': (_cartProduct.productPrice *
                _cartProduct.qtyInCart).toStringAsFixed(2),
            'customerId': posAndroidCustomerMobileNumber,
            'saleMode': 'WALKIN',
            'saleTimeStamp': DateFormat('yyyyMMddHHmmssSSS').format(
                DateTime.now()),
            'invoiceId': posAndroidInvoiceId,
            'productDiscount': '0.0',
          });
    }
    // print(billedProducts);

    dynamic stockOutwardInvoiceDetails = {
      'invoiceId': posAndroidInvoiceId,
      'customerId': posAndroidCustomerMobileNumber,
      'paymentMode': posAndroidSelectedPaymentMode,
      'paymentStatus': posAndroidPaymentStatus,
      'invoiceDate': DateFormat('yyyyMMdd').format(DateTime.now()),
      'billedProducts': posAndroidBilledProducts,
      'productCount': posAndroidCartProductCount,
      'productBilledQty': posAndroidCartItemQty,
      'stockOutwardValue': posAndroidCartTotal,
      'invoiceTime': DateFormat('HH:mm:ss:SSS').format(DateTime.now()),
      'invoiceTimeStamp': DateFormat('yyyyMMddHHmmssSSS').format(DateTime.now()),
      'milliSecondsSinceEpoch':DateTime.now().millisecondsSinceEpoch,
      'posId':posId.toUpperCase(),
      'storeId':storeId.toUpperCase()
    };

    // print(stockOutwardInvoiceDetails);
    saveStockOutwardInvoiceToFirebase(stockOutwardInvoiceDetails);

    dynamic invoiceDetailsForAngularPOS = {
      'billAmount': posAndroidCartTotal.toStringAsFixed(2),
      'billDate': DateFormat('yyyyMMdd').format(DateTime.now()),
      'billID': posAndroidInvoiceId,
      'billTime': DateFormat('HHmmss').format(DateTime.now()),
      'billedProducts': posAndroidBilledProducts,
      'cardType': 'NA',
      'cashier': 'NA',
      'cashierMobileNumber': 'NA',
      'cusotmerDetails': {},
      'discount': 0,
      'itemCount': posAndroidCartItemQty.toStringAsFixed(2),
      'paymentMode': 'CASH',
      'posID': posId,
      'productCount': posAndroidCartProductCount.toStringAsFixed(0),
      'storeID': storeId.toUpperCase(),
    };
    // print(invoiceDetailsForAngularPOS);
    saveInvoiceDetailsToFirebase(invoiceDetailsForAngularPOS);
    // clearCart();
  }

  @pragma('vm:entry-point')
  playRemoveFromCartSoundFromCache() async {
    final audioPlayer = AudioPlayer();
    audioPlayer.play(AssetSource('sounds/button-4.mp3'));
  }

  @pragma('vm:entry-point')
  playSaveToCartSoundFromCache() async {
    final audioPlayer = AudioPlayer();
    audioPlayer.play(AssetSource('sounds/button-8.mp3'));
  }

  @pragma('vm:entry-point')
  playAddToCartSoundFromCache() async {
    final audioPlayer = AudioPlayer();
    audioPlayer.play(AssetSource('sounds/button-14.mp3'));
  }

  @pragma('vm:entry-point')
  playUpdateCartItemSoundFromCache() async {
    final audioPlayer = AudioPlayer();
    audioPlayer.play(AssetSource('sounds/button-10.m'
        'p3'));
  }

  @pragma('vm:entry-point')
  playWarningSoundFromCache() async {
    final audioPlayer = AudioPlayer();
    audioPlayer.play(AssetSource('sounds/beep-02.mp3'));
  }

  @override
    void initState()  {
    super.initState();
    print(posAndroidBillDetails);
    print(posAndroidBillDetails['cartProducts']);
    // saveCartToFirebase();
    // print('PointOfSaleAndroidUploadCustomerInvoice:posAndroidCartProductList: (See Below)');
    // for (POSAndroidCartProduct _cartProduct in posAndroidCartProductList) {
    //   print(_cartProduct.productName);
    // }
  }

  @override
  void dispose() {
    super.dispose();
  }

  playSoundFromCache() async {
    final audioPlayer = AudioPlayer();
    audioPlayer.play(AssetSource('sounds/button-14.mp3'));
  }

  @override
   Widget build(BuildContext context) {

    appBar = AppBar(
      automaticallyImplyLeading: false,
      centerTitle: true,
      title: Container(
        margin: const EdgeInsets.all(2.0),
        decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: const BorderRadius.all(Radius.circular(10.0)),
            border: Border.all(color: Colors.red)),
        child: Text(
            'SAVING CART...',
          style: const TextStyle(
            fontFamily: 'Montserrat',
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 30.0,
          ),
        ),
      ),
    );
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);

      return WillPopScope(
        onWillPop: () async {
          return false;
        },
        child: Scaffold(
          // key: _pointOfSale2StateKey,
          appBar: appBar,
          body:
          Builder(
            builder: (context) {
               return SingleChildScrollView(
                   child:
                 Column(
                   children: [
                     Text('UPLOADING INVOICE.....'),
              ])
               );
            },
          ),
        ),
      );
    }
  }
