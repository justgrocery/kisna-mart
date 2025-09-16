import 'package:ansimart/point-of-sale/pos-request-qty.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:ansimart/main.dart';
import 'package:intl/intl.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';
import 'package:validators/validators.dart';

import '../admin-home-page.dart';
import '../algolia-search-android.dart';
import '../inventory-manager.dart';
import '../request-number.dart';
import '../show-barcode-duplicates.dart';
import '../show-carts-on-hold-2.dart';
import '../pos-android-show-customers.dart';
import '../show-customers-and-retrieve-invoices.dart';
import '../show-customers.dart';
import '../show-payment-modes-2.dart';
import '../show-stock-outward-invoices-pos.dart';

class POSAndroid extends StatefulWidget {
  const POSAndroid({super.key});

  @override
  _POSAndroidState createState() => _POSAndroidState();
}

class _POSAndroidState extends State<POSAndroid> {
  String inputValue = '';
  TextEditingController qtyTextController =  TextEditingController();
  FocusNode qtyInputFocusNode = new FocusNode();

  final ItemScrollController cartProductListItemScrollController = ItemScrollController();
  final ScrollOffsetController cartProductListScrollOffsetController = ScrollOffsetController();
  final ItemPositionsListener cartProductListItemPositionsListener = ItemPositionsListener.create();

  FocusNode cartProductListFocusNode = FocusNode();

  String posId = 'POS_12';
  String storeId = 'KIRANAWALA_STORE_11';
  bool creditCustomerDetailsAvailable = false;

  int selectedPaymentModeIndex = 0;
  String selectedPaymentMode = 'CASH';
  String paymentStatus = 'PAID';

