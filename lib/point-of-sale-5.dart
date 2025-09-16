import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:ansimart/home-page-list-view-search.dart';
import 'package:ansimart/inventory-cleaner.dart';
import 'package:ansimart/inventory-manager.dart';
import 'package:ansimart/point-of-sale.dart';
import 'package:ansimart/point-of-sale/barcode-scanner.dart';
import 'package:ansimart/point-of-sale/pos-request-qty.dart';
import 'package:ansimart/product-update-request-barcode.dart';
import 'package:ansimart/request-cart-product-qty.dart';
import 'package:ansimart/request-no-sku-product-price.dart';
import 'package:ansimart/request-pos-nobarcode-name-and-number.dart';
import 'package:ansimart/request-number.dart';
import 'package:ansimart/retrieve-and-show-stock-inward-for-date-standalone2.dart';
import 'package:ansimart/show-barcode-duplicates.dart';
import 'package:ansimart/show-carts-on-hold-2.dart';
import 'package:ansimart/pos-android-show-customers.dart';
import 'package:ansimart/show-customers.dart';
import 'package:ansimart/show-payment-modes-2.dart';
import 'package:ansimart/show-stock-inward-invoices.dart';
import 'package:ansimart/show-stock-outward-invoices-pos.dart';
import 'package:ansimart/show-stock-outward-invoices-live.dart';
import 'package:ansimart/show-stock-outward-products-invoices-standalone.dart';
import 'package:ansimart/stock-outward-between-dates.dart';
import 'package:ansimart/store-admin.dart';
import 'package:ansimart/store-selection.dart';
import 'package:ansimart/text-based-product-lookup.dart';
// import 'package:just_audio/just_audio.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:intl/intl.dart';
import 'package:validators/validators.dart';
import 'add-grn-step-1.dart';
import 'add-product-request-barcode.dart';
import 'admin-home-page.dart';
import 'algolia-product-name-lookup-standalone.dart';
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

List<Map<String,dynamic>> stockOutwardAggregatesByDateList = [];

FocusNode productBarcodeInputFocusNode = new FocusNode();
Map<String, dynamic> selectedCustomerDetails = {};
bool creditCustomerDetailsAvailable = false;

Map<String, dynamic> cart1 = {};
Map<String, dynamic> cart2 = {};
Map<String, dynamic> cart3 = {};
Map<String, dynamic> cart4 = {};

bool cart1OnHold = false;
bool cart2OnHold = false;
bool cart3OnHold = false;
bool cart4OnHold = false;

int cartsOnHold = 0;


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
// String posId = 'POS_12';
// String storeId = 'KIRANAWALA_STORE_11';
// bool creditCustomerDetailsAvailable = false;


dynamic selectedInvoiceProduct;

class CartProduct {
  String productName;
  String productSKU;
  String productBarCode;
  num productPrice;
  String productImageURL;
  num qtyInCart;
  int timeStamp;
  String productCategory;
  String productBrand;

  CartProduct(this.productName, this.productSKU, this.productBarCode,
      this.productPrice, this.productImageURL, this.qtyInCart,this.timeStamp,this.productCategory, this.productBrand);
}

List<CartProduct> cartProducts = <CartProduct>[];
Map<String, CartProduct> cartProductMap = <String, CartProduct>{};

List<String>  paymentModeList = ['CASH', 'BANK-CARD', 'FOOD-CARD', 'UPI', 'CREDIT'];

int cartsOnHoldCount = 0;
List<dynamic> cartsOnHoldList = [];

int selectedPaymentModeIndex = 0;
String selectedPaymentMode = 'CASH';
String paymentStatus = 'PAID';

bool productSnapshotListAvailable = false;
bool productSnapshotListLoading = false;


String invoiceId = '';
String invoiceDate = '';
String invoiceTime = '';
String customerMobileNumber = '';
String customerName = '';


List<dynamic> productListFromSelectedInvoice = [];
dynamic selectedStockOutwardInvoice = {};
dynamic stockOutwardInvoiceDetails = {};

List<dynamic> productSnapshotList = [];
Map<dynamic, dynamic> productSnapshotMap = {};

bool processingCart = false;
double customerWalletBalance = 0;
List<dynamic> customerWalletBalanceHistory = [];

double cartTotal = 0.0;
bool clearCartEnabled = false;
bool processingCartUpdate = false;
bool retrievingCustomerInvoices = false;
int cartProductCount = 0;
double cartItemQty = 0;
int skuToUpdate = 0;

class PointOfSale5 extends StatefulWidget {
  final String title = "KIRANAWALA";

  const PointOfSale5({super.key});

  @override
  _PointOfSale5State createState() =>
      _PointOfSale5State();
}

class _PointOfSale5State extends State<PointOfSale5> {
  _PointOfSale5State() : super();

  final GlobalKey<ScaffoldState> _pointOfSale2StateKey = GlobalKey();
  List<GlobalKey> salePositionListItemKeys = [];

  late AppBar appBar;
  Color stockOutwardListViewItemHighlightedColor = Colors.green;
  int highlightedCartProductListViewItemIndex = 0;

  int stockOutwardSearchTextResultCount = 0;
  double stockOutwardSearchTextResultQty = 0.0;
  double stockOutwardSearchTextResultValue = 0;

  final ItemScrollController posProductListItemScrollController =
      ItemScrollController();
  final ScrollOffsetController posProductListItemScrollOffsetController =
      ScrollOffsetController();
  final ItemPositionsListener posProductListItemPositionsListener =
      ItemPositionsListener.create();

  FocusNode cartProductListFocusNode = FocusNode();
  FocusNode posBarCodeTextFormFieldFocusNode = FocusNode();
  FocusNode posBarCodeTextInputFocusNode = FocusNode();

  TextEditingController productBarCodeTextEditingController = new TextEditingController();
  TextEditingController noBarCodeProductPriceTextEditingController = new TextEditingController();


  List<dynamic> posSearchTextResultList = [];

  bool productSnapshotListAvailable = false;
  bool productSnapshotListLoading = false;


  int posCartsOnHold =0;
  bool posCart1OnHold = false;
  bool posCart2OnHold = false;
  bool posCart3OnHold = false;
  bool posCart4OnHold = false;


  TextEditingController posBarCodeSearchTextEditingController = new TextEditingController();

  String productBarCodeInput = '';

  Map<String, dynamic> stockOutwardProductMap = {};
  Map<String, Map<String,dynamic>> stockOutwardMapByDate = new Map<String, Map<String, dynamic>>();
  Map<String, Map<String,dynamic>> stockOutwardAggregatesByDate = new Map<String, Map<String, dynamic>>();
  Map<String, dynamic> stockOutwardInvoiceMap = {};

  String posProductBarCodeInput = '';

  int dayCount = 0;
  int daysProcessed = 0;
  DateTime stockOutwardStartDateAsDateTime = DateTime.now();
  DateTime stockOutwardEndDateAsDateTime = DateTime.now();
  String stockOutwardStartDateAsDDMMMYYYY = DateFormat('ddMMMyyyy').format(DateTime.now()).toUpperCase();
  String stockOutwardEndDateAsDDMMMYYYY = DateFormat('ddMMMyyyy').format(DateTime.now()).toUpperCase();
  String stockOutwardStartDateAsYYYYMMDD = DateFormat('yyyyMMdd').format(DateTime.now()).toUpperCase();
  String stockOutwardEndDateAsYYYYMMDD = DateFormat('yyyyMMdd').format(DateTime.now()).toUpperCase();

  String invoiceId = '';
  String invoiceDate = '';
  String invoiceTime = '';
  String customerMobileNumber = '';
  String customerName = '';

  int cartsOnHoldCount = 0;

  int selectedPaymentModeIndex = 0;
  String selectedPaymentMode = 'CASH';
  String paymentStatus = 'PAID';

  clearCart() {

    FirebaseDatabase
        .instance
        .ref()
        .child('stores')
        .child('KIRANAWALA_STORE_11')
        .child('currentInvoice')
        .remove()
        .then((result) {
      print(
          'Current Invoice cleared Successfully.');
    });

    cartProducts.clear();
    cartProductMap = {};
    cartProductCount = 0;
    cartItemQty = 0;
    cartTotal = 0;

    creditCustomerDetailsAvailable = false;
    customerMobileNumber = '1234567890';

    // playSoundFromCache();
    setState(() {
      processingCart = false;
      processingCartUpdate = false;
      FocusScope.of(context).requestFocus(productBarcodeInputFocusNode);
    });
  }

  List<dynamic> billedProducts = [];
  double requiredQty = 1;
  bool searchingBarCode = false;
  bool processingCart = false;

  final ItemScrollController cartProductListItemScrollController = ItemScrollController();
  final ScrollOffsetController cartProductListScrollOffsetController = ScrollOffsetController();
  final ItemPositionsListener cartProductListItemPositionsListener = ItemPositionsListener.create();

  getFullProductListForStoreONCE()
  {
    fullProductSnapshotForStoreAvailable = false;
    fullProductSnapshotForStoreLoading = true;
    List<Future> futures = [];

    stockPositionBarCodeToProductDetailsMap = {};
    stockPositionSKUToProductDetailsMap = {};
    stockPositionBarCodeToProductDetailsMap = {};

    String recentStockOutwardDate = 'N/A';
    String recentStockOutwardTime = 'N/A';
    String recentStockOutwardTimeStamp = 'N/A';
    int recentStockOutwardTimeAsMilliSecondsSinceEpoch = 0;

    num stockInwardTillDate = 0;
    num stockOutwardTillDate = 0;
    String recentStockInwardDate = 'N/A';
    String recentStockInwardTime = 'N/A';
    String recentStockPositionResetDate = 'N/A';
    String recentStockPositionResetTime = 'N/A';
    num recentStockInwardQty = 0;


    FirebaseDatabase.instance.ref().child('stores/KIRANAWALA_STORE_11/products').once().then((DatabaseEvent databaseEvent) {
      print('Received Update From Store');
      print('Point Of Sale (2) -> getFullProductListForStoreONCE -> Processing DatabaseEvent');
      print('Product Update In Progress:' + productUpdateInProgress.toString());


      if (databaseEvent != null && databaseEvent.snapshot != null && databaseEvent.snapshot.value != null) {
        productSnapshotUpdateAvailable = true;
        print(
            'Point Of Sale (2) -> getFullProductListForStore -> Product Snapshot update Available:' +
                productSnapshotUpdateAvailable.toString());
        // print(databaseEvent.snapshot.value);
        imProductSnapshotMap = databaseEvent.snapshot.value as Map;
        print(
            'Point Of Sale (2) -> getFullProductListForStore -> productSnapshotMap -> Size' +
                imProductSnapshotMap.length.toString());

        imProductSnapshotList = [];

        imProductSnapshotMap.forEach((key, value) {
          if (value['title'] != null && value['imageurl'] != null) {
            // print(value);
            imProductSnapshotList.add(value);
            imProductCodeToProductBasicDetailsMap[int.parse(
                value['productcode'].toString())] =
                imProductBasicDetails(
                    value['title'],
                    value['price'],
                    value['productcode'],
                    value['barcode'],
                    value['imageurl'],
                    value['category'],
                    value['brand'],
                    value['status'],
                    value['status'],
                    'N/A',
                    'N/A',
                    'N/A',
                    'N/A',
                    'N/A',
                    'N/A',
                  value['recentAccessTimeStamp'],
                );

            imProductBarCodeToProductBasicDetailsMap[value['barcode']
                .toString()] =
                imProductBasicDetails(
                    value['title'],
                    value['price'],
                    value['productcode'],
                    value['barcode'],
                    value['imageurl'],
                    value['category'],
                    value['brand'],
                    value['status'],
                    value['status'],
                    'N/A',
                    'N/A',
                    'N/A',
                    'N/A',
                    'N/A',
                    'N/A',
                  value['recentAccessTimeStamp'],
                );

            imProductBasicDetailsList.add(
                imProductBasicDetails(
                    value['title'],
                    value['price'],
                    value['productcode'],
                    value['barcode'],
                    value['imageurl'],
                    value['category'],
                    value['brand'],
                    value['status'],
                    value['status'],
                    'N/A',
                    'N/A',
                    'N/A',
                    'N/A',
                    'N/A',
                    'N/A',
                  value['recentAccessTimeStamp']
                ));

            stockPositionProductDetails l_stockPositionProductDetails = stockPositionProductDetails
              (
                value['title'].toUpperCase(),
                double.parse(value['price'].toString()),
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
              value['status'],
              value['recentAccessTimeStamp'],
            );

            stockPositionBarCodeToProductDetailsMap[value['barcode']
                .toString()] = l_stockPositionProductDetails;
            stockPositionSKUToProductDetailsMap[int.parse(
                value['productcode'].toString())] =
                l_stockPositionProductDetails;


            storeLoadingSuccessful = true;
            retrievingProductsNode = false;


            // print('Adding SKU to the Futures List' + value['productcode'].toString() + ' For Stock Position');
            futures.add(FirebaseDatabase.instance
                .ref()
                .child('stores')
                .child('KIRANAWALA_STORE_11')
                .child('stockPosition')
                .child(value['productcode'].toString())
                .once());
          }
          else {
            if (kDebugMode) {
              // print('Something wrong with Product Details JSON!!');
            }
            // print(value);
          }
        });

        if (kDebugMode) {
          print('Finished Processing Of Full Product Snapshot For Store');
          print('Product Count From Snapshot :' +
              imProductSnapshotList.length.toString());
          print('Product Count From Snapshot :' +
              imProductBarCodeToProductBasicDetailsMap.length.toString());
          print('Product Count After Processing For StockPosition :' +
              stockPositionSKUToProductDetailsMap.length.toString());
        }


        // futures.add(FirebaseDatabase.instance
        //     .ref()
        //     .child('stores')
        //     .child('KIRANAWALA_STORE_11')
        //     .child('stockPosition')
        //     .child('220910120856')
        //     .once());
        Future.wait<dynamic>(futures).then((List<dynamic> responses) {
          // print(responses.length.toString());
          responses.forEach((dynamic response) {
            // print(response);

            DatabaseEvent stockPositionDatabaseEvent = response;
            // print(databaseEvent.snapshot.value);
            // stockPositionDatabaseEvent snapshot = response.;
            if (stockPositionDatabaseEvent.snapshot.value != null) {
              Map<dynamic, dynamic> stockPositionSnapshot =
              stockPositionDatabaseEvent.snapshot.value as Map;
              // print(stockPositionSnapshot);
              // print('stockPosition available for SKU' + stockPositionSnapshot['productSKU'].toString());

              // print(stockPositionSnapshot);
              String recentStockOutwardDate = 'N/A';
              String recentStockOutwardTime = 'N/A';
              String recentStockOutwardTimeStamp = 'N/A';
              int recentStockOutwardTimeAsMilliSecondsSinceEpoch = 0;

              num stockInwardTillDate = 0;
              num stockOutwardTillDate = 0;
              String recentStockInwardDate = 'N/A';
              String recentStockInwardTime = 'N/A';
              String recentStockPositionResetDate = 'N/A';
              String recentStockPositionResetTime = 'N/A';
              num recentStockInwardQty = 0;

              if (stockPositionSnapshot['stockInwardTillDate'] != null) {
                stockInwardTillDate = num.parse(
                    stockPositionSnapshot['stockInwardTillDate']
                        .toString());
              }

              if (stockPositionSnapshot['stockOutwardTillDate'] != null) {
                stockOutwardTillDate =
                    num.parse(stockPositionSnapshot['stockOutwardTillDate']
                        .toString());
              }

              if (stockPositionSnapshot['recentStockInwardDate'] !=
                  null) {
                recentStockInwardDate =
                    stockPositionSnapshot['recentStockInwardDate']
                        .toString()
                        .toUpperCase();
              }
              if (stockPositionSnapshot['recentStockInwardTime'] !=
                  null) {
                recentStockInwardTime =
                    stockPositionSnapshot['recentStockInwardTime']
                        .toString()
                        .toUpperCase();
              }
              if (stockPositionSnapshot['recentStockPositionResetDate'] !=
                  null) {
                recentStockPositionResetDate =
                    stockPositionSnapshot['recentStockPositionResetDate']
                        .toString()
                        .toUpperCase();
              }
              if (stockPositionSnapshot['recentStockPositionResetTime'] !=
                  null) {
                recentStockPositionResetTime =
                    stockPositionSnapshot['recentStockPositionResetTime']
                        .toString()
                        .toUpperCase();
              }


              if (stockPositionSnapshot['recentStockOutwardDate'] !=
                  null) {
                recentStockOutwardDate =
                    stockPositionSnapshot['recentStockOutwardDate']
                        .toString()
                        .toUpperCase();
              }

              if (stockPositionSnapshot['recentStockOutwardTime'] !=
                  null) {
                recentStockOutwardTime =
                    stockPositionSnapshot['recentStockOutwardTime']
                        .toString()
                        .toUpperCase();
              }

              if (stockPositionSnapshot['recentStockOutwardTimeStamp'] !=
                  null) {
                recentStockOutwardTimeStamp =
                    stockPositionSnapshot['recentStockOutwardTimeStamp']
                        .toString()
                        .toUpperCase();
              }

              if (stockPositionSnapshot['recentStockOutwardTimeAsMilliSecondsSinceEpoch'] !=
                  null &&
                  stockPositionSnapshot['recentStockOutwardTimeAsMilliSecondsSinceEpoch'] !=
                      'N/A') {
                recentStockOutwardTimeAsMilliSecondsSinceEpoch =
                    int.parse(
                        stockPositionSnapshot['recentStockOutwardTimeAsMilliSecondsSinceEpoch']
                            .toString());
              }

              if (stockPositionSnapshot['recentStockInwardQty'] !=
                  null &&
                  stockPositionSnapshot['recentStockInwardQty'] !=
                      'N/A') {
                recentStockInwardQty =
                    double.parse(
                        stockPositionSnapshot['recentStockInwardQty']
                            .toString());
              }


              if (stockPositionSnapshot['productName'] != null) {
                // print(value);
                stockPositionProductDetails l_stockPositionProductDetails = stockPositionProductDetails
                  (
                    stockPositionSnapshot['productName'],
                    stockPositionSnapshot['productPrice'],
                    int.parse(
                        stockPositionSnapshot['productSKU'].toString()),
                    stockPositionSnapshot['productBarCode'],
                    stockPositionSnapshot['productImageURL'],
                    stockPositionSnapshot['productCategory'],
                    stockPositionSnapshot['productBrand'],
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
                  stockPositionSnapshot['productStatus'],
                  stockPositionSnapshot['productStatus'],
                );
                // print('StockPositionProductDetails');
                // print(l_stockPositionProductDetails.productName);
                // print(stockPositionSnapshot['productName']);
                stockPositionSKUToProductDetailsMap[int.parse(
                    stockPositionSnapshot['productSKU'].toString())] =
                    l_stockPositionProductDetails;
                stockPositionBarCodeToProductDetailsMap[stockPositionSnapshot['productBarCode']
                    .toString()] = l_stockPositionProductDetails;
                // print(stockPositionSKUToProductDetailsMap.length.toString());
              }
            }
          });
          if (kDebugMode) {
            print('All Products retrieved from Stock Position Node');
            print('Product Count with Stock Position :' +
                stockPositionSKUToProductDetailsMap.length.toString());
          }
          stockPositionProductDetailsList = [];
          stockPositionSKUToProductDetailsMap.forEach((key, value) {
            stockPositionProductDetailsList.add(value);
          });

          // stockPositionProductDetailsList.forEach((element) {
          //   stockPositionProductSearchResult = element;
          //   FirebaseDatabase.instance
          //       .ref()
          //       .child('Stores')
          //       .child('KisnaMart')
          //       .child('Inventory')
          //       .child('ProductBasicDetails')
          //       .child(stockPositionProductSearchResult.productSKU.toString())
          //       .set(<String, dynamic>{
          //     'BarCode': stockPositionProductSearchResult
          //         .productBarCode.toString(),
          //     'SKU': stockPositionProductSearchResult.productSKU,
          //     'Name': stockPositionProductSearchResult
          //         .productName.toUpperCase(),
          //     'Price': num.parse(stockPositionProductSearchResult
          //         .productPrice.toString()),
          //     'Category': stockPositionProductSearchResult.productCategory.toString().toUpperCase(),
          //     'Brand': stockPositionProductSearchResult
          //         .productBrand.toUpperCase(),
          //     'ImageURL': stockPositionProductSearchResult
          //         .productImageURL,
          //     'Availability':'OUT-OF-STOCK'
          //   }).then((value) {
          //     print('Product Details uploaded successfully');
          //   });
          // });

          Navigator.push<dynamic>(context,
              MaterialPageRoute<dynamic>(builder: (context) {
                return const HomePageListViewSearch();
              }));
        });
      }
      else {
        setState(() {
          imProductSnapshotListAvailable = true;
          imProductSnapshotListLoading = false;
        });
      }
    });

  }

  Future getBarCode() async {

    setState(() {
      searchingBarCode = true;
      stockPositionBarCodeSearchResultsList = <stockPositionProductDetails>[];
      stockPositionBarCodeSearchResultsMap = <int, stockPositionProductDetails>{};
    });

    Navigator.of(context).push<dynamic>(
        MaterialPageRoute<dynamic>(builder: (BuildContext context) {
          return const UpdateProductRequestBarCode();
        })).then((dynamic value){
          print('PointOfSale -> getBarCode -> AddProductRequestBarCode -> returned Value -> ' + value.toString());
      if(value != null)
      {
        productBarCodeInput = value.toString().toLowerCase();
        if(productBarCodeInput.isNotEmpty)
        {
          if(!kIsWeb)
          {
            getProductDetailsFromFirebase();
          }
          else
          {
            getProductDetailsFromCache();
          }
        }
        else
        {
          setState(() {
            retrievingProductDetails = false;
            searchingBarCode = false;
          });
        }
      }
      else
      {
        setState(() {
          retrievingProductDetails = false;
          searchingBarCode = false;
        });
      }
    });
  }


  saveCartToLiveNode(List<CartProduct> _cartProducts) {
    billedProducts = [];

    for (CartProduct _cartProduct in _cartProducts) {
      saveSingleProductStockOutwardToFirebase(_cartProduct);
      billedProducts.add(
          {
            'productBarCode': _cartProduct.productBarCode,
            'productCode': _cartProduct.productSKU,
            'productName': _cartProduct.productName,
            'productPrice': _cartProduct.productPrice.toStringAsFixed(2),
            'productImageURL': _cartProduct.productImageURL,
            'productBilledQty': _cartProduct.qtyInCart.toStringAsFixed(2),
            'productBrand': _cartProduct.productBrand,
            'productCategory': _cartProduct.productCategory,
          });
    }

    dynamic stockOutwardInvoiceDetails = {
      'billedProducts': billedProducts,
      'cartProductCount': cartProductCount,
      'cartItemQty': cartItemQty,
      'cartValue': cartTotal,
    };

    FirebaseDatabase
        .instance
        .ref()
        .child('stores')
        .child('KIRANAWALA_STORE_11')
        .child('currentInvoice')
        .set(stockOutwardInvoiceDetails)
        .then((result) {
      print(
          'Current Invoice updated Successfully.');
    });
  }