  saveCartToFirebase() {
    posAndroidBilledProducts = [];
    for (POSAndroidCartProduct _cartProduct in posAndroidBillDetails['cartProducts']) {
      // print(_cartProduct);
      // saveSingleProductStockOutwardToFirebase(_cartProduct);
      // addToInventoryWatchList(_cartProduct);
      print(_cartProduct.productBarCode);

      if( posAndroidNoSKUBarCodeList.contains(_cartProduct.productBarCode))
        {

          print('BarCode Missing Entry (NO SKU). Missing BarCode is' + _cartProduct.productBarCode);
          print(_cartProduct.productBarCode);
          print('Adding BarCode to Database:' + _cartProduct.productBarCode);
          print('BarCode:' + _cartProduct.productBarCode);
          print('SKU:' + _cartProduct.productSKU);

          FirebaseDatabase.instance
              .ref()
              .child('stores')
              .child('KIRANAWALA_STORE_11')
              .child('products')
              .child(_cartProduct.productSKU.toString())
              .update(<String, dynamic>
          {
            'barcode': _cartProduct.productBarCode,
            'productcode': _cartProduct.productSKU,
            'title': _cartProduct.productName.toUpperCase(),
            'price': _cartProduct.productPrice.toStringAsFixed(2),
            'category': _cartProduct.productCategory,
            'brand': _cartProduct.productBrand,
            'imageurl': _cartProduct.productImageURL,
            'stockposition': 0,
            'productStatus': 'ACTIVE',
            'creationTimeStamp': DateFormat('dd-MMM-yyyy HHmmss')
                .format(
                DateTime.now())
                .toString(),
            'parentStore': 'KIRANAWALA_STORE_11',
            'milliSecondsSinceEpoch': DateTime
                .now()
                .millisecondsSinceEpoch / 1000
          }).then((value) {
            if (kDebugMode) {
              print('Product Added Successfully.');
              print('BarCode:' + _cartProduct.productBarCode);
              print('SKU:' + _cartProduct.productSKU);
            }
          });
        }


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

    dynamic stockOutwardInvoiceDetails = {
      'invoiceId': posAndroidBillDetails['invoiceId'],
      'customerId': posAndroidBillDetails['customerMobileNumber'],
      'paymentMode': posAndroidBillDetails['paymentMode'],
      'paymentStatus': posAndroidBillDetails['paymentStatus'],
      'paymentDetails':{},
      'invoiceDate': DateFormat('yyyyMMdd').format(DateTime.now()),
      'billedProducts': posAndroidBilledProducts,
      'productCount': posAndroidBillDetails['cartProductCount'],
      'productBilledQty': posAndroidBillDetails['cartItemQty'],
      'stockOutwardValue': posAndroidBillDetails['cartTotal'],
      'invoiceTime':DateFormat('HH:mm:ss:SSS').format(DateTime.now()),
      'invoiceTimeStamp': DateFormat('yyyyMMddHHmmssSSS').format(DateTime.now()),
      'milliSecondsSinceEpoch':DateTime.now().millisecondsSinceEpoch,
      'posId':posId.toUpperCase(),
      'storeId':storeId.toUpperCase()
    };

    FirebaseDatabase
        .instance
        .ref()
        .child('stores')
        .child('KIRANAWALA_STORE_11')
        .child('stockOutwardInvoicesByDateAsYYYYMMDD')
        .child(stockOutwardInvoiceDetails['invoiceDate'])
        .child(posAndroidInvoiceId)
        .set(stockOutwardInvoiceDetails)
        .then((result) {
      print(
          'Stock Outward Invoice saved Successfully. Invoice Id: ' + posAndroidBillDetails['invoiceId']);

      if(posAndroidSelectedPaymentMode == 'CREDIT') {
        FirebaseDatabase
            .instance
            .ref()
            .child('stores')
            .child('KIRANAWALA_STORE_11')
            .child('stockOutwardInvoicesByCustomer')
            .child(posAndroidCustomerMobileNumber)
            .child(posAndroidInvoiceId)
            .set(stockOutwardInvoiceDetails)
            .then((result) {
          print(
              'Credit Invoice saved To Customer Profile Successfully. Customer Id: ' +
                  posAndroidCustomerMobileNumber + 'Invoice Id: ' +
                  posAndroidInvoiceId);
          clearCart();
        });
      }
      else
      {
        clearCart();
      }

    });

    // saveStockOutwardInvoiceToFirebase(stockOutwardInvoiceDetails);
    // if(posAndroidSelectedPaymentMode == 'CREDIT')
    // {
    //   // saveStockOutwardInvoiceToCreditInvoiceList(stockOutwardInvoiceDetails);
    //
    //   print('Calling showBilledProducts:saveInvoiceDetailsToStockOutwardInvoicesByCustomer()');
    //   saveInvoiceDetailsToStockOutwardInvoicesByCustomer(stockOutwardInvoiceDetails);
    //
    //   print('Calling ShowBilledProducts:saveInvoiceDetailsTostockOutwardCreditInvoicesByDateAsYYYYMMDD(invoiceDetails)');
    //   saveInvoiceDetailsTostockOutwardCreditInvoicesByDateAsYYYYMMDD(stockOutwardInvoiceDetails);
    // }

    //
    // dynamic invoiceDetailsForAngularPOS = {
    //   'billAmount': posAndroidBillDetails['cartTotal'].toStringAsFixed(2),
    //   'billDate': DateFormat('ddMMyyyy').format(DateTime.now()),
    //   'billID': posAndroidBillDetails['invoiceId'],
    //   'billTime': DateFormat('HHmmss').format(DateTime.now()),
    //   'billedProducts': posAndroidBilledProducts,
    //   'cardType': 'NA',
    //   'cashier': 'NA',
    //   'cashierMobileNumber': 'NA',
    //   'cusotmerDetails': {},
    //   'discount': 0,
    //   'itemCount': posAndroidBillDetails['cartItemQty'].toStringAsFixed(2),
    //   'paymentMode': 'CASH',
    //   'posID': posId,
    //   'productCount': posAndroidBillDetails['cartProductCount'].toStringAsFixed(0),
    //   'storeID': storeId.toUpperCase(),
    // };
    // print(invoiceDetailsForAngularPOS);
    // saveInvoiceDetailsToFirebase(invoiceDetailsForAngularPOS);

    // clearCart();
  }


  clearCart() {
    // FirebaseDatabase
    //     .instance
    //     .ref()
    //     .child('stores')
    //     .child('KIRANAWALA_STORE_11')
    //     .child('currentInvoice')
    //     .remove()
    //     .then((result) {
    //   print(
    //       'Current Invoice cleared Successfully.');
    // });

    posAndroidCartProductList.clear();
    posAndroidCartProductMap = {};
    posAndroidCartProductCount = 0;
    posAndroidCartItemQty = 0;
    posAndroidCartTotal = 0;

    productBarCodeInput = '';
    qtyTextController.clear();

    creditCustomerDetailsAvailable = false;
    posAndroidCustomerMobileNumber = '1234567890';

    // playSoundFromCache();
    setState(() {
      processingCart = false;
      processingCartUpdate = false;
      FocusScope.of(context).requestFocus(qtyInputFocusNode);
    });
  }

  void getProductDetailsFromFirebase() {
    print('getProductDetailsFromFirebase() -> SearchingBarCode: ' +
        searchingBarCode.toString());
    if (!searchingBarCode) {
      setState(() {
        searchingBarCode = true;
        stockPositionBarCodeSearchResultsList = <stockPositionProductDetails>[];
        stockPositionBarCodeSearchResultsMap =
        <int, stockPositionProductDetails>{};
      });

      print('getProductDetailsFromFirebase:productBarCodeInput' +
          productBarCodeInput);

      FirebaseDatabase.instance
          .ref()
          .child('stores')
          .child('KIRANAWALA_STORE_11')
          .child('products')
          .orderByChild('barcode')
          .equalTo(productBarCodeInput.toLowerCase())
          .once()
          .then((databaseEvent) {
        if (databaseEvent.snapshot.value != null) {
//        barCodeSearchResults = new List<ProductBasicDetails>();
//        barCodeSearchResultsMap = new Map<int, ProductBasicDetails>();
          Map<dynamic, dynamic> productSnapshotList =
          databaseEvent.snapshot.value as Map;
          productSnapshotList.forEach((dynamic key, dynamic value) {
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

            stockPositionBarCodeSearchResultsMap[int.parse(key)] =
                stockPositionProductDetails
                  (
                    value['title'],
                    num.parse(value['price'].toString()),
                    int.parse(value['productcode'].toString()),
                    value['barcode'].toString(),
                    value['imageurl'],
                    value['category'],
                    value['brand'],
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
                    'N/A',
                    'N/A'
                );

            barCodeToProductDetailsMap2[value['barcode'].toString()] =
                stockPositionProductDetails
                  (
                  value['title'],
                  num.parse(value['price'].toString()),
                  int.parse(value['productcode'].toString()),
                  value['barcode'].toString(),
                  value['imageurl'],
                  value['category'],
                  value['brand'],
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
                  'N/A',
                  'N/A',
                );
            // if (kDebugMode) {
            //   print(barCodeSearchResultsMap);
            // }
            // if (kDebugMode) {
            //   print(barCodeSearchResultsMap.length);
            // }
          });

          stockPositionBarCodeSearchResultsMap.forEach((key, value) {
            stockPositionBarCodeSearchResultsList.add(value);
          });

          print('getProductDetailsFromFirebase -> Search Result List Size ->' +
              stockPositionBarCodeSearchResultsMap.length.toString());
          // setState(() {
          //   retrievingProductDetails = false;
          // });

          if (stockPositionBarCodeSearchResultsMap.isEmpty) {
            if (kDebugMode) {
              print('Barcode Search returned no results!!' + productBarCodeInput);
            }
            playWarningSoundFromCache();
            // requestNumberMessage = 'PRICE';
            selectedCartProductName = productBarCodeInput;


            Navigator.of(context).push<dynamic>(
                MaterialPageRoute(
                    builder: (BuildContext context) {
                      return POSRequestQty();
                    })).then((inputPrice) {
              if (inputPrice != null)
              {
                // print('Returned Price:' + inputPrice.toString());
                if (double.parse(inputPrice.toString()) > 0) {
                  String timeStamp = DateFormat(
                      'yyyymmddHHmmssSSS').format(
                      DateTime.now().add(const Duration(days: 0)));

                  posAndroidNoSKUBarCodeMap[int.parse(timeStamp)] = productBarCodeInput;
                  posAndroidNoSKUBarCodeList = [];
                  posAndroidNoSKUBarCodeMap.forEach((key, value){
                    posAndroidNoSKUBarCodeList.add(value);
                  });

                  double noBarCodePOSProductPrice = double.parse(
                      inputPrice.toString());
                  String noBarCodePOSProductCode = timeStamp;
                  String noBarCodePOSProductBarCode = productBarCodeInput;
                  String noBarCodePOSProductName = productBarCodeInput;
                  String noBarCodePOSProductCategory = 'NOCATEGORY';
                  String noBarCodePOSProductBrand = 'NOBRAND';
                  String noBarCodePOSProductProductImageURL = 'https://firebasestorage.googleapis.com/v0/b/oshop-21421.appspot.com/o/organization%2Fkiranawala.jpg?alt=media&token=07614d66-6dbc-4e09-a2c5-7db7bf4efdad';

                  POSAndroidCartProduct cartProduct;
                  {
                    posAndroidCartProductCount =posAndroidCartProductCount + 1;
                    posAndroidCartItemQty =posAndroidCartItemQty + 1;
                    cartProduct = POSAndroidCartProduct(
                        noBarCodePOSProductName,
                        noBarCodePOSProductCode,
                        noBarCodePOSProductBarCode,
                        noBarCodePOSProductPrice,
                        noBarCodePOSProductProductImageURL,
                        1,
                        int.parse(
                            DateFormat('yyyyMMddHHmmssSSS').format(
                                DateTime.now())),
                        noBarCodePOSProductCategory,
                        noBarCodePOSProductBrand
                    );
                    posAndroidCartTotal =
                        posAndroidCartTotal + cartProduct.productPrice * 1;
                    posAndroidCartProductMap[noBarCodePOSProductCode] =
                        cartProduct;
                  }
                  posAndroidCartProductList.clear();
                  for (int i = 0; i < posAndroidCartProductMap.length; i++) {
                    posAndroidCartProductList.add(
                        posAndroidCartProductMap.values.elementAt(i));
                  }
                  posAndroidCartProductList.sort((dynamic a, dynamic b) {
                    return a.timeStamp.compareTo(b.timeStamp);
                  });
                  // Navigator.of(context).pop();
                  playUpdateCartItemSoundFromCache();
                  // saveCartToLiveNode();
                  setState(() {
                    searchingBarCode = false;
                    stockPositionBarCodeSearchResultsMap = {};
                    stockPositionBarCodeSearchResultsList = [];
                    productBarCodeInput = '';
                    qtyTextController.clear();
                    FocusScope.of(context).requestFocus(
                        qtyInputFocusNode);

                    // if (posAndroidCartProductList.length > 1) {
                    //   scrollToCartProductListViewItem(0);
                    // }

                    highlightedCartProductListViewItemIndex = 0;

                    if (posAndroidCartProductList.length > 0) {
                      scrollToCartProductListViewItem(
                          highlightedCartProductListViewItemIndex);
                    }
                  });
                  // scrollToCartProductListViewItem(
                  //     highlightedCartProductListViewItemIndex);
                  FocusScope.of(context).requestFocus(
                      qtyInputFocusNode);
                }
                else {
                  // playRemoveFromCartSoundFromCache();
                  playUpdateCartItemSoundFromCache();
                  FocusScope.of(context).requestFocus(
                      qtyInputFocusNode);
                }
              }
              else {
                productBarCodeInput = '';
                qtyTextController.clear();

                playUpdateCartItemSoundFromCache();
                FocusScope.of(context).requestFocus(
                    qtyInputFocusNode);
              }

              setState(() {
                searchingBarCode = false;
              });
            });
          }
          else if (stockPositionBarCodeSearchResultsMap.length == 1) {
            stockPositionBarCodeSearchResultsMap.forEach((key, value) {
              // if (kDebugMode) {
              //   print(value.productCategory);
              // }
              productSearchResult2 = value;

              if (value.productCategory == 'NON-LEAFY VEG' ||
                  value.productCategory == 'LOOSE GROCERY' ||
                  value.productCategory == 'LOOSE KIRANA' ||
                  value.productCategory == 'LEAFY VEG') {
                // if (kDebugMode) {
                //   print('Requesting Product Quantity');
                // }
                selectedCartProductName = value.productName;
                selectedCartProductImage = value.productImageURL;
                selectedCartProductPrice = value.productPrice.toDouble();
                selectedCartProductQty = 1.0;
                playWarningSoundFromCache();
                Navigator.of(context).push<dynamic>(
                    MaterialPageRoute(builder: (BuildContext context) {
                      return POSRequestQty();
                    })).then((inputQty) {
                  print('Returned Qty:' + inputQty.toString());
                  if (inputQty == null) {
                    // playSoundFromCache();
                    setState(() {
                      searchingBarCode = false;
                      stockPositionBarCodeSearchResultsMap = {};
                      stockPositionBarCodeSearchResultsList = [];
                      productBarCodeInput = '';
                      qtyTextController.clear();
                      FocusScope.of(context).requestFocus(
                          qtyInputFocusNode);

                      if (posAndroidCartProductList.length > 1) {
                        highlightedCartProductListViewItemIndex =
                        0;
                        scrollToCartProductListViewItem(
                            highlightedCartProductListViewItemIndex);
                      }
                      // itemScrollController.scrollTo(index:highlightedListViewItemIndex, duration: Duration(seconds: 1));
                    });
                  }
                  else if (double.parse(inputQty.toString()) > 0) {
                    requiredQty =
                        double.parse(inputQty.toString());
                    POSAndroidCartProduct cartProduct;
                    if (posAndroidCartProductMap.containsKey(
                        value.productSKU.toString())) {
                      cartProduct =
                      posAndroidCartProductMap[value.productSKU
                          .toString()]!;
                      cartProduct.qtyInCart =
                          cartProduct.qtyInCart + requiredQty;
                      posAndroidCartItemQty =posAndroidCartItemQty + requiredQty;
                      cartProduct.timeStamp = int.parse(
                          DateFormat('yyyyMMddHHmmssSSS').format(
                              DateTime.now()));
                      posAndroidCartTotal =posAndroidCartTotal +
                          (cartProduct.productPrice * requiredQty);
                      posAndroidCartProductMap[value.productSKU
                          .toString()] = cartProduct;
                    }
                    else {
                      posAndroidCartProductCount =posAndroidCartProductCount + 1;
                      posAndroidCartItemQty =posAndroidCartItemQty + requiredQty;
                      cartProduct = POSAndroidCartProduct(
                          stockPositionBarCodeSearchResultsMap[value
                              .productSKU]!.productName
                              .toString(),
                          stockPositionBarCodeSearchResultsMap[value
                              .productSKU]!.productSKU
                              .toString(),
                          stockPositionBarCodeSearchResultsMap[value
                              .productSKU]!.productBarCode
                              .toString(),
                          stockPositionBarCodeSearchResultsMap[value
                              .productSKU]!.productPrice,
                          stockPositionBarCodeSearchResultsMap[value
                              .productSKU]!.productImageURL,
                          requiredQty,
                          int.parse(DateFormat('yyyyMMddHHmmssSSS').format(
                              DateTime.now())),
                          stockPositionBarCodeSearchResultsMap[value.productSKU]!
                              .productCategory,
                          stockPositionBarCodeSearchResultsMap[value.productSKU]!
                              .productBrand
                      );
                      posAndroidCartTotal =posAndroidCartTotal +
                          cartProduct.productPrice *
                              requiredQty;
                      posAndroidCartProductMap[value.productSKU
                          .toString()] = cartProduct;
                    }
                    posAndroidCartProductList.clear();
                    for (int i = 0; i <
                        posAndroidCartProductMap.length; i++) {
                      posAndroidCartProductList.add(
                          posAndroidCartProductMap.values.elementAt(i));
                    }
                    posAndroidCartProductList.sort((dynamic a, dynamic b) {
                      return a.timeStamp.compareTo(b.timeStamp);
                    });
                    playUpdateCartItemSoundFromCache();
                    // saveCartToLiveNode();
                    setState(() {
                      searchingBarCode = false;
                      stockPositionBarCodeSearchResultsMap = {};
                      stockPositionBarCodeSearchResultsList = [];
                      productBarCodeInput = '';
                      qtyTextController.clear();
                      FocusScope.of(context).requestFocus(
                          qtyInputFocusNode);
                      if (posAndroidCartProductList.length > 1) {
                        scrollToCartProductListViewItem(0);
                      }
                    });
                  }
                  else {
                    // playSoundFromCache();
                    // saveCartToLiveNode();
                    setState(() {
                      searchingBarCode = false;
                      stockPositionBarCodeSearchResultsMap = {};
                      stockPositionBarCodeSearchResultsList = [];
                      productBarCodeInput = '';
                      qtyTextController.clear();
                      FocusScope.of(context).requestFocus(
                          qtyInputFocusNode);
                      if (posAndroidCartProductList.length > 1) {
                        highlightedCartProductListViewItemIndex = 0;
                        scrollToCartProductListViewItem(
                            highlightedCartProductListViewItemIndex);
                      }
                    });
                  }
                });
              }
              else {
                requiredQty = 1;
                POSAndroidCartProduct cartProduct;
                if (posAndroidCartProductMap.containsKey(value.productSKU.toString())) {
                  cartProduct = posAndroidCartProductMap[value.productSKU.toString()]!;
                  cartProduct.qtyInCart = cartProduct.qtyInCart + 1;
                  cartProduct.timeStamp = int.parse(
                      DateFormat('yyyyMMddHHmmssSSS').format(DateTime.now()));
                  posAndroidCartItemQty =posAndroidCartItemQty + requiredQty;
                  posAndroidCartTotal =
                      posAndroidCartTotal + cartProduct.productPrice * requiredQty;
                  posAndroidCartProductMap[value.productSKU.toString()] = cartProduct;
                  playAddToCartSoundFromCache();
                }
                else {
                  posAndroidCartProductCount =posAndroidCartProductCount + 1;
                  posAndroidCartItemQty =posAndroidCartItemQty + requiredQty;
                  cartProduct = POSAndroidCartProduct(
                      stockPositionBarCodeSearchResultsMap[value.productSKU]!
                          .productName
                          .toString(),
                      stockPositionBarCodeSearchResultsMap[value.productSKU]!
                          .productSKU
                          .toString(),
                      stockPositionBarCodeSearchResultsMap[value.productSKU]!
                          .productBarCode
                          .toString(),
                      stockPositionBarCodeSearchResultsMap[value.productSKU]!
                          .productPrice,
                      stockPositionBarCodeSearchResultsMap[value.productSKU]!
                          .productImageURL,
                      requiredQty,
                      int.parse(DateFormat('yyyyMMddHHmmssSSS')
                          .format(DateTime.now())),
                      stockPositionBarCodeSearchResultsMap[value.productSKU]!
                          .productCategory,
                      stockPositionBarCodeSearchResultsMap[value.productSKU]!
                          .productBrand
                  );
                  posAndroidCartTotal =
                      posAndroidCartTotal + cartProduct.productPrice * requiredQty;
                  posAndroidCartProductMap[value.productSKU.toString()] = cartProduct;
                  playAddToCartSoundFromCache();
                }

                posAndroidCartProductList.clear();

                for (int i = 0; i < posAndroidCartProductMap.length; i++) {
                  posAndroidCartProductList.add(posAndroidCartProductMap.values.elementAt(i));
                }
                posAndroidCartProductList.sort((dynamic a, dynamic b) {
                  return a.timeStamp.compareTo(b.timeStamp);
                });

                // saveCartToLiveNode();
                setState(() {
                  searchingBarCode = false;
                  stockPositionBarCodeSearchResultsMap = {};
                  stockPositionBarCodeSearchResultsList = [];
                  productBarCodeInput = '';
                  qtyTextController
                      .clear();
                  FocusScope.of(context).requestFocus(
                      qtyInputFocusNode);

                  highlightedCartProductListViewItemIndex = 0;
                  if (posAndroidCartProductList.length > 1) {
                    scrollToCartProductListViewItem(
                        highlightedCartProductListViewItemIndex);
                  }
                });
              }
            });
          }
          else if (stockPositionBarCodeSearchResultsMap.length > 1) {
            print('getProductDetailsFromFirebase:productBarCodeInput ' +
                productBarCodeInput + ': Duplicates Found');

            playWarningSoundFromCache();
            Navigator.of(context).push<dynamic>(
                MaterialPageRoute(builder: (BuildContext context) {
                  return ShowBarCodeDuplicates();
                })).then((value) {
              print('ShowBarCodeDuplicates -> Value Returned');
              print(value);
              if (value != null) {
                requiredQty = 1;
                POSAndroidCartProduct cartProduct;
                if (posAndroidCartProductMap.containsKey(value.productSKU.toString())) {
                  cartProduct = posAndroidCartProductMap[value.productSKU.toString()]!;
                  cartProduct.qtyInCart = cartProduct.qtyInCart + 1;
                  cartProduct.timeStamp = int.parse(
                      DateFormat('yyyyMMddHHmmssSSS').format(DateTime.now()));
                  posAndroidCartItemQty =posAndroidCartItemQty + requiredQty;
                  posAndroidCartTotal =
                      posAndroidCartTotal + cartProduct.productPrice * requiredQty;
                  posAndroidCartProductMap[value.productSKU.toString()] = cartProduct;
                } else {
                  posAndroidCartProductCount =posAndroidCartProductCount + 1;
                  posAndroidCartItemQty =posAndroidCartItemQty + requiredQty;
                  cartProduct = POSAndroidCartProduct(
                    stockPositionBarCodeSearchResultsMap[value.productSKU]!
                        .productName
                        .toString(),
                    stockPositionBarCodeSearchResultsMap[value.productSKU]!
                        .productSKU
                        .toString(),
                    stockPositionBarCodeSearchResultsMap[value.productSKU]!
                        .productBarCode
                        .toString(),
                    stockPositionBarCodeSearchResultsMap[value.productSKU]!
                        .productPrice,
                    stockPositionBarCodeSearchResultsMap[value.productSKU]!
                        .productImageURL,
                    requiredQty,
                    int.parse(DateFormat('yyyyMMddHHmmssSSS')
                        .format(DateTime.now())
                    ),
                    stockPositionBarCodeSearchResultsMap[value.productSKU]!
                        .productCategory,
                    stockPositionBarCodeSearchResultsMap[value.productSKU]!
                        .productBrand,

                  );
                  posAndroidCartTotal =
                      posAndroidCartTotal + cartProduct.productPrice * requiredQty;
                  posAndroidCartProductMap[value.productSKU.toString()] = cartProduct;
                }
                posAndroidCartProductList.clear();
                for (int i = 0; i < posAndroidCartProductMap.length; i++) {
                  posAndroidCartProductList.add(posAndroidCartProductMap.values.elementAt(i));
                }
                posAndroidCartProductList.sort((dynamic a, dynamic b) {
                  return a.timeStamp.compareTo(b.timeStamp);
                });
                playAddToCartSoundFromCache();
                // saveCartToLiveNode(posAndroidCartProductList);
                setState(() {
                  searchingBarCode = false;
                  stockPositionBarCodeSearchResultsMap = {};
                  stockPositionBarCodeSearchResultsList = [];
                  productBarCodeInput = '';
                  qtyTextController.clear();
                  FocusScope.of(context).requestFocus(
                      qtyInputFocusNode);

                  // // highlightedListViewItemIndex = 0;
                  if (posAndroidCartProductList.length > 1) {
                    highlightedCartProductListViewItemIndex = 0;
                    scrollToCartProductListViewItem(
                        highlightedCartProductListViewItemIndex);
                  }

                  // playSoundFromCache();
                  // if (kDebugMode) {
                  //   print(posAndroidCartProductList);
                  // }
                });
              }
              else {
                productBarCodeInput = '';
                qtyTextController.clear();
                FocusScope.of(context).requestFocus(
                    qtyInputFocusNode);
                setState(() {
                  searchingBarCode = false;
                });
              }
            });
          }
          else {
            setState(() {
              searchingBarCode = false;
            });
            if (kDebugMode) {
              print('barCodeSearchResultsMap is not Empty.');
              logMessage = logMessage + '\n' + 'Barcode Search Returned nothing!!';
              // print('Barcode Search Returned nothing!!');
            }
            playWarningSoundFromCache();
            selectedCartProductName = productBarCodeInput;
            Navigator.of(context).push<dynamic>(
                MaterialPageRoute(
                    builder: (BuildContext context) {
                      return POSRequestQty();
                    })).then((inputPrice) {
              // print('Returned Price:' + inputPrice.toString());
              if (inputPrice != null) {
                if (double.parse(inputPrice.toString()) > 0) {
                  String timeStamp = DateFormat(
                      'yyyymmddHHmmssSSS').format(
                      DateTime.now().add(const Duration(days: 0)));
                  double noBarCodePOSProductPrice = double.parse(
                      inputPrice.toString());
                  String noBarCodePOSProductCode = timeStamp;
                  String noBarCodePOSProductBarCode = timeStamp;
                  String noBarCodePOSProductName = timeStamp;
                  String noBarCodePOSProductCategory = 'NOCATEGORY';
                  String noBarCodePOSProductBrand = 'NOBRAND';
                  String noBarCodePOSProductProductImageURL = 'https://firebasestorage.googleapis.com/v0/b/oshop-21421.appspot.com/o/organization%2Fkiranawala.jpg?alt=media&token=07614d66-6dbc-4e09-a2c5-7db7bf4efdad';

                  POSAndroidCartProduct cartProduct;
                  {
                    posAndroidCartProductCount =posAndroidCartProductCount + 1;
                    posAndroidCartItemQty =posAndroidCartItemQty + 1;
                    cartProduct = POSAndroidCartProduct(
                        noBarCodePOSProductName,
                        noBarCodePOSProductCode,
                        noBarCodePOSProductBarCode,
                        noBarCodePOSProductPrice,
                        noBarCodePOSProductProductImageURL,
                        1,
                        int.parse(
                            DateFormat('yyyyMMddHHmmssSSS').format(
                                DateTime.now())),
                        noBarCodePOSProductCategory,
                        noBarCodePOSProductBrand
                    );
                    posAndroidCartTotal =
                        posAndroidCartTotal + cartProduct.productPrice * 1;
                    posAndroidCartProductMap[noBarCodePOSProductCode] =
                        cartProduct;
                  }
                  posAndroidCartProductList.clear();
                  for (int i = 0; i < posAndroidCartProductMap.length; i++) {
                    posAndroidCartProductList.add(
                        posAndroidCartProductMap.values.elementAt(i));
                  }
                  posAndroidCartProductList.sort((dynamic a, dynamic b) {
                    return a.timeStamp.compareTo(b.timeStamp);
                  });
                  // Navigator.of(context).pop();
                  playUpdateCartItemSoundFromCache();
                  // saveCartToLiveNode(posAndroidCartProductList);
                  setState(() {
                    searchingBarCode = false;
                    stockPositionBarCodeSearchResultsMap = {};
                    stockPositionBarCodeSearchResultsList = [];
                    productBarCodeInput = '';
                    qtyTextController.clear();
                    FocusScope.of(context).requestFocus(
                        qtyInputFocusNode);

                    if (posAndroidCartProductList.length > 1) {
                      highlightedCartProductListViewItemIndex = 0;
                      scrollToCartProductListViewItem(
                          highlightedCartProductListViewItemIndex);
                    }

                    // highlightedListViewItemIndex = 0;
                    // if(posAndroidCartProductList.length > 1)
                    // {
                    //   scrollToItem(highlightedListViewItemIndex);
                    // }
                    // itemScrollController.scrollTo(index:highlightedListViewItemIndex, duration: Duration(seconds: 1));
                  });
                }
                else {
                  // playRemoveFromCartSoundFromCache();
                  productBarCodeInput = '';
                  qtyTextController.clear();
                  playUpdateCartItemSoundFromCache();
                  FocusScope.of(context).requestFocus(
                      qtyInputFocusNode);
                  if (posAndroidCartProductList.length > 1) {
                    highlightedCartProductListViewItemIndex = 0;
                    scrollToCartProductListViewItem(
                        highlightedCartProductListViewItemIndex);
                  }
                }
              }
              else {
                // playRemoveFromCartSoundFromCache();
                productBarCodeInput = '';
                qtyTextController.clear();
                playUpdateCartItemSoundFromCache();
                FocusScope.of(context).requestFocus(
                    qtyInputFocusNode);
                if (posAndroidCartProductList.length > 1) {
                  highlightedCartProductListViewItemIndex = 0;
                  scrollToCartProductListViewItem(
                      highlightedCartProductListViewItemIndex);
                }
              }
            });
          }
        }
        else {
          setState(() {
            searchingBarCode = false;
          });

          if (kDebugMode) {
            print('databaseEvent.snapshot.value is null');
            print('Barcode Search Returned nothing!!');
          }
          playWarningSoundFromCache();
          selectedCartProductName = productBarCodeInput;
          Navigator.of(context).push<dynamic>(
              MaterialPageRoute(
                  builder: (BuildContext context) {
                    return POSRequestQty();
                  })).then((inputPrice) {
            // print('Returned Price:' + inputPrice.toString());
            if (inputPrice != null) {
              if (double.parse(inputPrice.toString()) > 0) {
                posAndroidNoSKUBarCodeList.add(productBarCodeInput);
                String timeStamp = DateFormat(
                    'yyyymmddHHmmssSSS').format(
                    DateTime.now().add(const Duration(days: 0)));
                double noBarCodePOSProductPrice = double.parse(
                    inputPrice.toString());
                String noSKUProductCode = timeStamp;
                String noSKUProductBarCode = productBarCodeInput;
                String noSKUProductName = productBarCodeInput;
                String noSKUProductCategory = 'NOCATEGORY';
                String noSKUProductBrand = 'NOBRAND';
                String noSKUProductProductImageURL = 'https://firebasestorage.googleapis.com/v0/b/oshop-21421.appspot.com/o/organization%2Fkiranawala.jpg?alt=media&token=07614d66-6dbc-4e09-a2c5-7db7bf4efdad';

                POSAndroidCartProduct cartProduct;
                {
                  posAndroidCartProductCount =posAndroidCartProductCount + 1;
                  posAndroidCartItemQty =posAndroidCartItemQty + 1;
                  cartProduct = POSAndroidCartProduct(
                      noSKUProductName,
                      noSKUProductCode,
                      noSKUProductBarCode,
                      noBarCodePOSProductPrice,
                      noSKUProductProductImageURL,
                      1,
                      int.parse(
                          DateFormat('yyyyMMddHHmmssSSS').format(
                              DateTime.now())),
                      noSKUProductCategory,
                      noSKUProductBrand
                  );
                  posAndroidCartTotal =
                      posAndroidCartTotal + cartProduct.productPrice * 1;
                  posAndroidCartProductMap[noSKUProductCode] =
                      cartProduct;
                }
                posAndroidCartProductList.clear();
                for (int i = 0; i < posAndroidCartProductMap.length; i++) {
                  posAndroidCartProductList.add(
                      posAndroidCartProductMap.values.elementAt(i));
                }
                posAndroidCartProductList.sort((dynamic a, dynamic b) {
                  return a.timeStamp.compareTo(b.timeStamp);
                });
                // Navigator.of(context).pop();
                playUpdateCartItemSoundFromCache();
                // saveCartToLiveNode(posAndroidCartProductList);
                setState(() {
                  searchingBarCode = false;
                  stockPositionBarCodeSearchResultsMap = {};
                  stockPositionBarCodeSearchResultsList = [];
                  productBarCodeInput = '';
                  qtyTextController.clear();
                  FocusScope.of(context).requestFocus(
                      qtyInputFocusNode);

                  if (posAndroidCartProductList.length > 1) {
                    highlightedCartProductListViewItemIndex = 0;
                    scrollToCartProductListViewItem(
                        highlightedCartProductListViewItemIndex);
                  }

                  // highlightedListViewItemIndex = 0;
                  // if(posAndroidCartProductList.length > 1)
                  // {
                  //   scrollToItem(highlightedListViewItemIndex);
                  // }
                  // itemScrollController.scrollTo(index:highlightedListViewItemIndex, duration: Duration(seconds: 1));
                });
              }
              else {
                // playRemoveFromCartSoundFromCache();
                playUpdateCartItemSoundFromCache();
                FocusScope.of(context).requestFocus(qtyInputFocusNode);
                if (posAndroidCartProductList.length > 1) {
                  highlightedCartProductListViewItemIndex = 0;
                  scrollToCartProductListViewItem(
                      highlightedCartProductListViewItemIndex);
                }
              }
            }
            else {
              productBarCodeInput = '';
              qtyTextController.clear();
              playUpdateCartItemSoundFromCache();
              FocusScope.of(context).requestFocus(qtyInputFocusNode);
              if (posAndroidCartProductList.length > 1) {
                highlightedCartProductListViewItemIndex = 0;
                scrollToCartProductListViewItem(
                    highlightedCartProductListViewItemIndex);
              }
            }

            setState(() {
              searchingBarCode = false;
            });
          });
        }
      });
    }
  }

  Future scrollToCartProductListViewItem(int index) async {
    cartProductListItemScrollController.scrollTo(
        index: index, duration: Duration(seconds: 1));
    // productBarcodeInputFocusNode.requestFocus();
  }

  @override
  void initState() {

    WidgetsFlutterBinding.ensureInitialized();
    super.initState();

    qtyTextController.text = '';
    
    WidgetsBinding.instance?.addPostFrameCallback((_) {
      // do something
      // print("Build Completed");
      FocusScope.of(context).requestFocus(qtyInputFocusNode);
    });
  }

  AppBar appBar = AppBar();
  Color stockOutwardListViewItemHighlightedColor = Colors.green;
  int highlightedCartProductListViewItemIndex = 0;

  @override
  Widget build(BuildContext context) {
    return
      FocusScope(
        autofocus: true,
        child:
        Focus(
        autofocus: true,
        canRequestFocus: true,
        onKey: (data, event) {
      print(data);
      print(event);
      if (event.isKeyPressed(LogicalKeyboardKey.f1)) {
        print('FocusScope -> Focus ->F1:Handled');
        if (posAndroidCartProductList.isEmpty) {
          if (cartsOnHoldList.isNotEmpty) {
            Navigator.of(context).pop();
            Navigator.of(context).push<dynamic>(
                MaterialPageRoute(builder: (BuildContext context) {
                  return ShowCartsOnHold();
                }
                ));
          }
        }
        else
        {
          setState(() {
            FocusScope.of(context).requestFocus(qtyInputFocusNode);
          });
        }
        return KeyEventResult.handled;
      }
      if (event.isKeyPressed(LogicalKeyboardKey.f2)) {
        print('FocusScope -> Focus ->F2:Handled');
        if (searchingBarCode == false) {
          if (posAndroidCartProductList.isNotEmpty) {
            // if(kDebugMode) {
            //   print('Putting Cart on Hold.');
            //   print('No. Of Carts on Hold:' + cartsOnHold.toString());
            // }

            if (cartsOnHoldList.length == 4) {
              print('Cannot hold more than 4 Carts at a time!!');
            }
            else {
              List<dynamic> _posAndroidCartProductList = [];
              posAndroidCartProductList.forEach((element) {
                _posAndroidCartProductList.add(
                    {
                      'productName': element.productName,
                      'productCode': element.productSKU,
                      'productBarCode': element.productBarCode,
                      'productPrice': element.productPrice,
                      'productImageURL': element.productImageURL,
                      'qtyInCart': element.qtyInCart,
                      'productCategory': element.productCategory,
                      'productBrand': element.productBrand,
                      'timeStamp':   element.timeStamp
                    }
                );
              });
              print('Adding Cart to Hold List');
              cartsOnHoldList.add({
                'cartTotal':posAndroidCartTotal,
                'cartItemQty':posAndroidCartItemQty,
                'cartProductCount':posAndroidCartProductCount,
                'cartProducts': _posAndroidCartProductList
              });
              clearCart();
            }
          }
          else {
            print('Cart is Empty!!');
            setState(() {
              FocusScope.of(context).requestFocus(qtyInputFocusNode);
            });
          }
        }
        else {
          print('Retrieving BarCode Details. Please Wait!!');
          setState(() {
            FocusScope.of(context).requestFocus(qtyInputFocusNode);
          });
        }
        return KeyEventResult.handled;
        return KeyEventResult.handled;
      }
      if (event.isKeyPressed(LogicalKeyboardKey.f3)) {
        print('FocusScope -> Focus ->F3:Handled');
        if(posAndroidCartProductList.isNotEmpty)
        {
          showDialog(
            context: context,
            barrierDismissible: false,
            builder: (BuildContext context) {
              return AlertDialog(
                title: const Text('EMPTYING CART...'),
                content: const Text('ARE YOU SURE?'),
                actions: <Widget>[
                  ElevatedButton(
                      child: const Text('YES'),
                      onPressed: () {
                        setState(() {
                          clearCartEnabled = true;
                        });

                        if(clearCartEnabled)
                        {
                          posAndroidCartProductList.clear();
                          posAndroidCartProductMap = {};
                          posAndroidCartTotal = 0.0;
                          posAndroidCartProductCount = 0;
                          posAndroidCartItemQty = 0.0;
                          Navigator.of(context).pop();
                          setState(() {
                          });
                        }
                      }),
                  ElevatedButton(
                      child: const Text('NO'),
                      onPressed: () {
                        Navigator.of(context).pop();
                      }),
                ],
              );
            },
          );
        }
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
      if (event.isKeyPressed(LogicalKeyboardKey.f6))
      // {
      //   print('FocusScope -> Focus ->F6:Handled');
      //     print('Processing Cart Update:' + processingCartUpdate.toString());
      //     print('Processing Cart:' + processingCart.toString());
      //
      //     if (posAndroidCartProductList.length > 0 && !processingCart && !processingCartUpdate) {
      //       setState(() {
      //         processingCart = true;
      //         processingCartUpdate = true;
      //       });
      //
      //       posAndroidBilledProducts = [];
      //       posAndroidPaymentStatus = 'N/A';
      //       posAndroidInvoiceId = posId.toUpperCase() + '_' +
      //           DateFormat('ddMMyyyy').format(DateTime.now()) + '_' +
      //           DateFormat('HHmmss').format(DateTime.now());
      //       Navigator.of(context).push<dynamic>(
      //           MaterialPageRoute(builder: (BuildContext context) {
      //             return ShowPaymentModes();
      //           })
      //       ).then((value) {
      //         if (value != null) {
      //           // print(value);
      //
      //           posAndroidSelectedPaymentModeIndex = value;
      //           posAndroidSelectedPaymentMode =
      //           posAndroidPaymentModeList[selectedPaymentModeIndex];
      //           print(posAndroidSelectedPaymentMode);
      //           if (posAndroidSelectedPaymentMode == "CREDIT") {
      //             print('Requesting Mobile Number for this Invoice.');
      //             paymentStatus = 'PENDING';
      //             playWarningSoundFromCache();
      //             requestNumberMessage = '10-DIGIT MOBILE NUMBER';
      //             Navigator.of(context).push<dynamic>(
      //                 MaterialPageRoute(builder: (BuildContext context) {
      //                   return POSAndroidShowCustomers();
      //                 })).then((value) {
      //               if(value != null)
      //               {
      //                 if (value
      //                     .toString()
      //                     .length == 10 && isNumeric(value.toString())) {
      //                   posAndroidCustomerMobileNumber = value.toString();
      //                   print('Mobile Number for this invoice:' +
      //                       posAndroidCustomerMobileNumber);
      //                   posAndroidCustomerMobileNumber = value.toString();
      //                   print('Saving Bill to Firebase');
      //                   print(stockOutwardInvoiceDetails);
      //                   dynamic invoiceDetails = selectedStockOutwardInvoice;
      //                   invoiceDetails['paymentStatus'] = 'PENDING';
      //                   invoiceDetails['paymentMode'] = 'CREDIT';
      //                   invoiceDetails['customerId'] = selectedCustomerDetails['customerMobileNumber'];
      //                   print('UPDATED INVOICE DETAILS:');
      //                   print(invoiceDetails);
      //                   print('Saving Bill to Firebase');
      //                   playSaveToCartSoundFromCache();
      //
      //                   // saveCartToFirebase(posAndroidCartProductList,posAndroidCartProductCount,posAndroidCartItemQty,posAndroidCartTotal);
      //                   posAndroidBillDetails = {};
      //                   posAndroidBillDetails['cartProducts'] = posAndroidCartProductList;
      //                   posAndroidBillDetails['cartProductCount'] = posAndroidCartProductCount;
      //                   posAndroidBillDetails['cartItemQty'] = posAndroidCartItemQty;
      //                   posAndroidBillDetails['cartTotal'] = posAndroidCartTotal;
      //                   posAndroidBillDetails['invoiceId'] = posAndroidInvoiceId;
      //                   posAndroidBillDetails['paymentStatus'] = posAndroidPaymentStatus;
      //                   posAndroidBillDetails['paymentMode'] = posAndroidSelectedPaymentMode;
      //                   posAndroidBillDetails['customerMobileNumber'] = posAndroidCustomerMobileNumber;
      //                   saveCartToFirebase();
      //                   // clearCart();
      //                   // Navigator.of(context).pop(null);
      //                   // Navigator.of(context).push<dynamic>(
      //                   //   MaterialPageRoute<dynamic>(builder:(BuildContext context){
      //                   //     return PointOfSaleAndroidOnlyCart();
      //                   //   })
      //                   // );
      //
      //                 }
      //               }
      //               else
      //               {
      //                 setState(() {
      //                   processingCart = false;
      //                   processingCartUpdate = false;
      //                 });
      //               }
      //             });
      //           }
      //           else {
      //             paymentStatus = 'PAID';
      //             customerMobileNumber = 'N/A';
      //             // print('Saving Bill to Firebase');
      //             playSaveToCartSoundFromCache();
      //             // saveCartToFirebase(posAndroidCartProductList,posAndroidCartProductCount,posAndroidCartItemQty,posAndroidCartTotal);
      //
      //             posAndroidBillDetails = {};
      //             posAndroidBillDetails['cartProducts'] = posAndroidCartProductList;
      //             posAndroidBillDetails['cartProductCount'] = posAndroidCartProductCount;
      //             posAndroidBillDetails['cartItemQty'] = posAndroidCartItemQty;
      //             posAndroidBillDetails['cartTotal'] = posAndroidCartTotal;
      //             posAndroidBillDetails['invoiceId'] = posAndroidInvoiceId;
      //             posAndroidBillDetails['paymentStatus'] = posAndroidPaymentStatus;
      //             posAndroidBillDetails['paymentMode'] = posAndroidSelectedPaymentMode;
      //             posAndroidBillDetails['customerMobileNumber'] = posAndroidCustomerMobileNumber;
      //             saveCartToFirebase();
      //           }
      //         }
      //         else
      //         {
      //           setState(() {
      //             processingCart = false;
      //             processingCartUpdate = false;
      //           });
      //         }
      //       });
      //     }
      //     else
      //     {
      //       setState(() {
      //         processingCart = false;
      //         processingCartUpdate = false;
      //       });
      //     }
      //   return KeyEventResult.handled;
      // }
          {
        print('Processing Cart Update:' + processingCartUpdate.toString());
        print('Processing Cart:' + processingCart.toString());
        if (posAndroidCartProductList.length > 0 && !processingCart && !processingCartUpdate) {
          setState(() {
            processingCart = true;
            processingCartUpdate = true;
          });

          paymentStatus = 'N/A';
          posAndroidInvoiceId = posId.toUpperCase() + '_' +
              DateFormat('ddMMyyyy').format(DateTime.now()) + '_' +
              DateFormat('HHmmss').format(DateTime.now());
          Navigator.of(context).push<dynamic>(
              MaterialPageRoute(builder: (BuildContext context) {
                return ShowPaymentModes();
              })
          ).then((value) {
            if (value != null) {

              posAndroidSelectedPaymentModeIndex = value;
              posAndroidSelectedPaymentMode =
              posAndroidPaymentModeList[posAndroidSelectedPaymentModeIndex];
              print(posAndroidSelectedPaymentMode);
              if (posAndroidSelectedPaymentMode == "CREDIT") {

                print('Requesting Mobile Number for this Invoice.');
                paymentStatus = 'PENDING';
                playWarningSoundFromCache();
                requestNumberMessage = '10-DIGIT MOBILE NUMBER';
                Navigator.of(context).push<dynamic>(
                    MaterialPageRoute(builder: (BuildContext context) {
                      return POSAndroidShowCustomers();
                    })).then((value) {
                  if(value != null)
                  {
                    if (value
                        .toString()
                        .length == 10 && isNumeric(value.toString())) {
                      posAndroidCustomerMobileNumber = value.toString();
                      print('Mobile Number for this invoice:' +
                          posAndroidCustomerMobileNumber);
                      posAndroidCustomerMobileNumber = value.toString();
                      print('Saving Bill to Firebase');
                      print(stockOutwardInvoiceDetails);
                      dynamic invoiceDetails = selectedStockOutwardInvoice;
                      invoiceDetails['paymentStatus'] = 'PENDING';
                      invoiceDetails['paymentMode'] = 'CREDIT';
                      invoiceDetails['customerId'] = selectedCustomerDetails['customerMobileNumber'];
                      print('UPDATED INVOICE DETAILS:');
                      print(invoiceDetails);
                      print('Saving Bill to Firebase');
                      playSaveToCartSoundFromCache();
                      posAndroidBillDetails = {};
                      posAndroidBillDetails['cartProducts'] = posAndroidCartProductList;
                      posAndroidBillDetails['cartProductCount'] = posAndroidCartProductCount;
                      posAndroidBillDetails['cartItemQty'] = posAndroidCartItemQty;
                      posAndroidBillDetails['cartTotal'] = posAndroidCartTotal;
                      posAndroidBillDetails['invoiceId'] = posAndroidInvoiceId;
                      posAndroidBillDetails['paymentStatus'] = posAndroidPaymentStatus;
                      posAndroidBillDetails['paymentMode'] = posAndroidSelectedPaymentMode;
                      posAndroidBillDetails['customerMobileNumber'] = posAndroidCustomerMobileNumber;

                      saveCartToFirebase();

                    }
                  }
                  else
                  {
                    setState(() {
                      processingCart = false;
                      processingCartUpdate = false;
                    });
                  }
                });
              }
              else {
                paymentStatus = 'PAID';
                customerMobileNumber = 'N/A';
                playSaveToCartSoundFromCache();

                posAndroidBillDetails = {};
                posAndroidBillDetails['cartProducts'] = posAndroidCartProductList;
                posAndroidBillDetails['cartProductCount'] = posAndroidCartProductCount;
                posAndroidBillDetails['cartItemQty'] = posAndroidCartItemQty;
                posAndroidBillDetails['cartTotal'] = posAndroidCartTotal;
                posAndroidBillDetails['invoiceId'] = posAndroidInvoiceId;
                posAndroidBillDetails['paymentStatus'] = posAndroidPaymentStatus;
                posAndroidBillDetails['paymentMode'] = posAndroidSelectedPaymentMode;
                posAndroidBillDetails['customerMobileNumber'] = posAndroidCustomerMobileNumber;

                saveCartToFirebase();

              }
            }
            else
            {
              setState(() {
                processingCart = false;
                processingCartUpdate = false;
              });
            }
          });
        }
        else
        {
          setState(() {
            processingCart = false;
            processingCartUpdate = false;
            FocusScope.of(context).requestFocus(qtyInputFocusNode);
          });
        }
        print('FocusScope -> Focus ->F6:Handled');
        return KeyEventResult.handled;
      }
      if (event.isKeyPressed(LogicalKeyboardKey.f7)) {
        print('FocusScope -> Focus ->F7:Handled');
        return KeyEventResult.handled;
      }
      if (event.isKeyPressed(LogicalKeyboardKey.f8)) {
        print('FocusScope -> Focus ->F8:Captured');
        logMessage = logMessage + '\n' + 'FocusScope -> Focus ->F8:Captured';

        print('PointOfSale -> Barcode Input Field Has Focsus -> ' + qtyInputFocusNode.hasFocus.toString());
        if(qtyInputFocusNode.hasFocus)
        {
          logMessage = logMessage + '\n' + 'Barcode Input Field Has Focsus';
          showingStockOutwardInvoices = true;
          Navigator.of(context).push<dynamic>(MaterialPageRoute(builder:(BuildContext context){
            return ShowStockOutwardInvoicesPOS();
          }
          ));
          print('FocusScope -> Focus ->F8:Handled');
        }
        return KeyEventResult.handled;
      }
      if (event.isKeyPressed(LogicalKeyboardKey.f9)) {
        print('FocusScope -> Focus ->F9:Captured');
        logMessage = logMessage + '\n' + 'PointOfSale -> FocusScope -> Focus ->F9 -> Captured';
        Navigator.of(context).push<dynamic>(MaterialPageRoute(builder:(BuildContext context){
          return ShowCustomersAndRetrieveInvoices();
        }
        ));
        logMessage = logMessage + '\n' + 'PointOfSale -> FocusScope -> Focus ->F9 -> Handled';
        return KeyEventResult.handled;
        return KeyEventResult.handled;
      }
      if (event.isKeyPressed(LogicalKeyboardKey.f10)) {
        print('FocusScope -> Focus ->F10:Handled');
        return KeyEventResult.handled;
      }
      if (event.isKeyPressed(LogicalKeyboardKey.f11)) {
        print('FocusScope -> Focus ->F11:Captured');
        Navigator.of(context).push<dynamic>(
            MaterialPageRoute<dynamic>(
                builder: (BuildContext context) {
                  return const InventoryManager();
                }
            )
        );
        print('FocusScope -> Focus ->F11:Handled');

        return KeyEventResult.handled;
      }
      if (event.isKeyPressed(LogicalKeyboardKey.f12)) {
        print('FocusScope -> Focus ->F12:Handled');
        return KeyEventResult.handled;
      }
      if (event.isKeyPressed(LogicalKeyboardKey.arrowDown)) {
        print('FocusScope:Arrow Key Down Pressed.');
        logMessage = logMessage + '\n' + 'FocusScope:Arrow Key Down Pressed.';
        if (cartProductListFocusNode.hasFocus) {
          // print(
          //     'FocusScope:_scrollablePositionedListFocusNode.hasFocus:' +
          //         _scrollablePositionedListFocusNode.hasFocus
          //             .toString());
          if (posAndroidCartProductList.length > 0) {
            highlightedCartProductListViewItemIndex =
                highlightedCartProductListViewItemIndex + 1;
            if (highlightedCartProductListViewItemIndex == posAndroidCartProductList.length) {
              highlightedCartProductListViewItemIndex = 0;
            }
            // posAndroidCartProductListListViewFocusNode.requestFocus();
            setState(() {
              scrollToCartProductListViewItem(highlightedCartProductListViewItemIndex);
            });
          }
         }
        if(qtyInputFocusNode.hasFocus)
          {

            logMessage = logMessage + '\n' + 'FocusScope:Arrow Key Down Pressed.';
          // _scrollablePositionedListFocusNode.requestFocus();
          if (posAndroidCartProductList.length > 0) {
            logMessage = logMessage + '\n' + 'Cart is not Empty.';
            logMessage = logMessage + '\n' + 'Shifting focus to Cart Product List.';

            FocusScope.of(context).requestFocus(
                cartProductListFocusNode);

            setState(() {
              highlightedCartProductListViewItemIndex = 0;
              scrollToCartProductListViewItem(highlightedCartProductListViewItemIndex);
            });
          }
        }
        print('FocusScope -> Focus ->arrowDown:Handled');
        return KeyEventResult.handled;
      }
      if (event.isKeyPressed(LogicalKeyboardKey.arrowUp)) {
        print('FocusScope:Arrow Key Up Pressed.');
        if (cartProductListFocusNode.hasFocus) {
          if (posAndroidCartProductList.length > 0) {
            highlightedCartProductListViewItemIndex =
                highlightedCartProductListViewItemIndex - 1;
            if (highlightedCartProductListViewItemIndex < 0) {
              highlightedCartProductListViewItemIndex = posAndroidCartProductList.length - 1;
            }
            // posAndroidCartProductListListViewFocusNode.requestFocus();
            setState(() {
              scrollToCartProductListViewItem(highlightedCartProductListViewItemIndex);
            });
          }
        }
        else {
          if (posAndroidCartProductList.length > 0) {
            qtyInputFocusNode.unfocus();
            FocusScope.of(context).requestFocus(
                cartProductListFocusNode);

            highlightedCartProductListViewItemIndex = posAndroidCartProductList.length - 1;
            setState(() {
              scrollToCartProductListViewItem(highlightedCartProductListViewItemIndex);
            });
          }
        }
        return KeyEventResult.handled;
      }
      if (event.isKeyPressed(LogicalKeyboardKey.tab)) {
        print('FocusScope -> Focus -> Tab -> Captured');
        searchTextInput = '';
        searchTextInputTextEditingController.text = searchTextInput;
        stockPositionTextSearchResultList = [];
        stockPositionSKUToProductDetailsMap.forEach((key, value) {
          stockPositionTextSearchResultList.add(value);
        });

        pointOfSaleSearchMode = true;

        // print('Navigating to Text Search Page.');
        Navigator.of(context).push<dynamic>(
            MaterialPageRoute(builder: (BuildContext context) {
              return AlgoliaSearchAndroid();
            })).then((POSTextBasedProductLookupReturnedValue) {
          if (POSTextBasedProductLookupReturnedValue != null) {
            stockPositionProductDetails textBasedProductLookupResult = POSTextBasedProductLookupReturnedValue;
            // print(textBasedProductLookupResult);
            if (textBasedProductLookupResult.productCategory ==
                'NON-LEAFY VEG' ||
                textBasedProductLookupResult.productCategory ==
                    'LOOSE GROCERY' ||
                textBasedProductLookupResult.productCategory ==
                    'LOOSE KIRANA' ||
                textBasedProductLookupResult.productCategory ==
                    'LEAFY VEG') {
              if (kDebugMode) {
                print('Requesting Product Quantity');
              }
              selectedCartProductName =
                  textBasedProductLookupResult.productName;
              selectedCartProductImage =
                  textBasedProductLookupResult.productImageURL;
              selectedCartProductPrice =
                  textBasedProductLookupResult.productPrice
                      .toDouble();
              selectedCartProductQty = 1.0;

              playSoundFromCache();
              Navigator.of(context).push<dynamic>(
                  MaterialPageRoute(
                      builder: (BuildContext context) {
                        return POSRequestQty();
                      })).then((inputQty) {
                print('Returned Qty:' + inputQty.toString());
                if (inputQty == null) {
                  playWarningSoundFromCache();
                  setState(() {
                    searchingBarCode = false;
                    stockPositionBarCodeSearchResultsMap = {};
                    stockPositionBarCodeSearchResultsList = [];
                    productBarCodeInput = '';
                    qtyTextController.clear();
                    FocusScope.of(context).requestFocus(
                        qtyInputFocusNode);

                    if (posAndroidCartProductList.length > 1) {
                      highlightedCartProductListViewItemIndex =
                      0;
                      scrollToCartProductListViewItem(
                          highlightedCartProductListViewItemIndex);
                    }                                                          // itemScrollController.scrollTo(index:highlightedListViewItemIndex, duration: Duration(seconds: 1));
                  });
                }
                else if (double.parse(inputQty.toString()) > 0) {
                  requiredQty =
                      double.parse(inputQty.toString());
                  POSAndroidCartProduct cartProduct;
                  if (posAndroidCartProductMap.containsKey(
                      textBasedProductLookupResult.productSKU
                          .toString())) {
                    cartProduct =
                    posAndroidCartProductMap[textBasedProductLookupResult
                        .productSKU
                        .toString()]!;
                    cartProduct.qtyInCart =
                        cartProduct.qtyInCart + requiredQty;
                    posAndroidCartItemQty =posAndroidCartItemQty + requiredQty;
                    cartProduct.timeStamp = int.parse(
                        DateFormat('yyyyMMddHHmmssSSS').format(
                            DateTime.now()));
                    posAndroidCartTotal =posAndroidCartTotal +
                        (cartProduct.productPrice * requiredQty);
                    posAndroidCartProductMap[textBasedProductLookupResult
                        .productSKU
                        .toString()] = cartProduct;
                  }
                  else {
                    posAndroidCartProductCount =posAndroidCartProductCount + 1;
                    posAndroidCartItemQty =posAndroidCartItemQty + requiredQty;
                    cartProduct = POSAndroidCartProduct(
                        textBasedProductLookupResult.productName
                            .toString(),
                        textBasedProductLookupResult.productSKU
                            .toString(),
                        textBasedProductLookupResult.productBarCode
                            .toString(),
                        textBasedProductLookupResult.productPrice,
                        textBasedProductLookupResult
                            .productImageURL,
                        requiredQty,
                        int.parse(
                            DateFormat('yyyyMMddHHmmssSSS').format(
                                DateTime.now())),
                        textBasedProductLookupResult
                            .productCategory,
                        textBasedProductLookupResult.productBrand
                    );
                    posAndroidCartTotal =posAndroidCartTotal +
                        cartProduct.productPrice *
                            requiredQty;
                    posAndroidCartProductMap[textBasedProductLookupResult
                        .productSKU
                        .toString()] = cartProduct;
                  }
                  posAndroidCartProductList.clear();
                  for (int i = 0; i <
                      posAndroidCartProductMap.length; i++) {
                    posAndroidCartProductList.add(
                        posAndroidCartProductMap.values.elementAt(i));
                  }
                  posAndroidCartProductList.sort((dynamic a, dynamic b) {
                    return a.timeStamp.compareTo(b.timeStamp);
                  });
                  // Navigator.of(context).pop();
                  playSoundFromCache();
                  // saveCartToLiveNode(posAndroidCartProductList);
                  setState(() {
                    searchingBarCode = false;
                    stockPositionBarCodeSearchResultsMap = {};
                    stockPositionBarCodeSearchResultsList = [];
                    productBarCodeInput = '';
                    qtyTextController
                        .clear();
                    FocusScope.of(context).requestFocus(
                        qtyInputFocusNode);

                    if (posAndroidCartProductList.length > 1) {
                      highlightedCartProductListViewItemIndex = 0;
                      scrollToCartProductListViewItem(highlightedCartProductListViewItemIndex);
                    }

                  });
                }
              });
            }
            else {
              requiredQty = 1;
              POSAndroidCartProduct cartProduct;
              if (posAndroidCartProductMap.containsKey(
                  textBasedProductLookupResult.productSKU
                      .toString())) {
                cartProduct =
                posAndroidCartProductMap[textBasedProductLookupResult
                    .productSKU.toString()]!;
                cartProduct.qtyInCart = cartProduct.qtyInCart + 1;
                cartProduct.timeStamp = int.parse(
                    DateFormat('yyyyMMddHHmmssSSS').format(DateTime
                        .now()));
                posAndroidCartItemQty =posAndroidCartItemQty + requiredQty;
                posAndroidCartTotal =posAndroidCartTotal +
                    cartProduct.productPrice * requiredQty;
                posAndroidCartProductMap[textBasedProductLookupResult
                    .productSKU.toString()] = cartProduct;
              } else {
                posAndroidCartProductCount =posAndroidCartProductCount + 1;
                posAndroidCartItemQty =posAndroidCartItemQty + requiredQty;
                cartProduct = POSAndroidCartProduct(
                    textBasedProductLookupResult.productName
                        .toString(),
                    textBasedProductLookupResult.productSKU
                        .toString(),
                    textBasedProductLookupResult.productBarCode
                        .toString(),
                    textBasedProductLookupResult.productPrice,
                    textBasedProductLookupResult.productImageURL,
                    requiredQty,
                    int.parse(DateFormat('yyyyMMddHHmmssSSS')
                        .format(DateTime.now())),
                    textBasedProductLookupResult.productCategory,
                    textBasedProductLookupResult.productBrand
                );
                posAndroidCartTotal =posAndroidCartTotal +
                    cartProduct.productPrice * requiredQty;
                posAndroidCartProductMap[textBasedProductLookupResult
                    .productSKU.toString()] = cartProduct;
              }
              posAndroidCartProductList.clear();
              for (int i = 0; i < posAndroidCartProductMap.length; i++) {
                posAndroidCartProductList.add(
                    posAndroidCartProductMap.values.elementAt(i));
              }
              posAndroidCartProductList.sort((dynamic a, dynamic b) {
                return a.timeStamp.compareTo(b.timeStamp);
              });
              playSoundFromCache();
              // saveCartToLiveNode(posAndroidCartProductList);
              setState(() {
                searchingBarCode = false;
                stockPositionBarCodeSearchResultsMap = {};
                stockPositionBarCodeSearchResultsList = [];
                productBarCodeInput = '';
                qtyTextController.clear();
                FocusScope.of(context).requestFocus(
                    qtyInputFocusNode);


                if (posAndroidCartProductList.length > 1) {
                  highlightedCartProductListViewItemIndex = 0;
                  scrollToCartProductListViewItem(highlightedCartProductListViewItemIndex);
                }
              });
            }
          }
          else {
            // saveCartToLiveNode();
            setState(() {
              searchingBarCode = false;
              stockPositionBarCodeSearchResultsMap = {};
              stockPositionBarCodeSearchResultsList = [];
              productBarCodeInput = '';
              qtyTextController.clear();
              FocusScope.of(context).requestFocus(
                  qtyInputFocusNode);

              // highlightedListViewItemIndex = 0;
              if (posAndroidCartProductList.length > 1) {
                highlightedCartProductListViewItemIndex = 0;
                scrollToCartProductListViewItem(highlightedCartProductListViewItemIndex);
              }
            });
          }
        });
        print('FocusScope -> Focus ->Tab -> Handled');
        return KeyEventResult.handled;
      }
      if (event.isKeyPressed(LogicalKeyboardKey.escape)) {
        print('FocusScope -> Focus ->Escape:Handled');
        if (qtyInputFocusNode.hasFocus) {
          productBarCodeInput = '';
          qtyTextController.clear();
        }

        if (cartProductListFocusNode.hasFocus) {
          // print(
          //     'FocusScope:_scrollablePositionedListFocusNode.hasFocus');
          productBarCodeInput = '';
          productBarCodeTextEditingController.clear;

          FocusScope.of(context).requestFocus(
              qtyInputFocusNode);

          if (posAndroidCartProductList.length > 0) {
            highlightedCartProductListViewItemIndex = 0;

            setState(() {
              scrollToCartProductListViewItem(highlightedCartProductListViewItemIndex);
            });
          }
        }
        return KeyEventResult.handled;
      }
      if (event.isShiftPressed && event.isKeyPressed(LogicalKeyboardKey.tab)) {
        print('FocusScope -> Focus -> Shift : Captured');
        return KeyEventResult.handled;
      }

      if (event.isKeyPressed(LogicalKeyboardKey.enter) || event.isKeyPressed(LogicalKeyboardKey.numpadEnter))
      {
        print('FocusScope -> Enter Key Captured');
        logMessage = logMessage + '\n' + 'FocusScope -> Enter Key Captured';
        print('productBarcodeInputFocusNode.hasFocus:' +
            qtyInputFocusNode.hasFocus.toString());

        print('productBarCodeInput:' +
            productBarCodeTextEditingController.text.toString());
        if (qtyInputFocusNode.hasFocus) {
          logMessage = logMessage + '\n' +
              'FocusScope : ProductBarInputFocusNode has focus';
          if (!searchingBarCode) {
            logMessage = logMessage + '\n' +
                'FocusScope : Not Searching BarCode. Initiating new search';

            productBarCodeInput =
                qtyTextController.text.toString().toLowerCase().trim();
            logMessage = logMessage + '\n' + 'FocusScope :  Barcopde Input: ' +
                productBarCodeInput;
            if (productBarCodeInput.length > 0) {
              getProductDetailsFromFirebase();
              return KeyEventResult.handled;
            }
            else {
              print(
                  'Entered Barcode is either null,empty or invalid. Please check');
              logMessage = logMessage + '\n' +
                  'FocusScope : Entered Barcode is either null,empty or invalid. Please check';
              setState(() {
                searchingBarCode = false;
              });
              selectedCartProductName =
                  productBarCodeInput;
              playWarningSoundFromCache();
              Navigator.of(context).push<dynamic>(
                  MaterialPageRoute(
                      builder: (BuildContext context) {
                        return POSRequestQty();
                      })).then((inputPrice) {
                print('Returned Price:' +
                    inputPrice.toString());
                if (inputPrice != null) {
                  if (double.parse(
                      inputPrice.toString()) >
                      0) {
                    String timeStamp = DateFormat(
                        'yyyymmddHHmmssSSS')
                        .format(
                        DateTime.now().add(
                            const Duration(
                                days: 0)));
                    double noBarCodePOSProductPrice = double
                        .parse(
                        inputPrice.toString());
                    String noSKUProductCode = timeStamp;

                    String noBarCodePOSProductCode = timeStamp;
                    String noBarCodePOSProductBarCode = timeStamp;
                    String noBarCodePOSProductName = noBarCodePOSProductCode;
                    String noBarCodePOSProductCategory = 'NOCATEGORY';
                    String noBarCodePOSProductBrand = 'NOBRAND';
                    String noBarCodePOSProductProductImageURL = 'https://firebasestorage.googleapis.com/v0/b/oshop-21421.appspot.com/o/organization%2Fkiranawala.jpg?alt=media&token=07614d66-6dbc-4e09-a2c5-7db7bf4efdad';

                    POSAndroidCartProduct cartProduct;
                    {
                      posAndroidCartProductCount =
                          posAndroidCartProductCount + 1;
                      posAndroidCartItemQty =
                          posAndroidCartItemQty + 1;
                      cartProduct = POSAndroidCartProduct(
                          noBarCodePOSProductName,
                          noBarCodePOSProductCode,
                          noBarCodePOSProductBarCode,
                          noBarCodePOSProductPrice,
                          noBarCodePOSProductProductImageURL,
                          1,
                          int.parse(
                              DateFormat(
                                  'yyyyMMddHHmmssSSS')
                                  .format(
                                  DateTime
                                      .now())),
                          noBarCodePOSProductCategory,
                          noBarCodePOSProductBrand
                      );
                      posAndroidCartTotal =
                          posAndroidCartTotal + cartProduct
                              .productPrice * 1;
                      posAndroidCartProductMap[noBarCodePOSProductCode] =
                          cartProduct;
                    }
                    posAndroidCartProductList.clear();
                    for (int i = 0; i <
                        posAndroidCartProductMap
                            .length; i++) {
                      posAndroidCartProductList.add(
                          posAndroidCartProductMap.values
                              .elementAt(i));
                    }
                    posAndroidCartProductList.sort((dynamic a,
                        dynamic b) {
                      return a.timeStamp
                          .compareTo(b.timeStamp);
                    });
                    // Navigator.of(context).pop();
                    playUpdateCartItemSoundFromCache();
                    // saveCartToLiveNode();
                    setState(() {
                      searchingBarCode = false;
                      stockPositionBarCodeSearchResultsMap =
                      {};
                      stockPositionBarCodeSearchResultsList =
                      [];
                      productBarCodeInput = '';
                      productBarCodeTextEditingController
                          .clear();
                      FocusScope.of(context)
                          .requestFocus(
                          qtyInputFocusNode);

                      if (posAndroidCartProductList.length >
                          1) {
                        highlightedCartProductListViewItemIndex =
                        0;
                        scrollToCartProductListViewItem(
                            highlightedCartProductListViewItemIndex);
                      }
                    });
                  }
                  else {
                    // playRemoveFromCartSoundFromCache();
                    playUpdateCartItemSoundFromCache();
                    FocusScope.of(context)
                        .requestFocus(
                        qtyInputFocusNode);
                    if (posAndroidCartProductList.length > 1) {
                      highlightedCartProductListViewItemIndex =
                      0;
                      scrollToCartProductListViewItem(
                          highlightedCartProductListViewItemIndex);
                    }
                  }
                  return KeyEventResult.handled;
                }
                else {
                  productBarCodeInput = '';
                  qtyTextController.clear();
                  playUpdateCartItemSoundFromCache();
                  FocusScope.of(context)
                      .requestFocus(
                      qtyInputFocusNode);
                  if (posAndroidCartProductList.length > 1) {
                    highlightedCartProductListViewItemIndex =
                    0;
                    scrollToCartProductListViewItem(
                        highlightedCartProductListViewItemIndex);
                  }
                }
                return KeyEventResult.handled;
              });
            }
          }
          else {
            return KeyEventResult.handled;
          }
        }

        if (cartProductListFocusNode
            .hasFocus) {
          print(
              'Product List Node has Focus');
          FocusScope.of(context).requestFocus(cartProductListFocusNode);
          POSAndroidCartProduct _cartProduct = posAndroidCartProductList[posAndroidCartProductList
              .length -
              1 - highlightedCartProductListViewItemIndex];
          // print(_cartProduct);
          // print(_cartProduct.productName);
          selectedCartProductName = _cartProduct.productName;
          selectedCartProductImage = _cartProduct.productImageURL;
          selectedCartProductPrice =
              double.parse(_cartProduct.productPrice.toString());
          selectedCartProductQty =
              double.parse(_cartProduct.qtyInCart.toString());

          playWarningSoundFromCache();
          Navigator.of(context).push<dynamic>(
              MaterialPageRoute(
                  builder: (BuildContext context) {
                    return POSRequestQty();
                  })).then((returnedQty) {
            // print('Revised Qty:' + returnedQty.toString());
            if (returnedQty != null) {
              if (double.parse(returnedQty.toString()) >
                  0) {
                double revisedQty = double.parse(
                    returnedQty.toString());
                // print('Updating Product Details with Revised Qty');
                posAndroidCartItemQty =
                    posAndroidCartItemQty -
                        _cartProduct.qtyInCart +
                        revisedQty;
                posAndroidCartTotal = posAndroidCartTotal -
                    (_cartProduct.productPrice *
                        _cartProduct.qtyInCart) +
                    (_cartProduct.productPrice *
                        revisedQty);
                _cartProduct.qtyInCart = revisedQty;
                _cartProduct.timeStamp = int.parse(
                    DateFormat('yyyyMMddHHmmssSSS')
                        .format(
                        DateTime.now()));

                posAndroidCartProductMap[_cartProduct.productSKU
                    .toString()] = _cartProduct;
                playUpdateCartItemSoundFromCache();
              }
              else if (double.parse(
                  returnedQty.toString()) == 0) {
                posAndroidNoSKUBarCodeMap.remove(_cartProduct.productSKU);
                posAndroidNoSKUBarCodeList = [];
                posAndroidNoSKUBarCodeMap.forEach((key, value){
                  posAndroidNoSKUBarCodeList.add(value);
                });
                posAndroidCartProductCount = posAndroidCartProductCount - 1;
                posAndroidCartItemQty = posAndroidCartItemQty -
                    _cartProduct.qtyInCart;
                posAndroidCartTotal = posAndroidCartTotal -
                    (_cartProduct.productPrice *
                        _cartProduct.qtyInCart);
                posAndroidCartProductMap.remove(
                    _cartProduct.productSKU.toString());
                // playRemoveFromCartSoundFromCache();
                playUpdateCartItemSoundFromCache();
              }
            }
            posAndroidCartProductList.clear();
            for (int i = 0; i <
                posAndroidCartProductMap.length; i++) {
              posAndroidCartProductList.add(
                  posAndroidCartProductMap.values.elementAt(i));
            }
            posAndroidCartProductList.sort((dynamic a, dynamic b) {
              return a.timeStamp.compareTo(b.timeStamp);
            });
            // Navigator.of(context).pop();
            // saveCartToLiveNode();
            setState(() {
              searchingBarCode = false;
              stockPositionBarCodeSearchResultsMap = {};
              stockPositionBarCodeSearchResultsList = [];
              productBarCodeInput = '';
              productBarCodeTextEditingController
                  .clear();
              FocusScope.of(context).requestFocus(
                  qtyInputFocusNode);

              highlightedCartProductListViewItemIndex = 0;
              if (posAndroidCartProductList.length > 1) {
                scrollToCartProductListViewItem(highlightedCartProductListViewItemIndex);
              }
              // itemScrollController.scrollTo(index:highlightedListViewItemIndex, duration: Duration(seconds: 1));
            });

          });
        }
        return KeyEventResult.handled;
        }
      return KeyEventResult.ignored;
    },
      child:Scaffold(
          appBar: AppBar(
            automaticallyImplyLeading: false,
            centerTitle: true,
            title:SizedBox(
              height: appBar.preferredSize.height * 1,
              width: MediaQuery.of(context).size.width,
              child: Center(
                child: Container(
                    child: Row(children: [
                      Expanded(
                        child: Container(
                          margin: const EdgeInsets.all(2.0),
                          decoration: BoxDecoration(
                              color: Colors.lightGreen,
                              // color:(_scrollablePositionedListFocusNode.hasFocus && highlightedListViewItemIndex == index) ? Colors.blue:Colors.white,
                              borderRadius:
                              const BorderRadius.all(Radius.circular(5.0)),
                              border: Border.all(color: Colors.blueGrey)),
                          child: SizedBox(
                            width: MediaQuery.of(context).size.width * 0.1,
                            height: appBar.preferredSize.height,
                            child:
                            FittedBox(
                              fit:BoxFit.contain,
                              child: IconButton(
                                style: ButtonStyle(
                                    backgroundColor: MaterialStatePropertyAll(Colors.white)
                                ),
                                icon:Icon(
                                  Icons.save_as_outlined,
                                ),
                                onPressed: (){
                                  if (searchingBarCode == false) {
                                    if (posAndroidCartProductList.isNotEmpty) {
                                      if(kDebugMode) {
                                        print('Putting Cart on Hold.');
                                        print('No. Of Carts on Hold:' + cartsOnHold.toString());
                                      }

                                      if (cartsOnHoldList.length == 4) {
                                        print('Cannot hold more than 4 Carts at a time!!');
                                      }
                                      else {
                                        List<dynamic> _posAndroidCartProductList = [];
                                        posAndroidCartProductList.forEach((element) {
                                          _posAndroidCartProductList.add(
                                              {
                                                'productName': element.productName,
                                                'productCode': element.productSKU,
                                                'productBarCode': element.productBarCode,
                                                'productPrice': element.productPrice,
                                                'productImageURL': element.productImageURL,
                                                'qtyInCart': element.qtyInCart,
                                                'productCategory': element.productCategory,
                                                'productBrand': element.productBrand,
                                                'timeStamp':   element.timeStamp
                                              }
                                          );
                                        });
                                        print('Adding Cart to Hold List');
                                        cartsOnHoldList.add({
                                          'cartTotal':posAndroidCartTotal,
                                          'cartItemQty':posAndroidCartItemQty,
                                          'cartProductCount':posAndroidCartProductCount,
                                          'cartProducts': _posAndroidCartProductList
                                        });
                                        clearCart();
                                        print('Added Cart to HOLD List');
                                        print(cartsOnHoldList);
                                      }
                                    }
                                    else {
                                      print('Cart is Empty!!');
                                      setState(() {
                                        FocusScope.of(context)
                                            .requestFocus(
                                            qtyInputFocusNode);
                                      });
                                    }
                                  }
                                  else {
                                    print('Retrieving BarCode Details. Please Wait!!');
                                    setState(() {
                                      FocusScope.of(context)
                                          .requestFocus(
                                          qtyInputFocusNode);
                                    });
                                  }
                                },
                              ),
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: Container(
                          margin: const EdgeInsets.all(2.0),
                          decoration: BoxDecoration(
                              color: Colors.lightGreen,
                              // color:(_scrollablePositionedListFocusNode.hasFocus && highlightedListViewItemIndex == index) ? Colors.blue:Colors.white,
                              borderRadius:
                              const BorderRadius.all(Radius.circular(5.0)),
                              border: Border.all(color: Colors.blueGrey)),
                          child: SizedBox(
                            width: MediaQuery.of(context).size.width * 0.1,
                            height: appBar.preferredSize.height,
                            child:
                            FittedBox(
                              fit:BoxFit.contain,
                              child: IconButton(
                                style: ButtonStyle(
                                    backgroundColor: MaterialStatePropertyAll(Colors.white)
                                ),
                                icon:Icon(Icons.get_app_rounded),
                                onPressed: (){
                                  if (posAndroidCartProductList.isEmpty) {
                                    if (cartsOnHoldList.isNotEmpty) {
                                      Navigator.of(context).pop();
                                      Navigator.of(context).push<dynamic>(
                                          MaterialPageRoute(builder: (BuildContext context) {
                                            return ShowCartsOnHold();
                                          }
                                          ));
                                    }
                                  }
                                  else
                                  {
                                    setState(() {
                                      FocusScope.of(context).requestFocus(qtyInputFocusNode);
                                    });
                                  }
                                },
                              ),
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: Container(
                          margin: const EdgeInsets.all(2.0),
                          decoration: BoxDecoration(
                              color: Colors.lightGreen,
                              // color:(_scrollablePositionedListFocusNode.hasFocus && highlightedListViewItemIndex == index) ? Colors.blue:Colors.white,
                              borderRadius:
                              const BorderRadius.all(Radius.circular(5.0)),
                              border: Border.all(color: Colors.blueGrey)),
                          child: SizedBox(
                              width: MediaQuery.of(context).size.width * 0.1,
                              height: appBar.preferredSize.height,
                              child:FittedBox(
                                child:
                                IconButton(
                                    style: ButtonStyle(
                                        backgroundColor: MaterialStatePropertyAll(Colors.white)
                                    ),
                                    icon:Icon(Icons.history_rounded),

                                    onPressed: () {
                                      showingStockOutwardInvoices = true;
                                      Navigator.of(context).push<dynamic>(
                                          MaterialPageRoute(
                                              builder: (BuildContext context) {
                                                return ShowStockOutwardInvoicesPOS();
                                              }));
                                    }
                                ),
                              )
                          ),
                        ),
                      ),
                      Expanded(
                        child: Container(
                          margin: const EdgeInsets.all(2.0),
                          decoration: BoxDecoration(
                              color: Colors.lightGreen,
                              // color:(_scrollablePositionedListFocusNode.hasFocus && highlightedListViewItemIndex == index) ? Colors.blue:Colors.white,
                              borderRadius:
                              const BorderRadius.all(Radius.circular(5.0)),
                              border: Border.all(color: Colors.blueGrey)),
                          child: SizedBox(
                            width: MediaQuery.of(context).size.width * 0.1,
                            height: appBar.preferredSize.height,
                            child:FittedBox(
                              child:
                              IconButton(
                                style: ButtonStyle(
                                    backgroundColor: MaterialStatePropertyAll(Colors.white)
                                ),
                                icon:Icon(Icons.delete_forever_rounded),
                                onPressed: () {
                                  if(posAndroidCartProductList.isNotEmpty)
                                  {
                                    showDialog(
                                      context: context,
                                      barrierDismissible: false,
                                      builder: (BuildContext context) {
                                        return AlertDialog(
                                          title: const Text('EMPTYING CART...'),
                                          content: const Text('ARE YOU SURE?'),
                                          actions: <Widget>[
                                            ElevatedButton(
                                                child: const Text('YES'),
                                                onPressed: () {
                                                  setState(() {
                                                    clearCartEnabled = true;
                                                  });

                                                  if(clearCartEnabled)
                                                  {
                                                    posAndroidCartProductList.clear();
                                                    posAndroidCartProductMap = {};
                                                    posAndroidCartTotal = 0.0;
                                                    posAndroidCartProductCount = 0;
                                                    posAndroidCartItemQty = 0.0;
                                                    Navigator.of(context).pop();
                                                    setState(() {
                                                    });
                                                  }
                                                }),
                                            ElevatedButton(
                                                child: const Text('NO'),
                                                onPressed: () {
                                                  Navigator.of(context).pop();
                                                }),
                                          ],
                                        );
                                      },
                                    );
                                  }
                                },
                              ),
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: Container(
                          margin: const EdgeInsets.all(2.0),
                          decoration: BoxDecoration(
                              color: Colors.lightGreen,
                              // color:(_scrollablePositionedListFocusNode.hasFocus && highlightedListViewItemIndex == index) ? Colors.blue:Colors.white,
                              borderRadius:
                              const BorderRadius.all(Radius.circular(5.0)),
                              border: Border.all(color: Colors.blueGrey)),
                          child: SizedBox(
                            width: MediaQuery.of(context).size.width * 0.1,
                            height: appBar.preferredSize.height,
                            child:FittedBox(


                              child:
                              IconButton(
                                style: ButtonStyle(
                                    backgroundColor: MaterialStatePropertyAll(Colors.white)
                                ),
                                icon:Icon(Icons.home),
                                onPressed: () {
                                  Navigator.of(context).pop();
                                  Navigator.of(context).push<dynamic>(
                                      MaterialPageRoute(
                                          builder: (BuildContext context) {
                                            return AdminHomePage();
                                          }));
                                },
                              ),
                            ),
                          ),
                        ),
                      ),
                      // Expanded(
                      //   child:
                      //   Container(
                      //     margin: const EdgeInsets.all(2.0),
                      //     decoration: BoxDecoration(
                      //         color: Colors.lightGreen,
                      //         // color:(_scrollablePositionedListFocusNode.hasFocus && highlightedListViewItemIndex == index) ? Colors.blue:Colors.white,
                      //         borderRadius:
                      //         const BorderRadius.all(Radius.circular(5.0)),
                      //         border: Border.all(color: Colors.blueGrey)),
                      //     child: SizedBox(
                      //       width: MediaQuery.of(context).size.width * 0.1,
                      //       height: appBar.preferredSize.height,
                      //       child:FittedBox(
                      //
                      //
                      //         child:
                      //         IconButton(
                      //           style: ButtonStyle(
                      //               backgroundColor: MaterialStatePropertyAll(Colors.white)
                      //           ),
                      //           icon:Icon(Icons.search_sharp),
                      //           onPressed: () {
                      //             searchTextInput = '';
                      //             searchTextInputTextEditingController.text = searchTextInput;
                      //             stockPositionTextSearchResultList = [];
                      //             stockPositionSKUToProductDetailsMap.forEach((key, value) {
                      //               stockPositionTextSearchResultList.add(value);
                      //             });
                      //             showSearchDialog();
                      //           },
                      //         ),
                      //       ),
                      //     ),
                      //   ),
                      // ),
                    ])),
              ),
            ),

          ),
          body:SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(
                  height: appBar.preferredSize.height * 2,
                  width: MediaQuery.of(context).size.width,
                  child:
                  Container(
                      padding: EdgeInsets.all(2.0),
                      margin: const EdgeInsets.all(2.0),
                      decoration: BoxDecoration(
                          shape:
                          BoxShape.rectangle,
                          borderRadius:
                          BorderRadius
                              .circular(8.0),
                          border: Border.all(
                              color:
                              Colors.black),
                          color: Colors.white
                      ),
                      child:
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.zero,
                          ),
                        ),
                        onPressed: ()
                        {
                          print('Processing Cart Update:' + processingCartUpdate.toString());
                          print('Processing Cart:' + processingCart.toString());
                          if (posAndroidCartProductList.length > 0 && !processingCart && !processingCartUpdate) {
                            setState(() {
                              processingCart = true;
                              processingCartUpdate = true;
                            });

                            paymentStatus = 'N/A';
                            posAndroidInvoiceId = posId.toUpperCase() + '_' +
                                DateFormat('ddMMyyyy').format(DateTime.now()) + '_' +
                                DateFormat('HHmmss').format(DateTime.now());
                            Navigator.of(context).push<dynamic>(
                                MaterialPageRoute(builder: (BuildContext context) {
                                  return ShowPaymentModes();
                                })
                            ).then((value) {
                              if (value != null) {

                                posAndroidSelectedPaymentModeIndex = value;
                                posAndroidSelectedPaymentMode =
                                posAndroidPaymentModeList[posAndroidSelectedPaymentModeIndex];
                                print(posAndroidSelectedPaymentMode);
                                if (posAndroidSelectedPaymentMode == "CREDIT") {

                                  print('Requesting Mobile Number for this Invoice.');
                                  paymentStatus = 'PENDING';
                                  playWarningSoundFromCache();
                                  requestNumberMessage = '10-DIGIT MOBILE NUMBER';
                                  Navigator.of(context).push<dynamic>(
                                      MaterialPageRoute(builder: (BuildContext context) {
                                        return POSAndroidShowCustomers();
                                      })).then((value) {
                                    if(value != null)
                                    {
                                      if (value
                                          .toString()
                                          .length == 10 && isNumeric(value.toString())) {
                                        posAndroidCustomerMobileNumber = value.toString();
                                        print('Mobile Number for this invoice:' +
                                            posAndroidCustomerMobileNumber);
                                        posAndroidCustomerMobileNumber = value.toString();
                                        print('Saving Bill to Firebase');
                                        print(stockOutwardInvoiceDetails);
                                        dynamic invoiceDetails = selectedStockOutwardInvoice;
                                        invoiceDetails['paymentStatus'] = 'PENDING';
                                        invoiceDetails['paymentMode'] = 'CREDIT';
                                        invoiceDetails['customerId'] = selectedCustomerDetails['customerMobileNumber'];
                                        print('UPDATED INVOICE DETAILS:');
                                        print(invoiceDetails);
                                        print('Saving Bill to Firebase');
                                        playSaveToCartSoundFromCache();
                                        posAndroidBillDetails = {};
                                        posAndroidBillDetails['cartProducts'] = posAndroidCartProductList;
                                        posAndroidBillDetails['cartProductCount'] = posAndroidCartProductCount;
                                        posAndroidBillDetails['cartItemQty'] = posAndroidCartItemQty;
                                        posAndroidBillDetails['cartTotal'] = posAndroidCartTotal;
                                        posAndroidBillDetails['invoiceId'] = posAndroidInvoiceId;
                                        posAndroidBillDetails['paymentStatus'] = posAndroidPaymentStatus;
                                        posAndroidBillDetails['paymentMode'] = posAndroidSelectedPaymentMode;
                                        posAndroidBillDetails['customerMobileNumber'] = posAndroidCustomerMobileNumber;

                                        saveCartToFirebase();

                                      }
                                    }
                                    else
                                    {
                                      setState(() {
                                        processingCart = false;
                                        processingCartUpdate = false;
                                      });
                                    }
                                  });
                                }
                                else {
                                  paymentStatus = 'PAID';
                                  customerMobileNumber = 'N/A';
                                  playSaveToCartSoundFromCache();

                                  posAndroidBillDetails = {};
                                  posAndroidBillDetails['cartProducts'] = posAndroidCartProductList;
                                  posAndroidBillDetails['cartProductCount'] = posAndroidCartProductCount;
                                  posAndroidBillDetails['cartItemQty'] = posAndroidCartItemQty;
                                  posAndroidBillDetails['cartTotal'] = posAndroidCartTotal;
                                  posAndroidBillDetails['invoiceId'] = posAndroidInvoiceId;
                                  posAndroidBillDetails['paymentStatus'] = posAndroidPaymentStatus;
                                  posAndroidBillDetails['paymentMode'] = posAndroidSelectedPaymentMode;
                                  posAndroidBillDetails['customerMobileNumber'] = posAndroidCustomerMobileNumber;

                                  saveCartToFirebase();

                                }
                              }
                              else
                              {
                                setState(() {
                                  processingCart = false;
                                  processingCartUpdate = false;
                                });
                              }
                            });
                          }
                          else
                          {
                            setState(() {
                              processingCart = false;
                              processingCartUpdate = false;
                              FocusScope.of(context).requestFocus(qtyInputFocusNode);
                            });
                          }
                          // print('FocusScope -> Focus ->F6:Handled');
                        },
                        child: Row(children: [
                          Expanded(
                            flex:2,
                            child: FittedBox(
                              child: Text(posAndroidCartProductCount.toStringAsFixed(0),
                                style: const TextStyle(
                                  fontFamily: 'Montserrat',
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 48.0,
                                ),
                              ),
                            ),
                          ),
                          Expanded(
                            flex:2,
                            child: FittedBox(
                              child: Text(posAndroidCartItemQty.toStringAsFixed(2),
                                style: const TextStyle(
                                  fontFamily: 'Montserrat',
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 48.0,
                                  // backgroundColor: Colors.white,
                                ),
                              ),
                            ),
                          ),
                          Expanded(
                            flex:6,
                            child: FittedBox  (
                              child:
                              Text('\u20B9'  + posAndroidCartTotal.toStringAsFixed(0) + '/-',
                                style: const TextStyle(
                                  fontFamily: 'Montserrat',
                                  color: Colors.red,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 48.0,
                                  // backgroundColor: Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ]),
                      )),
                ),
                SizedBox(
                    width: MediaQuery
                        .of(context)
                        .size
                        .width,
                    height: appBar.preferredSize.height * 1,
                    child: Row(
                      children: [

                        Expanded(
                          flex:2,
                          child:
                          Container(
                            margin: const EdgeInsets.all(2.0),
                            decoration: BoxDecoration(
                                color: Colors.lightGreen,
                                // color:(_scrollablePositionedListFocusNode.hasFocus && highlightedListViewItemIndex == index) ? Colors.blue:Colors.white,
                                borderRadius:
                                const BorderRadius.all(Radius.circular(5.0)),
                                border: Border.all(color: Colors.blueGrey)),
                            child: SizedBox(
                              width: MediaQuery.of(context).size.width * 0.1,
                              height: appBar.preferredSize.height,
                              child:FittedBox(


                                child:
                                IconButton(
                                  style: ButtonStyle(
                                      backgroundColor: MaterialStatePropertyAll(Colors.white)
                                  ),
                                  icon:Icon(Icons.search_sharp),
                                  onPressed: () {
                                    searchTextInput = '';
                                    searchTextInputTextEditingController.text = searchTextInput;
                                    stockPositionTextSearchResultList = [];
                                    stockPositionSKUToProductDetailsMap.forEach((key, value) {
                                      stockPositionTextSearchResultList.add(value);
                                    });
                                    showSearchDialog();
                                  },
                                ),
                              ),
                            ),
                          ),
                        ),
                        Expanded(
                          flex:8,
                          child: Container(
                            padding: EdgeInsets.all(2.0),
                            margin: const EdgeInsets.all(2.0),
                            decoration: BoxDecoration(
                                shape:
                                BoxShape.rectangle,
                                borderRadius:
                                BorderRadius
                                    .circular(8.0),
                                border: Border.all(
                                    color:
                                    Colors.black),
                                color: Colors.white
                            ),
                            child: Row(
                              children: [
                                Expanded(
                                  flex:8,
                                  child:Container(
                                    height:100.0,
                                    child: TextField(
                                      focusNode: qtyInputFocusNode,
                                      controller:qtyTextController,
                                      // textCapitalization: TextCapitalization.characters,
                                      keyboardType: TextInputType.number,
                                      minLines: 3,
                                      maxLines: 3,
                                      //                    keyboardType: TextInputType.text,
                                      style:TextStyle(
                                        fontFamily: 'Montserrat',
                                        fontWeight:FontWeight.bold,
                                        fontSize: 24.0,
                                        color:Colors.black,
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
                                      onChanged: (value) {
                                        inputValue = value;
                                      },
                                      onSubmitted: (value) {
                                        inputValue = value;
                                        print(
                                            'RequestValue:inputValue:' + inputValue);
                                        if (!searchingBarCode) {
                                          if (inputValue != null &&
                                              inputValue.length > 0) {
                                            if (double.parse(inputValue.toString()) >=
                                                0) {
                                              // Navigator.of(context).pop();
                                              // Navigator.of(context).push<dynamic>(
                                              //     MaterialPageRoute(
                                              //         builder: (BuildContext context) {
                                              //           return AdminHomePage();
                                              //         }));
                                              productBarCodeInput =
                                                  inputValue.toString().trim();
                                              getProductDetailsFromFirebase();
                                            }
                                            else {
                                              qtyTextController.text = '0';
                                              FocusScope.of(context).requestFocus(
                                                  qtyInputFocusNode);
                                            }
                                          }
                                          else {
                                            if (cartProductListFocusNode
                                                .hasFocus) {
                                              print(
                                                  'Product List Node has Focus');
                                            }
                                            else {
                                              setState(() {
                                                searchingBarCode = false;
                                              });
                                              selectedCartProductName =
                                                  productBarCodeInput;
                                              playWarningSoundFromCache();
                                              logMessage = logMessage + '\n' +
                                                  'Requesting Price of nobarcode product';
                                              Navigator.of(context).push<
                                                  dynamic>(
                                                  MaterialPageRoute(
                                                      builder: (
                                                          BuildContext context) {
                                                        return POSRequestQty();
                                                      })).then((inputPrice) {
                                                logMessage =
                                                    logMessage + 'Returned Price:' +
                                                        inputPrice.toString();
                                                print('Returned Price:' +
                                                    inputPrice.toString());
                                                if (inputPrice != null) {
                                                  if (double.parse(
                                                      inputPrice
                                                          .toString()) >
                                                      0) {
                                                    String timeStamp = DateFormat(
                                                        'yyyymmddHHmmssSSS')
                                                        .format(
                                                        DateTime.now().add(
                                                            const Duration(
                                                                days: 0)));
                                                    double noBarCodePOSProductPrice = double
                                                        .parse(
                                                        inputPrice
                                                            .toString());

                                                    String noBarCodePOSProductCode = timeStamp;
                                                    String noBarCodePOSProductBarCode = timeStamp;
                                                    String noBarCodePOSProductName = noBarCodePOSProductCode;
                                                    String noBarCodePOSProductCategory = 'NOCATEGORY';
                                                    String noBarCodePOSProductBrand = 'NOBRAND';
                                                    String noBarCodePOSProductProductImageURL = 'https://firebasestorage.googleapis.com/v0/b/oshop-21421.appspot.com/o/organization%2Fkiranawala.jpg?alt=media&token=07614d66-6dbc-4e09-a2c5-7db7bf4efdad';

                                                    POSAndroidCartProduct cartProduct;
                                                    {
                                                      posAndroidCartProductCount =
                                                          posAndroidCartProductCount +
                                                              1;
                                                      posAndroidCartItemQty =
                                                          posAndroidCartItemQty + 1;
                                                      cartProduct =
                                                          POSAndroidCartProduct(
                                                              noBarCodePOSProductName,
                                                              noBarCodePOSProductCode,
                                                              noBarCodePOSProductBarCode,
                                                              noBarCodePOSProductPrice,
                                                              noBarCodePOSProductProductImageURL,
                                                              1,
                                                              int.parse(
                                                                  DateFormat(
                                                                      'yyyyMMddHHmmssSSS')
                                                                      .format(
                                                                      DateTime
                                                                          .now())),
                                                              noBarCodePOSProductCategory,
                                                              noBarCodePOSProductBrand
                                                          );
                                                      posAndroidCartTotal =
                                                          posAndroidCartTotal +
                                                              cartProduct
                                                                  .productPrice *
                                                                  1;
                                                      posAndroidCartProductMap[noBarCodePOSProductCode] =
                                                          cartProduct;
                                                    }
                                                    posAndroidCartProductList.clear();
                                                    for (int i = 0; i <
                                                        posAndroidCartProductMap
                                                            .length; i++) {
                                                      posAndroidCartProductList.add(
                                                          posAndroidCartProductMap
                                                              .values
                                                              .elementAt(
                                                              i));
                                                    }
                                                    posAndroidCartProductList.sort((
                                                        dynamic a,
                                                        dynamic b) {
                                                      return a.timeStamp
                                                          .compareTo(
                                                          b.timeStamp);
                                                    });
                                                    // Navigator.of(context).pop();
                                                    playUpdateCartItemSoundFromCache();
                                                    // saveCartToLiveNode();
                                                    setState(() {
                                                      searchingBarCode =
                                                      false;
                                                      stockPositionBarCodeSearchResultsMap =
                                                      {};
                                                      stockPositionBarCodeSearchResultsList =
                                                      [];
                                                      productBarCodeInput =
                                                      '';
                                                      qtyTextController
                                                          .clear();
                                                      FocusScope.of(context)
                                                          .requestFocus(
                                                          qtyInputFocusNode);
                                                    });
                                                  }
                                                }
                                                else
                                                {
                                                  playWarningSoundFromCache();
                                                  productBarCodeInput = '';
                                                  qtyTextController.clear();
                                                  FocusScope.of(context)
                                                      .requestFocus(
                                                      qtyInputFocusNode);
                                                }
                                              });
                                            }
                                          }
                                        }
                                        else {
                                          playWarningSoundFromCache();
                                          qtyTextController.text = '';
                                          FocusScope.of(context)
                                              .requestFocus(
                                              qtyInputFocusNode);
                                        }
                                      },
                                    ),
                                  ),
                                )
                              ],
                            ),
                          ),
                        ),
                      ]

              // Container(
              //   padding: EdgeInsets.all(2.0),
              //   margin: const EdgeInsets.all(2.0),
              //   decoration: BoxDecoration(
              //       shape:
              //       BoxShape.rectangle,
              //       borderRadius:
              //       BorderRadius
              //           .circular(8.0),
              //       border: Border.all(
              //           color:
              //           Colors.black),
              //       color: Colors.white
              //   ),
              //   child: Row(
              //     children: [
              //       Expanded(
              //         flex:8,
              //         child:Container(
              //           height:100.0,
              //           child: TextField(
              //             focusNode: qtyInputFocusNode,
              //             controller:qtyTextController,
              //             // textCapitalization: TextCapitalization.characters,
              //             keyboardType: TextInputType.number,
              //             minLines: 3,
              //             maxLines: 3,
              //             //                    keyboardType: TextInputType.text,
              //             style:TextStyle(
              //               fontFamily: 'Montserrat',
              //               fontWeight:FontWeight.bold,
              //               fontSize: 24.0,
              //               color:Colors.black,
              //             ),
              //             autofocus: true,
              //             textAlign: TextAlign.center,
              //             cursorColor: Colors.black,
              //             cursorWidth: 8.0,
              //             decoration: InputDecoration(
              //                 hintStyle: TextStyle(
              //                     fontFamily: 'Montserrat',
              //                     fontSize: 30.0,
              //                     fontWeight: FontWeight.bold)),
              //             onChanged: (value) {
              //               inputValue = value;
              //             },
              //             onSubmitted: (value) {
              //               inputValue = value;
              //               print(
              //                   'RequestValue:inputValue:' + inputValue);
              //               if (!searchingBarCode) {
              //                 if (inputValue != null &&
              //                     inputValue.length > 0) {
              //                   if (double.parse(inputValue.toString()) >=
              //                       0) {
              //                     // Navigator.of(context).pop();
              //                     // Navigator.of(context).push<dynamic>(
              //                     //     MaterialPageRoute(
              //                     //         builder: (BuildContext context) {
              //                     //           return AdminHomePage();
              //                     //         }));
              //                     productBarCodeInput =
              //                         inputValue.toString().trim();
              //                     getProductDetailsFromFirebase();
              //                   }
              //                   else {
              //                     qtyTextController.text = '0';
              //                     FocusScope.of(context).requestFocus(
              //                         qtyInputFocusNode);
              //                   }
              //                 }
              //                 else {
              //                   if (cartProductListFocusNode
              //                       .hasFocus) {
              //                     print(
              //                         'Product List Node has Focus');
              //                   }
              //                   else {
              //                     setState(() {
              //                       searchingBarCode = false;
              //                     });
              //                     selectedCartProductName =
              //                         productBarCodeInput;
              //                     playWarningSoundFromCache();
              //                     logMessage = logMessage + '\n' +
              //                         'Requesting Price of nobarcode product';
              //                     Navigator.of(context).push<
              //                         dynamic>(
              //                         MaterialPageRoute(
              //                             builder: (
              //                                 BuildContext context) {
              //                               return POSRequestQty();
              //                             })).then((inputPrice) {
              //                       logMessage =
              //                           logMessage + 'Returned Price:' +
              //                               inputPrice.toString();
              //                       print('Returned Price:' +
              //                           inputPrice.toString());
              //                       if (inputPrice != null) {
              //                         if (double.parse(
              //                             inputPrice
              //                                 .toString()) >
              //                             0) {
              //                           String timeStamp = DateFormat(
              //                               'yyyymmddHHmmssSSS')
              //                               .format(
              //                               DateTime.now().add(
              //                                   const Duration(
              //                                       days: 0)));
              //                           double noBarCodePOSProductPrice = double
              //                               .parse(
              //                               inputPrice
              //                                   .toString());
              //
              //                           String noBarCodePOSProductCode = timeStamp;
              //                           String noBarCodePOSProductBarCode = timeStamp;
              //                           String noBarCodePOSProductName = noBarCodePOSProductCode;
              //                           String noBarCodePOSProductCategory = 'NOCATEGORY';
              //                           String noBarCodePOSProductBrand = 'NOBRAND';
              //                           String noBarCodePOSProductProductImageURL = 'https://firebasestorage.googleapis.com/v0/b/oshop-21421.appspot.com/o/organization%2Fkiranawala.jpg?alt=media&token=07614d66-6dbc-4e09-a2c5-7db7bf4efdad';
              //
              //                           POSAndroidCartProduct cartProduct;
              //                           {
              //                             posAndroidCartProductCount =
              //                                 posAndroidCartProductCount +
              //                                     1;
              //                             posAndroidCartItemQty =
              //                                 posAndroidCartItemQty + 1;
              //                             cartProduct =
              //                                 POSAndroidCartProduct(
              //                                     noBarCodePOSProductName,
              //                                     noBarCodePOSProductCode,
              //                                     noBarCodePOSProductBarCode,
              //                                     noBarCodePOSProductPrice,
              //                                     noBarCodePOSProductProductImageURL,
              //                                     1,
              //                                     int.parse(
              //                                         DateFormat(
              //                                             'yyyyMMddHHmmssSSS')
              //                                             .format(
              //                                             DateTime
              //                                                 .now())),
              //                                     noBarCodePOSProductCategory,
              //                                     noBarCodePOSProductBrand
              //                                 );
              //                             posAndroidCartTotal =
              //                                 posAndroidCartTotal +
              //                                     cartProduct
              //                                         .productPrice *
              //                                         1;
              //                             posAndroidCartProductMap[noBarCodePOSProductCode] =
              //                                 cartProduct;
              //                           }
              //                           posAndroidCartProductList.clear();
              //                           for (int i = 0; i <
              //                               posAndroidCartProductMap
              //                                   .length; i++) {
              //                             posAndroidCartProductList.add(
              //                                 posAndroidCartProductMap
              //                                     .values
              //                                     .elementAt(
              //                                     i));
              //                           }
              //                           posAndroidCartProductList.sort((
              //                               dynamic a,
              //                               dynamic b) {
              //                             return a.timeStamp
              //                                 .compareTo(
              //                                 b.timeStamp);
              //                           });
              //                           // Navigator.of(context).pop();
              //                           playUpdateCartItemSoundFromCache();
              //                           // saveCartToLiveNode();
              //                           setState(() {
              //                             searchingBarCode =
              //                             false;
              //                             stockPositionBarCodeSearchResultsMap =
              //                             {};
              //                             stockPositionBarCodeSearchResultsList =
              //                             [];
              //                             productBarCodeInput =
              //                             '';
              //                             qtyTextController
              //                                 .clear();
              //                             FocusScope.of(context)
              //                                 .requestFocus(
              //                                 qtyInputFocusNode);
              //                           });
              //                         }
              //                       }
              //                       else
              //                       {
              //                         playWarningSoundFromCache();
              //                         productBarCodeInput = '';
              //                         qtyTextController.clear();
              //                         FocusScope.of(context)
              //                             .requestFocus(
              //                             qtyInputFocusNode);
              //                       }
              //                     });
              //                   }
              //                 }
              //               }
              //               else {
              //                 playWarningSoundFromCache();
              //                 qtyTextController.text = '';
              //                 FocusScope.of(context)
              //                     .requestFocus(
              //                     qtyInputFocusNode);
              //               }
              //             },
              //           ),
              //         ),
              //       )
              //     ],
              //   ),
              // )
          ),),
                SingleChildScrollView(
                  child:Column(
                    children: [
                     SizedBox(
                       height: (MediaQuery.of(context).size.height - (appBar.preferredSize.height * 5)),
                       child: RawKeyboardListener
                         (
                         focusNode: cartProductListFocusNode,
                         onKey: null,
                         child: Container(
                           margin: const EdgeInsets.all(2.0),
                           decoration: BoxDecoration(
                               shape:
                               BoxShape.rectangle,
                               borderRadius:
                               BorderRadius
                                   .circular(8.0),
                               border: Border.all(
                                   color:
                                   Colors.black),
                               color: Colors.white
                           ),
                           child: ScrollablePositionedList.builder(
                               itemScrollController: cartProductListItemScrollController,
                               itemPositionsListener: cartProductListItemPositionsListener,
                               scrollOffsetController: cartProductListScrollOffsetController,
                               reverse: false,
                               initialScrollIndex: 0,
                               scrollDirection: Axis.vertical,
                               itemCount: posAndroidCartProductList.length,
                               itemBuilder: (BuildContext context, int index) {
                                 return InkWell(
                                   focusColor: Colors.blue,
                                   hoverColor: Colors.blue,
                                   onTap: (){
                                     FocusScope.of(context).requestFocus(cartProductListFocusNode);
                                     print('clicked item $index');
                                     highlightedCartProductListViewItemIndex = index;
                                     // FocusScope.of(context).requestFocus(cartProductListFocusNode);
                                     POSAndroidCartProduct _cartProduct = posAndroidCartProductList[posAndroidCartProductList.length -
                                         1 - highlightedCartProductListViewItemIndex];
                                     // print(_cartProduct);
                                     // print(_cartProduct.productName);
                                     selectedCartProductName = _cartProduct.productName;
                                     selectedCartProductImage = _cartProduct.productImageURL;
                                     selectedCartProductPrice =
                                         double.parse(_cartProduct.productPrice.toString());
                                     selectedCartProductQty =
                                         double.parse(_cartProduct.qtyInCart.toString());

                                     playWarningSoundFromCache();
                                     Navigator.of(context).push<dynamic>(
                                         MaterialPageRoute(
                                             builder: (BuildContext context) {
                                               return POSRequestQty();
                                             })).then((returnedQty) {
                                       // print('Revised Qty:' + returnedQty.toString());
                                       if(returnedQty != null) {
                                         if (double.parse(returnedQty.toString()) >
                                             0) {
                                           double revisedQty = double.parse(
                                               returnedQty.toString());
                                           // print('Updating Product Details with Revised Qty');
                                           posAndroidCartItemQty =
                                               posAndroidCartItemQty -
                                                   _cartProduct.qtyInCart +
                                                   revisedQty;
                                           posAndroidCartTotal =posAndroidCartTotal -
                                               (_cartProduct.productPrice *
                                                   _cartProduct.qtyInCart) +
                                               (_cartProduct.productPrice *
                                                   revisedQty);
                                           _cartProduct.qtyInCart = revisedQty;
                                           _cartProduct.timeStamp = int.parse(
                                               DateFormat('yyyyMMddHHmmssSSS')
                                                   .format(
                                                   DateTime.now()));

                                           posAndroidCartProductMap[_cartProduct.productSKU
                                               .toString()] = _cartProduct;
                                           playAddToCartSoundFromCache();
                                         }
                                         else if (double.parse(
                                             returnedQty.toString()) == 0) {
                                           posAndroidCartProductCount =posAndroidCartProductCount - 1;
                                           posAndroidCartItemQty =posAndroidCartItemQty -
                                               _cartProduct.qtyInCart;
                                           posAndroidCartTotal =posAndroidCartTotal -
                                               (_cartProduct.productPrice *
                                                   _cartProduct.qtyInCart);
                                           posAndroidCartProductMap.remove(
                                               _cartProduct.productSKU.toString());
                                           // playRemoveFromCartSoundFromCache();
                                           playRemoveFromCartSoundFromCache();
                                         }
                                       }
                                       posAndroidCartProductList.clear();
                                       for (int i = 0; i <
                                           posAndroidCartProductMap.length; i++) {
                                         posAndroidCartProductList.add(
                                             posAndroidCartProductMap.values.elementAt(i));
                                       }
                                       posAndroidCartProductList.sort((dynamic a, dynamic b) {
                                         return a.timeStamp.compareTo(b.timeStamp);
                                       });
                                       // Navigator.of(context).pop();
                                       // saveCartToLiveNode();
                                       setState(() {
                                         searchingBarCode = false;
                                         stockPositionBarCodeSearchResultsMap = {};
                                         stockPositionBarCodeSearchResultsList = [];
                                         productBarCodeInput = '';
                                         qtyTextController
                                             .clear();
                                         FocusScope.of(context).requestFocus(
                                             qtyInputFocusNode);

                                         highlightedCartProductListViewItemIndex = 0;
                                         if (posAndroidCartProductList.length > 1) {
                                           scrollToCartProductListViewItem(highlightedCartProductListViewItemIndex);
                                         }
                                         // itemScrollController.scrollTo(index:highlightedListViewItemIndex, duration: Duration(seconds: 1));
                                       });
                                     });
                                   },
                                   child:
                                   SizedBox(
                                     height:appBar.preferredSize.height * 2,
                                     child: Container(
                                       margin: const EdgeInsets.all(2.0),
                                       decoration: BoxDecoration(
                                           color: (highlightedCartProductListViewItemIndex == index && cartProductListFocusNode.hasFocus)
                                               ? Colors.lightGreen:((highlightedCartProductListViewItemIndex == index && qtyInputFocusNode.hasFocus)?Colors.blue:Colors.white),
                                           // color:(_scrollablePositionedListFocusNode.hasFocus && highlightedListViewItemIndex == index) ? Colors.blue:Colors.white,
                                           borderRadius:
                                           const BorderRadius.all(Radius.circular(5.0)),
                                           border: Border.all(color: Colors.blueGrey)),
                                       child: SizedBox(
                                         height: appBar.preferredSize.height * 2,
                                         child: Row(
                                           children: <Widget>[
                                             Expanded(
                                               flex: 4,
                                               child:
                                               Stack(
                                                 children: <Widget>[
                                                   Padding(
                                                     padding: const EdgeInsets.all(8.0),
                                                     child: Container(
                                                       height: (MediaQuery.of(context)
                                                           .size
                                                           .height -
                                                           appBar.preferredSize.height * 6) *
                                                           0.25,
                                                       //margin: new EdgeInsets.only(left: 46.0),
                                                       decoration: new BoxDecoration(
                                                         shape: BoxShape.rectangle,
                                                         color: new Color(0xFFFFFFFF),
                                                         borderRadius:
                                                         new BorderRadius.circular(2.0),
                                                         image: DecorationImage(
                                                           image: NetworkImage(
                                                               posAndroidCartProductList[posAndroidCartProductList.length - index - 1].productImageURL),
                                                           fit: BoxFit.contain,
                                                         ),
                                                       ),
                                                     ),
                                                   ),
                                                   Positioned(
                                                     bottom:0,
                                                     right:0,
                                                     child: Container(
                                                       decoration: new BoxDecoration(
                                                           shape: BoxShape.rectangle,
                                                           color:Colors.yellowAccent),
                                                       child: Text(
                                                         "\u20B9" +
                                                             posAndroidCartProductList[posAndroidCartProductList.length - index - 1].productPrice.toString(),
                                                         style: TextStyle(
                                                             color: Colors.black,
                                                             fontSize: 18.0,
                                                             fontWeight: FontWeight.bold,
                                                             fontFamily: "Montserrat"),
                                                       ),
                                                     ),
                                                   ),
                                                 ],
                                               ),
                                             ),
                                             Expanded(
                                               flex: 8,
                                               child: Column(children: <Widget>[
                                                 Expanded(
                                                   flex: 2,
                                                   child: Center(
                                                     child: Text(
                                                       posAndroidCartProductList[posAndroidCartProductList.length -
                                                           index -
                                                           1]
                                                           .productName
                                                           .toUpperCase(),
                                                       maxLines: 3,
                                                       style: const TextStyle(
                                                           color: Colors.black,
                                                           fontWeight:
                                                           FontWeight.bold,
                                                           fontFamily: "Montserrat"),
                                                     ),
                                                   ),
                                                 ),
                                                 Expanded(
                                                   flex: 2,
                                                   child: SizedBox(
                                                     height: appBar.preferredSize.height * 1,
                                                     child: Row(
                                                       children: [
                                                         Expanded(
                                                           flex: 4,
                                                           child: Padding(
                                                             padding:
                                                             const EdgeInsets.all(2.0),
                                                             child: Container(
                                                               //margin: new EdgeInsets.only(left: 46.0),
                                                               decoration: BoxDecoration(
                                                                   shape: BoxShape.rectangle,
                                                                   borderRadius:
                                                                   BorderRadius.circular(
                                                                       4.0),
                                                                   border: Border.all(
                                                                       color: Colors.black),
                                                                   color: Colors.white
                                                               ),
                                                               child: Center(
                                                                 child: FittedBox(
                                                                   fit: BoxFit.contain,
                                                                   child: Text(
                                                                     posAndroidCartProductList[posAndroidCartProductList
                                                                         .length -
                                                                         index -
                                                                         1]
                                                                         .qtyInCart
                                                                         .toStringAsFixed(2),
                                                                     style: const TextStyle(
                                                                       fontFamily:
                                                                       'Montserrat',
                                                                       color: Colors.red,
                                                                       fontWeight:
                                                                       FontWeight.bold,
                                                                       fontSize: 36.0,
                                                                       backgroundColor: Colors.white,
                                                                     ),
                                                                   ),
                                                                 ),
                                                               ),
                                                             ),
                                                           ),
                                                         ),
                                                         Expanded(
                                                             flex: 6,
                                                             child: Padding(
                                                               padding:
                                                               const EdgeInsets.all(2.0),
                                                               child: Container(
                                                                 //margin: new EdgeInsets.only(left: 46.0),
                                                                 decoration: BoxDecoration(
                                                                     shape:
                                                                     BoxShape.rectangle,
                                                                     borderRadius:
                                                                     BorderRadius
                                                                         .circular(8.0),
                                                                     border: Border.all(
                                                                         color:
                                                                         Colors.black),
                                                                     color: Colors.white
                                                                 ),
                                                                 child: Center(
                                                                   child: FittedBox(
                                                                     fit: BoxFit.contain,
                                                                     child: Text(
                                                                       '\u20B9${(posAndroidCartProductList[posAndroidCartProductList.length - index - 1].productPrice * posAndroidCartProductList[posAndroidCartProductList.length - index - 1].qtyInCart).toStringAsFixed(2)}/-',
                                                                       style:
                                                                       const TextStyle(
                                                                         fontFamily:
                                                                         'Montserrat',
                                                                         color: Colors.black,
                                                                         fontWeight:
                                                                         FontWeight.bold,
                                                                         fontSize: 36.0,
                                                                         backgroundColor: Colors.white,
                                                                       ),
                                                                     ),
                                                                   ),
                                                                 ),
                                                               ),
                                                             )),
                                                       ],
                                                     ),
                                                   ),
                                                 ),
                                               ]),
                                             ),
                                           ],
                                         ),
                                       ),
                                     ),
                                   ),
                                 );
                               }),
                         ),
                       ),
                     ),
                    ]
                  )
                )
              ]
            ),
          ),
          bottomNavigationBar: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          unselectedItemColor: Colors.white,
          backgroundColor: Colors.blue,
          selectedItemColor: Colors.white,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined, color: Colors.white),
              label: 'HOME',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.barcode_reader, color: Colors.white),
              label: 'SCAN BARCODE',
            ),
            // BottomNavigationBarItem(
            //   icon: Icon(Icons.edit_note, color: Colors.white),
            //   label: 'ENTER BARCODE',
            // ),
            BottomNavigationBarItem(
              icon: Icon(Icons.text_snippet_outlined, color: Colors.white),
              label: 'TEXT SEARCH',
            ),

          ],
          onTap: (index) {
            switch (index) {
              case 0:
                // Navigator.of(context).push<dynamic>(
                //     MaterialPageRoute(builder: (BuildContext context){
                //       return BarCodeScanner();
                //     })).then((value){
                //   if (value != null && value
                //       .toString()
                //       .length > 0) {
                //     print('Scanned BarCode:' + value.toString());
                //     productBarCodeInput = value.toString();
                //     productBarCodeTextEditingController.text = '';
                //     // if(!kIsWeb)
                //     //   {
                //     getProductDetailsFromFirebase();
                //     //   }
                //     // else {
                //     //   getProductDetailsFromCache();
                //     // }
                //   }
                // });
                break;
              // case 1:
              //   getBarCode();
              //   break;
              case 2:
                searchTextInput = '';
                searchTextInputTextEditingController.text = searchTextInput;
                stockPositionTextSearchResultList = [];
                stockPositionSKUToProductDetailsMap.forEach((key, value) {
                  stockPositionTextSearchResultList.add(value);
                });
                showSearchDialog();
                break;
              case 3:
                break;
            }
          },
        ),
      )
     )
      );
  }

  showSearchDialog() async{
    setState(() {
      searchingBarCode = true;
      stockPositionBarCodeSearchResultsList = <stockPositionProductDetails>[];
      stockPositionBarCodeSearchResultsMap = <int, stockPositionProductDetails>{};
    });

    searchTextInput = '';
    searchTextInputTextEditingController.text = searchTextInput;
    stockPositionTextSearchResultList = [];
    stockPositionSKUToProductDetailsMap.forEach((key, value) {
      stockPositionTextSearchResultList.add(value);
    });

    Navigator.of(context).push<dynamic>(
        MaterialPageRoute(builder: (BuildContext context) {
          return AlgoliaSearchAndroid();
        })).then((POSTextBasedProductLookupReturnedValue) {
      if (POSTextBasedProductLookupReturnedValue != null) {
        stockPositionProductDetails textBasedProductLookupResult = POSTextBasedProductLookupReturnedValue;

        stockPositionProductSearchResult = POSTextBasedProductLookupReturnedValue;
        print(stockPositionProductSearchResult.productSKU.toString());
        print(stockPositionProductSearchResult.productName.toString());


        stockPositionBarCodeSearchResultsMap[stockPositionProductSearchResult.productSKU] = stockPositionProductSearchResult;
        barCodeToProductDetailsMap2[stockPositionProductSearchResult.productBarCode.toString()] = stockPositionProductSearchResult;


        stockPositionBarCodeSearchResultsMap.forEach((key, value) {
          stockPositionBarCodeSearchResultsList.add(value);
        });

        print('getProductDetailsFromFirebase -> Search Result List Size ->' +
            stockPositionBarCodeSearchResultsMap.length.toString());
        // setState(() {
        //   retrievingProductDetails = false;
        // });

                if (stockPositionBarCodeSearchResultsMap.isEmpty) {
                  if (kDebugMode) {
                    print('Barcode Search returned no results!!' + productBarCodeInput);
                  }
                  playWarningSoundFromCache();
                  // requestNumberMessage = 'PRICE';
                  selectedCartProductName = productBarCodeInput;


                  Navigator.of(context).push<dynamic>(
                      MaterialPageRoute(
                          builder: (BuildContext context) {
                            return POSRequestQty();
                          })).then((inputPrice) {
                    if (inputPrice != null)
                    {
                      // print('Returned Price:' + inputPrice.toString());
                      if (double.parse(inputPrice.toString()) > 0) {
                        String timeStamp = DateFormat(
                            'yyyymmddHHmmssSSS').format(
                            DateTime.now().add(const Duration(days: 0)));

                        posAndroidNoSKUBarCodeMap[int.parse(timeStamp)] = productBarCodeInput;
                        posAndroidNoSKUBarCodeList = [];
                        posAndroidNoSKUBarCodeMap.forEach((key, value){
                          posAndroidNoSKUBarCodeList.add(value);
                        });

                        double noBarCodePOSProductPrice = double.parse(
                            inputPrice.toString());
                        String noBarCodePOSProductCode = timeStamp;
                        String noBarCodePOSProductBarCode = productBarCodeInput;
                        String noBarCodePOSProductName = productBarCodeInput;
                        String noBarCodePOSProductCategory = 'NOCATEGORY';
                        String noBarCodePOSProductBrand = 'NOBRAND';
                        String noBarCodePOSProductProductImageURL = 'https://firebasestorage.googleapis.com/v0/b/oshop-21421.appspot.com/o/organization%2Fkiranawala.jpg?alt=media&token=07614d66-6dbc-4e09-a2c5-7db7bf4efdad';

                        POSAndroidCartProduct cartProduct;
                        {
                          posAndroidCartProductCount =posAndroidCartProductCount + 1;
                          posAndroidCartItemQty =posAndroidCartItemQty + 1;
                          cartProduct = POSAndroidCartProduct(
                              noBarCodePOSProductName,
                              noBarCodePOSProductCode,
                              noBarCodePOSProductBarCode,
                              noBarCodePOSProductPrice,
                              noBarCodePOSProductProductImageURL,
                              1,
                              int.parse(
                                  DateFormat('yyyyMMddHHmmssSSS').format(
                                      DateTime.now())),
                              noBarCodePOSProductCategory,
                              noBarCodePOSProductBrand
                          );
                          posAndroidCartTotal =
                              posAndroidCartTotal + cartProduct.productPrice * 1;
                          posAndroidCartProductMap[noBarCodePOSProductCode] =
                              cartProduct;
                        }
                        posAndroidCartProductList.clear();
                        for (int i = 0; i < posAndroidCartProductMap.length; i++) {
                          posAndroidCartProductList.add(
                              posAndroidCartProductMap.values.elementAt(i));
                        }
                        posAndroidCartProductList.sort((dynamic a, dynamic b) {
                          return a.timeStamp.compareTo(b.timeStamp);
                        });
                        // Navigator.of(context).pop();
                        playUpdateCartItemSoundFromCache();
                        // saveCartToLiveNode();
                        setState(() {
                          searchingBarCode = false;
                          stockPositionBarCodeSearchResultsMap = {};
                          stockPositionBarCodeSearchResultsList = [];
                          productBarCodeInput = '';
                          qtyTextController.clear();
                          FocusScope.of(context).requestFocus(
                              qtyInputFocusNode);

                          // if (posAndroidCartProductList.length > 1) {
                          //   scrollToCartProductListViewItem(0);
                          // }

                          highlightedCartProductListViewItemIndex = 0;

                          if (posAndroidCartProductList.length > 0) {
                            scrollToCartProductListViewItem(
                                highlightedCartProductListViewItemIndex);
                          }
                        });
                        // scrollToCartProductListViewItem(
                        //     highlightedCartProductListViewItemIndex);
                        FocusScope.of(context).requestFocus(
                            qtyInputFocusNode);
                      }
                      else {
                        // playRemoveFromCartSoundFromCache();
                        playUpdateCartItemSoundFromCache();
                        FocusScope.of(context).requestFocus(
                            qtyInputFocusNode);
                      }
                    }
                    else {
                      productBarCodeInput = '';
                      qtyTextController.clear();

                      playUpdateCartItemSoundFromCache();
                      FocusScope.of(context).requestFocus(
                          qtyInputFocusNode);
                    }

                    setState(() {
                      searchingBarCode = false;
                    });
                  });
                }
                else if (stockPositionBarCodeSearchResultsMap.length == 1) {
                  stockPositionBarCodeSearchResultsMap.forEach((key, value) {
                    // if (kDebugMode) {
                    //   print(value.productCategory);
                    // }
                    productSearchResult2 = value;

                    if (value.productCategory == 'NON-LEAFY VEG' ||
                        value.productCategory == 'LOOSE GROCERY' ||
                        value.productCategory == 'LOOSE KIRANA' ||
                        value.productCategory == 'LEAFY VEG') {
                      // if (kDebugMode) {
                      //   print('Requesting Product Quantity');
                      // }
                      selectedCartProductName = value.productName;
                      selectedCartProductImage = value.productImageURL;
                      selectedCartProductPrice = value.productPrice.toDouble();
                      selectedCartProductQty = 1.0;
                      playWarningSoundFromCache();
                      Navigator.of(context).push<dynamic>(
                          MaterialPageRoute(builder: (BuildContext context) {
                            return POSRequestQty();
                          })).then((inputQty) {
                        print('Returned Qty:' + inputQty.toString());
                        if (inputQty == null) {
                          // playSoundFromCache();
                          setState(() {
                            searchingBarCode = false;
                            stockPositionBarCodeSearchResultsMap = {};
                            stockPositionBarCodeSearchResultsList = [];
                            productBarCodeInput = '';
                            qtyTextController.clear();
                            FocusScope.of(context).requestFocus(
                                qtyInputFocusNode);

                            if (posAndroidCartProductList.length > 1) {
                              highlightedCartProductListViewItemIndex =
                              0;
                              scrollToCartProductListViewItem(
                                  highlightedCartProductListViewItemIndex);
                            }
                            // itemScrollController.scrollTo(index:highlightedListViewItemIndex, duration: Duration(seconds: 1));
                          });
                        }
                        else if (double.parse(inputQty.toString()) > 0) {
                          requiredQty =
                              double.parse(inputQty.toString());
                          POSAndroidCartProduct cartProduct;
                          if (posAndroidCartProductMap.containsKey(
                              value.productSKU.toString())) {
                            cartProduct =
                            posAndroidCartProductMap[value.productSKU
                                .toString()]!;
                            cartProduct.qtyInCart =
                                cartProduct.qtyInCart + requiredQty;
                            posAndroidCartItemQty =posAndroidCartItemQty + requiredQty;
                            cartProduct.timeStamp = int.parse(
                                DateFormat('yyyyMMddHHmmssSSS').format(
                                    DateTime.now()));
                            posAndroidCartTotal =posAndroidCartTotal +
                                (cartProduct.productPrice * requiredQty);
                            posAndroidCartProductMap[value.productSKU
                                .toString()] = cartProduct;
                          }
                          else {
                            posAndroidCartProductCount =posAndroidCartProductCount + 1;
                            posAndroidCartItemQty =posAndroidCartItemQty + requiredQty;
                            cartProduct = POSAndroidCartProduct(
                                stockPositionBarCodeSearchResultsMap[value
                                    .productSKU]!.productName
                                    .toString(),
                                stockPositionBarCodeSearchResultsMap[value
                                    .productSKU]!.productSKU
                                    .toString(),
                                stockPositionBarCodeSearchResultsMap[value
                                    .productSKU]!.productBarCode
                                    .toString(),
                                stockPositionBarCodeSearchResultsMap[value
                                    .productSKU]!.productPrice,
                                stockPositionBarCodeSearchResultsMap[value
                                    .productSKU]!.productImageURL,
                                requiredQty,
                                int.parse(DateFormat('yyyyMMddHHmmssSSS').format(
                                    DateTime.now())),
                                stockPositionBarCodeSearchResultsMap[value.productSKU]!
                                    .productCategory,
                                stockPositionBarCodeSearchResultsMap[value.productSKU]!
                                    .productBrand
                            );
                            posAndroidCartTotal =posAndroidCartTotal +
                                cartProduct.productPrice *
                                    requiredQty;
                            posAndroidCartProductMap[value.productSKU
                                .toString()] = cartProduct;
                          }
                          posAndroidCartProductList.clear();
                          for (int i = 0; i <
                              posAndroidCartProductMap.length; i++) {
                            posAndroidCartProductList.add(
                                posAndroidCartProductMap.values.elementAt(i));
                          }
                          posAndroidCartProductList.sort((dynamic a, dynamic b) {
                            return a.timeStamp.compareTo(b.timeStamp);
                          });
                          playUpdateCartItemSoundFromCache();
                          // saveCartToLiveNode();
                          setState(() {
                            searchingBarCode = false;
                            stockPositionBarCodeSearchResultsMap = {};
                            stockPositionBarCodeSearchResultsList = [];
                            productBarCodeInput = '';
                            qtyTextController.clear();
                            FocusScope.of(context).requestFocus(
                                qtyInputFocusNode);
                            if (posAndroidCartProductList.length > 1) {
                              scrollToCartProductListViewItem(0);
                            }
                          });
                        }
                        else {
                          // playSoundFromCache();
                          // saveCartToLiveNode();
                          setState(() {
                            searchingBarCode = false;
                            stockPositionBarCodeSearchResultsMap = {};
                            stockPositionBarCodeSearchResultsList = [];
                            productBarCodeInput = '';
                            qtyTextController.clear();
                            FocusScope.of(context).requestFocus(
                                qtyInputFocusNode);
                            if (posAndroidCartProductList.length > 1) {
                              highlightedCartProductListViewItemIndex = 0;
                              scrollToCartProductListViewItem(
                                  highlightedCartProductListViewItemIndex);
                            }
                          });
                        }
                      });
                    }
                    else {
                      requiredQty = 1;
                      POSAndroidCartProduct cartProduct;
                      if (posAndroidCartProductMap.containsKey(value.productSKU.toString())) {
                        cartProduct = posAndroidCartProductMap[value.productSKU.toString()]!;
                        cartProduct.qtyInCart = cartProduct.qtyInCart + 1;
                        cartProduct.timeStamp = int.parse(
                            DateFormat('yyyyMMddHHmmssSSS').format(DateTime.now()));
                        posAndroidCartItemQty =posAndroidCartItemQty + requiredQty;
                        posAndroidCartTotal =
                            posAndroidCartTotal + cartProduct.productPrice * requiredQty;
                        posAndroidCartProductMap[value.productSKU.toString()] = cartProduct;
                        playAddToCartSoundFromCache();
                      }
                      else {
                        posAndroidCartProductCount =posAndroidCartProductCount + 1;
                        posAndroidCartItemQty =posAndroidCartItemQty + requiredQty;
                        cartProduct = POSAndroidCartProduct(
                            stockPositionBarCodeSearchResultsMap[value.productSKU]!
                                .productName
                                .toString(),
                            stockPositionBarCodeSearchResultsMap[value.productSKU]!
                                .productSKU
                                .toString(),
                            stockPositionBarCodeSearchResultsMap[value.productSKU]!
                                .productBarCode
                                .toString(),
                            stockPositionBarCodeSearchResultsMap[value.productSKU]!
                                .productPrice,
                            stockPositionBarCodeSearchResultsMap[value.productSKU]!
                                .productImageURL,
                            requiredQty,
                            int.parse(DateFormat('yyyyMMddHHmmssSSS')
                                .format(DateTime.now())),
                            stockPositionBarCodeSearchResultsMap[value.productSKU]!
                                .productCategory,
                            stockPositionBarCodeSearchResultsMap[value.productSKU]!
                                .productBrand
                        );
                        posAndroidCartTotal =
                            posAndroidCartTotal + cartProduct.productPrice * requiredQty;
                        posAndroidCartProductMap[value.productSKU.toString()] = cartProduct;
                        playAddToCartSoundFromCache();
                      }

                      posAndroidCartProductList.clear();

                      for (int i = 0; i < posAndroidCartProductMap.length; i++) {
                        posAndroidCartProductList.add(posAndroidCartProductMap.values.elementAt(i));
                      }
                      posAndroidCartProductList.sort((dynamic a, dynamic b) {
                        return a.timeStamp.compareTo(b.timeStamp);
                      });

                      // saveCartToLiveNode();
                      setState(() {
                        searchingBarCode = false;
                        stockPositionBarCodeSearchResultsMap = {};
                        stockPositionBarCodeSearchResultsList = [];
                        productBarCodeInput = '';
                        qtyTextController
                            .clear();
                        FocusScope.of(context).requestFocus(
                            qtyInputFocusNode);

                        highlightedCartProductListViewItemIndex = 0;
                        if (posAndroidCartProductList.length > 1) {
                          scrollToCartProductListViewItem(
                              highlightedCartProductListViewItemIndex);
                        }
                      });
                    }
                  });
                }
                else if (stockPositionBarCodeSearchResultsMap.length > 1) {
                  print('getProductDetailsFromFirebase:productBarCodeInput ' +
                      productBarCodeInput + ': Duplicates Found');

                  playWarningSoundFromCache();
                  Navigator.of(context).push<dynamic>(
                      MaterialPageRoute(builder: (BuildContext context) {
                        return ShowBarCodeDuplicates();
                      })).then((value) {
                    print('ShowBarCodeDuplicates -> Value Returned');
                    print(value);
                    if (value != null) {
                      requiredQty = 1;
                      POSAndroidCartProduct cartProduct;
                      if (posAndroidCartProductMap.containsKey(value.productSKU.toString())) {
                        cartProduct = posAndroidCartProductMap[value.productSKU.toString()]!;
                        cartProduct.qtyInCart = cartProduct.qtyInCart + 1;
                        cartProduct.timeStamp = int.parse(
                            DateFormat('yyyyMMddHHmmssSSS').format(DateTime.now()));
                        posAndroidCartItemQty =posAndroidCartItemQty + requiredQty;
                        posAndroidCartTotal =
                            posAndroidCartTotal + cartProduct.productPrice * requiredQty;
                        posAndroidCartProductMap[value.productSKU.toString()] = cartProduct;
                      } else {
                        posAndroidCartProductCount =posAndroidCartProductCount + 1;
                        posAndroidCartItemQty =posAndroidCartItemQty + requiredQty;
                        cartProduct = POSAndroidCartProduct(
                          stockPositionBarCodeSearchResultsMap[value.productSKU]!
                              .productName
                              .toString(),
                          stockPositionBarCodeSearchResultsMap[value.productSKU]!
                              .productSKU
                              .toString(),
                          stockPositionBarCodeSearchResultsMap[value.productSKU]!
                              .productBarCode
                              .toString(),
                          stockPositionBarCodeSearchResultsMap[value.productSKU]!
                              .productPrice,
                          stockPositionBarCodeSearchResultsMap[value.productSKU]!
                              .productImageURL,
                          requiredQty,
                          int.parse(DateFormat('yyyyMMddHHmmssSSS')
                              .format(DateTime.now())
                          ),
                          stockPositionBarCodeSearchResultsMap[value.productSKU]!
                              .productCategory,
                          stockPositionBarCodeSearchResultsMap[value.productSKU]!
                              .productBrand,

                        );
                        posAndroidCartTotal =
                            posAndroidCartTotal + cartProduct.productPrice * requiredQty;
                        posAndroidCartProductMap[value.productSKU.toString()] = cartProduct;
                      }
                      posAndroidCartProductList.clear();
                      for (int i = 0; i < posAndroidCartProductMap.length; i++) {
                        posAndroidCartProductList.add(posAndroidCartProductMap.values.elementAt(i));
                      }
                      posAndroidCartProductList.sort((dynamic a, dynamic b) {
                        return a.timeStamp.compareTo(b.timeStamp);
                      });
                      playAddToCartSoundFromCache();
                      // saveCartToLiveNode(posAndroidCartProductList);
                      setState(() {
                        searchingBarCode = false;
                        stockPositionBarCodeSearchResultsMap = {};
                        stockPositionBarCodeSearchResultsList = [];
                        productBarCodeInput = '';
                        qtyTextController.clear();
                        FocusScope.of(context).requestFocus(
                            qtyInputFocusNode);

                        // // highlightedListViewItemIndex = 0;
                        if (posAndroidCartProductList.length > 1) {
                          highlightedCartProductListViewItemIndex = 0;
                          scrollToCartProductListViewItem(
                              highlightedCartProductListViewItemIndex);
                        }

                        // playSoundFromCache();
                        // if (kDebugMode) {
                        //   print(posAndroidCartProductList);
                        // }
                      });
                    }
                    else {
                      productBarCodeInput = '';
                      qtyTextController.clear();
                      FocusScope.of(context).requestFocus(
                          qtyInputFocusNode);
                      setState(() {
                        searchingBarCode = false;
                      });
                    }
                  });
                }
                else {
                  setState(() {
                    searchingBarCode = false;
                  });
                  if (kDebugMode) {
                    print('barCodeSearchResultsMap is not Empty.');
                    logMessage = logMessage + '\n' + 'Barcode Search Returned nothing!!';
                    // print('Barcode Search Returned nothing!!');
                  }
                  playWarningSoundFromCache();
                  selectedCartProductName = productBarCodeInput;
                  Navigator.of(context).push<dynamic>(
                      MaterialPageRoute(
                          builder: (BuildContext context) {
                            return POSRequestQty();
                          })).then((inputPrice) {
                    // print('Returned Price:' + inputPrice.toString());
                    if (inputPrice != null) {
                      if (double.parse(inputPrice.toString()) > 0) {
                        String timeStamp = DateFormat(
                            'yyyymmddHHmmssSSS').format(
                            DateTime.now().add(const Duration(days: 0)));
                        double noBarCodePOSProductPrice = double.parse(
                            inputPrice.toString());
                        String noBarCodePOSProductCode = timeStamp;
                        String noBarCodePOSProductBarCode = timeStamp;
                        String noBarCodePOSProductName = timeStamp;
                        String noBarCodePOSProductCategory = 'NOCATEGORY';
                        String noBarCodePOSProductBrand = 'NOBRAND';
                        String noBarCodePOSProductProductImageURL = 'https://firebasestorage.googleapis.com/v0/b/oshop-21421.appspot.com/o/organization%2Fkiranawala.jpg?alt=media&token=07614d66-6dbc-4e09-a2c5-7db7bf4efdad';

                        POSAndroidCartProduct cartProduct;
                        {
                          posAndroidCartProductCount =posAndroidCartProductCount + 1;
                          posAndroidCartItemQty =posAndroidCartItemQty + 1;
                          cartProduct = POSAndroidCartProduct(
                              noBarCodePOSProductName,
                              noBarCodePOSProductCode,
                              noBarCodePOSProductBarCode,
                              noBarCodePOSProductPrice,
                              noBarCodePOSProductProductImageURL,
                              1,
                              int.parse(
                                  DateFormat('yyyyMMddHHmmssSSS').format(
                                      DateTime.now())),
                              noBarCodePOSProductCategory,
                              noBarCodePOSProductBrand
                          );
                          posAndroidCartTotal =
                              posAndroidCartTotal + cartProduct.productPrice * 1;
                          posAndroidCartProductMap[noBarCodePOSProductCode] =
                              cartProduct;
                        }
                        posAndroidCartProductList.clear();
                        for (int i = 0; i < posAndroidCartProductMap.length; i++) {
                          posAndroidCartProductList.add(
                              posAndroidCartProductMap.values.elementAt(i));
                        }
                        posAndroidCartProductList.sort((dynamic a, dynamic b) {
                          return a.timeStamp.compareTo(b.timeStamp);
                        });
                        // Navigator.of(context).pop();
                        playUpdateCartItemSoundFromCache();
                        // saveCartToLiveNode(posAndroidCartProductList);
                        setState(() {
                          searchingBarCode = false;
                          stockPositionBarCodeSearchResultsMap = {};
                          stockPositionBarCodeSearchResultsList = [];
                          productBarCodeInput = '';
                          qtyTextController.clear();
                          FocusScope.of(context).requestFocus(
                              qtyInputFocusNode);

                          if (posAndroidCartProductList.length > 1) {
                            highlightedCartProductListViewItemIndex = 0;
                            scrollToCartProductListViewItem(
                                highlightedCartProductListViewItemIndex);
                          }

                          // highlightedListViewItemIndex = 0;
                          // if(posAndroidCartProductList.length > 1)
                          // {
                          //   scrollToItem(highlightedListViewItemIndex);
                          // }
                          // itemScrollController.scrollTo(index:highlightedListViewItemIndex, duration: Duration(seconds: 1));
                        });
                      }
                      else {
                        // playRemoveFromCartSoundFromCache();
                        productBarCodeInput = '';
                        qtyTextController.clear();
                        playUpdateCartItemSoundFromCache();
                        FocusScope.of(context).requestFocus(
                            qtyInputFocusNode);
                        if (posAndroidCartProductList.length > 1) {
                          highlightedCartProductListViewItemIndex = 0;
                          scrollToCartProductListViewItem(
                              highlightedCartProductListViewItemIndex);
                        }
                      }
                    }
                    else {
                      // playRemoveFromCartSoundFromCache();
                      productBarCodeInput = '';
                      qtyTextController.clear();
                      playUpdateCartItemSoundFromCache();
                      FocusScope.of(context).requestFocus(
                          qtyInputFocusNode);
                      if (posAndroidCartProductList.length > 1) {
                        highlightedCartProductListViewItemIndex = 0;
                        scrollToCartProductListViewItem(
                            highlightedCartProductListViewItemIndex);
                      }
                    }
                  });
                }
              }
            });
          }

}