  saveStockOutwardInvoiceToFirebase(invoiceDetails) {
    // print('saveStockOutwardInvoiceToFirebase:invoiceDetails:');
    // print(invoiceDetails);
    FirebaseDatabase
        .instance
        .ref()
        .child('stores')
        .child('KIRANAWALA_STORE_11')
        .child('stockOutwardInvoices')
        .child(invoiceId)
        .set(invoiceDetails)
        .then((result) {
      // print(
      //     'Stock Outward Invoice saved Successfully. Invoice Id: ' +
      //         invoiceId);
    });

    FirebaseDatabase
        .instance
        .ref()
        .child('stores')
        .child('KIRANAWALA_STORE_11')
        .child('stockOutwardInvoicesByDateAsYYYYMMDD')
        .child(invoiceDetails['invoiceDate'])
        .child(invoiceId)
        .set(invoiceDetails)
        .then((result) {
      // print(
      //     'Stock Outward Invoice saved Successfully. Invoice Id: ' + invoiceId);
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
        .child(invoiceId)
        .set(invoiceDetails)
        .then((result) {
      // print(
      //     'Stock Outward Invoice saved Successfully. Invoice Ifd: ' +
      //         invoiceId);
    });


    FirebaseDatabase
        .instance
        .ref()
        .child('stores')
        .child('KIRANAWALA_STORE_11')
        .child('stockOutwardCreditInvoicesByDateAsYYYYMMDD')
        .child(invoiceDetails['invoiceDate'])
        .child(invoiceId)
        .set(invoiceDetails)
        .then((result) {
      // print(
      //     'Stock Outward Invoice saved Successfully. Invoice Id: ' + invoiceId);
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
        .child(customerMobileNumber)
        .child(invoiceId)
        .set(invoiceDetails)
        .then((result) {
      // print(
      //     'Stock Outward Invoice saved Successfully. Invoice Id: ' + invoiceId);
      // playSaveToCartSoundFromCache();
      // saveCartToFirebase(cartProducts);
      // clearCart();
    });
  }

  Future scrollToCartProductListViewItem(int index) async {
    cartProductListItemScrollController.scrollTo(
        index: index, duration: Duration(seconds: 1));
    // productBarcodeInputFocusNode.requestFocus();
  }

  void getProductDetailsFromFirebase() {
    setState(() {
      stockPositionBarCodeSearchResultsList = <stockPositionProductDetails>[];
      stockPositionBarCodeSearchResultsMap = <int, stockPositionProductDetails>{};
    });

    print('getProductDetailsFromFirebase:productBarCodeInput' + productBarCodeInput);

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

          // barCodeSearchResultsMap2[int.parse(key)] =
          //
          //     stockPositionProductDetails
          //       (
          //         value['title'],
          //         value['price'],
          //         int.parse(value['productcode'].toString()),
          //         value['barcode'].toString(),
          //         value['imageurl'],
          //         value['category'],
          //         value['brand'],
          //         recentStockOutwardDate,
          //         recentStockOutwardTime,
          //         recentStockOutwardTimeStamp,
          //         recentStockOutwardTimeAsMilliSecondsSinceEpoch,
          //         stockInwardTillDate,
          //         stockOutwardTillDate,
          //         recentStockInwardDate,
          //         recentStockInwardTime,
          //         recentStockPositionResetDate,
          //         recentStockPositionResetTime,
          //         recentStockInwardQty
          //     );

          // ProductBasicDetails(
          // value['title'],
          // value['price'],
          // value['productcode'],
          // value['barcode'],
          // value['imageurl'],
          // value['category'],
          // value['brand'],
          // 'N/A',
          // 'N/A',
          // 'N/A');

          stockPositionBarCodeSearchResultsMap[int.parse(key)] =
              stockPositionProductDetails
                (
                  value['title'],
                  value['price'],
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
                value['price'],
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

          print('getProductDetailsFromFirebase -> Search Result List Size ->' + stockPositionBarCodeSearchResultsMap.length.toString() );
          setState(() {
            retrievingProductDetails = false;
          });

          if (stockPositionBarCodeSearchResultsMap.isEmpty) {
            // if (kDebugMode) {
            //   print('Barcode Search returned no results!!');
            // }
            playWarningSoundFromCache();
            // requestNumberMessage = 'PRICE';
            requestNumberMessage = productBarCodeInput;
            Navigator.of(context).push<dynamic>(
                MaterialPageRoute(
                    builder: (BuildContext context) {
                      return RequestNumber();
                    })).then((inputPrice) {
              if (inputPrice != null) {
                // print('Returned Price:' + inputPrice.toString());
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

                  CartProduct cartProduct;
                  {
                    cartProductCount = cartProductCount + 1;
                    cartItemQty = cartItemQty + 1;
                    cartProduct = CartProduct(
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
                    cartTotal =
                        cartTotal + cartProduct.productPrice * 1;
                    cartProductMap[noBarCodePOSProductCode] =
                        cartProduct;
                  }
                  cartProducts.clear();
                  for (int i = 0; i < cartProductMap.length; i++) {
                    cartProducts.add(
                        cartProductMap.values.elementAt(i));
                  }
                  cartProducts.sort((dynamic a, dynamic b) {
                    return a.timeStamp.compareTo(b.timeStamp);
                  });
                  // Navigator.of(context).pop();
                  playUpdateCartItemSoundFromCache();
                  saveCartToLiveNode(cartProducts);
                  setState(() {
                    searchingBarCode = false;
                    stockPositionBarCodeSearchResultsMap = {};
                    stockPositionBarCodeSearchResultsList = [];
                    productBarCodeInput = '';
                    productBarCodeTextEditingController.clear();
                    FocusScope.of(context).requestFocus(
                        productBarcodeInputFocusNode);

                    if (cartProducts.length > 1) {
                      scrollToCartProductListViewItem(0);
                    }

                    // highlightedListViewItemIndex = 0;
                    // if(cartProducts.length > 1)
                    // {
                    //   scrollToItem(highlightedListViewItemIndex);
                    // }
                    // itemScrollController.scrollTo(index:highlightedListViewItemIndex, duration: Duration(seconds: 1));
                  });
                }
                else {
                  // playRemoveFromCartSoundFromCache();
                  playUpdateCartItemSoundFromCache();
                  FocusScope.of(context).requestFocus(
                      productBarcodeInputFocusNode);
                }
              }
              else {
                // playRemoveFromCartSoundFromCache();
                playUpdateCartItemSoundFromCache();
                FocusScope.of(context).requestFocus(
                    productBarcodeInputFocusNode);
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
                  if (double.parse(inputQty.toString()) > 0) {
                    requiredQty =
                        double.parse(inputQty.toString());
                    CartProduct cartProduct;
                    if (cartProductMap.containsKey(
                        value.productSKU.toString())) {
                      cartProduct =
                      cartProductMap[value.productSKU
                          .toString()]!;
                      cartProduct.qtyInCart =
                          cartProduct.qtyInCart + requiredQty;
                      cartItemQty = cartItemQty + requiredQty;
                      cartProduct.timeStamp = int.parse(
                          DateFormat('yyyyMMddHHmmssSSS').format(
                              DateTime.now()));
                      cartTotal = cartTotal +
                          (cartProduct.productPrice * requiredQty);
                      cartProductMap[value.productSKU
                          .toString()] = cartProduct;
                    }
                    else {
                      cartProductCount = cartProductCount + 1;
                      cartItemQty = cartItemQty + requiredQty;
                      cartProduct = CartProduct(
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
                      cartTotal = cartTotal +
                          cartProduct.productPrice *
                              requiredQty;
                      cartProductMap[value.productSKU
                          .toString()] = cartProduct;
                    }
                    cartProducts.clear();
                    for (int i = 0; i <
                        cartProductMap.length; i++) {
                      cartProducts.add(
                          cartProductMap.values.elementAt(i));
                    }
                    cartProducts.sort((dynamic a, dynamic b) {
                      return a.timeStamp.compareTo(b.timeStamp);
                    });
                    playUpdateCartItemSoundFromCache();
                    saveCartToLiveNode(cartProducts);
                    setState(() {
                      searchingBarCode = false;
                      stockPositionBarCodeSearchResultsMap = {};
                      stockPositionBarCodeSearchResultsList = [];
                      productBarCodeInput = '';
                      productBarCodeTextEditingController
                          .clear();
                      FocusScope.of(context).requestFocus(
                          productBarcodeInputFocusNode);
                      if (cartProducts.length > 1) {
                        scrollToCartProductListViewItem(0);
                      }
                    });
                  }
                  else {
                    playSoundFromCache();
                    saveCartToLiveNode(cartProducts);
                    setState(() {
                      searchingBarCode = false;
                      stockPositionBarCodeSearchResultsMap = {};
                      stockPositionBarCodeSearchResultsList = [];
                      productBarCodeInput = '';
                      productBarCodeTextEditingController
                          .clear();
                      productBarCodeTextEditingController.clear();
                      FocusScope.of(context).requestFocus(
                          productBarcodeInputFocusNode);
                      if (cartProducts.length > 1) {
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
                CartProduct cartProduct;
                if (cartProductMap.containsKey(value.productSKU.toString())) {
                  cartProduct = cartProductMap[value.productSKU.toString()]!;
                  cartProduct.qtyInCart = cartProduct.qtyInCart + 1;
                  cartProduct.timeStamp = int.parse(
                      DateFormat('yyyyMMddHHmmssSSS').format(DateTime.now()));
                  cartItemQty = cartItemQty + requiredQty;
                  cartTotal =
                      cartTotal + cartProduct.productPrice * requiredQty;
                  cartProductMap[value.productSKU.toString()] = cartProduct;
                }
                else
                {
                  cartProductCount = cartProductCount + 1;
                  cartItemQty = cartItemQty + requiredQty;
                  cartProduct = CartProduct(
                      stockPositionBarCodeSearchResultsMap[value.productSKU]!
                          .productName
                          .toString(),
                      stockPositionBarCodeSearchResultsMap[value.productSKU]!
                          .productSKU
                          .toString(),
                      stockPositionBarCodeSearchResultsMap[value.productSKU]!
                          .productBarCode
                          .toString(),
                      stockPositionBarCodeSearchResultsMap[value.productSKU]!.productPrice,
                      stockPositionBarCodeSearchResultsMap[value.productSKU]!
                          .productImageURL,
                      requiredQty,
                      int.parse(DateFormat('yyyyMMddHHmmssSSS')
                          .format(DateTime.now())),
                      stockPositionBarCodeSearchResultsMap[value.productSKU]!
                          .productCategory,
                      stockPositionBarCodeSearchResultsMap[value.productSKU]!.productBrand
                  );
                  cartTotal =
                      cartTotal + cartProduct.productPrice * requiredQty;
                  cartProductMap[value.productSKU.toString()] = cartProduct;
                }
                cartProducts.clear();
                for (int i = 0; i < cartProductMap.length; i++) {
                  cartProducts.add(cartProductMap.values.elementAt(i));
                }
                cartProducts.sort((dynamic a, dynamic b) {
                  return a.timeStamp.compareTo(b.timeStamp);
                });
                playAddToCartSoundFromCache();
                saveCartToLiveNode(cartProducts);
                setState(() {
                  searchingBarCode = false;
                  stockPositionBarCodeSearchResultsMap = {};
                  stockPositionBarCodeSearchResultsList = [];
                  productBarCodeInput = '';
                  productBarCodeTextEditingController.clear();
                  FocusScope.of(context).requestFocus(
                      productBarcodeInputFocusNode);

                  // highlightedListViewItemIndex = 0;
                  if (cartProducts.length > 1) {
                    highlightedCartProductListViewItemIndex = 0;
                    scrollToCartProductListViewItem(
                        highlightedCartProductListViewItemIndex);
                  }

                  // playSoundFromCache();
                  // if (kDebugMode) {
                  //   print(cartProducts);
                  // }
                });
              }
            });
          }
          else if (stockPositionBarCodeSearchResultsMap.length > 1) {
            print('getProductDetailsFromFirebase:productBarCodeInput ' + productBarCodeInput + ': Duplicates Found');

            playWarningSoundFromCache();
            Navigator.of(context).push<dynamic>(
                MaterialPageRoute(builder: (BuildContext context) {
                  return ShowBarCodeDuplicates();
                })).then((value) {
                  print('ShowBarCodeDuplicates -> Value Returned');
                  print(value);
              if (value != null) {
                requiredQty = 1;
                CartProduct cartProduct;
                if (cartProductMap.containsKey(value.productSKU.toString())) {
                  cartProduct = cartProductMap[value.productSKU.toString()]!;
                  cartProduct.qtyInCart = cartProduct.qtyInCart + 1;
                  cartProduct.timeStamp = int.parse(
                      DateFormat('yyyyMMddHHmmssSSS').format(DateTime.now()));
                  cartItemQty = cartItemQty + requiredQty;
                  cartTotal =
                      cartTotal + cartProduct.productPrice * requiredQty;
                  cartProductMap[value.productSKU.toString()] = cartProduct;
                } else {
                  cartProductCount = cartProductCount + 1;
                  cartItemQty = cartItemQty + requiredQty;
                  cartProduct = CartProduct(
                    stockPositionBarCodeSearchResultsMap[value.productSKU]!
                        .productName
                        .toString(),
                    stockPositionBarCodeSearchResultsMap[value.productSKU]!
                        .productSKU
                        .toString(),
                    stockPositionBarCodeSearchResultsMap[value.productSKU]!
                        .productBarCode
                        .toString(),
                    stockPositionBarCodeSearchResultsMap[value.productSKU]!.productPrice,
                    stockPositionBarCodeSearchResultsMap[value.productSKU]!.productImageURL,
                    requiredQty,
                    int.parse(DateFormat('yyyyMMddHHmmssSSS')
                        .format(DateTime.now())
                    ),
                    stockPositionBarCodeSearchResultsMap[value.productSKU]!.productCategory,
                    stockPositionBarCodeSearchResultsMap[value.productSKU]!.productBrand,

                  );
                  cartTotal =
                      cartTotal + cartProduct.productPrice * requiredQty;
                  cartProductMap[value.productSKU.toString()] = cartProduct;
                }
                cartProducts.clear();
                for (int i = 0; i < cartProductMap.length; i++) {
                  cartProducts.add(cartProductMap.values.elementAt(i));
                }
                cartProducts.sort((dynamic a, dynamic b) {
                  return a.timeStamp.compareTo(b.timeStamp);
                });
                playAddToCartSoundFromCache();
                saveCartToLiveNode(cartProducts);
                setState(() {
                  searchingBarCode = false;
                  stockPositionBarCodeSearchResultsMap = {};
                  stockPositionBarCodeSearchResultsList = [];
                  productBarCodeInput = '';
                  productBarCodeTextEditingController.clear();
                  FocusScope.of(context).requestFocus(
                      productBarcodeInputFocusNode);

                  // highlightedListViewItemIndex = 0;
                  if (cartProducts.length > 1) {
                    highlightedCartProductListViewItemIndex = 0;
                    scrollToCartProductListViewItem(
                        highlightedCartProductListViewItemIndex);
                  }

                  // playSoundFromCache();
                  // if (kDebugMode) {
                  //   print(cartProducts);
                  // }
                });
              }
              else {
                FocusScope.of(context).requestFocus(
                    productBarcodeInputFocusNode);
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
              print('Barcode Search Returned nothing!!');
            }
            playWarningSoundFromCache();
            requestNumberMessage = productBarCodeInput;
            Navigator.of(context).push<dynamic>(
                MaterialPageRoute(
                    builder: (BuildContext context) {
                      return RequestNumber();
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

                  CartProduct cartProduct;
                  {
                    cartProductCount = cartProductCount + 1;
                    cartItemQty = cartItemQty + 1;
                    cartProduct = CartProduct(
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
                    cartTotal =
                        cartTotal + cartProduct.productPrice * 1;
                    cartProductMap[noBarCodePOSProductCode] =
                        cartProduct;
                  }
                  cartProducts.clear();
                  for (int i = 0; i < cartProductMap.length; i++) {
                    cartProducts.add(
                        cartProductMap.values.elementAt(i));
                  }
                  cartProducts.sort((dynamic a, dynamic b) {
                    return a.timeStamp.compareTo(b.timeStamp);
                  });
                  // Navigator.of(context).pop();
                  playUpdateCartItemSoundFromCache();
                  saveCartToLiveNode(cartProducts);
                  setState(() {
                    searchingBarCode = false;
                    stockPositionBarCodeSearchResultsMap = {};
                    stockPositionBarCodeSearchResultsList = [];
                    productBarCodeInput = '';
                    productBarCodeTextEditingController.clear();
                    FocusScope.of(context).requestFocus(
                        productBarcodeInputFocusNode);

                    if (cartProducts.length > 1) {
                      highlightedCartProductListViewItemIndex = 0;
                      scrollToCartProductListViewItem(
                          highlightedCartProductListViewItemIndex);
                    }

                    // highlightedListViewItemIndex = 0;
                    // if(cartProducts.length > 1)
                    // {
                    //   scrollToItem(highlightedListViewItemIndex);
                    // }
                    // itemScrollController.scrollTo(index:highlightedListViewItemIndex, duration: Duration(seconds: 1));
                  });
                }
                else {
                  // playRemoveFromCartSoundFromCache();
                  playUpdateCartItemSoundFromCache();
                  FocusScope.of(context).requestFocus(
                      productBarcodeInputFocusNode);
                  if (cartProducts.length > 1) {
                    highlightedCartProductListViewItemIndex = 0;
                    scrollToCartProductListViewItem(
                        highlightedCartProductListViewItemIndex);
                  }
                }
              }
              else {
                // playRemoveFromCartSoundFromCache();
                playUpdateCartItemSoundFromCache();
                FocusScope.of(context).requestFocus(
                    productBarcodeInputFocusNode);
                if (cartProducts.length > 1) {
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

        if(kDebugMode) {
          print('databaseEvent.snapshot.value is null');
          print('Barcode Search Returned nothing!!');
        }
        playWarningSoundFromCache();
        requestNumberMessage = productBarCodeInput;
        Navigator.of(context).push<dynamic>(
            MaterialPageRoute(
                builder: (BuildContext context) {
                  return RequestNumber();
                })).then((inputPrice) {
          // print('Returned Price:' + inputPrice.toString());
          if (inputPrice != null) {
            if (double.parse(inputPrice.toString()) > 0) {
              String timeStamp = DateFormat(
                  'yyyymmddHHmmssSSS').format(
                  DateTime.now().add(const Duration(days: 0)));
              double noBarCodePOSProductPrice = double.parse(
                  inputPrice.toString());
              String noSKUProductCode = timeStamp;
              String noSKUProductBarCode = productBarCodeInput;
              String noSKUProductName = timeStamp;
              String noSKUProductCategory = 'NOCATEGORY';
              String noSKUProductBrand = 'NOBRAND';
              String noSKUProductProductImageURL = 'https://firebasestorage.googleapis.com/v0/b/oshop-21421.appspot.com/o/organization%2Fkiranawala.jpg?alt=media&token=07614d66-6dbc-4e09-a2c5-7db7bf4efdad';

              CartProduct cartProduct;
              {
                cartProductCount = cartProductCount + 1;
                cartItemQty = cartItemQty + 1;
                cartProduct = CartProduct(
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
                cartTotal =
                    cartTotal + cartProduct.productPrice * 1;
                cartProductMap[noSKUProductCode] =
                    cartProduct;
              }
              cartProducts.clear();
              for (int i = 0; i < cartProductMap.length; i++) {
                cartProducts.add(
                    cartProductMap.values.elementAt(i));
              }
              cartProducts.sort((dynamic a, dynamic b) {
                return a.timeStamp.compareTo(b.timeStamp);
              });
              // Navigator.of(context).pop();
              playUpdateCartItemSoundFromCache();
              saveCartToLiveNode(cartProducts);
              setState(() {
                searchingBarCode = false;
                stockPositionBarCodeSearchResultsMap = {};
                stockPositionBarCodeSearchResultsList = [];
                productBarCodeInput = '';
                productBarCodeTextEditingController.clear();
                FocusScope.of(context).requestFocus(
                    productBarcodeInputFocusNode);

                if (cartProducts.length > 1) {
                  highlightedCartProductListViewItemIndex = 0;
                  scrollToCartProductListViewItem(highlightedCartProductListViewItemIndex);
                }

                // highlightedListViewItemIndex = 0;
                // if(cartProducts.length > 1)
                // {
                //   scrollToItem(highlightedListViewItemIndex);
                // }
                // itemScrollController.scrollTo(index:highlightedListViewItemIndex, duration: Duration(seconds: 1));
              });
            }
            else {
              // playRemoveFromCartSoundFromCache();
              playUpdateCartItemSoundFromCache();
              FocusScope.of(context).requestFocus(productBarcodeInputFocusNode);
              if (cartProducts.length > 1) {
                highlightedCartProductListViewItemIndex = 0;
                scrollToCartProductListViewItem(highlightedCartProductListViewItemIndex);
              }
            }
          }
          else {
            // playRemoveFromCartSoundFromCache();
            playUpdateCartItemSoundFromCache();
            FocusScope.of(context).requestFocus(productBarcodeInputFocusNode);
            if (cartProducts.length > 1) {
              highlightedCartProductListViewItemIndex = 0;
              scrollToCartProductListViewItem(highlightedCartProductListViewItemIndex);
            }
          }

          setState(() {
            searchingBarCode = false;
          });
        });
      }
    });
  }

  void getProductDetailsFromCache() {
    print('PointOfSale:getProductDetailsFromCache');
    print('BarCode To Search:' + productBarCodeInput);

    String trimmedBarCode = '';
    if(int.tryParse(productBarCodeInput.toLowerCase()) != null)
    {
      trimmedBarCode = int.parse(productBarCodeInput.toLowerCase()).toString();
    }
    else
    {
      trimmedBarCode = productBarCodeInput.toLowerCase();
    }
    print ('Trimmed BarCode:' + trimmedBarCode);

    setState(() {
      searchingBarCode = true;
      stockPositionBarCodeSearchResultsList = <stockPositionProductDetails>[];
      stockPositionBarCodeSearchResultsMap = <int, stockPositionProductDetails>{};
    });

    if (stockPositionProductDetailsList.isNotEmpty)
    {
      if (
      stockPositionProductDetailsList
          .where((element) => element.productBarCode.toString().toLowerCase() ==
          trimmedBarCode.toLowerCase()).isNotEmpty) {
        print('Product Found!!');

        stockPositionProductDetailsList
            .where((element) =>
        element.productBarCode.toString()
            .toLowerCase() == trimmedBarCode.toLowerCase()).forEach((
            element) {
          // print(element);
          stockPositionBarCodeSearchResultsList.add(element);
          stockPositionBarCodeSearchResultsMap[element.productSKU] = element;
        });

        // if (kDebugMode) {
        //   print(barCodeSearchResultsMap);
        //   print(barCodeSearchResults);
        //   print(barCodeSearchResultsMap.length);
        //   print(barCodeSearchResults);
        // }

        if (stockPositionBarCodeSearchResultsMap.length == 1) {
          stockPositionBarCodeSearchResultsMap.forEach((key, value) {
            // if (kDebugMode) {
            //   print(value.productCategory);
            // }
            productSearchResult2 = value;
            print('PointOfSale:getProductDetailsFromCache:productSearchResult:');
            print(productSearchResult);
            print('PointOfSale:getProductDetailsFromCache:productSearchResult:productSKU:' + productSearchResult2.productSKU.toString());
            print('PointOfSale:getProductDetailsFromCache:productSearchResult:productBarCode:' + productSearchResult2.productBarCode.toString());
            print('PointOfSale:getProductDetailsFromCache:productSearchResult:productName:' + productSearchResult2.productName.toString());
            print('PointOfSale:getProductDetailsFromCache:productSearchResult:productPrice:' + productSearchResult2.productPrice.toString());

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
                // print('Returned Qty:' + inputQty.toString());
                if(inputQty != null && double.parse(inputQty.toString()) > 0) {
                  requiredQty =
                      double.parse(inputQty.toString());
                  CartProduct cartProduct;
                  if (cartProductMap.containsKey(
                      value.productSKU.toString())) {
                    cartProduct =
                    cartProductMap[value.productSKU
                        .toString()]!;
                    cartProduct.qtyInCart =
                        cartProduct.qtyInCart + requiredQty;
                    cartItemQty = cartItemQty + requiredQty;
                    cartProduct.timeStamp = int.parse(
                        DateFormat('yyyyMMddHHmmssSSS').format(DateTime.now()));
                    cartTotal = cartTotal +
                        (cartProduct.productPrice * requiredQty);
                    cartProductMap[value.productSKU
                        .toString()] = cartProduct;
                  }
                  else {
                    cartProductCount = cartProductCount + 1;
                    cartItemQty = cartItemQty + requiredQty;
                    cartProduct = CartProduct(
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
                        stockPositionBarCodeSearchResultsMap[value.productSKU]!.productBrand
                    );
                    cartTotal = cartTotal +
                        cartProduct.productPrice *
                            requiredQty;
                    cartProductMap[value.productSKU
                        .toString()] = cartProduct;
                  }
                  cartProducts.clear();
                  for (int i = 0; i <
                      cartProductMap.length; i++) {
                    cartProducts.add(
                        cartProductMap.values.elementAt(i));
                  }
                  cartProducts.sort((dynamic a, dynamic b) {
                    return a.timeStamp.compareTo(b.timeStamp);
                  });
                  playUpdateCartItemSoundFromCache();
                  saveCartToLiveNode(cartProducts);
                  setState(() {
                    searchingBarCode = false;
                    stockPositionBarCodeSearchResultsMap = {};
                    stockPositionBarCodeSearchResultsList = [];
                    productBarCodeInput = '';
                    productBarCodeTextEditingController
                        .clear();
                    FocusScope.of(context).requestFocus(
                        productBarcodeInputFocusNode);
                    if (cartProducts.length > 1) {
                      scrollToCartProductListViewItem(0);
                    }
                  });
                }
                else {
                  playSoundFromCache();
                  saveCartToLiveNode(cartProducts);
                  setState(() {
                    searchingBarCode = false;
                    stockPositionBarCodeSearchResultsMap = {};
                    stockPositionBarCodeSearchResultsList = [];
                    productBarCodeInput = '';
                    productBarCodeTextEditingController
                        .clear();
                    productBarCodeTextEditingController.clear();
                    FocusScope.of(context).requestFocus(
                        productBarcodeInputFocusNode);
                    if (cartProducts.length > 1) {
                      highlightedCartProductListViewItemIndex = 0;
                      scrollToCartProductListViewItem(highlightedCartProductListViewItemIndex);
                    }
                  });
                }
              });
            }
            else {
              requiredQty = 1;
              CartProduct cartProduct;
              if (cartProductMap.containsKey(value.productSKU.toString())) {
                cartProduct = cartProductMap[value.productSKU.toString()]!;
                cartProduct.qtyInCart = cartProduct.qtyInCart + 1;
                cartProduct.timeStamp = int.parse(
                    DateFormat('yyyyMMddHHmmssSSS').format(DateTime.now()));
                cartItemQty = cartItemQty + requiredQty;
                cartTotal = cartTotal + cartProduct.productPrice * requiredQty;
                cartProductMap[value.productSKU.toString()] = cartProduct;
              } else {
                cartProductCount = cartProductCount + 1;
                cartItemQty = cartItemQty + requiredQty;
                cartProduct = CartProduct(
                    stockPositionBarCodeSearchResultsMap[value.productSKU]!
                        .productName
                        .toString(),
                    stockPositionBarCodeSearchResultsMap[value.productSKU]!
                        .productSKU
                        .toString(),
                    stockPositionBarCodeSearchResultsMap[value.productSKU]!
                        .productBarCode
                        .toString(),
                    stockPositionBarCodeSearchResultsMap[value.productSKU]!.productPrice,
                    stockPositionBarCodeSearchResultsMap[value.productSKU]!.productImageURL,
                    requiredQty,
                    int.parse(DateFormat('yyyyMMddHHmmssSSS')
                        .format(DateTime.now())),
                    stockPositionBarCodeSearchResultsMap[value.productSKU]!.productCategory,
                    stockPositionBarCodeSearchResultsMap[value.productSKU]!.productBrand
                );
                cartTotal = cartTotal + cartProduct.productPrice * requiredQty;
                cartProductMap[value.productSKU.toString()] = cartProduct;
              }
              cartProducts.clear();
              for (int i = 0; i < cartProductMap.length; i++) {
                cartProducts.add(cartProductMap.values.elementAt(i));
              }
              cartProducts.sort((dynamic a, dynamic b) {
                return a.timeStamp.compareTo(b.timeStamp);
              });
              playAddToCartSoundFromCache();
              saveCartToLiveNode(cartProducts);
              setState(() {
                searchingBarCode = false;
                stockPositionBarCodeSearchResultsMap = {};
                stockPositionBarCodeSearchResultsList = [];
                productBarCodeInput = '';
                productBarCodeTextEditingController.clear();
                FocusScope.of(context).requestFocus(
                    productBarcodeInputFocusNode);

                // highlightedListViewItemIndex = 0;
                if (cartProducts.length > 1) {
                  highlightedCartProductListViewItemIndex = 0;
                  scrollToCartProductListViewItem(highlightedCartProductListViewItemIndex);
                }

                // playSoundFromCache();
                // if (kDebugMode) {
                //   print(cartProducts);
                // }
              });
            }
          });
        }
        else if (stockPositionBarCodeSearchResultsMap.length > 1) {
          playWarningSoundFromCache();
          Navigator.of(context).push<dynamic>(
              MaterialPageRoute(builder: (BuildContext context) {
                return ShowBarCodeDuplicates();
              })).then((value) {
            if (value != null) {
              requiredQty = 1;
              CartProduct cartProduct;
              if (cartProductMap.containsKey(value.productSKU.toString())) {
                cartProduct = cartProductMap[value.productSKU.toString()]!;
                cartProduct.qtyInCart = cartProduct.qtyInCart + 1;
                cartProduct.timeStamp = int.parse(
                    DateFormat('yyyyMMddHHmmssSSS').format(DateTime.now()));
                cartItemQty = cartItemQty + requiredQty;
                cartTotal = cartTotal + cartProduct.productPrice * requiredQty;
                cartProductMap[value.productSKU.toString()] = cartProduct;
              } else {
                cartProductCount = cartProductCount + 1;
                cartItemQty = cartItemQty + requiredQty;
                cartProduct = CartProduct(
                  stockPositionBarCodeSearchResultsMap[value.productSKU]!
                      .productName
                      .toString(),
                  stockPositionBarCodeSearchResultsMap[value.productSKU]!
                      .productSKU
                      .toString(),
                  stockPositionBarCodeSearchResultsMap[value.productSKU]!
                      .productBarCode
                      .toString(),
                  stockPositionBarCodeSearchResultsMap[value.productSKU]!.productPrice,
                  stockPositionBarCodeSearchResultsMap[value.productSKU]!.productImageURL,
                  requiredQty,
                  int.parse(DateFormat('yyyyMMddHHmmssSSS')
                      .format(DateTime.now())
                  ),
                  stockPositionBarCodeSearchResultsMap[value.productSKU]!.productCategory,
                  stockPositionBarCodeSearchResultsMap[value.productSKU]!.productBrand,

                );
                cartTotal = cartTotal + cartProduct.productPrice * requiredQty;
                cartProductMap[value.productSKU.toString()] = cartProduct;
              }
              cartProducts.clear();
              for (int i = 0; i < cartProductMap.length; i++) {
                cartProducts.add(cartProductMap.values.elementAt(i));
              }
              cartProducts.sort((dynamic a, dynamic b) {
                return a.timeStamp.compareTo(b.timeStamp);
              });
              playAddToCartSoundFromCache();
              saveCartToLiveNode(cartProducts);
              setState(() {
                searchingBarCode = false;
                stockPositionBarCodeSearchResultsMap = {};
                stockPositionBarCodeSearchResultsList = [];
                productBarCodeInput = '';
                productBarCodeTextEditingController.clear();
                FocusScope.of(context).requestFocus(
                    productBarcodeInputFocusNode);

                // highlightedListViewItemIndex = 0;
                if (cartProducts.length > 1) {
                  highlightedCartProductListViewItemIndex = 0;
                  scrollToCartProductListViewItem(highlightedCartProductListViewItemIndex);
                }

                // playSoundFromCache();
                // if (kDebugMode) {
                //   print(cartProducts);
                // }
              });
            }
            else {
              FocusScope.of(context).requestFocus(productBarcodeInputFocusNode);
              setState(() {
                searchingBarCode = false;
              });
            }
          });
        }
      }
      else
      {
        if (kDebugMode) {
          print('Product Not Found!!');
        }
        playWarningSoundFromCache();
        // requestNumberMessage = 'PRICE';
        requestNumberMessage = productBarCodeInput;
        noSKUProductBarCode = productBarCodeInput;
        Navigator.of(context).push<dynamic>(
            MaterialPageRoute(
                builder: (BuildContext context) {
                  return RequestNoSKUProductPrice();
                })).then((inputPrice) {
          if (inputPrice != null) {
            // print('Returned Price:' + inputPrice.toString());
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

              CartProduct cartProduct;
              {
                cartProductCount = cartProductCount + 1;
                cartItemQty = cartItemQty + 1;
                cartProduct = CartProduct(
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
                cartTotal =
                    cartTotal + cartProduct.productPrice * 1;
                cartProductMap[noBarCodePOSProductCode] =
                    cartProduct;
              }
              cartProducts.clear();
              for (int i = 0; i < cartProductMap.length; i++) {
                cartProducts.add(
                    cartProductMap.values.elementAt(i));
              }
              cartProducts.sort((dynamic a, dynamic b) {
                return a.timeStamp.compareTo(b.timeStamp);
              });
              // Navigator.of(context).pop();
              playUpdateCartItemSoundFromCache();
              saveCartToLiveNode(cartProducts);
              setState(() {
                searchingBarCode = false;
                stockPositionBarCodeSearchResultsMap = {};
                stockPositionBarCodeSearchResultsList = [];
                productBarCodeInput = '';
                productBarCodeTextEditingController.clear();
                FocusScope.of(context).requestFocus(
                    productBarcodeInputFocusNode);

                if (cartProducts.length > 1) {
                  scrollToCartProductListViewItem(0);
                }

                // highlightedListViewItemIndex = 0;
                // if(cartProducts.length > 1)
                // {
                //   scrollToItem(highlightedListViewItemIndex);
                // }
                // itemScrollController.scrollTo(index:highlightedListViewItemIndex, duration: Duration(seconds: 1));
              });
            }
            else {
              // playRemoveFromCartSoundFromCache();
              playUpdateCartItemSoundFromCache();
              FocusScope.of(context).requestFocus(
                  productBarcodeInputFocusNode);
            }
          }
          else {
            // playRemoveFromCartSoundFromCache();
            playUpdateCartItemSoundFromCache();
            FocusScope.of(context).requestFocus(productBarcodeInputFocusNode);
          }

          setState(() {
            searchingBarCode = false;
          });
        });
      }
    }
    else
    {
      // print('Product List is Empty!!');
      playWarningSoundFromCache();
      requestNumberMessage = productBarCodeInput;
      noSKUProductBarCode = productBarCodeInput;
      Navigator.of(context).push<dynamic>(
          MaterialPageRoute(
              builder: (BuildContext context) {
                return RequestNoSKUProductPrice();
              })).then((inputPrice) {
        // print('Returned Price:' + inputPrice.toString());
        if(inputPrice != null)
        {
          if (double.parse(inputPrice.toString()) > 0) {
            String timeStamp = DateFormat(
                'yyyymmddHHmmssSSS').format(
                DateTime.now().add(const Duration(days: 0)));
            double noBarCodePOSProductPrice = double.parse(
                inputPrice.toString());
            String noSKUProductCode = timeStamp;
            String noSKUProductBarCode = productBarCodeInput;
            String noSKUProductName = timeStamp;
            String noSKUProductCategory = 'NOCATEGORY';
            String noSKUProductBrand = 'NOBRAND';
            String noSKUProductProductImageURL = 'https://firebasestorage.googleapis.com/v0/b/oshop-21421.appspot.com/o/organization%2Fkiranawala.jpg?alt=media&token=07614d66-6dbc-4e09-a2c5-7db7bf4efdad';

            CartProduct cartProduct;
            {
              cartProductCount = cartProductCount + 1;
              cartItemQty = cartItemQty + 1;
              cartProduct = CartProduct(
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
              cartTotal =
                  cartTotal + cartProduct.productPrice * 1;
              cartProductMap[noSKUProductCode] =
                  cartProduct;
            }
            cartProducts.clear();
            for (int i = 0; i < cartProductMap.length; i++) {
              cartProducts.add(
                  cartProductMap.values.elementAt(i));
            }
            cartProducts.sort((dynamic a, dynamic b) {
              return a.timeStamp.compareTo(b.timeStamp);
            });
            // Navigator.of(context).pop();
            playUpdateCartItemSoundFromCache();
            saveCartToLiveNode(cartProducts);
            setState(() {
              searchingBarCode = false;
              stockPositionBarCodeSearchResultsMap = {};
              stockPositionBarCodeSearchResultsList = [];
              productBarCodeInput = '';
              productBarCodeTextEditingController.clear();
              FocusScope.of(context).requestFocus(
                  productBarcodeInputFocusNode);

              if (cartProducts.length > 1) {
                highlightedCartProductListViewItemIndex = 0;
                scrollToCartProductListViewItem(highlightedCartProductListViewItemIndex);
              }

              // highlightedListViewItemIndex = 0;
              // if(cartProducts.length > 1)
              // {
              //   scrollToItem(highlightedListViewItemIndex);
              // }
              // itemScrollController.scrollTo(index:highlightedListViewItemIndex, duration: Duration(seconds: 1));
            });
          }
          else {
            // playRemoveFromCartSoundFromCache();
            playUpdateCartItemSoundFromCache();
            FocusScope.of(context).requestFocus(productBarcodeInputFocusNode);
            if (cartProducts.length > 1) {
              highlightedCartProductListViewItemIndex = 0;
              scrollToCartProductListViewItem(highlightedCartProductListViewItemIndex);
            }
          }
        }
        else
        {
          // playRemoveFromCartSoundFromCache();
          playUpdateCartItemSoundFromCache();
          FocusScope.of(context).requestFocus(productBarcodeInputFocusNode);
          if (cartProducts.length > 1) {
            highlightedCartProductListViewItemIndex = 0;
            scrollToCartProductListViewItem(highlightedCartProductListViewItemIndex);
          }
        }

        setState(() {
          searchingBarCode = false;
        });
      });
    }
  }


  updateFirebaseWithProductStockOutward(CartProduct cartProduct)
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
        // print('Stock Inward/Outward Till Date Updated Successfully!!');
      }).catchError((onError){
        // print('Stock Inward/Outward Till Date Could NOT be updated. Try Again Later!!');
      });
    });
  }

  saveSingleProductStockOutwardToFirebase(CartProduct _cartProduct) {
    // String firebaseNodeId = DateFormat('yyyyMMddHHmmssSSS').format(
    //     DateTime.now());
    String firebaseNodeId = _cartProduct.timeStamp.toString();
    String stockOutwardDate = DateFormat('yyyyMMdd').format(DateTime.now());
    updateFirebaseWithProductStockOutward(_cartProduct);

    // FirebaseDatabase
    //     .instance
    //     .ref('stores/' + storeId.toUpperCase() + '/products/' + _cartProduct.productSKU.toString())
    //     .update(f
    //     {
    //       'recentStockOutwardDate':DateFormat('dd-MMM-yyyy').format(DateTime.now()),
    //       'recentStockOutwardTime':DateFormat('HH:mm:mm:SSS').format(DateTime.now()),
    //       'recentStockOutwardTimeStamp': DateFormat('dd-MMM-yyyy HH:mm:ss:SSS').format(DateTime.now()),
    //       'recentStockOutwardTimeAsMilliSecondsSinceEpoch':DateTime.now().millisecondsSinceEpoch,
    //     }).then((result){
    //   // print('Stock Inward/Outward Till Date Updated Successfully!!');
    // }).catchError((onError){
    //   // print('Stock Inward/Outward Till Date Could NOT be updated. Try Again Later!!');
    // });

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
          'invoiceId': invoiceId,
          'productCategory': _cartProduct.productCategory,
          'productBrand': _cartProduct.productBrand
        }).then((result) {
      // print('Stock Outward saved Successfully for ' +
      //     _cartProduct.productName);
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
          'invoiceId': invoiceId,
          'productCategory': _cartProduct.productCategory,
          'productBrand': _cartProduct.productBrand
        }).then((result) {
      // print('Stock Outward saved Successfully for ' +
      //     _cartProduct.productName);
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
        .child(invoiceId)
        .set(invoiceDetails)
        .then((result) {
      // print('Invoice saved Successfully. Invoice Id:' + invoiceId);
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

  saveCartToFirebase(List<CartProduct> _cartProducts, int _cartProductCount, double _cartItemQty, double _cartTotal) {
    // printBill(_cartProducts, _cartProductCount, _cartItemQty, _cartTotal);
    // playSaveToCartSoundFromCache(); 28052025
    // print(_cartProducts);
    billedProducts = [];
    // String invoiceId =  posId.toUpperCase() + '_' +
    //     DateFormat('ddMMyyyy').format(DateTime.now()) + '_' +
    //     DateFormat('HHmmss').format(DateTime.now());
    // print(invoiceId);

    for (CartProduct _cartProduct in _cartProducts) {
      // print(_cartProduct);
      saveSingleProductStockOutwardToFirebase(_cartProduct);
      // addToInventoryWatchList(_cartProduct);
      billedProducts.add(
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
            'paymentMode': paymentModeList[selectedPaymentModeIndex],
            'productBillAmount': (_cartProduct.productPrice *
                _cartProduct.qtyInCart).toStringAsFixed(2),
            'customerId': customerMobileNumber,
            'saleMode': 'WALKIN',
            'saleTimeStamp': DateFormat('yyyyMMddHHmmssSSS').format(
                DateTime.now()),
            'invoiceId': invoiceId,
            'productDiscount': '0.0',
          });
    }
    // print(billedProducts);

    dynamic stockOutwardInvoiceDetails = {
      'invoiceId': invoiceId,
      'customerId': customerMobileNumber,
      'paymentMode': selectedPaymentMode,
      'paymentStatus': paymentStatus,
      'paymentDetails':{},
      'invoiceDate': DateFormat('yyyyMMdd').format(DateTime.now()),
      'billedProducts': billedProducts,
      'productCount': cartProductCount,
      'productBilledQty': cartItemQty,
      'stockOutwardValue': cartTotal,
      'invoiceTime': DateFormat('HH:mm:ss:SSS').format(DateTime.now()),
      'invoiceTimeStamp': DateFormat('yyyyMMddHHmmssSSS').format(DateTime.now()),
      'milliSecondsSinceEpoch':DateTime.now().millisecondsSinceEpoch,
      'posId':posId.toUpperCase(),
      'storeId':storeId.toUpperCase()
    };

    saveStockOutwardInvoiceToFirebase(stockOutwardInvoiceDetails);
    if(selectedPaymentMode == 'CREDIT')
    {
      saveStockOutwardInvoiceToCreditInvoiceList(stockOutwardInvoiceDetails);

      print('Calling showBilledProducts:saveInvoiceDetailsToStockOutwardInvoicesByCustomer()');
      saveInvoiceDetailsToStockOutwardInvoicesByCustomer(stockOutwardInvoiceDetails);

      print('Calling ShowBilledProducts:saveInvoiceDetailsTostockOutwardCreditInvoicesByDateAsYYYYMMDD(invoiceDetails)');
      saveInvoiceDetailsTostockOutwardCreditInvoicesByDateAsYYYYMMDD(stockOutwardInvoiceDetails);
    }


    dynamic invoiceDetailsForAngularPOS = {
      'billAmount': cartTotal.toStringAsFixed(2),
      'billDate': DateFormat('ddMMyyyy').format(DateTime.now()),
      'billID': invoiceId,
      'billTime': DateFormat('HHmmss').format(DateTime.now()),
      'billedProducts': billedProducts,
      'cardType': 'NA',
      'cashier': 'NA',
      'cashierMobileNumber': 'NA',
      'cusotmerDetails': {},
      'discount': 0,
      'itemCount': cartItemQty.toStringAsFixed(2),
      'paymentMode': 'CASH',
      'posID': posId,
      'productCount': cartProductCount.toStringAsFixed(0),
      'storeID': storeId.toUpperCase(),
    };
    // print(invoiceDetailsForAngularPOS);
    saveInvoiceDetailsToFirebase(invoiceDetailsForAngularPOS);

    clearCart();
  }

  printBill(List<CartProduct> prods,int _cartProductCount, double _cartItemQty, double _cartTotal )
  {
    print(prods);
    String productList = '';
    for (CartProduct _cartProduct in prods) {
      productList = productList + truncator(_cartProduct.productName, 30, CutStrategy());
      productList = productList + truncator(_cartProduct.productPrice.toString(),6, CutStrategy()).padLeft(6);
      productList = productList + truncator(_cartProduct.qtyInCart.toString(),4, CutStrategy()).padLeft(6);
      productList = productList + truncator((_cartProduct.productPrice * _cartProduct.qtyInCart).toString(),6, CutStrategy()).padLeft(6);
      productList = productList + '\n';
    }

    print(productList);



    print('Sending Bill to Bluetooth Printer');
    print('Trying to connect To Bluetooth printer');
    // PrintBluetoothThermal.connect(macPrinterAddress: '03:BD:88:AB:A1:18').then((connectionStatus){
    //   print('Bluetooth Printer Connection Status:' + connectionStatus.toString());
    //   if(connectionStatus == 'true');
    //   {
    //     print('Connection to Printer Successful');
    //   }
    //   CapabilityProfile.load().then((loadResult){
    //     print('CapabilityProfile load returned:');
    //     CapabilityProfile profile = loadResult;
    //     print(profile.name);
    //     Generator generator = Generator(PaperSize.mm80, profile);
    //     List<int> bytes = [];
    //     bytes += generator.hr();
    //     bytes += generator.text("KIRANAWALA",
    //         styles: const PosStyles(bold: true, underline: true, align: PosAlign.center));
    //     bytes += generator.text("THE MINI SUPERMARKET",
    //         styles: const PosStyles(bold: true, underline: true, align: PosAlign.center));
    //     bytes += generator.text("KONDAPUR, 500084",
    //         styles: const PosStyles(bold: true, underline: true, align: PosAlign.center));
    //     bytes += generator.text("CONT:7893704037",
    //         styles: const PosStyles(bold: true, underline: true, align: PosAlign.center));
    //     bytes += generator.text("GSTIN:36EZDPR0893e1Z4",
    //         styles: const PosStyles(bold: true, underline: true, align: PosAlign.center));
    //     bytes += generator.hr();
    //
    //     bytes += generator.row([
    //       PosColumn(text: "DATE", width: 6, styles: PosStyles(bold: true, underline: false)),
    //       PosColumn(text: "TIME", width: 6, styles: PosStyles(bold: true, underline: false)),
    //     ]);
    //
    //     bytes += generator.hr();
    //     bytes += generator.row([
    //       PosColumn(text: "INVOICE ID:", width: 6),
    //       PosColumn(text: invoiceId, width: 6),
    //     ]);
    //
    //     bytes += generator.row([
    //       PosColumn(text: "DATE/TIME:", width: 6),
    //       PosColumn(text: DateFormat('dd-MMM-yyyy').format(DateTime.now()) + '@' + DateFormat('HH:mm:ss').format(DateTime.now()), width: 6),
    //     ]);
    //     bytes += generator.hr();
    //
    //     // for (CartProduct _product in _cartProducts) {
    //     //   print(_product);
    //     //   print(_product.productName);
    //     //   print(_product.productPrice);
    //     //   print(_product.qtyInCart);
    //     //   bytes += generator.row([
    //     //     PosColumn(text: _product.productName, width: 6, styles: PosStyles(bold: true, underline: false)),
    //     //     PosColumn(text: _product.productPrice.toString(), width: 2, styles: PosStyles(bold: true, underline: false)),
    //     //     PosColumn(text: _product.qtyInCart.toString(), width: 2, styles: PosStyles(bold: true, underline: false)),
    //     //     PosColumn(text: (_product.productPrice * _product.qtyInCart).toString(), width: 2, styles: PosStyles(bold: true, underline: false)),
    //     //   ]);
    //     // }
    //
    //     print(prods);
    //
    //     bytes += generator.text(productList,
    //         styles: const PosStyles(bold: true, underline: true, align: PosAlign.center));
    //
    //     bytes += generator.hr();
    //     bytes += generator.row([
    //       PosColumn(text: 'No. Of Products:', width: 10, styles: PosStyles(bold: true, underline: false)),
    //       PosColumn(text: _cartProductCount.toString(), width: 2, styles: PosStyles(bold: true, underline: false)),
    //     ]);
    //
    //     bytes += generator.row([
    //       PosColumn(text: 'No. Of Items:', width: 10, styles: PosStyles(bold: true, underline: false)),
    //       PosColumn(text: _cartItemQty.toString(), width: 2, styles: PosStyles(bold: true, underline: false)),
    //     ]);
    //
    //     bytes += generator.row([
    //       PosColumn(text: 'Total Bill Amount:', width: 10, styles: PosStyles(bold: true, underline: false)),
    //       PosColumn(text: _cartTotal.toString(), width: 2, styles: PosStyles(bold: true, underline: false)),
    //     ]);
    //
    //     bytes += generator.hr();
    //     bytes += generator.hr();
    //     bytes += generator.hr();
    //     bytes += generator.hr();
    //     bytes += generator.hr();
    //     bytes += generator.hr();
    //     bytes += generator.hr();
    //     bytes += generator.hr();
    //
    //     // bytes += generator.cut(mode:PosCutMode.full);
    //
    //     // PrintBluetoothThermal.writeBytes(bytes);
    //   });
    // });
  }

  saveCartToCreditInvoiceList(List<CartProduct> _cartProducts) {
    // playSaveToCartSoundFromCache(); 28052025
    // print(_cartProducts);
    billedProducts = [];
    // String invoiceId =  posId.toUpperCase() + '_' +
    //     DateFormat('ddMMyyyy').format(DateTime.now()) + '_' +
    //     DateFormat('HHmmss').format(DateTime.now());
    // print(invoiceId);

    for (CartProduct _cartProduct in _cartProducts) {
      // print(_cartProduct);
      saveSingleProductStockOutwardToFirebase(_cartProduct);
      billedProducts.add(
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
            'paymentMode': paymentModeList[selectedPaymentModeIndex],
            'productBillAmount': (_cartProduct.productPrice *
                _cartProduct.qtyInCart).toStringAsFixed(2),
            'customerId': customerMobileNumber,
            'saleMode': 'WALKIN',
            'saleTimeStamp': DateFormat('yyyyMMddHHmmssSSS').format(
                DateTime.now()),
            'invoiceId': invoiceId,
            'productDiscount': '0.0',
          });
    }
    // print(billedProducts);

    dynamic stockOutwardInvoiceDetails = {
      'invoiceId': invoiceId,
      'customerId': customerMobileNumber,
      'paymentMode': selectedPaymentMode,
      'paymentStatus': paymentStatus,
      'invoiceDate': DateFormat('yyyyMMdd').format(DateTime.now()),
      'billedProducts': billedProducts,
      'productCount': cartProductCount,
      'productBilledQty': cartItemQty,
      'stockOutwardValue': cartTotal,
      'invoiceTime': DateFormat('HH:mm:ss:SSS').format(DateTime.now()),
      'invoiceTimeStamp': DateFormat('yyyyMMddHHmmssSSS').format(DateTime.now()),
      'milliSecondsSinceEpoch':DateTime.now().millisecondsSinceEpoch,
      'posId':posId.toUpperCase(),
      'storeId':storeId.toUpperCase()
    };

    // print(stockOutwardInvoiceDetails);
    saveStockOutwardInvoiceToFirebase(stockOutwardInvoiceDetails);

    dynamic invoiceDetailsForAngularPOS = {
      'billAmount': cartTotal.toStringAsFixed(2),
      'billDate': DateFormat('yyyyMMdd').format(DateTime.now()),
      'billID': invoiceId,
      'billTime': DateFormat('HHmmss').format(DateTime.now()),
      'billedProducts': billedProducts,
      'cardType': 'NA',
      'cashier': 'NA',
      'cashierMobileNumber': 'NA',
      'cusotmerDetails': {},
      'discount': 0,
      'itemCount': cartItemQty.toStringAsFixed(2),
      'paymentMode': 'CASH',
      'posID': posId,
      'productCount': cartProductCount.toStringAsFixed(0),
      'storeID': storeId.toUpperCase(),
    };
    // print(invoiceDetailsForAngularPOS);
    saveInvoiceDetailsToFirebase(invoiceDetailsForAngularPOS);
    clearCart();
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

  // playRemoteSoundFromCache() async {
  //   final source = LockCachingAudioSource(
  //     Uri.parse(
  //         'https://firebasestorage.googleapis.com/v0/b/oshop-21421.appspot.com/o/sounds%2Fkiranawala_pos%2Fbutton-14.mp3?alt=media&token=37886ea5-c43c-43af-bf2c-f2bd7ace14df'), // Replace with your audio URL or path
  //   );
  //
  //   // https://firebasestorage.googleapis.com/v0/b/oshop-21421.appspot.com/o/sounds%2Fkiranawala_pos%2Fbutton-14.mp3?alt=media&token=37886ea5-c43c-43af-bf2c-f2bd7ace14df
  //
  //   final player = AudioPlayer();
  //   await player.setAudioSource(source);
  //   player.play();
  // }

  // playRemoteSoundFromCache() async {
  //   final source = LockCachingAudioSource(
  //     Uri.parse(
  //         'https://firebasestorage.googleapis.com/v0/b/oshop-21421.appspot.com/o/sounds%2Fkiranawala_pos%2Fbutton-14.mp3?alt=media&token=37886ea5-c43c-43af-bf2c-f2bd7ace14df'), // Replace with your audio URL or path
  //   );
  //
  //   // https://firebasestorage.googleapis.com/v0/b/oshop-21421.appspot.com/o/sounds%2Fkiranawala_pos%2Fbutton-14.mp3?alt=media&token=37886ea5-c43c-43af-bf2c-f2bd7ace14df
  //
  //   final player = AudioPlayer();
  //   await player.setAudioSource(source);
  //   player.play();
  // }

  @override
    void initState()  {
    WidgetsFlutterBinding.ensureInitialized();
    super.initState();
    productSnapshotListLoading = true;
    productSnapshotListAvailable = true;

    var text = 'This is a long text';
    var truncated = truncator(text, 6, CutStrategy());
    print(truncated);

    // playRemoteSoundFromCache();
    playWarningSoundFromCache();
    playRemoveFromCartSoundFromCache();
    playUpdateCartItemSoundFromCache();
    playSaveToCartSoundFromCache();

    // cartsOnHold = 0;
    // cart1OnHold = false;
    // cart2OnHold = false;
    // cart3OnHold = false;
    // cart4OnHold = false;
    // getFullProductListForStoreONCE();

    WidgetsBinding.instance?.addPostFrameCallback((_) {
      // do something
      // print("Build Completed");
      FocusScope.of(context).requestFocus(productBarcodeInputFocusNode);
    });
  }

  @override
  void dispose() {
    super.dispose();
  }

  playSoundFromCache() async {
    final audioPlayer = AudioPlayer();
    audioPlayer.play(AssetSource('sounds/button-14.mp3'));
  }

  // playAddToCartSoundFromCache() async {
  //   if(kDebugMode)
  //     {
  //       print('Add To Cart Notification');
  //     }
  //   final player = AudioPlayer();
  //   await player.setAsset('assets/sounds/button-14.mp3');
  //   player.play();
  // }

  // playUpdateCartItemSoundFromCache() async {
  //   if(kDebugMode)
  //   {
  //     print('Add To Cart Notification Sound');
  //   }
  //   final player = AudioPlayer();
  //   await player.setAsset('assets/sounds/button-10.mp3');
  //   player.play();
  // }

  // playSaveToCartSoundFromCache() async {
  //   if(kDebugMode)
  //   {
  //     print('Save To Cart Notification Sound');
  //   }
  //   final player = AudioPlayer();
  //   await player.setAsset('assets/sounds/button-8.mp3');
  //   player.play();
  // }

  // playRemoveFromCartSoundFromCache() async {
  //   if(kDebugMode)
  //   {
  //     print('Remove From Cart Notification Sound');
  //   }
  //   final player = AudioPlayer();
  //   await player.setAsset('assets/sounds/button-4.mp3');
  //   player.play();
  // }
  //

  // playWarningSoundFromCache() async {
  //   if(kDebugMode)
  //   {
  //     print('Warning Notification Sound');
  //   }
  //   final player = AudioPlayer();
  //   await player.setAsset('assets/sounds/beep-02.mp3');
  //   player.play();
  // }


  Future<void> _onEventKey(RawKeyEvent event) async {
    return;
  }

  final GlobalKey<AnimatedListState> listKey = GlobalKey<AnimatedListState>();
  final GlobalKey<RefreshIndicatorState> _refreshIndicatorKey =
      new GlobalKey<RefreshIndicatorState>();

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
          'STOCK OUTWARD HISTORY',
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
    // if(productSnapshotListLoading)
    // return
    // Scaffold(
    //   body:
    //       Column(
    //         crossAxisAlignment: CrossAxisAlignment.center,
    //         mainAxisAlignment: MainAxisAlignment.center,
    //         children:[
    //           Container(
    //               child:
    //               Center(
    //                 child: Text('LOADING DATA.....',
    //                   textAlign: TextAlign.center,
    //                   style: TextStyle(
    //                     fontFamily: 'Montserrat',
    //                     fontWeight: FontWeight.bold,
    //                     color: Colors.black,
    //                   ),),
    //               )
    //           ),
    //           Container(
    //               child:
    //               Center(
    //                 child:
    //                 LinearProgressIndicator(),
    //
    //               )
    //           ),
    // ]
    //
    // ));
    // else {
    if(searchingBarCode)
      return
      FocusScope(
        autofocus: false,
        child:
        Focus(
          autofocus: true,
          canRequestFocus: true,
                    onKey: (data, event) {
            // print(data);
            // print(event);
            // print('BarCode Input Node:' + productBarcodeInputFocusNode.hasFocus.toString());
            // print('Cart Products List Node:' + cartProductListFocusNode.hasFocus.toString());
            // print('SearchingBarCode Flag:' + searchingBarCode.toString());
              if (event.isKeyPressed(LogicalKeyboardKey.f1)) {

                // _refreshIndicatorKey.currentState!.show();
                // print('FocusScope -> Focus ->F1:Handled');
                // print('Showing Carts on Hold');
                print(cartsOnHoldList);

                if (cartProducts.isEmpty) {
                  if (cartsOnHoldList.isNotEmpty) {
                    Navigator.of(context).pop();
                    Navigator.of(context).push<dynamic>(
                        MaterialPageRoute(builder: (BuildContext context) {
                          return ShowCartsOnHold();
                        }
                        ));
                    // .then((result)
                    //   {
                    //   print('Selected Cart Details:');
                    //   print('Selected Cart Details: Cart Total:' +
                    //       cartTotal.toString());
                    //   print('Selected Cart Details: Cart Item Qty:' +
                    //       cartItemQty.toString());
                    //   print('Selected Cart Details: Cart Product Count:' +
                    //       cartProductCount.toString());
                    //   print('Selected Cart Details: Cart Products:');
                    //   print(cartProducts);
                    //   setState(() {
                    //     FocusScope.of(context).requestFocus(productBarcodeInputFocusNode);
                    //   });
                    //   playAddToCartSoundFromCache();
                    //   saveCartToLiveNode(cartProducts);
                    //   setState(() {
                    //     FocusScope.of(context).requestFocus(productBarcodeInputFocusNode);
                    //   });
                    // });
                  }
                }
                else
                  {
                    setState(() {
                      FocusScope.of(context).requestFocus(productBarcodeInputFocusNode);
                    });
                  }

                return KeyEventResult.handled;
              }
              if (event.isKeyPressed(LogicalKeyboardKey.f2)) {
                // _refreshIndicatorKey.currentState!.show();
                // print('FocusScope -> Focus ->F2:Handled');
                if (searchingBarCode == false) {
                  if (cartProducts.isNotEmpty) {
                    // if(kDebugMode) {
                    //   print('Putting Cart on Hold.');
                    //   print('No. Of Carts on Hold:' + cartsOnHold.toString());
                    // }

                    if (cartsOnHoldList.length == 4) {
                      print('Cannot hold more than 4 Carts at a time!!');
                    }
                    else {
                      List<dynamic> _cartProducts = [];
                      cartProducts.forEach((element) {
                        _cartProducts.add(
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
                        'cartTotal': cartTotal,
                        'cartItemQty': cartItemQty,
                        'cartProductCount': cartProductCount,
                        'cartProducts': _cartProducts
                      });
                      clearCart();
                    }
                  }
                  else {
                    print('Cart is Empty!!');
                    setState(() {
                      FocusScope.of(context).requestFocus(productBarcodeInputFocusNode);
                    });
                  }
                }
                else {
                  print('Retrieving BarCode Details. Please Wait!!');
                  setState(() {
                    FocusScope.of(context).requestFocus(productBarcodeInputFocusNode);
                  });
                }
                return KeyEventResult.handled;
              }
              if (event.isKeyPressed(LogicalKeyboardKey.f3)) {
                // _refreshIndicatorKey.currentState!.show();
                // final snackBar = SnackBar(
                //   content: const Text('CLEARING CART??'),
                //   action: SnackBarAction(
                //     label: 'CLEAR',
                //     onPressed: () {
                //       // Some code to undo the change.
                //
                //     },
                //   ),
                // );
                // // Find the ScaffoldMessenger in the widget tree
                // // and use it to show a SnackBar.
                // ScaffoldMessenger.of(context).showSnackBar(snackBar);
                // if (cartProducts.length > 0) {
                  if (!processingCartUpdate && !processingCart) {
                    clearCartEnabled = false;
                    processingCartUpdate = true;
                    processingCart = true;

                    Future<void> future = showModalBottomSheet(
                        context: context,
                        builder: (BuildContext context) {
                          return BottomSheet(
                              onClosing: () {

                              },
                              builder: (BuildContext context) {
                                skuToUpdate = productSearchResult2.productSKU;
                                return ShowModalBottomSheet();
                              });
                        });
                    future.then((dynamic value) {
                      print('Clear Cart Modal Bottom Sheet Returned:' +
                          value.toString());
                      bool clearCartEnabled = value;
                      if (clearCartEnabled) {
                        print('Clearing Cart');
                        playRemoveFromCartSoundFromCache();
                        clearCart();
                      }
                      setState(() {
                        processingCartUpdate = false;
                        processingCart = false;
                      });
                    }
                    );
                  }
                // }

                // print('FocusScope -> Focus ->F3:Handled');
                return KeyEventResult.handled;
              }
              if (event.isKeyPressed(LogicalKeyboardKey.f4)) {
                // print('FocusScope -> Focus ->F4:Handled');
                return KeyEventResult.handled;
              }
              if (event.isKeyPressed(LogicalKeyboardKey.f5)) {
                return KeyEventResult.handled;
              }
              if(event.isKeyPressed(LogicalKeyboardKey.numpad3))
                {
                  print('POS Home Page: digit 3 captured');
                  print('POS Home Page: digit 3 captured & ignored!!');
                  return KeyEventResult.ignored;
                }
              if (event.isKeyPressed(LogicalKeyboardKey.f6)) {

                print('Processing Cart Update:' + processingCartUpdate.toString());
                print('Processing Cart:' + processingCart.toString());
                // _refreshIndicatorKey.currentState!.show();
                // print('FocusScope -> Focus -> F6 -> Pressed');
                if (cartProducts.length > 0 && !processingCart && !processingCartUpdate) {
                  setState(() {
                    processingCart = true;
                    processingCartUpdate = true;
                  });

                  billedProducts = [];
                  paymentStatus = 'N/A';
                  invoiceId = posId.toUpperCase() + '_' +
                      DateFormat('ddMMyyyy').format(DateTime.now()) + '_' +
                      DateFormat('HHmmss').format(DateTime.now());
                  // String invoiceId =  posId.toUpperCase() + '_' +
                  //     DateFormat('ddMMyyyy').format(DateTime.now()) + '_' +
                  //     DateFormat('HHmmss').format(DateTime.now());
                  // print(invoiceId);

                  // for (CartProduct _cartProduct in cartProducts) {
                  //   billedProducts.add(
                  //       {
                  //         'productBarCode': _cartProduct.productBarCode,
                  //         'productCode': _cartProduct.productSKU,
                  //         'productName': _cartProduct.productName,
                  //         'productPrice': _cartProduct.productPrice.toStringAsFixed(2),
                  //         'productImageURL': _cartProduct.productImageURL,
                  //         'productBilledQty': _cartProduct.qtyInCart.toStringAsFixed(2),
                  //         'productBrand': _cartProduct.productBrand,
                  //         'productCategory': _cartProduct.productCategory,
                  //         'productBilledTerminal': posId.toUpperCase(),
                  //         'productBilledStoreId': storeId.toUpperCase(),
                  //         'paymentMode': paymentModeList[selectedPaymentModeIndex],
                  //         'productBillAmount': (_cartProduct.productPrice *
                  //             _cartProduct.qtyInCart).toStringAsFixed(2),
                  //         'customerId': customerMobileNumber,
                  //         'saleMode': 'WALKIN',
                  //         'saleTimeStamp': DateFormat('yyyyMMddHHmmssSSS').format(
                  //             DateTime.now()),
                  //         'invoiceId': invoiceId,
                  //         'productDiscount': '0.0',
                  //       });
                  // }
                  // // print(billedProducts);
                  //
                  // selectedStockOutwardInvoice = {
                  //   'invoiceId': invoiceId,
                  //   'customerId': customerMobileNumber,
                  //   'paymentMode': selectedPaymentMode,
                  //   'paymentStatus': paymentStatus,
                  //   'paymentDetails':{},
                  //   'invoiceDate': DateFormat('yyyyMMdd').format(DateTime.now()),
                  //   'billedProducts': billedProducts,
                  //   'productCount': cartProductCount,
                  //   'productBilledQty': cartItemQty,
                  //   'stockOutwardValue': cartTotal,
                  //   'invoiceTime': DateFormat('HH:mm:ss:SSS').format(DateTime.now()),
                  //   'invoiceTimeStamp': DateFormat('yyyyMMddHHmmssSSS').format(DateTime.now()),
                  //   'microSecondsSinceEpoch':DateTime.now().microsecondsSinceEpoch,
                  //   'milliSecondsSinceEpoch':DateTime.now().millisecondsSinceEpoch,
                  //   'posId':posId.toUpperCase(),
                  //   'storeId':storeId.toUpperCase()
                  // };


                  // print(invoiceId);

                  // print('Showing Payment Modes.');
                  Navigator.of(context).push<dynamic>(
                      MaterialPageRoute(builder: (BuildContext context) {
                        return ShowPaymentModes();
                      })
                  ).then((value) {
                    if (value != null) {
                      // print(value);

                      selectedPaymentModeIndex = value;
                      selectedPaymentMode =
                      paymentModeList[selectedPaymentModeIndex];
                      print(selectedPaymentMode);
                      if (selectedPaymentMode == "CREDIT") {
                        //   {
                        //     print('Saving Bill to Credit Bills List');
                        //     saveCartToCreditInvoiceList(cartProducts);
                        //   }

                        // if (selectedPaymentModeIndex == 4) {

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
                                    customerMobileNumber = value.toString();
                                    print('Mobile Number for this invoice:' +
                                        customerMobileNumber);
                                    customerMobileNumber = value.toString();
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

                                    saveCartToFirebase(cartProducts, cartProductCount, cartItemQty, cartTotal);


                                    // print('Calling showBilledProducts:saveInvoiceDetailsToStockOutwardInvoicesByCustomer()');
                                    // saveInvoiceDetailsToStockOutwardInvoicesByCustomer(invoiceDetails);
                                    //
                                    // print('Calling ShowBilledProducts:saveInvoiceDetailsTostockOutwardCreditInvoicesByDateAsYYYYMMDD(invoiceDetails)');
                                    // saveInvoiceDetailsTostockOutwardCreditInvoicesByDateAsYYYYMMDD(invoiceDetails);

                                    // selectedStockOutwardInvoice = {};
                                    // creditCustomerDetailsAvailable = false;
                                    // customerMobileNumber = '1234567890';
                                    // clearCart();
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
                        // print('Saving Bill to Firebase');
                        playSaveToCartSoundFromCache();
                        saveCartToFirebase(cartProducts, cartProductCount, cartItemQty, cartTotal);                      }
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
                    });
                  }
                // print('FocusScope -> Focus ->F6:Handled');
                return KeyEventResult.handled;
              }
              if (event.isKeyPressed(LogicalKeyboardKey.f7)) {
                // _refreshIndicatorKey.currentState!.show();
                // print('FocusScope -> Focus ->F7:Pressed');
                // if (!processingCart && !processingCartUpdate &&
                //     !searchingBarCode) {
                //   Navigator.of(context).push<dynamic>(
                //       MaterialPageRoute(builder: (BuildContext context) {
                //         return StockOutwardDashboard();
                //       })
                //   );
                // }

                // print('FocusScope -> Focus ->F7:Handled');
                return KeyEventResult.handled;
              }
              if (event.isKeyPressed(LogicalKeyboardKey.f8)) {
                print('PointOfSale -> Barcode Input Field Has Focsus -> ' + productBarcodeInputFocusNode.hasFocus.toString());
                if(productBarcodeInputFocusNode.hasFocus)
                {
                  showingStockOutwardInvoices = true;
                  Navigator.of(context).push<dynamic>(MaterialPageRoute(builder:(BuildContext context){
                    return ShowStockOutwardInvoicesPOS();
                  }
                  ));
                }
                return KeyEventResult.handled;
              }
              if (event.isKeyPressed(LogicalKeyboardKey.f9)) {
                Navigator.of(context).push<dynamic>(MaterialPageRoute(builder:(BuildContext context){
                  return ShowCustomers();
                }
                ));
                return KeyEventResult.handled;
              }
              if (event.isKeyPressed(LogicalKeyboardKey.f10)) {
                // Navigator.of(context).push<dynamic>(
                //     MaterialPageRoute(builder: (BuildContext context) {
                //       return ShowStockOutwardProductsStandAlone();
                //     })
                // );
                return KeyEventResult.handled;
              }
            if(event.isKeyPressed(LogicalKeyboardKey.f11)) {
              if (kDebugMode) {
                print('PointOfSale -> F11 Captured');
                print('Switching to INVENTORY MANAGER');
              }
                imProductFound = false;

                HomePageMode = false;
                InventoryManagerMode = true;
                PointOfSaleMode = false;

                newProductBarCode = 'N/A';
                newProductSKU = 0;
                newProductName = 'PRODUCT NAME';
                newProductPrice = 1.0;
                newProductImageURL = 'https://firebasestorage.googleapis.com/v0/b/oshop-21421.appspot.com/o/organization%2Fkiranawala.jpg?alt=media&token=07614d66-6dbc-4e09-a2c5-7db7bf4efdad';
                newProductBrand = 'NO BRAND';
                newProductCategory = 'NO CATEGORY';

                newProductBarCodeAvailable = false;
                newProductNameAvailable = false;
                newProductPriceAvailable = false;
                newProductImageAvailable = false;

                productNameAvailable = false;
                focusProductBarCodeButton = true;
                focusProductNameButton = false;
                focusProductPriceButton = false;
                focusProductCategoryButton = false;
                focusProductBrandButton = false;
                focusAddProductButton = false;
                focusAddProductImageButton = false;

                Navigator.pop(context);
                Navigator.of(context).push<dynamic>(
                    MaterialPageRoute<dynamic>(
                        builder:(BuildContext context){
                          return const InventoryManager();
                        }
                    )
                );

              return KeyEventResult.handled;
            }
              if (event.isKeyPressed(LogicalKeyboardKey.f12)) {
                // _refreshIndicatorKey.currentState!.show();
                // print('FocusScope -> Focus ->F12:Handled');
                return KeyEventResult.handled;
              }
              if (event.isKeyPressed(LogicalKeyboardKey.arrowDown)) {
                // print('FocusScope:Arrow Keyf Down Pressed.');
                if (cartProductListFocusNode.hasFocus) {
                  // print(
                  //     'FocusScope:_scrollablePositionedListFocusNode.hasFocus:' +
                  //         _scrollablePositionedListFocusNode.hasFocus
                  //             .toString());
                  if (cartProducts.length > 0) {
                    highlightedCartProductListViewItemIndex =
                        highlightedCartProductListViewItemIndex + 1;
                    if (highlightedCartProductListViewItemIndex == cartProducts.length) {
                      highlightedCartProductListViewItemIndex = 0;
                    }
                    // cartProductsListViewFocusNode.requestFocus();
                    setState(() {
                      scrollToCartProductListViewItem(highlightedCartProductListViewItemIndex);
                    });
                  }
                }
                else {
                  // _scrollablePositionedListFocusNode.requestFocus();
                  if (cartProducts.length > 0) {
                    FocusScope.of(context).requestFocus(
                        cartProductListFocusNode);

                    setState(() {
                      highlightedCartProductListViewItemIndex = 0;
                      scrollToCartProductListViewItem(highlightedCartProductListViewItemIndex);
                    });
                  }
                }
                // print('FocusScope -> Focus ->arrowDown:Handled');
                // _refreshIndicatorKey.currentState!.show();
                return KeyEventResult.handled;
              }
              if (event.isKeyPressed(LogicalKeyboardKey.arrowUp)) {
                // print('FocusScope:Arrow Key Up Pressed.');
                if (cartProductListFocusNode.hasFocus) {
                  // print(
                  //     'FocusScope:_scrollablePositionedListFocusNode.hasFocus:' +
                  //         _scrollablePositionedListFocusNode.hasFocus
                  //             .toString());
                  if (cartProducts.length > 0) {
                    highlightedCartProductListViewItemIndex =
                        highlightedCartProductListViewItemIndex - 1;
                    if (highlightedCartProductListViewItemIndex < 0) {
                      highlightedCartProductListViewItemIndex = cartProducts.length - 1;
                    }
                    // cartProductsListViewFocusNode.requestFocus();
                    setState(() {
                      scrollToCartProductListViewItem(highlightedCartProductListViewItemIndex);
                    });
                  }
                }
                else {
                  if (cartProducts.length > 0) {
                    productBarcodeInputFocusNode.unfocus();
                    FocusScope.of(context).requestFocus(
                        cartProductListFocusNode);

                    highlightedCartProductListViewItemIndex = cartProducts.length - 1;
                    setState(() {
                      scrollToCartProductListViewItem(highlightedCartProductListViewItemIndex);
                    });
                  }
                }

                // print('FocusScope -> Focus ->arrowUp:Handled');
                // _refreshIndicatorKey.currentState!.show();
                return KeyEventResult.handled;
              }
              if (event.isKeyPressed(LogicalKeyboardKey.tab)) {
                {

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

                        playWarningSoundFromCache();
                        Navigator.of(context).push<dynamic>(
                            MaterialPageRoute(
                                builder: (BuildContext context) {
                                  return POSRequestQty();
                                })).then((inputQty) {
                          print('Returned Qty:' + inputQty.toString());
                          if (double.parse(inputQty.toString()) > 0) {
                            requiredQty =
                                double.parse(inputQty.toString());
                            CartProduct cartProduct;
                            if (cartProductMap.containsKey(
                                textBasedProductLookupResult.productSKU
                                    .toString())) {
                              cartProduct =
                              cartProductMap[textBasedProductLookupResult
                                  .productSKU
                                  .toString()]!;
                              cartProduct.qtyInCart =
                                  cartProduct.qtyInCart + requiredQty;
                              cartItemQty = cartItemQty + requiredQty;
                              cartProduct.timeStamp = int.parse(
                                  DateFormat('yyyyMMddHHmmssSSS').format(
                                      DateTime.now()));
                              cartTotal = cartTotal +
                                  (cartProduct.productPrice * requiredQty);
                              cartProductMap[textBasedProductLookupResult
                                  .productSKU
                                  .toString()] = cartProduct;
                            }
                            else {
                              cartProductCount = cartProductCount + 1;
                              cartItemQty = cartItemQty + requiredQty;
                              cartProduct = CartProduct(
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
                              cartTotal = cartTotal +
                                  cartProduct.productPrice *
                                      requiredQty;
                              cartProductMap[textBasedProductLookupResult
                                  .productSKU
                                  .toString()] = cartProduct;
                            }
                            cartProducts.clear();
                            for (int i = 0; i <
                                cartProductMap.length; i++) {
                              cartProducts.add(
                                  cartProductMap.values.elementAt(i));
                            }
                            cartProducts.sort((dynamic a, dynamic b) {
                              return a.timeStamp.compareTo(b.timeStamp);
                            });
                            // Navigator.of(context).pop();
                            playSoundFromCache();
                            saveCartToLiveNode(cartProducts);
                            setState(() {
                              searchingBarCode = false;
                              stockPositionBarCodeSearchResultsMap = {};
                              stockPositionBarCodeSearchResultsList = [];
                              productBarCodeInput = '';
                              productBarCodeTextEditingController
                                  .clear();
                              FocusScope.of(context).requestFocus(
                                  productBarcodeInputFocusNode);

                              if (cartProducts.length > 1) {
                                highlightedCartProductListViewItemIndex = 0;
                                scrollToCartProductListViewItem(highlightedCartProductListViewItemIndex);
                              }
                              // itemScrollController.scrollTo(index:highlightedListViewItemIndex, duration: Duration(seconds: 1));
                            });
                          }
                        });
                      }
                      else {
                        requiredQty = 1;
                        CartProduct cartProduct;
                        if (cartProductMap.containsKey(
                            textBasedProductLookupResult.productSKU
                                .toString())) {
                          cartProduct =
                          cartProductMap[textBasedProductLookupResult
                              .productSKU.toString()]!;
                          cartProduct.qtyInCart = cartProduct.qtyInCart + 1;
                          cartProduct.timeStamp = int.parse(
                              DateFormat('yyyyMMddHHmmssSSS').format(DateTime
                                  .now()));
                          cartItemQty = cartItemQty + requiredQty;
                          cartTotal = cartTotal +
                              cartProduct.productPrice * requiredQty;
                          cartProductMap[textBasedProductLookupResult
                              .productSKU.toString()] = cartProduct;
                        } else {
                          cartProductCount = cartProductCount + 1;
                          cartItemQty = cartItemQty + requiredQty;
                          cartProduct = CartProduct(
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
                          cartTotal = cartTotal +
                              cartProduct.productPrice * requiredQty;
                          cartProductMap[textBasedProductLookupResult
                              .productSKU.toString()] = cartProduct;
                        }
                        cartProducts.clear();
                        for (int i = 0; i < cartProductMap.length; i++) {
                          cartProducts.add(
                              cartProductMap.values.elementAt(i));
                        }
                        cartProducts.sort((dynamic a, dynamic b) {
                          return a.timeStamp.compareTo(b.timeStamp);
                        });
                        playSoundFromCache();
                        saveCartToLiveNode(cartProducts);
                        setState(() {
                          searchingBarCode = false;
                          stockPositionBarCodeSearchResultsMap = {};
                          stockPositionBarCodeSearchResultsList = [];
                          productBarCodeInput = '';
                          productBarCodeTextEditingController.clear();
                          FocusScope.of(context).requestFocus(
                              productBarcodeInputFocusNode);

                          // highlightedListViewItemIndex = 0;
                          if (cartProducts.length > 1) {
                            highlightedCartProductListViewItemIndex = 0;
                            scrollToCartProductListViewItem(highlightedCartProductListViewItemIndex);
                          }

                          // playSoundFromCache();
                          // if (kDebugMode) {
                          //   print(cartProducts);
                          // }
                        });
                      }
                    }
                    else {
                    saveCartToLiveNode(cartProducts);
                      setState(() {
                        searchingBarCode = false;
                        stockPositionBarCodeSearchResultsMap = {};
                        stockPositionBarCodeSearchResultsList = [];
                        productBarCodeInput = '';
                        productBarCodeTextEditingController.clear();
                        FocusScope.of(context).requestFocus(
                            productBarcodeInputFocusNode);

                        // highlightedListViewItemIndex = 0;
                        if (cartProducts.length > 1) {
                          highlightedCartProductListViewItemIndex = 0;
                          scrollToCartProductListViewItem(highlightedCartProductListViewItemIndex);
                        }
                      });
                    }
                  });
                }
                return KeyEventResult.handled;
              }
              if (event.isKeyPressed(LogicalKeyboardKey.escape)) {
                // print('FocusScope -> Focus ->Escape:Handled');
                // print(
                //     'FocusScope:_scrollablePositionedListFocusNode.hasFocus:' +
                //         _scrollablePositionedListFocusNode.hasFocus.toString());
                // print('FocusScope:productBarCodeInputFocusNode.hasFocus:' +
                //     productBarcodeInputFocusNode.hasFocus.toString());

                if (productBarcodeInputFocusNode.hasFocus) {
                  productBarCodeInput = '';
                  productBarCodeTextEditingController
                      .clear();
                }

                if (cartProductListFocusNode.hasFocus) {
                  // print(
                  //     'FocusScope:_scrollablePositionedListFocusNode.hasFocus');
                  productBarCodeInput = '';
                  productBarCodeTextEditingController.clear;

                  FocusScope.of(context).requestFocus(
                      productBarcodeInputFocusNode);

                  if (cartProducts.length > 0) {
                    highlightedCartProductListViewItemIndex = 0;

                    setState(() {
                      scrollToCartProductListViewItem(highlightedCartProductListViewItemIndex);
                    });
                  }
                }
                // _refreshIndicatorKey.currentState!.show();
                return KeyEventResult.handled;
              }
              if (event.isKeyPressed(LogicalKeyboardKey.enter) || event.isKeyPressed(LogicalKeyboardKey.numpadEnter)) {
                print('FocusScope -> Enter Key Captured');
                print('productBarcodeInputFocusNode.hasFocus:' + productBarcodeInputFocusNode.hasFocus.toString());
                print('productBarCodeInput:' +  productBarCodeTextEditingController.text.toString());
                if(productBarcodeInputFocusNode.hasFocus) {
                  productBarCodeInput =
                      productBarCodeTextEditingController.text.toString();
                  if (productBarCodeInput.length > 0) {
                    if (!kIsWeb) {
                      getProductDetailsFromFirebase();
                    }
                    else {
                      getProductDetailsFromCache();
                    }
                  }
                  else {
                    print(
                        'Entered Barcode is either null,empty or invalid. Please check');
                    setState(() {
                      searchingBarCode = false;
                    });
                    requestNumberMessage =
                        productBarCodeInput;
                    playWarningSoundFromCache();
                    Navigator.of(context).push<dynamic>(
                        MaterialPageRoute(
                            builder: (BuildContext context) {
                              return RequestNumber();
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

                          CartProduct cartProduct;
                          {
                            cartProductCount =
                                cartProductCount + 1;
                            cartItemQty =
                                cartItemQty + 1;
                            cartProduct = CartProduct(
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
                            cartTotal =
                                cartTotal + cartProduct
                                    .productPrice * 1;
                            cartProductMap[noBarCodePOSProductCode] =
                                cartProduct;
                          }
                          cartProducts.clear();
                          for (int i = 0; i <
                              cartProductMap
                                  .length; i++) {
                            cartProducts.add(
                                cartProductMap.values
                                    .elementAt(i));
                          }
                          cartProducts.sort((dynamic a,
                              dynamic b) {
                            return a.timeStamp
                                .compareTo(b.timeStamp);
                          });
                          // Navigator.of(context).pop();
                          playUpdateCartItemSoundFromCache();
                          saveCartToLiveNode(
                              cartProducts);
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
                                productBarcodeInputFocusNode);

                            if (cartProducts.length >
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
                              productBarcodeInputFocusNode);
                          if (cartProducts.length > 1) {
                            highlightedCartProductListViewItemIndex =
                            0;
                            scrollToCartProductListViewItem(
                                highlightedCartProductListViewItemIndex);
                          }
                        }
                      }
                      else {
                        playUpdateCartItemSoundFromCache();
                        FocusScope.of(context)
                            .requestFocus(
                            productBarcodeInputFocusNode);
                        if (cartProducts.length > 1) {
                          highlightedCartProductListViewItemIndex =
                          0;
                          scrollToCartProductListViewItem(
                              highlightedCartProductListViewItemIndex);
                        }
                      }
                    });
                  }
                }

                if (cartProductListFocusNode
                    .hasFocus) {
                  print(
                   'Product List Node has Focus');
                    FocusScope.of(context).requestFocus(cartProductListFocusNode);
                    CartProduct _cartProduct = cartProducts[cartProducts.length -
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
                          cartItemQty =
                              cartItemQty -
                                  _cartProduct.qtyInCart +
                                  revisedQty;
                          cartTotal = cartTotal -
                              (_cartProduct.productPrice *
                                  _cartProduct.qtyInCart) +
                              (_cartProduct.productPrice *
                                  revisedQty);
                          _cartProduct.qtyInCart = revisedQty;
                          _cartProduct.timeStamp = int.parse(
                              DateFormat('yyyyMMddHHmmssSSS')
                                  .format(
                                  DateTime.now()));

                          cartProductMap[_cartProduct.productSKU
                              .toString()] = _cartProduct;
                          playUpdateCartItemSoundFromCache();
                        }
                        else if (double.parse(
                            returnedQty.toString()) == 0) {
                          cartProductCount = cartProductCount - 1;
                          cartItemQty = cartItemQty -
                              _cartProduct.qtyInCart;
                          cartTotal = cartTotal -
                              (_cartProduct.productPrice *
                                  _cartProduct.qtyInCart);
                          cartProductMap.remove(
                              _cartProduct.productSKU.toString());
                          // playRemoveFromCartSoundFromCache();
                          playUpdateCartItemSoundFromCache();
                        }
                      }
                      cartProducts.clear();
                      for (int i = 0; i <
                          cartProductMap.length; i++) {
                        cartProducts.add(
                            cartProductMap.values.elementAt(i));
                      }
                      cartProducts.sort((dynamic a, dynamic b) {
                        return a.timeStamp.compareTo(b.timeStamp);
                      });
                      // Navigator.of(context).pop();
                      saveCartToLiveNode(cartProducts);
                      setState(() {
                        searchingBarCode = false;
                        stockPositionBarCodeSearchResultsMap = {};
                        stockPositionBarCodeSearchResultsList = [];
                        productBarCodeInput = '';
                        productBarCodeTextEditingController
                            .clear();
                        FocusScope.of(context).requestFocus(
                            productBarcodeInputFocusNode);

                        highlightedCartProductListViewItemIndex = 0;
                        if (cartProducts.length > 1) {
                          scrollToCartProductListViewItem(highlightedCartProductListViewItemIndex);
                        }
                        // itemScrollController.scrollTo(index:highlightedListViewItemIndex, duration: Duration(seconds: 1));
                      });
                    });

                }


                    // showDialog(
                    //   context: context,
                    //   barrierDismissible: false,
                    //   builder: (BuildContext context) {
                    //     return AlertDialog(
                    //       title: Text(
                    //           productBarCodeTextEditingController.text.toString()),
                    //       content: const Text(
                    //           'Focus:LogicalKeyboardKey.enter:CORRECT?'),
                    //       actions: <Widget>[
                    //         ElevatedButton(
                    //             child: const Text('YES'),
                    //             onPressed: () {
                    //               posProductBarCodeInput = '';
                    //               posBarCodeSearchTextEditingController.text = '';
                    //               Navigator.of(context).pop();
                    //             }),
                    //         ElevatedButton(
                    //             child: const Text('NO'),
                    //             onPressed: () {
                    //               Navigator.of(context).pop();
                    //             }),
                    //       ],
                    //     );
                    //   },
                    // );
                    // posProductBarCodeInput = '';
                    // posBarCodeSearchTextEditingController.text = '';
                    // setState(() {
                    //
                    // });
                    return KeyEventResult.handled;

                // showDialog(
                //   context: context,
                //   barrierDismissible: false,
                //   builder: (BuildContext context) {
                //     return AlertDialog(
                //       title: Text(productBarCodeTextEditingController.text.toString()),
                //       content: const Text('Focus:LogicalKeyboardKey.enter:CORRECT?'),
                //       actions: <Widget>[
                //         ElevatedButton(
                //             child: const Text('YES'),
                //             onPressed: () {
                //               print('ENTER -> processingCart ->' + processingCart.toString());
                //               print('ENTER -> processingCartUpdate ->' + processingCartUpdate.toString());
                //               if(!processingCart && !processingCartUpdate)
                //               {
                //                 if (cartProductListFocusNode.hasFocus) {
                //                   // print(
                //                   //     'FocusScope:_scrollablePositionedListFocusNode.hasFocus:' +
                //                   //         _scrollablePositionedListFocusNode.hasFocus
                //                   //             .toString());
                //                   // print('Highlighted Item Index:' +
                //                   //     highlightedListViewItemIndex.toString());
                //                   CartProduct _cartProduct = cartProducts[cartProducts.length -
                //                       1 - highlightedCartProductListViewItemIndex];
                //                   // print(_cartProduct);
                //                   // print(_cartProduct.productName);
                //                   selectedCartProductName = _cartProduct.productName;
                //                   selectedCartProductImage = _cartProduct.productImageURL;
                //                   selectedCartProductPrice =
                //                       double.parse(_cartProduct.productPrice.toString());
                //                   selectedCartProductQty =
                //                       double.parse(_cartProduct.qtyInCart.toString());
                //
                //                   playWarningSoundFromCache();
                //                   Navigator.of(context).push<dynamic>(
                //                       MaterialPageRoute(
                //                           builder: (BuildContext context) {
                //                             return POSRequestQty();
                //                           })).then((returnedQty) {
                //                     // print('Revised Qty:' + returnedQty.toString());
                //                     if (returnedQty != null) {
                //                       if (double.parse(returnedQty.toString()) > 0) {
                //                         double revisedQty = double.parse(
                //                             returnedQty.toString());
                //                         // print('Updating Product Details with Revised Qty');
                //                         cartItemQty =
                //                             cartItemQty - _cartProduct.qtyInCart +
                //                                 revisedQty;
                //                         cartTotal = cartTotal -
                //                             (_cartProduct.productPrice *
                //                                 _cartProduct.qtyInCart) +
                //                             (_cartProduct.productPrice * revisedQty);
                //                         _cartProduct.qtyInCart = revisedQty;
                //                         _cartProduct.timeStamp = int.parse(
                //                             DateFormat('yyyyMMddHHmmssSSS').format(
                //                                 DateTime.now()));
                //
                //                         cartProductMap[_cartProduct.productSKU
                //                             .toString()] = _cartProduct;
                //                         playUpdateCartItemSoundFromCache();
                //                       }
                //                       else if (double.parse(returnedQty.toString()) == 0) {
                //                         cartProductCount = cartProductCount - 1;
                //                         cartItemQty = cartItemQty - _cartProduct.qtyInCart;
                //                         cartTotal = cartTotal -
                //                             (_cartProduct.productPrice *
                //                                 _cartProduct.qtyInCart);
                //                         cartProductMap.remove(
                //                             _cartProduct.productSKU.toString());
                //                         // playRemoveFromCartSoundFromCache();
                //                         playUpdateCartItemSoundFromCache();
                //                       }
                //                     }
                //                     cartProducts.clear();
                //                     for (int i = 0; i <
                //                         cartProductMap.length; i++) {
                //                       cartProducts.add(
                //                           cartProductMap.values.elementAt(i));
                //                     }
                //                     cartProducts.sort((dynamic a, dynamic b) {
                //                       return a.timeStamp.compareTo(b.timeStamp);
                //                     });
                //                     // Navigator.of(context).pop();
                //                     saveCartToLiveNode(cartProducts);
                //                     setState(() {
                //                       searchingBarCode = false;
                //                       stockPositionBarCodeSearchResultsMap = {};
                //                       stockPositionBarCodeSearchResultsList = [];
                //                       productBarCodeInput = '';
                //                       productBarCodeTextEditingController
                //                           .clear();
                //                       FocusScope.of(context).requestFocus(
                //                           productBarcodeInputFocusNode);
                //
                //                       highlightedCartProductListViewItemIndex = 0;
                //                       if (cartProducts.length > 1) {
                //                         scrollToCartProductListViewItem(highlightedCartProductListViewItemIndex);
                //                       }
                //                       // itemScrollController.scrollTo(index:highlightedListViewItemIndex, duration: Duration(seconds: 1));
                //                     });
                //                   });
                //                 }
                //               }
                //               Navigator.of(context).pop();
                //             }),
                //         ElevatedButton(
                //             child: const Text('NO'),
                //             onPressed: () {
                //               Navigator.of(context).pop();
                //             }),
                //       ],
                //     );
                //   },
                // );
                //
                // // print('FocusScope -> Focus ->Enter:Handled');
                //
                // return KeyEventResult.handled;
              }

            return KeyEventResult.ignored;
          },
          child:
          WillPopScope(
            onWillPop: () async {
              return false;
            },
            child: Scaffold(
              key: _pointOfSale2StateKey,
              drawer: Drawer(

                child: ListView(
                  // Important: Remove any padding from the ListView.
                  padding: EdgeInsets.zero,
                  children: [
                    DrawerHeader(
                      decoration: BoxDecoration(color: Colors.blue),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            height:MediaQuery.of(context).size.height * 0.1,
                            alignment: Alignment.center,
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(5.0),
                              child: Image.asset('assets/sounds/kiranawala.jpg'),
                            ),
                          ),
                          //These can go here or below the header with the same background color
                          //Divider(height: 1.0, thickness: 1.0, color: Colors.black),
                          Container(
                              alignment: Alignment.center,
                              child: Text("KIRANAWALA")),
                          //...additional header items here
                        ],
                      ),
                    ),
                    ListTile(
                      leading: const Icon(
                        Icons.train,
                      ),
                      title: const Text('ONLINE STORE'),
                      onTap: () {
                        Navigator.of(context).pop();
                        Navigator.of(context).push<dynamic>(
                            MaterialPageRoute<dynamic>(
                                builder: (BuildContext context) {
                                  return OnlineStoreHome();
                                }
                            )
                        );
                      },
                    ),
                    ListTile(
                        leading: const Icon(
                          Icons.train,
                        ),
                        title: const Text('STORE ADMIN'),
                        onTap: () {
                          Navigator.of(context).pop();
                          Navigator.of(context).push<dynamic>(
                              MaterialPageRoute<dynamic>(
                                  builder: (BuildContext context) {
                                    return StoreAdmin();
                                  }
                              )
                          );
                        }
                    ),
                    ListTile(
                      leading: const Icon(
                        Icons.train,
                      ),
                      title: const Text('INVENTORY MANAGER'),
                      onTap: () {

                        Navigator.of(context).pop();
                        Navigator.of(context).push<dynamic>(
                            MaterialPageRoute<dynamic>(
                                builder:(BuildContext context){
                                  return const InventoryManager();
                                }
                            )
                        );
                      },
                    ),
                    ListTile(
                      leading: const Icon(
                        Icons.train,
                      ),
                      title: const Text('INVENTORY CLEANER'),
                      onTap: () {
                        Navigator.pop(context);
                        Navigator.of(context).push<dynamic>(
                            MaterialPageRoute<dynamic>(
                                builder:(BuildContext context){
                                  return const InventoryCleaner();
                                }
                            )
                        );
                      },
                    ),

                    ListTile(
                      leading: const Icon(
                        Icons.train,
                      ),
                      title: const Text('STORE HOME'),
                      onTap: () {

                        Navigator.of(context).pop();
                        Navigator.of(context).push<dynamic>(
                            MaterialPageRoute<dynamic>(
                                builder:(BuildContext context){
                                  return const StoreSelection();
                                }
                            )
                        );
                      },
                    ),

                    ListTile(
                      leading: const Icon(
                        Icons.train,
                      ),
                      title: const Text('STOCK OUTWARD HISTORY'),
                      onTap: () {
                        Navigator.pop(context);
                        Navigator.of(context).push<dynamic>(
                            MaterialPageRoute<dynamic>(
                                builder:(BuildContext context){
                                  return ShowStockOutwardBetweenDates();
                                }
                            )
                        );
                      },
                    ),
                    ListTile(
                        leading: const Icon(
                          Icons.train,
                        ),
                        title: const Text('ONLINE STORE'),
                        onTap: () {
                          Navigator.of(context).pop();
                          Navigator.of(context).push<dynamic>(
                              MaterialPageRoute<dynamic>(
                                  builder: (BuildContext context) {
                                    return OnlineStoreHome();
                                  }
                              )
                          );
                        }
                    ),
                    ListTile(
                        leading: const Icon(
                          Icons.train,
                        ),
                        title: const Text('STORE ADMIN'),
                        onTap: () {
                          Navigator.of(context).pop();
                          Navigator.of(context).push<dynamic>(
                              MaterialPageRoute<dynamic>(
                                  builder: (BuildContext context) {
                                    return StoreAdmin();
                                  }
                              )
                          );
                        }
                    ),

                    ListTile(
                      leading: const Icon(
                        Icons.train,
                      ),
                      title: const Text('INVENTORY MANAGER'),
                      onTap: () {
                        imProductFound = false;

                        HomePageMode = false;
                        InventoryManagerMode = true;
                        PointOfSaleMode = false;

                        newProductBarCode = 'N/A';
                        newProductSKU = 0;
                        newProductName = 'PRODUCT NAME';
                        newProductPrice = 1.0;
                        newProductImageURL = 'https://firebasestorage.googleapis.com/v0/b/oshop-21421.appspot.com/o/organization%2Fkiranawala.jpg?alt=media&token=07614d66-6dbc-4e09-a2c5-7db7bf4efdad';
                        newProductBrand = 'NO BRAND';
                        newProductCategory = 'NO CATEGORY';

                        newProductBarCodeAvailable = false;
                        newProductNameAvailable = false;
                        newProductPriceAvailable = false;
                        newProductImageAvailable = false;

                        productNameAvailable = false;
                        focusProductBarCodeButton = true;
                        focusProductNameButton = false;
                        focusProductPriceButton = false;
                        focusProductCategoryButton = false;
                        focusProductBrandButton = false;
                        focusAddProductButton = false;
                        focusAddProductImageButton = false;

                        Navigator.pop(context);
                        Navigator.of(context).push<dynamic>(
                            MaterialPageRoute<dynamic>(
                                builder:(BuildContext context){
                                  return const InventoryManager();
                                }
                            )
                        );
                      },
                    ),
                    ListTile(
                      leading: const Icon(
                        Icons.train,
                      ),
                      title: const Text('ADD SUPPLIER INVOICE ID'),
                      onTap: () {

                        focusGRNSupplierInvoiceIdButtonNode = false;
                        focusGRNSupplierInvoiceAmountButtonNode = false;
                        focusGRNStockInwardAmountButtonNode = false;
                        focusGRNStockInwardProductCountButtonNode = false;
                        focusGRNStockInwardItemQtyButtonNode = false;
                        focusGRNSupplierNameButtonNode = true;
                        focusGRNSupplierInvoiceDateButtonNode = false;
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

                        Navigator.pop(context);
                        Navigator.of(context).push<dynamic>(
                            MaterialPageRoute<dynamic>(
                                builder:(BuildContext context){
                                  return const AddGRNStep1();
                                }
                            )
                        );
                      },
                    ),
                    ListTile(
                      leading: const Icon(
                        Icons.train,
                      ),
                      title: const Text('INWARD INVOICES'),
                      onTap: () {
                        Navigator.pop(context);
                        Navigator.of(context).push<dynamic>(
                            MaterialPageRoute<dynamic>(
                                builder:(BuildContext context){
                                  return const StockInwardForDateStandAlone();
                                }
                            )
                        );
                      },
                    ),
                    ListTile(
                      leading: const Icon(
                        Icons.train,
                      ),
                      title: const Text('SHOW SUPPLIER INVOICES'),
                      onTap: () {
                        Navigator.pop(context);
                        Navigator.of(context).push<dynamic>(
                            MaterialPageRoute<dynamic>(
                                builder:(BuildContext context){
                                  return ShowStockInwardInvoices();
                                }
                            )
                        );
                      },
                    ),
                  ],
                ),
              ),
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
                                        if (cartProducts.isNotEmpty) {
                                          if(kDebugMode) {
                                            print('Putting Cart on Hold.');
                                            print('No. Of Carts on Hold:' + cartsOnHold.toString());
                                          }

                                          if (cartsOnHoldList.length == 4) {
                                            print('Cannot hold more than 4 Carts at a time!!');
                                          }
                                          else {
                                            List<dynamic> _cartProducts = [];
                                            cartProducts.forEach((element) {
                                              _cartProducts.add(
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
                                              'cartTotal': cartTotal,
                                              'cartItemQty': cartItemQty,
                                              'cartProductCount': cartProductCount,
                                              'cartProducts': _cartProducts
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
                                                productBarcodeInputFocusNode);
                                          });
                                        }
                                      }
                                      else {
                                        print('Retrieving BarCode Details. Please Wait!!');
                                        setState(() {
                                          FocusScope.of(context)
                                              .requestFocus(
                                              productBarcodeInputFocusNode);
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
                                      if (cartProducts.isEmpty) {
                                        if (cartsOnHoldList.isNotEmpty) {
                                          Navigator.of(context).pop();
                                          Navigator.of(context).push<dynamic>(
                                              MaterialPageRoute(builder: (BuildContext context) {
                                                return ShowCartsOnHold();
                                              }
                                              ));
                                          // .then((result) {
                                          //   print('Selected Cart Details:');
                                          //   print('Selected Cart Details: Cart Total:' +
                                          //       cartTotal.toString());
                                          //   print('Selected Cart Details: Cart Item Qty:' +
                                          //       cartItemQty.toString());
                                          //   print('Selected Cart Details: Cart Product Count:' +
                                          //       cartProductCount.toString());
                                          //   print('Selected Cart Details: Cart Products:');
                                          //   print(cartProducts);
                                          //   playAddToCartSoundFromCache();
                                          //   saveCartToLiveNode(cartProducts);
                                          //   setState(() {
                                          //     searchingBarCode = false;
                                          //     stockPositionBarCodeSearchResultsMap =
                                          //     {};
                                          //     stockPositionBarCodeSearchResultsList = [];
                                          //     productBarCodeInput = '';
                                          //     productBarCodeTextEditingController
                                          //         .clear();
                                          //     FocusScope.of(context)
                                          //         .requestFocus(
                                          //         productBarcodeInputFocusNode);
                                          //
                                          //     if (cartProducts.length >
                                          //         1) {
                                          //       highlightedCartProductListViewItemIndex =
                                          //       0;
                                          //       scrollToCartProductListViewItem(
                                          //           highlightedCartProductListViewItemIndex);
                                          //     }
                                          //   });
                                          // });
                                        }
                                      }
                                      else
                                      {
                                        setState(() {
                                          FocusScope.of(context).requestFocus(productBarcodeInputFocusNode);
                                        });
                                      }
                                    },
                                  ),
                                ),
                              ),
                            ),
                          ),
                          // Expanded(
                          //   child: Container(
                          //     margin: const EdgeInsets.all(2.0),
                          //     decoration: BoxDecoration(
                          //         color: Colors.lightGreen,
                          //         // color:(_scrollablePositionedListFocusNode.hasFocus && highlightedListViewItemIndex == index) ? Colors.blue:Colors.white,
                          //         borderRadius:
                          //         const BorderRadius.all(Radius.circular(5.0)),
                          //         border: Border.all(color: Colors.blueGrey)),
                          //
                          //     child: SizedBox(
                          //       width: MediaQuery.of(context).size.width * 0.1,
                          //       height: appBar.preferredSize.height,
                          //       child:FittedBox(
                          //         child:
                          //         IconButton(
                          //             style: ButtonStyle(
                          //                 backgroundColor: MaterialStatePropertyAll(Colors.white)
                          //             ),
                          //             icon:Icon(Icons.shopping_cart),
                          //
                          //             onPressed: () {
                          //
                          //               print('Processing Cart Update:' + processingCartUpdate.toString());
                          //               print('Processing Cart:' + processingCart.toString());
                          //               // _refreshIndicatorKey.currentState!.show();
                          //               // print('FocusScope -> Focus -> F6 -> Pressed');
                          //               if (cartProducts.length > 0 && !processingCart && !processingCartUpdate) {
                          //                 setState(() {
                          //                   processingCart = true;
                          //                   processingCartUpdate = true;
                          //                 });
                          //
                          //                 billedProducts = [];
                          //                 paymentStatus = 'N/A';
                          //                 invoiceId = posId.toUpperCase() + '_' +
                          //                     DateFormat('ddMMyyyy').format(DateTime.now()) + '_' +
                          //                     DateFormat('HHmmss').format(DateTime.now());
                          //                 // String invoiceId =  posId.toUpperCase() + '_' +
                          //                 //     DateFormat('ddMMyyyy').format(DateTime.now()) + '_' +
                          //                 //     DateFormat('HHmmss').format(DateTime.now());
                          //                 // print(invoiceId);
                          //
                          //                 // for (CartProduct _cartProduct in cartProducts) {
                          //                 //   billedProducts.add(
                          //                 //       {
                          //                 //         'productBarCode': _cartProduct.productBarCode,
                          //                 //         'productCode': _cartProduct.productSKU,
                          //                 //         'productName': _cartProduct.productName,
                          //                 //         'productPrice': _cartProduct.productPrice.toStringAsFixed(2),
                          //                 //         'productImageURL': _cartProduct.productImageURL,
                          //                 //         'productBilledQty': _cartProduct.qtyInCart.toStringAsFixed(2),
                          //                 //         'productBrand': _cartProduct.productBrand,
                          //                 //         'productCategory': _cartProduct.productCategory,
                          //                 //         'productBilledTerminal': posId.toUpperCase(),
                          //                 //         'productBilledStoreId': storeId.toUpperCase(),
                          //                 //         'paymentMode': paymentModeList[selectedPaymentModeIndex],
                          //                 //         'productBillAmount': (_cartProduct.productPrice *
                          //                 //             _cartProduct.qtyInCart).toStringAsFixed(2),
                          //                 //         'customerId': customerMobileNumber,
                          //                 //         'saleMode': 'WALKIN',
                          //                 //         'saleTimeStamp': DateFormat('yyyyMMddHHmmssSSS').format(
                          //                 //             DateTime.now()),
                          //                 //         'invoiceId': invoiceId,
                          //                 //         'productDiscount': '0.0',
                          //                 //       });
                          //                 // }
                          //                 // // print(billedProducts);
                          //                 //
                          //                 // selectedStockOutwardInvoice = {
                          //                 //   'invoiceId': invoiceId,
                          //                 //   'customerId': customerMobileNumber,
                          //                 //   'paymentMode': selectedPaymentMode,
                          //                 //   'paymentStatus': paymentStatus,
                          //                 //   'paymentDetails':{},
                          //                 //   'invoiceDate': DateFormat('yyyyMMdd').format(DateTime.now()),
                          //                 //   'billedProducts': billedProducts,
                          //                 //   'productCount': cartProductCount,
                          //                 //   'productBilledQty': cartItemQty,
                          //                 //   'stockOutwardValue': cartTotal,
                          //                 //   'invoiceTime': DateFormat('HH:mm:ss:SSS').format(DateTime.now()),
                          //                 //   'invoiceTimeStamp': DateFormat('yyyyMMddHHmmssSSS').format(DateTime.now()),
                          //                 //   'microSecondsSinceEpoch':DateTime.now().microsecondsSinceEpoch,
                          //                 //   'milliSecondsSinceEpoch':DateTime.now().millisecondsSinceEpoch,
                          //                 //   'posId':posId.toUpperCase(),
                          //                 //   'storeId':storeId.toUpperCase()
                          //                 // };
                          //
                          //
                          //                 // print(invoiceId);
                          //
                          //                 // print('Showing Payment Modes.');
                          //                 Navigator.of(context).push<dynamic>(
                          //                     MaterialPageRoute(builder: (BuildContext context) {
                          //                       return ShowPaymentModes();
                          //                     })
                          //                 ).then((value) {
                          //                   if (value != null) {
                          //                     // print(value);
                          //
                          //                     selectedPaymentModeIndex = value;
                          //                     selectedPaymentMode =
                          //                     paymentModeList[selectedPaymentModeIndex];
                          //                     print(selectedPaymentMode);
                          //                     if (selectedPaymentMode == "CREDIT") {
                          //                       //   {
                          //                       //     print('Saving Bill to Credit Bills List');
                          //                       //     saveCartToCreditInvoiceList(cartProducts);
                          //                       //   }
                          //
                          //                       // if (selectedPaymentModeIndex == 4) {
                          //
                          //                       print('Requesting Mobile Number for this Invoice.');
                          //                       paymentStatus = 'PENDING';
                          //                       playWarningSoundFromCache();
                          //                       requestNumberMessage = '10-DIGIT MOBILE NUMBER';
                          //                       Navigator.of(context).push<dynamic>(
                          //                           MaterialPageRoute(builder: (BuildContext context) {
                          //                             return POSAndroidShowCustomers();
                          //                           })).then((value) {
                          //                         if(value != null)
                          //                         {
                          //                           if (value
                          //                               .toString()
                          //                               .length == 10 && isNumeric(value.toString())) {
                          //                             customerMobileNumber = value.toString();
                          //                             print('Mobile Number for this invoice:' +
                          //                                 customerMobileNumber);
                          //                             customerMobileNumber = value.toString();
                          //                             print('Saving Bill to Firebase');
                          //                             print(stockOutwardInvoiceDetails);
                          //                             dynamic invoiceDetails = selectedStockOutwardInvoice;
                          //                             invoiceDetails['paymentStatus'] = 'PENDING';
                          //                             invoiceDetails['paymentMode'] = 'CREDIT';
                          //                             invoiceDetails['customerId'] = selectedCustomerDetails['customerMobileNumber'];
                          //                             print('UPDATED INVOICE DETAILS:');
                          //                             print(invoiceDetails);
                          //                             print('Saving Bill to Firebase');
                          //                             playSaveToCartSoundFromCache();
                          //                             saveCartToFirebase(cartProducts, cartProductCount, cartItemQty, cartTotal);
                          //
                          //                             // print('Calling showBilledProducts:saveInvoiceDetailsToStockOutwardInvoicesByCustomer()');
                          //                             // saveInvoiceDetailsToStockOutwardInvoicesByCustomer(invoiceDetails);
                          //                             //
                          //                             // print('Calling ShowBilledProducts:saveInvoiceDetailsTostockOutwardCreditInvoicesByDateAsYYYYMMDD(invoiceDetails)');
                          //                             // saveInvoiceDetailsTostockOutwardCreditInvoicesByDateAsYYYYMMDD(invoiceDetails);
                          //
                          //                             // selectedStockOutwardInvoice = {};
                          //                             // creditCustomerDetailsAvailable = false;
                          //                             // customerMobileNumber = '1234567890';
                          //                             // clearCart();
                          //                           }
                          //                         }
                          //                         else
                          //                         {
                          //                           setState(() {
                          //                             processingCart = false;
                          //                             processingCartUpdate = false;
                          //                           });
                          //                         }
                          //                       });
                          //                     }
                          //                     else {
                          //                       paymentStatus = 'PAID';
                          //                       customerMobileNumber = 'N/A';
                          //                       // print('Saving Bill to Firebase');
                          //                       playSaveToCartSoundFromCache();
                          //                       saveCartToFirebase(cartProducts, cartProductCount, cartItemQty, cartTotal);
                          //                     }
                          //                   }
                          //                   else
                          //                   {
                          //                     setState(() {
                          //                       processingCart = false;
                          //                       processingCartUpdate = false;
                          //                     });
                          //                   }
                          //                 });
                          //               }
                          //               else
                          //               {
                          //                 setState(() {
                          //                   processingCart = false;
                          //                   processingCartUpdate = false;
                          //                   FocusScope.of(context).requestFocus(productBarcodeInputFocusNode);
                          //                 });
                          //               }
                          //               // print('FocusScope -> Focus ->F6:Handled');
                          //             }
                          //         ),
                          //       ),
                          //     ),
                          //   ),
                          // ),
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
                                      if(cartProducts.isNotEmpty)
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

                                                        cartProducts.clear();
                                                        cartProductMap = {};
                                                        cartTotal = 0.0;
                                                        cartProductCount = 0;
                                                        cartItemQty = 0.0;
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
                        ])),
                  ),
                ),
                // leading: IconButton(
                //   icon:Icon(CupertinoIcons.barcode),
                //   onPressed: (){
                //   Navigator.of(context).push<dynamic>(
                //       MaterialPageRoute(builder: (BuildContext context){
                //         return BarCodeScanner();
                //       })).then((value){
                //     if (value != null && value
                //         .toString()
                //         .length > 0) {
                //       productBarCodeInput = value.toString();
                //       productBarCodeTextEditingController.text = '';
                //       getProductDetailsFromCache();
                //     }
                //   });
                // },
                // ),
              ),
              body:
              Builder(
                builder: (context) {
                   return SingleChildScrollView(
                       child:
                     Column(
                       children: [
                      SizedBox(
                      height: appBar.preferredSize.height * 2,
                      width: MediaQuery.of(context).size.width,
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
                          child:
                          ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.zero,
                                ),
                              ),
                            onPressed: () {

                              print('Processing Cart Update:' + processingCartUpdate.toString());
                              print('Processing Cart:' + processingCart.toString());
                              // _refreshIndicatorKey.currentState!.show();
                              // print('FocusScope -> Focus -> F6 -> Pressed');
                              if (cartProducts.length > 0 && !processingCart && !processingCartUpdate) {
                                setState(() {
                                  processingCart = true;
                                  processingCartUpdate = true;
                                });

                                billedProducts = [];
                                paymentStatus = 'N/A';
                                invoiceId = posId.toUpperCase() + '_' +
                                    DateFormat('ddMMyyyy').format(DateTime.now()) + '_' +
                                    DateFormat('HHmmss').format(DateTime.now());
                                // String invoiceId =  posId.toUpperCase() + '_' +
                                //     DateFormat('ddMMyyyy').format(DateTime.now()) + '_' +
                                //     DateFormat('HHmmss').format(DateTime.now());
                                // print(invoiceId);

                                // for (CartProduct _cartProduct in cartProducts) {
                                //   billedProducts.add(
                                //       {
                                //         'productBarCode': _cartProduct.productBarCode,
                                //         'productCode': _cartProduct.productSKU,
                                //         'productName': _cartProduct.productName,
                                //         'productPrice': _cartProduct.productPrice.toStringAsFixed(2),
                                //         'productImageURL': _cartProduct.productImageURL,
                                //         'productBilledQty': _cartProduct.qtyInCart.toStringAsFixed(2),
                                //         'productBrand': _cartProduct.productBrand,
                                //         'productCategory': _cartProduct.productCategory,
                                //         'productBilledTerminal': posId.toUpperCase(),
                                //         'productBilledStoreId': storeId.toUpperCase(),
                                //         'paymentMode': paymentModeList[selectedPaymentModeIndex],
                                //         'productBillAmount': (_cartProduct.productPrice *
                                //             _cartProduct.qtyInCart).toStringAsFixed(2),
                                //         'customerId': customerMobileNumber,
                                //         'saleMode': 'WALKIN',
                                //         'saleTimeStamp': DateFormat('yyyyMMddHHmmssSSS').format(
                                //             DateTime.now()),
                                //         'invoiceId': invoiceId,
                                //         'productDiscount': '0.0',
                                //       });
                                // }
                                // // print(billedProducts);
                                //
                                // selectedStockOutwardInvoice = {
                                //   'invoiceId': invoiceId,
                                //   'customerId': customerMobileNumber,
                                //   'paymentMode': selectedPaymentMode,
                                //   'paymentStatus': paymentStatus,
                                //   'paymentDetails':{},
                                //   'invoiceDate': DateFormat('yyyyMMdd').format(DateTime.now()),
                                //   'billedProducts': billedProducts,
                                //   'productCount': cartProductCount,
                                //   'productBilledQty': cartItemQty,
                                //   'stockOutwardValue': cartTotal,
                                //   'invoiceTime': DateFormat('HH:mm:ss:SSS').format(DateTime.now()),
                                //   'invoiceTimeStamp': DateFormat('yyyyMMddHHmmssSSS').format(DateTime.now()),
                                //   'microSecondsSinceEpoch':DateTime.now().microsecondsSinceEpoch,
                                //   'milliSecondsSinceEpoch':DateTime.now().millisecondsSinceEpoch,
                                //   'posId':posId.toUpperCase(),
                                //   'storeId':storeId.toUpperCase()
                                // };


                                // print(invoiceId);

                                // print('Showing Payment Modes.');
                                Navigator.of(context).push<dynamic>(
                                    MaterialPageRoute(builder: (BuildContext context) {
                                      return ShowPaymentModes();
                                    })
                                ).then((value) {
                                  if (value != null) {
                                    // print(value);

                                    selectedPaymentModeIndex = value;
                                    selectedPaymentMode =
                                    paymentModeList[selectedPaymentModeIndex];
                                    print(selectedPaymentMode);
                                    if (selectedPaymentMode == "CREDIT") {
                                      //   {
                                      //     print('Saving Bill to Credit Bills List');
                                      //     saveCartToCreditInvoiceList(cartProducts);
                                      //   }

                                      // if (selectedPaymentModeIndex == 4) {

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
                                            customerMobileNumber = value.toString();
                                            print('Mobile Number for this invoice:' +
                                                customerMobileNumber);
                                            customerMobileNumber = value.toString();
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
                                            saveCartToFirebase(cartProducts, cartProductCount, cartItemQty, cartTotal);

                                            // print('Calling showBilledProducts:saveInvoiceDetailsToStockOutwardInvoicesByCustomer()');
                                            // saveInvoiceDetailsToStockOutwardInvoicesByCustomer(invoiceDetails);
                                            //
                                            // print('Calling ShowBilledProducts:saveInvoiceDetailsTostockOutwardCreditInvoicesByDateAsYYYYMMDD(invoiceDetails)');
                                            // saveInvoiceDetailsTostockOutwardCreditInvoicesByDateAsYYYYMMDD(invoiceDetails);

                                            // selectedStockOutwardInvoice = {};
                                            // creditCustomerDetailsAvailable = false;
                                            // customerMobileNumber = '1234567890';
                                            // clearCart();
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
                                      // print('Saving Bill to Firebase');
                                      playSaveToCartSoundFromCache();
                                      saveCartToFirebase(cartProducts, cartProductCount, cartItemQty, cartTotal);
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
                                  FocusScope.of(context).requestFocus(productBarcodeInputFocusNode);
                                });
                              }
                              // print('FocusScope -> Focus ->F6:Handled');
                            },
                            child: Row(children: [
                              Expanded(
                                flex:2,
                                child: FittedBox(
                                  child: Text(cartProductCount.toStringAsFixed(0),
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
                                  child: Text(cartItemQty.toStringAsFixed(2),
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
                                Text('\u20B9'  + cartTotal.toStringAsFixed(0) + '/-',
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
                              // SizedBox(
                              //   width: MediaQuery.of(context).size.width * 0.1,
                              //   height: appBar.preferredSize.height,
                              //   child:FittedBox(
                              //     child:
                              //     IconButton(
                              //         style: ButtonStyle(
                              //             backgroundColor: MaterialStatePropertyAll(Colors.white)
                              //         ),
                              //     icon:Icon(Icons.shopping_cart),
                              //
                              //         onPressed: () {
                              //
                              //             print('Processing Cart Update:' + processingCartUpdate.toString());
                              //             print('Processing Cart:' + processingCart.toString());
                              //             // _refreshIndicatorKey.currentState!.show();
                              //             // print('FocusScope -> Focus -> F6 -> Pressed');
                              //             if (cartProducts.length > 0 && !processingCart && !processingCartUpdate) {
                              //               setState(() {
                              //                 processingCart = true;
                              //                 processingCartUpdate = true;
                              //               });
                              //
                              //               billedProducts = [];
                              //               paymentStatus = 'N/A';
                              //               invoiceId = posId.toUpperCase() + '_' +
                              //                   DateFormat('ddMMyyyy').format(DateTime.now()) + '_' +
                              //                   DateFormat('HHmmss').format(DateTime.now());
                              //               // String invoiceId =  posId.toUpperCase() + '_' +
                              //               //     DateFormat('ddMMyyyy').format(DateTime.now()) + '_' +
                              //               //     DateFormat('HHmmss').format(DateTime.now());
                              //               // print(invoiceId);
                              //
                              //               // for (CartProduct _cartProduct in cartProducts) {
                              //               //   billedProducts.add(
                              //               //       {
                              //               //         'productBarCode': _cartProduct.productBarCode,
                              //               //         'productCode': _cartProduct.productSKU,
                              //               //         'productName': _cartProduct.productName,
                              //               //         'productPrice': _cartProduct.productPrice.toStringAsFixed(2),
                              //               //         'productImageURL': _cartProduct.productImageURL,
                              //               //         'productBilledQty': _cartProduct.qtyInCart.toStringAsFixed(2),
                              //               //         'productBrand': _cartProduct.productBrand,
                              //               //         'productCategory': _cartProduct.productCategory,
                              //               //         'productBilledTerminal': posId.toUpperCase(),
                              //               //         'productBilledStoreId': storeId.toUpperCase(),
                              //               //         'paymentMode': paymentModeList[selectedPaymentModeIndex],
                              //               //         'productBillAmount': (_cartProduct.productPrice *
                              //               //             _cartProduct.qtyInCart).toStringAsFixed(2),
                              //               //         'customerId': customerMobileNumber,
                              //               //         'saleMode': 'WALKIN',
                              //               //         'saleTimeStamp': DateFormat('yyyyMMddHHmmssSSS').format(
                              //               //             DateTime.now()),
                              //               //         'invoiceId': invoiceId,
                              //               //         'productDiscount': '0.0',
                              //               //       });
                              //               // }
                              //               // // print(billedProducts);
                              //               //
                              //               // selectedStockOutwardInvoice = {
                              //               //   'invoiceId': invoiceId,
                              //               //   'customerId': customerMobileNumber,
                              //               //   'paymentMode': selectedPaymentMode,
                              //               //   'paymentStatus': paymentStatus,
                              //               //   'paymentDetails':{},
                              //               //   'invoiceDate': DateFormat('yyyyMMdd').format(DateTime.now()),
                              //               //   'billedProducts': billedProducts,
                              //               //   'productCount': cartProductCount,
                              //               //   'productBilledQty': cartItemQty,
                              //               //   'stockOutwardValue': cartTotal,
                              //               //   'invoiceTime': DateFormat('HH:mm:ss:SSS').format(DateTime.now()),
                              //               //   'invoiceTimeStamp': DateFormat('yyyyMMddHHmmssSSS').format(DateTime.now()),
                              //               //   'microSecondsSinceEpoch':DateTime.now().microsecondsSinceEpoch,
                              //               //   'milliSecondsSinceEpoch':DateTime.now().millisecondsSinceEpoch,
                              //               //   'posId':posId.toUpperCase(),
                              //               //   'storeId':storeId.toUpperCase()
                              //               // };
                              //
                              //
                              //               // print(invoiceId);
                              //
                              //               // print('Showing Payment Modes.');
                              //               Navigator.of(context).push<dynamic>(
                              //                   MaterialPageRoute(builder: (BuildContext context) {
                              //                     return ShowPaymentModes();
                              //                   })
                              //               ).then((value) {
                              //                 if (value != null) {
                              //                   // print(value);
                              //
                              //                   selectedPaymentModeIndex = value;
                              //                   selectedPaymentMode =
                              //                   paymentModeList[selectedPaymentModeIndex];
                              //                   print(selectedPaymentMode);
                              //                   if (selectedPaymentMode == "CREDIT") {
                              //                     //   {
                              //                     //     print('Saving Bill to Credit Bills List');
                              //                     //     saveCartToCreditInvoiceList(cartProducts);
                              //                     //   }
                              //
                              //                     // if (selectedPaymentModeIndex == 4) {
                              //
                              //                     print('Requesting Mobile Number for this Invoice.');
                              //                     paymentStatus = 'PENDING';
                              //                     playWarningSoundFromCache();
                              //                     requestNumberMessage = '10-DIGIT MOBILE NUMBER';
                              //                     Navigator.of(context).push<dynamic>(
                              //                         MaterialPageRoute(builder: (BuildContext context) {
                              //                           return POSAndroidShowCustomers();
                              //                         })).then((value) {
                              //                       if(value != null)
                              //                       {
                              //                         if (value
                              //                             .toString()
                              //                             .length == 10 && isNumeric(value.toString())) {
                              //                           customerMobileNumber = value.toString();
                              //                           print('Mobile Number for this invoice:' +
                              //                               customerMobileNumber);
                              //                           customerMobileNumber = value.toString();
                              //                           print('Saving Bill to Firebase');
                              //                           print(stockOutwardInvoiceDetails);
                              //                           dynamic invoiceDetails = selectedStockOutwardInvoice;
                              //                           invoiceDetails['paymentStatus'] = 'PENDING';
                              //                           invoiceDetails['paymentMode'] = 'CREDIT';
                              //                           invoiceDetails['customerId'] = selectedCustomerDetails['customerMobileNumber'];
                              //                           print('UPDATED INVOICE DETAILS:');
                              //                           print(invoiceDetails);
                              //                           print('Saving Bill to Firebase');
                              //                           playSaveToCartSoundFromCache();
                              //
                              //                           saveCartToFirebase(cartProducts);
                              //
                              //                           // print('Calling showBilledProducts:saveInvoiceDetailsToStockOutwardInvoicesByCustomer()');
                              //                           // saveInvoiceDetailsToStockOutwardInvoicesByCustomer(invoiceDetails);
                              //                           //
                              //                           // print('Calling ShowBilledProducts:saveInvoiceDetailsTostockOutwardCreditInvoicesByDateAsYYYYMMDD(invoiceDetails)');
                              //                           // saveInvoiceDetailsTostockOutwardCreditInvoicesByDateAsYYYYMMDD(invoiceDetails);
                              //
                              //                           // selectedStockOutwardInvoice = {};
                              //                           // creditCustomerDetailsAvailable = false;
                              //                           // customerMobileNumber = '1234567890';
                              //                           // clearCart();
                              //                         }
                              //                       }
                              //                       else
                              //                       {
                              //                         setState(() {
                              //                           processingCart = false;
                              //                           processingCartUpdate = false;
                              //                         });
                              //                       }
                              //                     });
                              //                   }
                              //                   else {
                              //                     paymentStatus = 'PAID';
                              //                     customerMobileNumber = 'N/A';
                              //                     // print('Saving Bill to Firebase');
                              //                     saveCartToFirebase(cartProducts);
                              //                   }
                              //                 }
                              //                 else
                              //                 {
                              //                   setState(() {
                              //                     processingCart = false;
                              //                     processingCartUpdate = false;
                              //                   });
                              //                 }
                              //               });
                              //             }
                              //             else
                              //             {
                              //               setState(() {
                              //                 processingCart = false;
                              //                 processingCartUpdate = false;
                              //               });
                              //             }
                              //             // print('FocusScope -> Focus ->F6:Handled');
                              //           }
                              //     ),
                              //   ),
                              // ),
                              // SizedBox(
                              //   width: MediaQuery.of(context).size.width * 0.1,
                              //   height: appBar.preferredSize.height,
                              //   child:FittedBox(
                              //     child:
                              //     IconButton(
                              //         style: ButtonStyle(
                              //             backgroundColor: MaterialStatePropertyAll(Colors.white)
                              //         ),
                              //         icon:Icon(Icons.history_rounded),
                              //
                              //         onPressed: () {
                              //           Navigator.of(context).push<dynamic>(
                              //               MaterialPageRoute(
                              //                   builder: (BuildContext context) {
                              //                     return ShowStockOutwardInvoicesPOS();
                              //                   }));
                              //         }
                              // ),
                              //   )
                              // ),
                              // SizedBox(
                              //   width: MediaQuery.of(context).size.width * 0.1,
                              //   height: appBar.preferredSize.height,
                              //   child:FittedBox(
                              //     child:
                              //     IconButton(
                              //       style: ButtonStyle(
                              //           backgroundColor: MaterialStatePropertyAll(Colors.white)
                              //       ),
                              //         icon:Icon(Icons.delete_forever_rounded),
                              //         onPressed: () {
                              //           if(cartProducts.isNotEmpty)
                              //             {
                              //               showDialog(
                              //                 context: context,
                              //                 barrierDismissible: false,
                              //                 builder: (BuildContext context) {
                              //                   return AlertDialog(
                              //                     title: const Text('EMPTYING CART...'),
                              //                     content: const Text('ARE YOU SURE?'),
                              //                     actions: <Widget>[
                              //                       ElevatedButton(
                              //                           child: const Text('YES'),
                              //                           onPressed: () {
                              //                             setState(() {
                              //                               clearCartEnabled = true;
                              //                             });
                              //
                              //                             if(clearCartEnabled)
                              //                             {
                              //                               cartProducts.clear();
                              //                               cartProductMap = {};
                              //                               cartTotal = 0.0;
                              //                               cartProductCount = 0;
                              //                               cartItemQty = 0.0;
                              //                               Navigator.of(context).pop();
                              //                               setState(() {
                              //                               });
                              //                             }
                              //                           }),
                              //                       ElevatedButton(
                              //                           child: const Text('NO'),
                              //                           onPressed: () {
                              //                             Navigator.of(context).pop();
                              //                           }),
                              //                     ],
                              //                   );
                              //                 },
                              //               );
                              //             }
                              //         },
                              //     ),
                              //   ),
                              // ),
                            ]),
                          )),
                    ),
                    // if(kIsWeb)
                        SizedBox(
                            width: MediaQuery
                                .of(context)
                                .size
                                .width,
                            height: appBar.preferredSize.height * 1,
                            child: Row(
                              children: [
                                Expanded(
                                  flex:8,
                                  child:

                                KeyboardListener(
                                    onKeyEvent: (key) {
                                      if(key.logicalKey.keyLabel == LogicalKeyboardKey.enter) {
                                        print(key.logicalKey.keyLabel);
                                        showDialog(
                                          context: context,
                                          barrierDismissible: false,
                                          builder: (BuildContext context) {
                                            return AlertDialog(
                                              title: Text(
                                                  key.logicalKey.keyLabel.toString()),
                                              content: const Text(
                                                  'KeyboardListener:onKeyEvent :CORRECT?'),
                                              actions: <Widget>[
                                                ElevatedButton(
                                                    child: const Text('YES'),
                                                    onPressed: () {
                                                      Navigator.of(context).pop();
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
                                      return null;
                                    },
                                    focusNode: posBarCodeTextFormFieldFocusNode,
                                    autofocus: false,
                                    child: TextFormField(
                                        focusNode: productBarcodeInputFocusNode,
                                        controller: productBarCodeTextEditingController,
                                        textCapitalization: TextCapitalization
                                            .characters,
                                        keyboardType: TextInputType.text,
                                        style: TextStyle(
                                          fontFamily: 'Montserrat',
                                          fontWeight: FontWeight.bold,
                                          fontSize: 24.0,
                                          color: Colors.black,
                                        ),
                                        autofocus: false,
                                        textAlign: TextAlign.center,
                                        cursorColor: Colors.black,
                                        cursorWidth: 8.0,
                                        decoration: InputDecoration(
                                            hintStyle: TextStyle(
                                                fontFamily: 'Montserrat',
                                                fontSize: 30.0,
                                                fontWeight: FontWeight.bold)),
                                        onChanged: (value) {
                                          },
                                        onFieldSubmitted: (value) {
                                          if(!searchingBarCode) {
                                            if (value != null && value
                                                .toString()
                                                .length > 0) {
                                              setState((){
                                                searchingBarCode = true;
                                              });
                                              productBarCodeInput =
                                                  value.toString();
                                              productBarCodeTextEditingController
                                                  .clear();
                                              if (!kIsWeb) {

                                                getProductDetailsFromFirebase();
                                              }
                                              else {
                                                getProductDetailsFromCache();
                                              }
                                            }
                                            else {
                                              // print(
                                              //     'Entered Barcode is either null,empty or invalid. Please check');
                                                if (cartProductListFocusNode
                                                    .hasFocus) {
                                                  print(
                                                      'Product List Node has Focus');
                                                }
                                                else {
                                                  setState(() {
                                                    searchingBarCode = false;
                                                  });
                                                  requestNumberMessage =
                                                      productBarCodeInput;
                                                  playWarningSoundFromCache();
                                                  Navigator.of(context).push<
                                                      dynamic>(
                                                      MaterialPageRoute(
                                                          builder: (
                                                              BuildContext context) {
                                                            return RequestNumber();
                                                          })).then((
                                                      inputPrice) {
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
                                                        String noSKUProductCode = timeStamp;

                                                        String noBarCodePOSProductCode = timeStamp;
                                                        String noBarCodePOSProductBarCode = timeStamp;
                                                        String noBarCodePOSProductName = noBarCodePOSProductCode;
                                                        String noBarCodePOSProductCategory = 'NOCATEGORY';
                                                        String noBarCodePOSProductBrand = 'NOBRAND';
                                                        String noBarCodePOSProductProductImageURL = 'https://firebasestorage.googleapis.com/v0/b/oshop-21421.appspot.com/o/organization%2Fkiranawala.jpg?alt=media&token=07614d66-6dbc-4e09-a2c5-7db7bf4efdad';

                                                        CartProduct cartProduct;
                                                        {
                                                          cartProductCount =
                                                              cartProductCount +
                                                                  1;
                                                          cartItemQty =
                                                              cartItemQty + 1;
                                                          cartProduct =
                                                              CartProduct(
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
                                                          cartTotal =
                                                              cartTotal +
                                                                  cartProduct
                                                                      .productPrice *
                                                                      1;
                                                          cartProductMap[noBarCodePOSProductCode] =
                                                              cartProduct;
                                                        }
                                                        cartProducts.clear();
                                                        for (int i = 0; i <
                                                            cartProductMap
                                                                .length; i++) {
                                                          cartProducts.add(
                                                              cartProductMap
                                                                  .values
                                                                  .elementAt(
                                                                  i));
                                                        }
                                                        cartProducts.sort((
                                                            dynamic a,
                                                            dynamic b) {
                                                          return a.timeStamp
                                                              .compareTo(
                                                              b.timeStamp);
                                                        });
                                                        // Navigator.of(context).pop();
                                                        playUpdateCartItemSoundFromCache();
                                                        saveCartToLiveNode(
                                                            cartProducts);
                                                        setState(() {
                                                          searchingBarCode =
                                                          false;
                                                          stockPositionBarCodeSearchResultsMap =
                                                          {};
                                                          stockPositionBarCodeSearchResultsList =
                                                          [];
                                                          productBarCodeInput =
                                                          '';
                                                          productBarCodeTextEditingController
                                                              .clear();
                                                          FocusScope.of(context)
                                                              .requestFocus(
                                                              productBarcodeInputFocusNode);

                                                          if (cartProducts
                                                              .length >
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
                                                            productBarcodeInputFocusNode);
                                                        if (cartProducts
                                                            .length > 1) {
                                                          highlightedCartProductListViewItemIndex =
                                                          0;
                                                          scrollToCartProductListViewItem(
                                                              highlightedCartProductListViewItemIndex);
                                                        }
                                                      }
                                                    }
                                                    else {
                                                      playUpdateCartItemSoundFromCache();
                                                      FocusScope.of(context)
                                                          .requestFocus(
                                                          productBarcodeInputFocusNode);
                                                      if (cartProducts.length >
                                                          1) {
                                                        highlightedCartProductListViewItemIndex =
                                                        0;
                                                        scrollToCartProductListViewItem(
                                                            highlightedCartProductListViewItemIndex);
                                                      }
                                                    }
                                                  });
                                                }
                                            }
                                          }
                                          else
                                            {
                                              setState(() {
                                                productBarCodeInput =
                                                    '';
                                                productBarCodeTextEditingController
                                                    .clear();
                                              });
                                            }
                                        },
                                    )),
                                ),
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
                                            if(!kIsWeb || Platform.isAndroid ) {
                                              Navigator.of(context).push<dynamic>(
                                                  MaterialPageRoute(
                                                      builder: (BuildContext context) {
                                                        return AlgoliaSearchAndroid();
                                                      })).then((
                                                  POSTextBasedProductLookupReturnedValue) {
                                                print('Algolia Search Returned Product Details:');
                                                print(POSTextBasedProductLookupReturnedValue);
                                                if (POSTextBasedProductLookupReturnedValue !=
                                                    null) {
                                                  stockPositionProductDetails textBasedProductLookupResult = POSTextBasedProductLookupReturnedValue;
                                                  // print(textBasedProductLookupResult);
                                                  if (textBasedProductLookupResult
                                                      .productCategory ==
                                                      'NON-LEAFY VEG' ||
                                                      textBasedProductLookupResult
                                                          .productCategory ==
                                                          'LOOSE GROCERY' ||
                                                      textBasedProductLookupResult
                                                          .productCategory ==
                                                          'LOOSE KIRANA' ||
                                                      textBasedProductLookupResult
                                                          .productCategory ==
                                                          'LEAFY VEG') {
                                                    if (kDebugMode) {
                                                      print('Requesting Product Quantity');
                                                    }
                                                    selectedCartProductName =
                                                        textBasedProductLookupResult.productName;
                                                    selectedCartProductImage =
                                                        textBasedProductLookupResult
                                                            .productImageURL;
                                                    selectedCartProductPrice =
                                                        textBasedProductLookupResult.productPrice
                                                            .toDouble();
                                                    selectedCartProductQty = 1.0;

                                                    playWarningSoundFromCache();
                                                    Navigator.of(context).push<dynamic>(
                                                        MaterialPageRoute(
                                                            builder: (BuildContext context) {
                                                              return POSRequestQty();
                                                            })).then((inputQty) {
                                                      // print('Returned Qty:' + inputQty.toString());
                                                      if (double.parse(inputQty.toString()) > 0) {
                                                        requiredQty =
                                                            double.parse(inputQty.toString());
                                                        CartProduct cartProduct;
                                                        if (cartProductMap.containsKey(
                                                            textBasedProductLookupResult.productSKU
                                                                .toString())) {
                                                          cartProduct =
                                                          cartProductMap[textBasedProductLookupResult
                                                              .productSKU
                                                              .toString()]!;
                                                          cartProduct.qtyInCart =
                                                              cartProduct.qtyInCart + requiredQty;
                                                          cartItemQty = cartItemQty + requiredQty;
                                                          cartProduct.timeStamp = int.parse(
                                                              DateFormat('yyyyMMddHHmmssSSS')
                                                                  .format(
                                                                  DateTime.now()));
                                                          cartTotal = cartTotal +
                                                              (cartProduct.productPrice *
                                                                  requiredQty);
                                                          cartProductMap[textBasedProductLookupResult
                                                              .productSKU
                                                              .toString()] = cartProduct;
                                                        }
                                                        else {
                                                          cartProductCount = cartProductCount + 1;
                                                          cartItemQty = cartItemQty + requiredQty;
                                                          cartProduct = CartProduct(
                                                              textBasedProductLookupResult
                                                                  .productName
                                                                  .toString(),
                                                              textBasedProductLookupResult.productSKU
                                                                  .toString(),
                                                              textBasedProductLookupResult
                                                                  .productBarCode
                                                                  .toString(),
                                                              textBasedProductLookupResult
                                                                  .productPrice,
                                                              textBasedProductLookupResult
                                                                  .productImageURL,
                                                              requiredQty,
                                                              int.parse(
                                                                  DateFormat('yyyyMMddHHmmssSSS')
                                                                      .format(
                                                                      DateTime.now())),
                                                              textBasedProductLookupResult
                                                                  .productCategory,
                                                              textBasedProductLookupResult
                                                                  .productBrand
                                                          );
                                                          cartTotal = cartTotal +
                                                              cartProduct.productPrice *
                                                                  requiredQty;
                                                          cartProductMap[textBasedProductLookupResult
                                                              .productSKU
                                                              .toString()] = cartProduct;
                                                        }
                                                        cartProducts.clear();
                                                        for (int i = 0; i <
                                                            cartProductMap.length; i++) {
                                                          cartProducts.add(
                                                              cartProductMap.values.elementAt(i));
                                                        }
                                                        cartProducts.sort((dynamic a, dynamic b) {
                                                          return a.timeStamp.compareTo(b.timeStamp);
                                                        });
                                                        // Navigator.of(context).pop();
                                                        playSoundFromCache();
                                                        saveCartToLiveNode(cartProducts);
                                                        setState(() {
                                                          searchingBarCode = false;
                                                          stockPositionBarCodeSearchResultsMap = {};
                                                          stockPositionBarCodeSearchResultsList = [];
                                                          productBarCodeInput = '';
                                                          productBarCodeTextEditingController
                                                              .clear();
                                                          FocusScope.of(context).requestFocus(
                                                              productBarcodeInputFocusNode);

                                                          if (cartProducts.length > 1) {
                                                            highlightedCartProductListViewItemIndex =
                                                            0;
                                                            scrollToCartProductListViewItem(
                                                                highlightedCartProductListViewItemIndex);
                                                          }
                                                          // itemScrollController.scrollTo(index:highlightedListViewItemIndex, duration: Duration(seconds: 1));
                                                        });
                                                      }
                                                    });
                                                  }
                                                  else {
                                                    requiredQty = 1;
                                                    CartProduct cartProduct;
                                                    if (cartProductMap.containsKey(
                                                        textBasedProductLookupResult.productSKU
                                                            .toString())) {
                                                      cartProduct =
                                                      cartProductMap[textBasedProductLookupResult
                                                          .productSKU.toString()]!;
                                                      cartProduct.qtyInCart =
                                                          cartProduct.qtyInCart + 1;
                                                      cartProduct.timeStamp = int.parse(
                                                          DateFormat('yyyyMMddHHmmssSSS').format(
                                                              DateTime
                                                                  .now()));
                                                      cartItemQty = cartItemQty + requiredQty;
                                                      cartTotal = cartTotal +
                                                          cartProduct.productPrice * requiredQty;
                                                      cartProductMap[textBasedProductLookupResult
                                                          .productSKU.toString()] = cartProduct;
                                                    } else {
                                                      cartProductCount = cartProductCount + 1;
                                                      cartItemQty = cartItemQty + requiredQty;
                                                      cartProduct = CartProduct(
                                                          textBasedProductLookupResult.productName
                                                              .toString(),
                                                          textBasedProductLookupResult.productSKU
                                                              .toString(),
                                                          textBasedProductLookupResult
                                                              .productBarCode
                                                              .toString(),
                                                          textBasedProductLookupResult.productPrice,
                                                          textBasedProductLookupResult
                                                              .productImageURL,
                                                          requiredQty,
                                                          int.parse(DateFormat('yyyyMMddHHmmssSSS')
                                                              .format(DateTime.now())),
                                                          textBasedProductLookupResult
                                                              .productCategory,
                                                          textBasedProductLookupResult.productBrand
                                                      );
                                                      cartTotal = cartTotal +
                                                          cartProduct.productPrice * requiredQty;
                                                      cartProductMap[textBasedProductLookupResult
                                                          .productSKU.toString()] = cartProduct;
                                                    }
                                                    cartProducts.clear();
                                                    for (int i = 0; i <
                                                        cartProductMap.length; i++) {
                                                      cartProducts.add(
                                                          cartProductMap.values.elementAt(i));
                                                    }
                                                    cartProducts.sort((dynamic a, dynamic b) {
                                                      return a.timeStamp.compareTo(b.timeStamp);
                                                    });
                                                    playSoundFromCache();
                                                    saveCartToLiveNode(cartProducts);
                                                    setState(() {
                                                      searchingBarCode = false;
                                                      stockPositionBarCodeSearchResultsMap = {};
                                                      stockPositionBarCodeSearchResultsList = [];
                                                      productBarCodeInput = '';
                                                      productBarCodeTextEditingController.clear();
                                                      FocusScope.of(context).requestFocus(
                                                          productBarcodeInputFocusNode);

                                                      // highlightedListViewItemIndex = 0;
                                                      if (cartProducts.length > 1) {
                                                        highlightedCartProductListViewItemIndex = 0;
                                                        scrollToCartProductListViewItem(
                                                            highlightedCartProductListViewItemIndex);
                                                      }

                                                      // playSoundFromCache();
                                                      // if (kDebugMode) {
                                                      //   print(cartProducts);
                                                      // }
                                                    });
                                                  }
                                                }
                                                else {
                                                  setState(() {
                                                    searchingBarCode = false;
                                                    stockPositionBarCodeSearchResultsMap = {};
                                                    stockPositionBarCodeSearchResultsList = [];
                                                    productBarCodeInput = '';
                                                    productBarCodeTextEditingController.clear();
                                                    FocusScope.of(context).requestFocus(
                                                        productBarcodeInputFocusNode);

                                                    // highlightedListViewItemIndex = 0;
                                                    if (cartProducts.length > 1) {
                                                      highlightedCartProductListViewItemIndex = 0;
                                                      scrollToCartProductListViewItem(
                                                          highlightedCartProductListViewItemIndex);
                                                    }
                                                  });
                                                }
                                              });
                                            }
                                          },
                                        ),
                                      ),
                                    ),
                                )
                                ),
                               //  Expanded(
                               //    flex:2,
                               //    child:
                               //    Container(
                               //      margin: const EdgeInsets.all(2.0),
                               //      decoration: BoxDecoration(
                               //          color: Colors.lightGreen,
                               //          // color:(_scrollablePositionedListFocusNode.hasFocus && highlightedListViewItemIndex == index) ? Colors.blue:Colors.white,
                               //          borderRadius:
                               //          const BorderRadius.all(Radius.circular(5.0)),
                               //          border: Border.all(color: Colors.blueGrey)),
                               //      child: SizedBox(
                               //        width: MediaQuery.of(context).size.width * 0.1,
                               //        height: appBar.preferredSize.height,
                               //        child:FittedBox(
                               //          child:
                               //          IconButton(
                               //            style: ButtonStyle(
                               //                backgroundColor: MaterialStatePropertyAll(Colors.white)
                               //            ),
                               //            icon:Icon(Icons.edit_note),
                               //            onPressed: () {
                               //              if(!kIsWeb || Platform.isAndroid )
                               //              {
                               //                getBarCode();
                               //              }
                               //            },
                               //          ),
                               //        ),
                               //      ),
                               //    )
                               // ),
                       ],
                    )),
                   if(!searchingBarCode)
                     SizedBox(
                      height: (MediaQuery.of(context).size.height - (appBar.preferredSize.height * 4)),
                      child: RawKeyboardListener
                        (
                        focusNode: cartProductListFocusNode,
                        onKey: _onEventKey,
                        child: ScrollablePositionedList.builder(
                            itemScrollController: cartProductListItemScrollController,
                            itemPositionsListener: cartProductListItemPositionsListener,
                            scrollOffsetController: cartProductListScrollOffsetController,
                            reverse: false,
                            initialScrollIndex: 0,
                            scrollDirection: Axis.vertical,
                            itemCount: cartProducts.length,
                            itemBuilder: (BuildContext context, int index) {
                              return InkWell(
                                focusColor: Colors.blue,
                                hoverColor: Colors.blue,
                                onTap: (){
                                  FocusScope.of(context).requestFocus(cartProductListFocusNode);
                                    print('clicked item $index');
                                    highlightedCartProductListViewItemIndex = index;
                                    FocusScope.of(context).requestFocus(cartProductListFocusNode);
                                    CartProduct _cartProduct = cartProducts[cartProducts.length -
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
                                          cartItemQty =
                                              cartItemQty -
                                                  _cartProduct.qtyInCart +
                                                  revisedQty;
                                          cartTotal = cartTotal -
                                              (_cartProduct.productPrice *
                                                  _cartProduct.qtyInCart) +
                                              (_cartProduct.productPrice *
                                                  revisedQty);
                                          _cartProduct.qtyInCart = revisedQty;
                                          _cartProduct.timeStamp = int.parse(
                                              DateFormat('yyyyMMddHHmmssSSS')
                                                  .format(
                                                  DateTime.now()));

                                          cartProductMap[_cartProduct.productSKU
                                              .toString()] = _cartProduct;
                                          playUpdateCartItemSoundFromCache();
                                        }
                                        else if (double.parse(
                                            returnedQty.toString()) == 0) {
                                          cartProductCount = cartProductCount - 1;
                                          cartItemQty = cartItemQty -
                                              _cartProduct.qtyInCart;
                                          cartTotal = cartTotal -
                                              (_cartProduct.productPrice *
                                                  _cartProduct.qtyInCart);
                                          cartProductMap.remove(
                                              _cartProduct.productSKU.toString());
                                          // playRemoveFromCartSoundFromCache();
                                          playUpdateCartItemSoundFromCache();
                                        }
                                      }
                                      cartProducts.clear();
                                      for (int i = 0; i <
                                          cartProductMap.length; i++) {
                                        cartProducts.add(
                                            cartProductMap.values.elementAt(i));
                                      }
                                      cartProducts.sort((dynamic a, dynamic b) {
                                        return a.timeStamp.compareTo(b.timeStamp);
                                      });
                                      // Navigator.of(context).pop();
                                      saveCartToLiveNode(cartProducts);
                                      setState(() {
                                        searchingBarCode = false;
                                        stockPositionBarCodeSearchResultsMap = {};
                                        stockPositionBarCodeSearchResultsList = [];
                                        productBarCodeInput = '';
                                        productBarCodeTextEditingController
                                            .clear();
                                        FocusScope.of(context).requestFocus(
                                            productBarcodeInputFocusNode);

                                        highlightedCartProductListViewItemIndex = 0;
                                        if (cartProducts.length > 1) {
                                          scrollToCartProductListViewItem(highlightedCartProductListViewItemIndex);
                                        }
                                        // itemScrollController.scrollTo(index:highlightedListViewItemIndex, duration: Duration(seconds: 1));
                                      });
                                    });
                                },
                                // onDoubleTap: (){
                                //   print('clicked item $index');
                                //   highlightedCartProductListViewItemIndex = index;
                                //   FocusScope.of(context).requestFocus(cartProductListFocusNode);
                                //     CartProduct _cartProduct = cartProducts[cartProducts.length -
                                //         1 - highlightedCartProductListViewItemIndex];
                                //     // print(_cartProduct);
                                //     // print(_cartProduct.productName);
                                //     selectedCartProductName = _cartProduct.productName;
                                //     selectedCartProductImage = _cartProduct.productImageURL;
                                //     selectedCartProductPrice =
                                //         double.parse(_cartProduct.productPrice.toString());
                                //     selectedCartProductQty =
                                //         double.parse(_cartProduct.qtyInCart.toString());
                                //
                                //     playWarningSoundFromCache();
                                //     Navigator.of(context).push<dynamic>(
                                //         MaterialPageRoute(
                                //             builder: (BuildContext context) {
                                //               return POSRequestQty();
                                //             })).then((returnedQty) {
                                //       // print('Revised Qty:' + returnedQty.toString());
                                //       if(returnedQty != null) {
                                //         if (double.parse(returnedQty.toString()) >
                                //             0) {
                                //           double revisedQty = double.parse(
                                //               returnedQty.toString());
                                //           // print('Updating Product Details with Revised Qty');
                                //           cartItemQty =
                                //               cartItemQty -
                                //                   _cartProduct.qtyInCart +
                                //                   revisedQty;
                                //           cartTotal = cartTotal -
                                //               (_cartProduct.productPrice *
                                //                   _cartProduct.qtyInCart) +
                                //               (_cartProduct.productPrice *
                                //                   revisedQty);
                                //           _cartProduct.qtyInCart = revisedQty;
                                //           _cartProduct.timeStamp = int.parse(
                                //               DateFormat('yyyyMMddHHmmssSSS')
                                //                   .format(
                                //                   DateTime.now()));
                                //
                                //           cartProductMap[_cartProduct.productSKU
                                //               .toString()] = _cartProduct;
                                //           playUpdateCartItemSoundFromCache();
                                //         }
                                //         else if (double.parse(
                                //             returnedQty.toString()) == 0) {
                                //           cartProductCount = cartProductCount - 1;
                                //           cartItemQty = cartItemQty -
                                //               _cartProduct.qtyInCart;
                                //           cartTotal = cartTotal -
                                //               (_cartProduct.productPrice *
                                //                   _cartProduct.qtyInCart);
                                //           cartProductMap.remove(
                                //               _cartProduct.productSKU.toString());
                                //           // playRemoveFromCartSoundFromCache();
                                //           playUpdateCartItemSoundFromCache();
                                //         }
                                //       }
                                //       cartProducts.clear();
                                //       for (int i = 0; i <
                                //           cartProductMap.length; i++) {
                                //         cartProducts.add(
                                //             cartProductMap.values.elementAt(i));
                                //       }
                                //       cartProducts.sort((dynamic a, dynamic b) {
                                //         return a.timeStamp.compareTo(b.timeStamp);
                                //       });
                                //       // Navigator.of(context).pop();
                                //
                                //       setState(() {
                                //         searchingBarCode = false;
                                //         stockPositionBarCodeSearchResultsMap = {};
                                //         stockPositionBarCodeSearchResultsList = [];
                                //         productBarCodeInput = '';
                                //         productBarCodeTextEditingController
                                //             .clear();
                                //         FocusScope.of(context).requestFocus(
                                //             productBarcodeInputFocusNode);
                                //
                                //         highlightedCartProductListViewItemIndex = 0;
                                //         if (cartProducts.length > 1) {
                                //           scrollToCartProductListViewItem(highlightedCartProductListViewItemIndex);
                                //         }
                                //         // itemScrollController.scrollTo(index:highlightedListViewItemIndex, duration: Duration(seconds: 1));
                                //       });
                                //     });
                                // },
                                child:
                                SizedBox(
                                  height:appBar.preferredSize.height * 2,
                                  child: Container(
                                    margin: const EdgeInsets.all(2.0),
                                    decoration: BoxDecoration(
                                        color: (highlightedCartProductListViewItemIndex == index && cartProductListFocusNode.hasFocus)
                                            ? Colors.lightGreen:((highlightedCartProductListViewItemIndex == index && productBarcodeInputFocusNode.hasFocus)?Colors.blue:Colors.white),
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
                                            child: Stack(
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
                                                            cartProducts[cartProducts.length - index - 1].productImageURL),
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
                                                          cartProducts[cartProducts.length - index - 1].productPrice.toString(),
                                                      style: TextStyle(
                                                          color: Colors.black,
                                                          fontSize: 18.0,
                                                          fontWeight: FontWeight.bold,
                                                          fontFamily: "Montserrat"),
                                                    ),
                                                  ),
                                                ),
                                                // Positioned(
                                                //   right:0,
                                                //   bottom:0,
                                                //   child: Container(
                                                //     decoration: new BoxDecoration(
                                                //       shape: BoxShape.rectangle,
                                                //       borderRadius:
                                                //       new BorderRadius.circular(8.0),
                                                //     ),
                                                //     child: ElevatedButton(
                                                //         style:ButtonStyle(
                                                //           backgroundColor:MaterialStatePropertyAll(Colors.yellow),
                                                //         ),
                                                //         onPressed: () {},
                                                //         child: Icon(Icons.delete_forever_rounded, color:Colors.red)
                                                //     ),
                                                //   ),
                                                // ),
                                                // Positioned(
                                                //   left:0,
                                                //   bottom:0,
                                                //   child: Container(
                                                //     decoration: new BoxDecoration(
                                                //       shape: BoxShape.rectangle,
                                                //       borderRadius:
                                                //       new BorderRadius.circular(8.0),
                                                //     ),
                                                //     child: ElevatedButton(
                                                //         style:ButtonStyle(
                                                //           backgroundColor:MaterialStatePropertyAll(Colors.yellow),
                                                //         ),
                                                //         onPressed: (){},
                                                //         child: Icon(Icons.arrow_upward_sharp, color:Colors.green)
                                                //     ),
                                                //   ),
                                                // ),
                                                // Positioned(
                                                //   right:0,
                                                //   bottom:0,
                                                //   child:
                                                //   Container(
                                                //     child: (imageLookupList[index]
                                                //         .productStatus == 'ACTIVE')?Icon(Icons.check_circle,color:Colors.green):Icon(Icons.check_circle,color:Colors.red),
                                                //   ),
                                                // ),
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
                                                    cartProducts[cartProducts.length -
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
                                                      // Expanded(
                                                      //   flex: 2,
                                                      //   child: Padding(
                                                      //     padding:
                                                      //     const EdgeInsets.all(2.0),
                                                      //     child: Container(
                                                      //       decoration: BoxDecoration(
                                                      //           shape: BoxShape.rectangle,
                                                      //           borderRadius:
                                                      //           BorderRadius.circular(
                                                      //               4.0),
                                                      //           border: Border.all(
                                                      //               color: Colors.black),
                                                      //           color: Colors.white),
                                                      //       child: Center(
                                                      //         child: FittedBox(
                                                      //           fit: BoxFit.contain,
                                                      //           child: Text(
                                                      //             "\u20B9${cartProducts[cartProducts.length - index - 1].productPrice}/-",
                                                      //             style: const TextStyle(
                                                      //               fontFamily:
                                                      //               'Montserrat',
                                                      //               color: Colors.black,
                                                      //               fontWeight:
                                                      //               FontWeight.bold,
                                                      //               fontSize: 36.0,
                                                      //             ),
                                                      //           ),
                                                      //         ),
                                                      //       ),
                                                      //     ),
                                                      //   ),
                                                      // ),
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
                                                                  cartProducts[cartProducts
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
                                                                    '\u20B9${(cartProducts[cartProducts.length - index - 1].productPrice * cartProducts[cartProducts.length - index - 1].qtyInCart).toStringAsFixed(2)}/-',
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
                  if(searchingBarCode)
                     SizedBox(
                       height: (MediaQuery.of(context).size.height - (appBar.preferredSize.height * 4)),
                       child:
                          Container(
                            width:MediaQuery.of(context).size.width,
                            child:
                            Center(
                                 child:Text(
                                   'Retrieving Product Details'
                                 )
                               )
                             ),
                    ),
                  ]));
                },
              ),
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
                    icon: Icon(Icons.add, color: Colors.white),
                    label: 'NO BARCODE',
                  ),
                ],
                onTap: (index) {
                  switch (index) {
                    case 0:
                      if(!kIsWeb) {
                        clearCartEnabled = false;
                        setState(() {
                          retrievingProductDetails = true;
                        });
                        Navigator.of(context).push<dynamic>(
                            MaterialPageRoute<dynamic>(
                                builder: (BuildContext context) {
                                  return const BarCodeScanner();
                                })).then((dynamic value) {
                          if (kDebugMode) {
                            print('Value Returned By Scanner:');
                            print(value);
                            print('Bar Code From Scanner:' + value);
                          }

                          if (value != null) {
                            productBarCodeInput = value.toString()
                                .toLowerCase();
                            if (productBarCodeInput.isNotEmpty) {
                              if(!kIsWeb)
                              {
                                print('Scan BarCode -> getProductDetailsFromFirebase');
                                getProductDetailsFromFirebase();
                              }
                              else
                              {
                                getProductDetailsFromCache();
                              }
                            }
                            else {
                              setState(() {
                                retrievingProductDetails = false;
                                searchingBarCode = false;
                              });
                            }
                          }
                        });
                      }
                      break;
                    case 1:
                      if(!kIsWeb) {
                        getBarCode();
                      }
                      break;
                    case 2:
                      if(!kIsWeb || Platform.isAndroid )
                      {
                          Navigator.of(context).push<dynamic>(
                              MaterialPageRoute(
                                  builder: (BuildContext context) {
                                    return AlgoliaSearchAndroid();
                                  })).then((
                              POSTextBasedProductLookupReturnedValue) {
                                    print('Algolia Search Returned Product Details:');
                                    print(POSTextBasedProductLookupReturnedValue);
                            if (POSTextBasedProductLookupReturnedValue !=
                                null) {
                              stockPositionProductDetails textBasedProductLookupResult = POSTextBasedProductLookupReturnedValue;
                              // print(textBasedProductLookupResult);
                              if (textBasedProductLookupResult
                                  .productCategory ==
                                  'NON-LEAFY VEG' ||
                                  textBasedProductLookupResult
                                      .productCategory ==
                                      'LOOSE GROCERY' ||
                                  textBasedProductLookupResult
                                      .productCategory ==
                                      'LOOSE KIRANA' ||
                                  textBasedProductLookupResult
                                      .productCategory ==
                                      'LEAFY VEG') {
                                if (kDebugMode) {
                                  print('Requesting Product Quantity');
                                }
                                selectedCartProductName =
                                    textBasedProductLookupResult.productName;
                                selectedCartProductImage =
                                    textBasedProductLookupResult
                                        .productImageURL;
                                selectedCartProductPrice =
                                    textBasedProductLookupResult.productPrice
                                        .toDouble();
                                selectedCartProductQty = 1.0;

                                playWarningSoundFromCache();
                                Navigator.of(context).push<dynamic>(
                                    MaterialPageRoute(
                                        builder: (BuildContext context) {
                                          return POSRequestQty();
                                        })).then((inputQty) {
                                  // print('Returned Qty:' + inputQty.toString());
                                  if (double.parse(inputQty.toString()) > 0) {
                                    requiredQty =
                                        double.parse(inputQty.toString());
                                    CartProduct cartProduct;
                                    if (cartProductMap.containsKey(
                                        textBasedProductLookupResult.productSKU
                                            .toString())) {
                                      cartProduct =
                                      cartProductMap[textBasedProductLookupResult
                                          .productSKU
                                          .toString()]!;
                                      cartProduct.qtyInCart =
                                          cartProduct.qtyInCart + requiredQty;
                                      cartItemQty = cartItemQty + requiredQty;
                                      cartProduct.timeStamp = int.parse(
                                          DateFormat('yyyyMMddHHmmssSSS')
                                              .format(
                                              DateTime.now()));
                                      cartTotal = cartTotal +
                                          (cartProduct.productPrice *
                                              requiredQty);
                                      cartProductMap[textBasedProductLookupResult
                                          .productSKU
                                          .toString()] = cartProduct;
                                    }
                                    else {
                                      cartProductCount = cartProductCount + 1;
                                      cartItemQty = cartItemQty + requiredQty;
                                      cartProduct = CartProduct(
                                          textBasedProductLookupResult
                                              .productName
                                              .toString(),
                                          textBasedProductLookupResult.productSKU
                                              .toString(),
                                          textBasedProductLookupResult
                                              .productBarCode
                                              .toString(),
                                          textBasedProductLookupResult
                                              .productPrice,
                                          textBasedProductLookupResult
                                              .productImageURL,
                                          requiredQty,
                                          int.parse(
                                              DateFormat('yyyyMMddHHmmssSSS')
                                                  .format(
                                                  DateTime.now())),
                                          textBasedProductLookupResult
                                              .productCategory,
                                          textBasedProductLookupResult
                                              .productBrand
                                      );
                                      cartTotal = cartTotal +
                                          cartProduct.productPrice *
                                              requiredQty;
                                      cartProductMap[textBasedProductLookupResult
                                          .productSKU
                                          .toString()] = cartProduct;
                                    }
                                    cartProducts.clear();
                                    for (int i = 0; i <
                                        cartProductMap.length; i++) {
                                      cartProducts.add(
                                          cartProductMap.values.elementAt(i));
                                    }
                                    cartProducts.sort((dynamic a, dynamic b) {
                                      return a.timeStamp.compareTo(b.timeStamp);
                                    });
                                    // Navigator.of(context).pop();
                                    playSoundFromCache();
                                    saveCartToLiveNode(cartProducts);
                                    setState(() {
                                      searchingBarCode = false;
                                      stockPositionBarCodeSearchResultsMap = {};
                                      stockPositionBarCodeSearchResultsList = [];
                                      productBarCodeInput = '';
                                      productBarCodeTextEditingController
                                          .clear();
                                      FocusScope.of(context).requestFocus(
                                          productBarcodeInputFocusNode);

                                      if (cartProducts.length > 1) {
                                        highlightedCartProductListViewItemIndex =
                                        0;
                                        scrollToCartProductListViewItem(
                                            highlightedCartProductListViewItemIndex);
                                      }
                                      // itemScrollController.scrollTo(index:highlightedListViewItemIndex, duration: Duration(seconds: 1));
                                    });
                                  }
                                });
                              }
                              else {
                                requiredQty = 1;
                                CartProduct cartProduct;
                                if (cartProductMap.containsKey(
                                    textBasedProductLookupResult.productSKU
                                        .toString())) {
                                  cartProduct =
                                  cartProductMap[textBasedProductLookupResult
                                      .productSKU.toString()]!;
                                  cartProduct.qtyInCart =
                                      cartProduct.qtyInCart + 1;
                                  cartProduct.timeStamp = int.parse(
                                      DateFormat('yyyyMMddHHmmssSSS').format(
                                          DateTime
                                              .now()));
                                  cartItemQty = cartItemQty + requiredQty;
                                  cartTotal = cartTotal +
                                      cartProduct.productPrice * requiredQty;
                                  cartProductMap[textBasedProductLookupResult
                                      .productSKU.toString()] = cartProduct;
                                } else {
                                  cartProductCount = cartProductCount + 1;
                                  cartItemQty = cartItemQty + requiredQty;
                                  cartProduct = CartProduct(
                                      textBasedProductLookupResult.productName
                                          .toString(),
                                      textBasedProductLookupResult.productSKU
                                          .toString(),
                                      textBasedProductLookupResult
                                          .productBarCode
                                          .toString(),
                                      textBasedProductLookupResult.productPrice,
                                      textBasedProductLookupResult
                                          .productImageURL,
                                      requiredQty,
                                      int.parse(DateFormat('yyyyMMddHHmmssSSS')
                                          .format(DateTime.now())),
                                      textBasedProductLookupResult
                                          .productCategory,
                                      textBasedProductLookupResult.productBrand
                                  );
                                  cartTotal = cartTotal +
                                      cartProduct.productPrice * requiredQty;
                                  cartProductMap[textBasedProductLookupResult
                                      .productSKU.toString()] = cartProduct;
                                }
                                cartProducts.clear();
                                for (int i = 0; i <
                                    cartProductMap.length; i++) {
                                  cartProducts.add(
                                      cartProductMap.values.elementAt(i));
                                }
                                cartProducts.sort((dynamic a, dynamic b) {
                                  return a.timeStamp.compareTo(b.timeStamp);
                                });
                                playSoundFromCache();
                                saveCartToLiveNode(cartProducts);
                                setState(() {
                                  searchingBarCode = false;
                                  stockPositionBarCodeSearchResultsMap = {};
                                  stockPositionBarCodeSearchResultsList = [];
                                  productBarCodeInput = '';
                                  productBarCodeTextEditingController.clear();
                                  FocusScope.of(context).requestFocus(
                                      productBarcodeInputFocusNode);

                                  // highlightedListViewItemIndex = 0;
                                  if (cartProducts.length > 1) {
                                    highlightedCartProductListViewItemIndex = 0;
                                    scrollToCartProductListViewItem(
                                        highlightedCartProductListViewItemIndex);
                                  }

                                  // playSoundFromCache();
                                  // if (kDebugMode) {
                                  //   print(cartProducts);
                                  // }
                                });
                              }
                            }
                            else {
                              setState(() {
                                searchingBarCode = false;
                                stockPositionBarCodeSearchResultsMap = {};
                                stockPositionBarCodeSearchResultsList = [];
                                productBarCodeInput = '';
                                productBarCodeTextEditingController.clear();
                                FocusScope.of(context).requestFocus(
                                    productBarcodeInputFocusNode);

                                // highlightedListViewItemIndex = 0;
                                if (cartProducts.length > 1) {
                                  highlightedCartProductListViewItemIndex = 0;
                                  scrollToCartProductListViewItem(
                                      highlightedCartProductListViewItemIndex);
                                }
                              });
                            }
                          });
                      }
                      break;
                    case 3:
                    if(!kIsWeb)
                  {
                  if (kDebugMode) {
                  print('Product Not Found!!');
                  }
                  playWarningSoundFromCache();
                  // requestNumberMessage = 'PRICE';
                  requestNumberMessage = productBarCodeInput;
                  Navigator.of(context).push<dynamic>(
                  MaterialPageRoute(
                  builder: (BuildContext context) {
                  return RequestNumber();
                  })).then((inputPrice) {
                  if (inputPrice != null) {
                  // print('Returned Price:' + inputPrice.toString());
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

                  CartProduct cartProduct;
                  {
                  cartProductCount = cartProductCount + 1;
                  cartItemQty = cartItemQty + 1;
                  cartProduct = CartProduct(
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
                  cartTotal =
                  cartTotal + cartProduct.productPrice * 1;
                  cartProductMap[noBarCodePOSProductCode] =
                  cartProduct;
                  }
                  cartProducts.clear();
                  for (int i = 0; i < cartProductMap.length; i++) {
                  cartProducts.add(
                  cartProductMap.values.elementAt(i));
                  }
                  cartProducts.sort((dynamic a, dynamic b) {
                  return a.timeStamp.compareTo(b.timeStamp);
                  });
                  // Navigator.of(context).pop();
                  playUpdateCartItemSoundFromCache();
                  saveCartToLiveNode(cartProducts);
                  setState(() {
                  searchingBarCode = false;
                  stockPositionBarCodeSearchResultsMap = {};
                  stockPositionBarCodeSearchResultsList = [];
                  productBarCodeInput = '';
                  productBarCodeTextEditingController.clear();
                  FocusScope.of(context).requestFocus(
                  productBarcodeInputFocusNode);

                  if (cartProducts.length > 1) {
                  scrollToCartProductListViewItem(0);
                  }

                  // highlightedListViewItemIndex = 0;
                  // if(cartProducts.length > 1)
                  // {
                  //   scrollToItem(highlightedListViewItemIndex);
                  // }
                  // itemScrollController.scrollTo(index:highlightedListViewItemIndex, duration: Duration(seconds: 1));
                  });
                  }
                  else {
                  // playRemoveFromCartSoundFromCache();
                  playUpdateCartItemSoundFromCache();
                  FocusScope.of(context).requestFocus(
                  productBarcodeInputFocusNode);
                  }
                  }
                  else {
                  // playRemoveFromCartSoundFromCache();
                  playUpdateCartItemSoundFromCache();
                  FocusScope.of(context).requestFocus(productBarcodeInputFocusNode);
                  }

                  setState(() {
                    searchingBarCode = false;
                  });
                  });
                  }
                  break;
                  }
                },
              ),
            ),
          ),
        ));
    else
      return
          Scaffold(
            appBar: appBar,
            body: SingleChildScrollView(
              child:
                Column(
                  children: [
                    LinearProgressIndicator(),
                    Text('Retrieving BarCode Details')
                  ],
                )
            )
          );

    }
  }
