import 'package:ansimart/point-of-sale-android-ver1.dart';
import 'package:ansimart/point-of-sale/pos-android.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:just_audio/just_audio.dart';
import 'package:ansimart/home-page-list-view-search.dart';
import 'package:ansimart/online-store-home.dart';
import 'package:ansimart/point-of-sale-2.dart';
import 'package:ansimart/point-of-sale/barcode-scanner.dart';
import 'package:ansimart/point-of-sale/pos-request-qty.dart';
import 'package:ansimart/product-update-select-image.dart';
import 'package:ansimart/product-update-options.dart';
import 'package:ansimart/product-update-request-barcode.dart';
import 'package:ansimart/request-pos-nobarcode-name-and-number.dart';
import 'package:ansimart/request-number.dart';
import 'package:ansimart/retrieve-and-show-stock-inward-for-date-standalone2.dart';
import 'package:ansimart/select-supplier-and-show-stock-inwards.dart';
import 'package:ansimart/show-barcode-duplicates.dart';
import 'package:ansimart/show-carts-on-hold-2.dart';
import 'package:ansimart/show-customer-invoice-summary.dart';
import 'package:ansimart/pos-android-show-customers.dart';
import 'package:ansimart/show-customers.dart';
import 'package:ansimart/show-customers.dart';
import 'package:ansimart/show-daily-payments.dart';
import 'package:ansimart/show-invoices-request-customer-mobile-number.dart';
import 'package:ansimart/show-payment-modes-2.dart';
import 'package:ansimart/show-product-details.dart';
import 'package:ansimart/show-stock-inward-invoices.dart';
import 'package:ansimart/show-stock-outward-invoices-pos.dart';
import 'package:ansimart/show-stock-outward-invoices-live.dart';
import 'package:ansimart/show-stock-outward-products-invoices-standalone.dart';
import 'package:ansimart/store-admin.dart';
import 'package:ansimart/text-based-product-lookup.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:intl/intl.dart';
import 'package:validators/validators.dart';
import 'package:ansimart/add-grn-step-1.dart';
import 'package:ansimart/add-payment.dart';
import 'add-product-request-barcode.dart';
import 'add-product-with-barcode.dart';
import 'add-product-without-barcode.dart';
import 'admin-home-page.dart';
import 'algolia-product-name-lookup-standalone.dart';
import 'confirm-cart-delete.dart';
import 'package:barcode_scan2/barcode_scan2.dart';
import 'dart:io' show Platform;

import 'inventory-manager.dart';
import 'main.dart';

List<Map<String, dynamic>> stockOutwardAggregatesByDateList = [];

FocusNode productBarcodeInputFocusNode = new FocusNode();
FocusNode posBarCodeTextFormFieldFocusNode = new FocusNode();
FocusNode posBarCodeTextInputFocusNode = new FocusNode();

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

FocusNode productImageFocusNode = new FocusNode();
FocusNode productDetailsFocusNode = new FocusNode();
FocusNode addToStoreButtonFocusNode = new FocusNode();
FocusNode addProductWithBarCodeButtonFocusNode = new FocusNode();
FocusNode addProductWithoutBarCodeButtonFocusNode = new FocusNode();
FocusNode productBarCodeInputTextFieldFocusNode = new FocusNode();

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

  CartProduct(
      this.productName,
      this.productSKU,
      this.productBarCode,
      this.productPrice,
      this.productImageURL,
      this.qtyInCart,
      this.timeStamp,
      this.productCategory,
      this.productBrand);
}

List<CartProduct> cartProducts = <CartProduct>[];
Map<String, CartProduct> cartProductMap = <String, CartProduct>{};

List<String> paymentModeList = [
  'CASH',
  'BANK-CARD',
  'FOOD-CARD',
  'UPI',
  'CREDIT'
];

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

class InventoryManagerShowProductDetails extends StatefulWidget {
  final String title = "KIRANAWALA";

  const InventoryManagerShowProductDetails({super.key});

  @override
  _InventoryManagerShowProductDetailsState createState() =>
      _InventoryManagerShowProductDetailsState();
}

class _InventoryManagerShowProductDetailsState
    extends State<InventoryManagerShowProductDetails> {
  _InventoryManagerShowProductDetailsState() : super();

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
  FocusNode posNoProductFoundTextFormFieldFocusNode = FocusNode();
  FocusNode posNoProductFoundTextInputFocusNode = FocusNode();

  TextEditingController productBarCodeTextEditingController =
      new TextEditingController();
  TextEditingController noBarCodeProductPriceTextEditingController =
      new TextEditingController();

  List<dynamic> posSearchTextResultList = [];

  bool productSnapshotListAvailable = false;
  bool productSnapshotListLoading = false;

  TextEditingController posBarCodeSearchTextEditingController =
      new TextEditingController();

  String productBarCodeInput = '';

  Map<String, dynamic> stockOutwardProductMap = {};
  Map<String, Map<String, dynamic>> stockOutwardMapByDate =
      new Map<String, Map<String, dynamic>>();
  Map<String, Map<String, dynamic>> stockOutwardAggregatesByDate =
      new Map<String, Map<String, dynamic>>();
  Map<String, dynamic> stockOutwardInvoiceMap = {};

  String posProductBarCodeInput = '';

  int dayCount = 0;
  int daysProcessed = 0;
  DateTime stockOutwardStartDateAsDateTime = DateTime.now();
  DateTime stockOutwardEndDateAsDateTime = DateTime.now();
  String stockOutwardStartDateAsDDMMMYYYY =
      DateFormat('ddMMMyyyy').format(DateTime.now()).toUpperCase();
  String stockOutwardEndDateAsDDMMMYYYY =
      DateFormat('ddMMMyyyy').format(DateTime.now()).toUpperCase();
  String stockOutwardStartDateAsYYYYMMDD =
      DateFormat('yyyyMMdd').format(DateTime.now()).toUpperCase();
  String stockOutwardEndDateAsYYYYMMDD =
      DateFormat('yyyyMMdd').format(DateTime.now()).toUpperCase();


  String invoiceId = '';
  String invoiceDate = '';
  String invoiceTime = '';
  String customerMobileNumber = '';
  String customerName = '';
  List<String> paymentModeList = [
    'CASH',
    'BANK-CARD',
    'FOOD-CARD',
    'UPI',
    'CREDIT'
  ];

  int cartsOnHoldCount = 0;

  int selectedPaymentModeIndex = 0;
  String selectedPaymentMode = 'CASH';
  String paymentStatus = 'PAID';

  List<dynamic> billedProducts = [];
  double requiredQty = 1;
  bool searchingBarCode = false;
  bool processingCart = false;

  final ItemScrollController cartProductListItemScrollController =
      ItemScrollController();
  final ScrollOffsetController cartProductListScrollOffsetController =
      ScrollOffsetController();
  final ItemPositionsListener cartProductListItemPositionsListener =
      ItemPositionsListener.create();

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

    inventoryManagerSearchMode = true;
    pointOfSaleSearchMode = false;
    inventoryManagerSingleProductMode = false;

    Navigator.of(context).push<dynamic>(
        MaterialPageRoute(builder: (BuildContext context) {
          return AlgoliaSearchReturnProduct(title:'KIRANAWALA');
        })).then((dynamic POSTextBasedProductLookupReturnedValue) {
      if (POSTextBasedProductLookupReturnedValue != null) {
        stockPositionProductSearchResult =
            POSTextBasedProductLookupReturnedValue;

        setState(() {
          searchingBarCode = false;
          imProductFound = true;
          stockPositionBarCodeSearchResultsMap = {};
          stockPositionBarCodeSearchResultsList = [];
          productBarCodeInput = '';
          productBarCodeTextEditingController.clear();
          FocusScope.of(context).requestFocus(productBarcodeInputFocusNode);
        });

        // playAddToCartSound();
      } else {
        setState(() {
          searchingBarCode = false;
          imProductFound = false;
          stockPositionBarCodeSearchResultsMap = {};
          stockPositionBarCodeSearchResultsList = [];
          productBarCodeInput = '';
          productBarCodeTextEditingController.clear();
          FocusScope.of(context).requestFocus(productBarcodeInputFocusNode);
        });
      }
    });
  }

  // showSearchDialog() async {
  //   setState(() {
  //     searchingBarCode = true;
  //     stockPositionBarCodeSearchResultsList = <stockPositionProductDetails>[];
  //     stockPositionBarCodeSearchResultsMap =
  //         <int, stockPositionProductDetails>{};
  //   });
  //
  //   searchTextInput = '';
  //   searchTextInputTextEditingController.text = searchTextInput;
  //   stockPositionTextSearchResultList = [];
  //   stockPositionSKUToProductDetailsMap.forEach((key, value) {
  //     stockPositionTextSearchResultList.add(value);
  //   });
  //
  //   Navigator.of(context)
  //       .push<dynamic>(MaterialPageRoute(builder: (BuildContext context) {
  //     return TextBasedProductLookup();
  //   })).then((POSTextBasedProductLookupReturnedValue) {
  //     if (POSTextBasedProductLookupReturnedValue != null) {
  //       stockPositionProductSearchResult =
  //           POSTextBasedProductLookupReturnedValue;
  //
  //       setState(() {
  //         searchingBarCode = false;
  //         imProductFound = true;
  //         stockPositionBarCodeSearchResultsMap = {};
  //         stockPositionBarCodeSearchResultsList = [];
  //         productBarCodeInput = '';
  //         productBarCodeTextEditingController.clear();
  //         FocusScope.of(context).requestFocus(productBarcodeInputFocusNode);
  //       });
  //
  //       // playAddToCartSound();
  //     } else {
  //       setState(() {
  //         searchingBarCode = false;
  //         imProductFound = false;
  //         stockPositionBarCodeSearchResultsMap = {};
  //         stockPositionBarCodeSearchResultsList = [];
  //         productBarCodeInput = '';
  //         productBarCodeTextEditingController.clear();
  //         FocusScope.of(context).requestFocus(productBarcodeInputFocusNode);
  //       });
  //     }
  //   });
  // }

  Future getBarCode() async {
    setState(() {
      searchingBarCode = true;
      stockPositionBarCodeSearchResultsList = <stockPositionProductDetails>[];
      stockPositionBarCodeSearchResultsMap =
          <int, stockPositionProductDetails>{};
    });

    Navigator.of(context).push<dynamic>(
        MaterialPageRoute<dynamic>(builder: (BuildContext context) {
      return const UpdateProductRequestBarCode();
    })).then((dynamic value) {
      print(
          'PointOfSale -> getBarCode -> UpdateProductRequestBarCode -> returned Value -> ' +
              value.toString());
      if (value != null) {
        productBarCodeInput = value.toString().toLowerCase();
        if (productBarCodeInput.isNotEmpty) {
          // if(!kIsWeb)
          // {
            getProductDetailsFromFirebase();
          // }
          // else
          // {
          //   getProductDetailsFromCache();
          // }
        } else {
          setState(() {
            retrievingProductDetails = false;
            searchingBarCode = false;
          });
        }
      } else {
        setState(() {
          retrievingProductDetails = false;
          searchingBarCode = false;
        });
      }
    });
  }

  // void getProductDetailsFromCache() {
  //   print('PointOfSale:getProductDetailsFromCache');
  //   print('BarCode To Search:' + productBarCodeInput);
  //
  //   String trimmedBarCode = '';
  //   if (int.tryParse(productBarCodeInput.toLowerCase()) != null) {
  //     trimmedBarCode = int.parse(productBarCodeInput.toLowerCase()).toString();
  //   } else {
  //     trimmedBarCode = productBarCodeInput.toLowerCase();
  //   }
  //   print('Trimmed BarCode:' + trimmedBarCode);
  //
  //   setState(() {
  //     searchingBarCode = true;
  //     stockPositionBarCodeSearchResultsList = <stockPositionProductDetails>[];
  //     stockPositionBarCodeSearchResultsMap =
  //         <int, stockPositionProductDetails>{};
  //     stockPositionProductSearchResult = stockPositionProductDetails(
  //         '',
  //         0,
  //         0,
  //         '',
  //         '',
  //         '',
  //         '',
  //         '',
  //         '',
  //         '',
  //         0,
  //         0,
  //         0,
  //         '',
  //         '',
  //         '',
  //         '',
  //         0,
  //         0,
  //         'N/A',
  //         'N/A',
  //         'N/A',
  //         'N/A');
  //   });
  //
  //   if (stockPositionProductDetailsList.isNotEmpty) {
  //     if (stockPositionProductDetailsList
  //         .where((element) =>
  //             element.productBarCode.toString().toLowerCase() ==
  //             trimmedBarCode.toLowerCase())
  //         .isNotEmpty) {
  //       print('Product Found!!');
  //
  //       stockPositionProductDetailsList
  //           .where((element) =>
  //               element.productBarCode.toString().toLowerCase() ==
  //               trimmedBarCode.toLowerCase())
  //           .forEach((element) {
  //         // print(element);
  //         stockPositionBarCodeSearchResultsList.add(element);
  //         stockPositionBarCodeSearchResultsMap[element.productSKU] = element;
  //       });
  //
  //       // if (kDebugMode) {
  //       //   print(barCodeSearchResultsMap);
  //       //   print(barCodeSearchResults);
  //       //   print(barCodeSearchResultsMap.length);
  //       //   print(barCodeSearchResults);
  //       // }
  //
  //       if (stockPositionBarCodeSearchResultsMap.length == 1) {
  //         stockPositionProductSearchResult =
  //             stockPositionBarCodeSearchResultsList[0];
  //
  //         FirebaseDatabase.instance
  //             .ref()
  //             .child('stores')
  //             .child('KIRANAWALA_STORE_11')
  //             .child('stockPosition')
  //             .child(stockPositionProductSearchResult.productSKU.toString())
  //             .child('productRecentIMAccessTimeStamp')
  //             .set(int.parse(
  //                 DateFormat('yyyyMMddHHmmssSSS').format(DateTime.now())))
  //             .then((result) {
  //           print('Product Access TimeStamp updated succesfully');
  //         }).catchError((dynamic error) {
  //           print('Product Access TimeStamp updated failed');
  //         });
  //
  //         print(
  //             'Invenory Manager:getProductDetailsFromCache:productSearchResult:productSKU:' +
  //                 stockPositionProductSearchResult.productSKU.toString());
  //         print(
  //             'Invenory Manager:getProductDetailsFromCache:productSearchResult:productBarCode:' +
  //                 stockPositionProductSearchResult.productBarCode.toString());
  //         print(
  //             'Invenory Manager:getProductDetailsFromCache:productSearchResult:productName:' +
  //                 stockPositionProductSearchResult.productName.toString());
  //         print(
  //             'Invenory Manager:getProductDetailsFromCache:productSearchResult:productPrice:' +
  //                 stockPositionProductSearchResult.productPrice.toString());
  //
  //         // playAddToCartSound();
  //         setState(() {
  //           imProductFound = true;
  //           searchingBarCode = false;
  //           stockPositionBarCodeSearchResultsMap = {};
  //           stockPositionBarCodeSearchResultsList = [];
  //           productBarCodeInput = '';
  //           productBarCodeTextEditingController.clear();
  //           FocusScope.of(context).requestFocus(productBarcodeInputFocusNode);
  //         });
  //       } else if (stockPositionBarCodeSearchResultsMap.length > 1) {
  //         playWarningSound();
  //         Navigator.of(context)
  //             .push<dynamic>(MaterialPageRoute(builder: (BuildContext context) {
  //           return ShowBarCodeDuplicates();
  //         })).then((value) {
  //           if (value != null) {
  //             stockPositionProductSearchResult = value;
  //
  //             print(
  //                 'PointOfSale:getProductDetailsFromCache:productSearchResult:');
  //             print(stockPositionProductSearchResult);
  //             print(
  //                 'Invenory Manager:getProductDetailsFromCache:productSearchResult:productSKU:' +
  //                     stockPositionProductSearchResult.productSKU.toString());
  //             print(
  //                 'Invenory Manager:getProductDetailsFromCache:productSearchResult:productBarCode:' +
  //                     stockPositionProductSearchResult.productBarCode
  //                         .toString());
  //             print(
  //                 'Invenory Manager:getProductDetailsFromCache:productSearchResult:productName:' +
  //                     stockPositionProductSearchResult.productName.toString());
  //             print(
  //                 'Invenory Manager:getProductDetailsFromCache:productSearchResult:productPrice:' +
  //                     stockPositionProductSearchResult.productPrice.toString());
  //             CartProduct cartProduct;
  //
  //             cartProductCount = cartProductCount + 1;
  //             cartItemQty = cartItemQty + requiredQty;
  //             cartProduct = CartProduct(
  //                 stockPositionProductSearchResult!.productName.toString(),
  //                 stockPositionProductSearchResult!.productSKU.toString(),
  //                 stockPositionProductSearchResult!.productBarCode.toString(),
  //                 stockPositionProductSearchResult!.productPrice,
  //                 stockPositionProductSearchResult!.productImageURL,
  //                 1,
  //                 int.parse(
  //                     DateFormat('yyyyMMddHHmmssSSS').format(DateTime.now())),
  //                 stockPositionProductSearchResult!.productCategory,
  //                 stockPositionProductSearchResult!.productBrand);
  //             cartTotal = cartTotal + cartProduct.productPrice * 1;
  //             cartProductMap[stockPositionProductSearchResult.productSKU
  //                 .toString()] = cartProduct;
  //
  //             cartProducts.clear();
  //             for (int i = 0; i < cartProductMap.length; i++) {
  //               cartProducts.add(cartProductMap.values.elementAt(i));
  //             }
  //             cartProducts.sort((dynamic a, dynamic b) {
  //               return a.timeStamp.compareTo(b.timeStamp);
  //             });
  //             imProductFound = true;
  //
  //             // playAddToCartSound();
  //             setState(() {
  //               searchingBarCode = false;
  //               stockPositionBarCodeSearchResultsMap = {};
  //               stockPositionBarCodeSearchResultsList = [];
  //               productBarCodeInput = '';
  //               productBarCodeTextEditingController.clear();
  //               FocusScope.of(context)
  //                   .requestFocus(productBarcodeInputFocusNode);
  //             });
  //           } else {
  //             FocusScope.of(context).requestFocus(productBarcodeInputFocusNode);
  //             setState(() {
  //               searchingBarCode = false;
  //             });
  //           }
  //         });
  //       }
  //     } else {
  //       if (kDebugMode) {
  //         print('getProductDetailsFromCache: Product Not Found!!');
  //       }
  //       playWarningSound();
  //       imProductFound = false;
  //       stockPositionBarCodeSearchResultsMap = {};
  //       stockPositionBarCodeSearchResultsList = [];
  //
  //       Navigator.of(context).pop(null);
  //       Navigator.of(context)
  //           .push<dynamic>(MaterialPageRoute(builder: (BuildContext context) {
  //         return InventoryManager();
  //       }));
  //     }
  //   } else {
  //     if (kDebugMode) {
  //       print('Product List is empty!!');
  //     }
  //     playWarningSound();
  //     imProductFound = false;
  //     stockPositionBarCodeSearchResultsMap = {};
  //     stockPositionBarCodeSearchResultsList = [];
  //
  //     Navigator.of(context).pop(null);
  //     Navigator.of(context)
  //         .push<dynamic>(MaterialPageRoute(builder: (BuildContext context) {
  //       return InventoryManager();
  //     }));
  //   }
  // }

  // void getProductDetailsFromFirebase() {
  //   setState(() {
  //     searchingBarCode = true;
  //     stockPositionBarCodeSearchResultsList = <stockPositionProductDetails>[];
  //     stockPositionBarCodeSearchResultsMap = <int, stockPositionProductDetails>{};
  //   });
  //
  //   FirebaseDatabase.instance
  //       .ref()
  //       .child('stores')
  //       .child('KIRANAWALA_STORE_11')
  //       .child('products')
  //       .orderByChild('barcode')
  //       .equalTo(productBarCodeInput.toLowerCase())
  //       .once()
  //       .then((databaseEvent) {
  //     if (databaseEvent.snapshot.value != null) {
  //       Map<dynamic, dynamic> productSnapshotList =
  //       databaseEvent.snapshot.value as Map;
  //       productSnapshotList.forEach((dynamic key, dynamic value) {
  //         String recentStockOutwardDate = 'N/A';
  //         String recentStockOutwardTime = 'N/A';
  //         String recentStockOutwardTimeStamp = 'N/A';
  //         int recentStockOutwardTimeAsMilliSecondsSinceEpoch = 0;
  //
  //         num stockInwardTillDate = 0;
  //         num stockOutwardTillDate = 0;
  //         String recentStockInwardDate = 'N/A';
  //         String recentStockInwardTime = 'N/A';
  //         String recentStockInwardTimeStamp = 'N/A';
  //         String recentStockInwardTimeAsMilliSecondsSinceEpoch = 'N/A';
  //         String recentStockPositionResetDate = 'N/A';
  //         String recentStockPositionResetTime = 'N/A';
  //         String recentStockPositionResetTimeStamp = 'N/A';
  //         num recentStockInwardQty = 0;
  //         num recentStockOutwardQty = 0;
  //
  //         stockPositionBarCodeSearchResultsMap[int.parse(key)] =
  //             stockPositionProductDetails
  //               (
  //                 value['title'],
  //                 value['price'],
  //                 int.parse(value['productcode'].toString()),
  //                 value['barcode'].toString(),
  //                 value['imageurl'],
  //                 value['category'],
  //                 value['brand'],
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
  //                 recentStockInwardQty,
  //                 0,
  //                 'N/A',
  //                 'N/A',
  //                 'N/A',
  //                 'N/A'
  //             );
  //       });
  //
  //       stockPositionBarCodeSearchResultsMap.forEach((key, value) {
  //         stockPositionBarCodeSearchResultsList.add(value);
  //       });
  //
  //       if (stockPositionBarCodeSearchResultsMap.length == 1) {
  //         inventoryManagerSingleProductMode = true;
  //         stockPositionProductSearchResult = stockPositionBarCodeSearchResultsList[0];
  //
  //         // FirebaseDatabase
  //         //     .instance
  //         //     .ref()
  //         //     .child('stores')
  //         //     .child('KIRANAWALA_STORE_11')
  //         //     .child('products')
  //         //     .child(stockPositionProductSearchResult.productSKU.toString())
  //         //     .child('recentAccessTimeStamp')
  //         //     .set(DateFormat('yyyyMMMdd-HHmmss').format(DateTime.now()).toString().toUpperCase())
  //         //     .then((result) {
  //         //   print(
  //         //       'Product Access TimeStamp updated succesfully');
  //         // }).catchError((dynamic error){
  //         //   print('Product Access TimeStamp updated failed');
  //         // });
  //
  //         stockPositionProductSearchResult.productRecentIMAccessTimeStamp = DateFormat('yyyyMMMdd-HHmmss').format(DateTime.now());
  //
  //         // FirebaseDatabase
  //         //     .instance
  //         //     .ref()
  //         //     .child('Stores')
  //         //     .child('KisnaMart')
  //         //     .child('Inventory')
  //         //     .child('ProductBasicDetails')
  //         //     .child(stockPositionProductSearchResult.productSKU.toString())
  //         //     .child('Status')
  //         //     .set('Active')
  //         //     .then((result) {
  //         //   print(
  //         //       'Product Basic Details Updated succesfully');
  //         // }).catchError((dynamic error){
  //         //   print('Product Access TimeStamp updated failed');
  //         // });
  //
  //         print('Invenory Manager:getProductDetailsFromCache:productSearchResult:productSKU:' + stockPositionProductSearchResult.productSKU.toString());
  //         print('Invenory Manager:getProductDetailsFromCache:productSearchResult:productBarCode:' + stockPositionProductSearchResult.productBarCode.toString());
  //         print('Invenory Manager:getProductDetailsFromCache:productSearchResult:productName:' + stockPositionProductSearchResult.productName.toString());
  //         print('Invenory Manager:getProductDetailsFromCache:productSearchResult:productPrice:' + stockPositionProductSearchResult.productPrice.toString());
  //
  //         // playAddToCartSound();
  //         imProductFound = true;
  //         stockPositionBarCodeSearchResultsMap = {};
  //         stockPositionBarCodeSearchResultsList = [];
  //
  //         Navigator.of(context).pop(null);
  //         Navigator.of(context).push<dynamic>(
  //             MaterialPageRoute(builder: (BuildContext context) {
  //               return InventoryManagerShowProductDetails();
  //             }));
  //
  //       }
  //       else if (stockPositionBarCodeSearchResultsMap.length > 1) {
  //         playWarningSound();
  //         Navigator.of(context).push<dynamic>(
  //             MaterialPageRoute(builder: (BuildContext context) {
  //               return ShowBarCodeDuplicates();
  //             })).then((value) {
  //           if (value != null) {
  //             stockPositionProductSearchResult = value;
  //
  //             print('PointOfSale:getProductDetailsFromCache:productSearchResult:');
  //             print(stockPositionProductSearchResult);
  //             print('Invenory Manager:getProductDetailsFromCache:productSearchResult:productSKU:' + stockPositionProductSearchResult.productSKU.toString());
  //             print('Invenory Manager:getProductDetailsFromCache:productSearchResult:productBarCode:' + stockPositionProductSearchResult.productBarCode.toString());
  //             print('Invenory Manager:getProductDetailsFromCache:productSearchResult:productName:' + stockPositionProductSearchResult.productName.toString());
  //             print('Invenory Manager:getProductDetailsFromCache:productSearchResult:productPrice:' + stockPositionProductSearchResult.productPrice.toString());
  //
  //             imProductFound = true;
  //             stockPositionBarCodeSearchResultsMap = {};
  //             stockPositionBarCodeSearchResultsList = [];
  //
  //             Navigator.of(context).pop(null);
  //             Navigator.of(context).push<dynamic>(
  //                 MaterialPageRoute(builder: (BuildContext context) {
  //                   return InventoryManagerShowProductDetails();
  //                 }));
  //           }
  //           else {
  //             imProductFound = false;
  //             Navigator.of(context).pop(null);
  //             Navigator.of(context).push<dynamic>(
  //                 MaterialPageRoute<dynamic>(
  //                     builder:(BuildContext context){
  //                       return InventoryManager();
  //                     }
  //                 )
  //             );
  //           }
  //         });
  //       }
  //     }
  //     else
  //     {
  //       if (kDebugMode) {
  //         print('Product Not Found!!');
  //       }
  //       imProductFound = false;
  //       Navigator.of(context).pop(null);
  //       Navigator.of(context).push<dynamic>(
  //           MaterialPageRoute<dynamic>(
  //               builder:(BuildContext context){
  //                 return InventoryManager();
  //               }
  //           )
  //       );
  //
  //     }
  //   });
  // }

  void getProductDetailsFromFirebase() {
    setState(() {
      searchingBarCode = true;
      stockPositionBarCodeSearchResultsList = <stockPositionProductDetails>[];
      stockPositionBarCodeSearchResultsMap = <int, stockPositionProductDetails>{};
    });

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
        });

        stockPositionBarCodeSearchResultsMap.forEach((key, value) {
          stockPositionBarCodeSearchResultsList.add(value);
        });

        if (stockPositionBarCodeSearchResultsMap.length == 1) {
          inventoryManagerSingleProductMode = true;
          stockPositionProductSearchResult = stockPositionBarCodeSearchResultsList[0];

          // FirebaseDatabase
          //     .instance
          //     .ref()
          //     .child('stores')
          //     .child('KIRANAWALA_STORE_11')
          //     .child('products')
          //     .child(stockPositionProductSearchResult.productSKU.toString())
          //     .child('recentAccessTimeStamp')
          //     .set(DateFormat('yyyyMMMdd-HHmmss').format(DateTime.now()).toString().toUpperCase())
          //     .then((result) {
          //   print(
          //       'Product Access TimeStamp updated succesfully');
          // }).catchError((dynamic error){
          //   print('Product Access TimeStamp updated failed');
          // });

          stockPositionProductSearchResult.productRecentIMAccessTimeStamp = DateFormat('yyyyMMMdd-HHmmss').format(DateTime.now());

          // FirebaseDatabase
          //     .instance
          //     .ref()
          //     .child('Stores')
          //     .child('KisnaMart')
          //     .child('Inventory')
          //     .child('ProductBasicDetails')
          //     .child(stockPositionProductSearchResult.productSKU.toString())
          //     .child('Status')
          //     .set('Active')
          //     .then((result) {
          //   print(
          //       'Product Basic Details Updated succesfully');
          // }).catchError((dynamic error){
          //   print('Product Access TimeStamp updated failed');
          // });

          print('Inventory Manager:getProductDetailsFromFirebase:productSearchResult:productSKU:' + stockPositionProductSearchResult.productSKU.toString());
          print('Inventory Manager:getProductDetailsFromFirebase:productSearchResult:productBarCode:' + stockPositionProductSearchResult.productBarCode.toString());
          print('Inventory Manager:getProductDetailsFromFirebase:productSearchResult:productName:' + stockPositionProductSearchResult.productName.toString());
          print('Inventory Manager:getProductDetailsFromFirebase:productSearchResult:productPrice:' + stockPositionProductSearchResult.productPrice.toString());

          // playAddToCartSound();
          imProductFound = true;
          searchingBarCode = false;

          productBarCodeInput = '';
          productBarCodeTextEditingController.clear();

          stockPositionBarCodeSearchResultsMap = {};
          stockPositionBarCodeSearchResultsList = [];

          setState(() {
            FocusScope.of(context).requestFocus(productBarcodeInputFocusNode);
          });

        }
        else if (stockPositionBarCodeSearchResultsMap.length > 1) {
          playWarningSound();
          Navigator.of(context).push<dynamic>(
              MaterialPageRoute(builder: (BuildContext context) {
                return ShowBarCodeDuplicates();
              })).then((value) {
            if (value != null) {
              stockPositionProductSearchResult = value;

              print('PointOfSale:getProductDetailsFromCache:productSearchResult:');
              print(stockPositionProductSearchResult);
              print('Inventory Manager:getProductDetailsFromFirebase:productSearchResult:productSKU:' + stockPositionProductSearchResult.productSKU.toString());
              print('Inventory Manager:getProductDetailsFromFirebase:productSearchResult:productBarCode:' + stockPositionProductSearchResult.productBarCode.toString());
              print('Inventory Manager:getProductDetailsFromFirebase:productSearchResult:productName:' + stockPositionProductSearchResult.productName.toString());
              print('Inventory Manager:getProductDetailsFromFirebase:productSearchResult:productPrice:' + stockPositionProductSearchResult.productPrice.toString());

              imProductFound = true;
              searchingBarCode = false;

              productBarCodeInput = '';
              productBarCodeTextEditingController.clear();

              stockPositionBarCodeSearchResultsMap = {};
              stockPositionBarCodeSearchResultsList = [];

              setState(() {
                FocusScope.of(context).requestFocus(productBarcodeInputFocusNode);
              });
            }
            else {
              imProductFound = false;
              searchingBarCode = false;
              setState(() {
                FocusScope.of(context).requestFocus(productBarcodeInputFocusNode);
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
        imProductFound = false;
        searchingBarCode = false;

        productBarCodeTextEditingController.clear();

        setState(() {
          FocusScope.of(context).requestFocus(productBarcodeInputFocusNode);
        });
      }
    });
  }

  bool focusBarCodeInputButtonFocusNode = false;
  @override
  void initState() {
    WidgetsFlutterBinding.ensureInitialized();
    super.initState();
    focusBarCodeInputButtonFocusNode = true;
    // productSnapshotListLoading = true;
    // productSnapshotListAvailable = true;

    // FirebaseDatabase.instance
    //     .ref()
    //     .child('Stores')
    //     .child('KisnaMart')
    //     .child('Inventory')
    //     .child('ProductBasicDetails')
    //     .child(stockPositionProductSearchResult.productSKU.toString())
    //     .update(<String, String>{
    //   'Status': 'Active',
    //   'Availability': 'IN-STOCK'
    // }).then((result) {
    //   print(
    //       'Product Basic Details Updated. Status & Availabilty set to Active & IN-STOCK respectively');
    // }).catchError((dynamic error) {
    //   print('Product Access TimeStamp updated failed');
    // });


      WidgetsBinding.instance?.addPostFrameCallback((_) {
        FocusScope.of(context).requestFocus(productBarcodeInputFocusNode);
      });
  }

  @override
  void dispose() {
    super.dispose();
  }

  playSound() async {
    final player = AudioPlayer();
    final duration = await player.setAsset('assets/sounds/button-14.mp3');
    player.play();
  }

  playAddToCartSound() async {
    final player = AudioPlayer();
    final duration = await player.setAsset('assets/sounds/button-14.mp3');
    player.play();
  }

  playUpdateCartItemSound() async {
    final player = AudioPlayer();
    final duration = await player.setAsset('assets/sounds/button-10.mp3');
    player.play();
  }

  playSaveToCartSound() async {
    final player = AudioPlayer();
    final duration = await player.setAsset('assets/sounds/button-8.mp3');
    player.play();
  }

  playRemoveFromCartSound() async {
    final player = AudioPlayer();
    final duration = await player.setAsset('assets/sounds/button-4.mp3');
    player.play();
  }

  playWarningSound() async {
    final player = AudioPlayer();
    final duration = await player.setAsset('assets/sounds/beep-02.mp3');
    player.play();
  }

  Future<void> _onEventKey(RawKeyEvent event) async {
    return;
  }

  final GlobalKey<AnimatedListState> listKey = GlobalKey<AnimatedListState>();
  final GlobalKey<RefreshIndicatorState> _refreshIndicatorKey =
      new GlobalKey<RefreshIndicatorState>();

  @override
  Widget build(BuildContext context) {
    AppBar appBar = AppBar(
      automaticallyImplyLeading: false,
      centerTitle: true,
      leading: IconButton(onPressed: (){
        Navigator.of(context).pop(null);
        Navigator.of(context).push<dynamic>(
          MaterialPageRoute<dynamic>(builder:(BuildContext context){
            return AdminHomePage();
          })
        );
      }, icon: Icon(Icons.home)),
      title: Container(
        margin: const EdgeInsets.all(2.0),
        child: Text(
          'INVENTORY MANAGER',
          style: const TextStyle(
            fontFamily: 'Montserrat',
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      // actions: <Widget>[
      //   InkWell(
      //     onTap: () {
      //       _pointOfSale2StateKey.currentState!.openDrawer();
      //     },
      //     child: const Icon(
      //       Icons.menu,
      //     ),
      //   ),
      // ],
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
    );
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
    return FocusScope(
        autofocus: true,
        child: Focus(
            autofocus: true,
            canRequestFocus: true,
            onKey: (data, event) {
              // print(data);
              // print(event);
              print('Key Pressed:' + event.logicalKey.keyLabel);
              if (event.isKeyPressed(LogicalKeyboardKey.f1)) {
                return KeyEventResult.handled;
              }
              if (event.isKeyPressed(LogicalKeyboardKey.f2)) {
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
                return KeyEventResult.handled;
              }
              if (event.isKeyPressed(LogicalKeyboardKey.numpad3)) {
                print('POS Home Page: digit 3 captured');
                print('POS Home Page: digit 3 captured & ignored!!');
                return KeyEventResult.ignored;
              }
              if (event.isKeyPressed(LogicalKeyboardKey.f6)) {
                return KeyEventResult.handled;
              }
              if (event.isKeyPressed(LogicalKeyboardKey.f7)) {
                return KeyEventResult.handled;
              }
              if (event.isKeyPressed(LogicalKeyboardKey.f8)) {
                print('PointOfSale -> Barcode Input Field Has Focsus -> ' +
                    productBarcodeInputFocusNode.hasFocus.toString());
                if (productBarcodeInputFocusNode.hasFocus) {
                  Navigator.of(context).push<dynamic>(
                      MaterialPageRoute(builder: (BuildContext context) {
                    return ShowStockOutwardInvoicesPOS();
                  }));
                }
                return KeyEventResult.handled;
              }
              if (event.isKeyPressed(LogicalKeyboardKey.f9)) {
                Navigator.of(context).push<dynamic>(
                    MaterialPageRoute(builder: (BuildContext context) {
                  return ShowCustomers();
                }));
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
              if (event.isKeyPressed(LogicalKeyboardKey.f11)) {
                print('PointOfSale -> F11 Captured');
                Navigator.pop(context);
                Navigator.of(context).push<dynamic>(
                    MaterialPageRoute<dynamic>(builder: (BuildContext context) {
                  return const POSAndroid();
                }));
                return KeyEventResult.handled;
              }
              if (event.isKeyPressed(LogicalKeyboardKey.f12)) {
                return KeyEventResult.handled;
              }
              if (event.isKeyPressed(LogicalKeyboardKey.arrowDown)) {
                if (productBarcodeInputFocusNode.hasFocus) {
                  setState(() {
                    FocusScope.of(context).requestFocus(productImageFocusNode);
                  });
                }
                if (productImageFocusNode.hasFocus) {
                  setState(() {
                    FocusScope.of(context)
                        .requestFocus(productDetailsFocusNode);
                  });
                }
                if (productDetailsFocusNode.hasFocus) {
                  setState(() {
                    FocusScope.of(context)
                        .requestFocus(productBarcodeInputFocusNode);
                  });
                }
                return KeyEventResult.handled;
              }
              if (event.isKeyPressed(LogicalKeyboardKey.arrowUp)) {
                if (productBarcodeInputFocusNode.hasFocus) {
                  setState(() {
                    FocusScope.of(context)
                        .requestFocus(productDetailsFocusNode);
                  });
                }
                if (productImageFocusNode.hasFocus) {
                  setState(() {
                    FocusScope.of(context)
                        .requestFocus(productBarcodeInputFocusNode);
                  });
                }
                if (productDetailsFocusNode.hasFocus) {
                  setState(() {
                    FocusScope.of(context).requestFocus(productImageFocusNode);
                  });
                }

                return KeyEventResult.handled;
              }
              if (event.isKeyPressed(LogicalKeyboardKey.tab)) {
                {
                  if (productBarcodeInputFocusNode.hasFocus) {
                    showSearchDialog();
                  }
                  if (productImageFocusNode.hasFocus) {
                    setState(() {
                      FocusScope.of(context)
                          .requestFocus(productDetailsFocusNode);
                    });
                  }
                  if (productDetailsFocusNode.hasFocus) {
                    setState(() {
                      FocusScope.of(context)
                          .requestFocus(productBarcodeInputFocusNode);
                    });
                  }

                  print('FocusScope -> Focus ->Tab:Handled');
                  return KeyEventResult.handled;
                }
                return KeyEventResult.handled;
              }
              if (event.isKeyPressed(LogicalKeyboardKey.escape)) {
                // print('FocusScope -> Focus ->Escape:Handled');
                if (productDetailsFocusNode.hasFocus) {
                  setState(() {
                    FocusScope.of(context)
                        .requestFocus(productBarcodeInputFocusNode);
                  });
                }
                if (productImageFocusNode.hasFocus) {
                  setState(() {
                    FocusScope.of(context)
                        .requestFocus(productBarcodeInputFocusNode);
                  });
                }
                return KeyEventResult.handled;
              }
              if (event.isKeyPressed(LogicalKeyboardKey.enter) ||
                  event.isKeyPressed(LogicalKeyboardKey.numpadEnter)) {
                if (productImageFocusNode.hasFocus) {
                  inventoryManagerSingleProductMode = true;
                  Navigator.of(context).pop();
                  Navigator.of(context).push<dynamic>(
                      MaterialPageRoute<dynamic>(
                          builder: (BuildContext context) {
                    return ProductUpdateChangeImage();
                  }));
                }
                if (productDetailsFocusNode.hasFocus) {
                  setState(() {
                    singleProductStockInwardInProgress = true;
                  });

                  print(
                      'InventoryManagerShowProductDetails -> singleProductStockInwardInProgress' +
                          singleProductStockInwardInProgress.toString());
                  inventoryManagerSingleProductMode = true;
                  Navigator.of(context).pop(null);
                  Navigator.of(context).push<dynamic>(
                      MaterialPageRoute<dynamic>(
                          builder: (BuildContext context) {
                    return ProductUpdateOptions();
                  }));
                }
                if(productBarcodeInputFocusNode.hasFocus) {
                  productBarCodeInput = productBarCodeTextEditingController.text.toString().toLowerCase().trim();
                  print(
                      'productBarCodeInput:' + productBarCodeInput);
                  print('Calling getProductDetailsFromFirebase()');

                  getProductDetailsFromFirebase();
                }

                // if(focusBarCodeInputButtonFocusNode) {
                //   print('productBarCodeInputButtonFocusNode has focus');
                //   print('Invoking BarCode Prompt');
                //   getBarCode();
                // }
                return KeyEventResult.handled;
              }

              return KeyEventResult.ignored;
            },
            child: WillPopScope(
              onWillPop: () async {
                return false;
              },
              child: Scaffold(
                key: _pointOfSale2StateKey,
                appBar:appBar,
                body: Builder(builder: (context) {
                  if(imProductFound)
                    return SingleChildScrollView(
                      child: Column(
                       mainAxisAlignment: MainAxisAlignment.center,
                       crossAxisAlignment: CrossAxisAlignment.center,
                       children: [
                       SizedBox(
                                       height:appBar.preferredSize.height,
                                       width: MediaQuery
                                           .of(context)
                                           .size
                                           .width,
                                       child:TextField(
                                           focusNode: productBarcodeInputFocusNode,
                                           controller:productBarCodeTextEditingController,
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
                                             productBarCodeInput = value.toString().toLowerCase().trim();
                                           },
                                           onSubmitted: (value) {
                                             if (value != null && value
                                                 .toString()
                                                 .length > 0) {
                                               productBarCodeInput = value.toString();
                                               productBarCodeTextEditingController
                                                   .text = '';
                                               // if(!kIsWeb)
                                               //   {
                                               print('productBarCodeInput:' + productBarCodeInput.toString());
                                               print('Calling getProductDetailsFromFirebase()');
                                               getProductDetailsFromFirebase();
                                               //   }
                                               // else
                                               //   {
                                               //     getProductDetailsFromCache();
                                               //   }

                                             }
                                             else {
                                               print(
                                                   'Entered Barcode is either null,empty or invalid. Please check');
                                             }
                                           }
                                       ),
                                     ),
                       SizedBox(
                                       width: MediaQuery.of(context).size.width,
                                       height: appBar.preferredSize.height * 3,
                                       child:
                                     Container(
                                       decoration: BoxDecoration(
                                           color:
                                               Colors.grey),
                                       child: RawKeyboardListener(
                                         focusNode: productImageFocusNode,
                                         onKey: null,
                                         child: InkWell(
                                           onTap: () {
                                             inventoryManagerSingleProductMode = true;
                                             Navigator.of(context).pop();
                                             Navigator.of(context).push<dynamic>(
                                                 MaterialPageRoute<dynamic>(
                                                     builder: (BuildContext context) {
                                                       return ProductUpdateChangeImage();
                                                     }));
                                           },
                                           child: Container(
                                             decoration: BoxDecoration(
                                                 color: (productImageFocusNode
                                                     .hasFocus
                                                     ? Colors.blue
                                                     : Colors.white)),
                                             child: Center(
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
                                                         new BorderRadius.circular(8.0),
                                                         image: DecorationImage(
                                                           image: NetworkImage(
                                                               stockPositionProductSearchResult.productImageURL),
                                                           fit: BoxFit.contain,
                                                         ),
                                                       ),
                                                     ),
                                                   ),
                                                   Positioned(
                                                     right:0,
                                                     child: Container(
                                                       decoration: new BoxDecoration(
                                                         shape: BoxShape.rectangle,
                                                         borderRadius:
                                                         new BorderRadius.circular(8.0),
                                                       ),
                                                       child: ElevatedButton(
                                                         style:ButtonStyle(
                                                           backgroundColor:MaterialStatePropertyAll(Colors.yellow),
                                                         ),
                                                         onPressed: (){

                                                         },
                                                         child: Text(
                                                           "\u20B9" +
                                                               stockPositionProductSearchResult.productPrice.toString(),
                                                           maxLines: 4,
                                                           style: TextStyle(
                                                               color: Colors.black,
                                                               fontSize: 18.0,
                                                               fontWeight: FontWeight.bold,
                                                               fontFamily: "Montserrat"),
                                                         ),
                                                       ),
                                                     ),
                                                   ),
                                                   Positioned(
                                                     right:0,
                                                     bottom:0,
                                                     child: Container(
                                                       decoration: new BoxDecoration(
                                                         shape: BoxShape.rectangle,
                                                         borderRadius:
                                                         new BorderRadius.circular(8.0),
                                                       ),
                                                       child: ElevatedButton(
                                                           style:ButtonStyle(
                                                             backgroundColor:MaterialStatePropertyAll(Colors.yellow),
                                                           ),
                                                           onPressed: () {},
                                                           child: Icon(Icons.delete_forever_rounded, color:Colors.red)
                                                       ),
                                                     ),
                                                   ),
                                                   Positioned(
                                                     left:0,
                                                     bottom:0,
                                                     child: Container(
                                                       decoration: new BoxDecoration(
                                                         shape: BoxShape.rectangle,
                                                         borderRadius:
                                                         new BorderRadius.circular(8.0),
                                                       ),
                                                       child: ElevatedButton(
                                                           style:ButtonStyle(
                                                             backgroundColor:MaterialStatePropertyAll(Colors.yellow),
                                                           ),
                                                           onPressed: (){},
                                                           child: Icon(Icons.arrow_upward_sharp, color:Colors.green)
                                                       ),
                                                     ),
                                                   ),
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
                                               // Image.network(
                                               //     stockPositionProductSearchResult
                                               //         .productImageURL,
                                               //     height: (MediaQuery.of(
                                               //                     context)
                                               //                 .size
                                               //                 .height -
                                               //             appBar.preferredSize
                                               //                     .height *
                                               //                 2) *
                                               //         0.25,
                                               //     fit: BoxFit.contain)),
                                             ),
                                           ),),
                                       ),
                                     ),
                                   ),
                       SizedBox(
                                     width: MediaQuery.of(context).size.width,
                                     height: appBar.preferredSize.height * 12,
                                     child:
                                     Container(
                                     decoration: BoxDecoration(
                                     color:
                                     Colors.grey),
                                     child:
                                     RawKeyboardListener(
                                       focusNode: productDetailsFocusNode,
                                       child: GestureDetector(
                                         onTap: () {
                                           // Future<void> future = showModalBottomSheet(
                                           //     context: context,
                                           //     builder: (BuildContext context) {
                                           //       return BottomSheet(
                                           //           onClosing: () {},
                                           //           builder: (BuildContext context) {
                                           //             imSKUToUpdate = imProductSearchResult.productID;
                                           //             return ProductUpdateOptions();
                                           //           });
                                           //     });
                                           // future.then((void value) => {setState(() {})});

                                           // Navigator.of(context).pop();
                                           print(
                                               'ShowProductDetails -> ProductUpdateOptions -> Invoking now...');
                                           inventoryManagerSingleProductMode = true;
                                           Navigator.of(context).pop(null);
                                           Navigator.of(context).push<dynamic>(
                                               MaterialPageRoute<dynamic>(
                                                   builder:
                                                       (BuildContext context) {
                                                     return ProductUpdateOptions();
                                                   }));
                                           // .then((value){
                                           // print('Product Update Status:' + value.toString());
                                           // print(stockPositionProductSearchResult.productName);
                                           // print(imProductSearchResult.productName);
                                           // print('Returned from ProductUpdateOptions()');
                                           // print('Refreshing State.....');
                                           // setState(() {
                                           //
                                           // });
                                           // });
                                         },
                                         child: Container(
                                           decoration: BoxDecoration(
                                               color: (productDetailsFocusNode
                                                   .hasFocus
                                                   ? Colors.blue
                                                   : Colors.white)),
                                           child: Padding(
                                             padding: const EdgeInsets.all(8.0),
                                             child: Column(
                                                 crossAxisAlignment:
                                                 CrossAxisAlignment.center,
                                                 mainAxisAlignment:
                                                 MainAxisAlignment.center,
                                                 children: <Widget>[
                                                   SizedBox(
                                                     height: appBar.preferredSize
                                                         .height /
                                                         2,
                                                     child: Center(
                                                         child: Text(
                                                             stockPositionProductSearchResult
                                                                 .productName
                                                                 .toString(),
                                                             style: const TextStyle(
                                                                 fontFamily:
                                                                 'Montserrat',
                                                                 fontSize: 12.0,
                                                                 fontWeight:
                                                                 FontWeight
                                                                     .bold))),
                                                   ),
                                                   SizedBox(
                                                     height: appBar.preferredSize
                                                         .height /
                                                         2,
                                                     child: Padding(
                                                       padding: const EdgeInsets
                                                           .fromLTRB(
                                                         8,
                                                         2,
                                                         8,
                                                         2,
                                                       ),
                                                       child: Container(
                                                         decoration:
                                                         BoxDecoration(
                                                           shape: BoxShape
                                                               .rectangle,
                                                           color: const Color(
                                                               0xFFFFFFFF),
                                                           border: Border.all(
                                                               color: Colors
                                                                   .blueGrey),
                                                         ),
                                                         child: Row(
                                                           children: [
                                                             const Expanded(
                                                               flex: 2,
                                                               child: Text('SKU:',
                                                                   textAlign:
                                                                   TextAlign
                                                                       .left,
                                                                   style: const TextStyle(
                                                                       fontFamily:
                                                                       'Montserrat',
                                                                       fontSize:
                                                                       12,
                                                                       fontWeight:
                                                                       FontWeight
                                                                           .bold)),
                                                             ),
                                                             Expanded(
                                                                 flex: 2,
                                                                 child: Text(
                                                                     stockPositionProductSearchResult
                                                                         .productSKU
                                                                         .toString(),
                                                                     textAlign:
                                                                     TextAlign
                                                                         .left,
                                                                     style: const TextStyle(
                                                                         fontFamily:
                                                                         'Montserrat',
                                                                         fontSize:
                                                                         12,
                                                                         fontWeight:
                                                                         FontWeight.bold)))
                                                           ],
                                                         ),
                                                       ),
                                                     ),
                                                   ),
                                                   SizedBox(
                                                     height: appBar.preferredSize
                                                         .height /
                                                         2,
                                                     child: Padding(
                                                       padding: const EdgeInsets
                                                           .fromLTRB(
                                                         8,
                                                         2,
                                                         8,
                                                         2,
                                                       ),
                                                       child: Container(
                                                         decoration:
                                                         BoxDecoration(
                                                           shape: BoxShape
                                                               .rectangle,
                                                           color: const Color(
                                                               0xFFFFFFFF),
                                                           border: Border.all(
                                                               color: Colors
                                                                   .blueGrey),
                                                         ),
                                                         child: Row(
                                                           children: [
                                                             const Expanded(
                                                               flex: 2,
                                                               child: Text(
                                                                   'BARCODE:',
                                                                   textAlign:
                                                                   TextAlign
                                                                       .left,
                                                                   style: const TextStyle(
                                                                       fontFamily:
                                                                       'Montserrat',
                                                                       fontSize:
                                                                       12,
                                                                       fontWeight:
                                                                       FontWeight
                                                                           .bold)),
                                                             ),
                                                             Expanded(
                                                                 flex: 2,
                                                                 child: Text(
                                                                     stockPositionProductSearchResult
                                                                         .productBarCode
                                                                         .toString()
                                                                         .toUpperCase(),
                                                                     textAlign:
                                                                     TextAlign
                                                                         .left,
                                                                     style: const TextStyle(
                                                                         fontFamily:
                                                                         'Montserrat',
                                                                         fontSize:
                                                                         12,
                                                                         fontWeight:
                                                                         FontWeight.bold)))
                                                           ],
                                                         ),
                                                       ),
                                                     ),
                                                   ),
                                                   SizedBox(
                                                     height: appBar.preferredSize
                                                         .height /
                                                         2,
                                                     child: Padding(
                                                       padding: const EdgeInsets
                                                           .fromLTRB(
                                                         8,
                                                         2,
                                                         8,
                                                         2,
                                                       ),
                                                       child: Container(
                                                         decoration:
                                                         BoxDecoration(
                                                           shape: BoxShape
                                                               .rectangle,
                                                           color: const Color(
                                                               0xFFFFFFFF),
                                                           border: Border.all(
                                                               color: Colors
                                                                   .blueGrey),
                                                         ),
                                                         child: Row(
                                                           children: [
                                                             const Expanded(
                                                               flex: 2,
                                                               child: Text(
                                                                   'PRICE:',
                                                                   textAlign:
                                                                   TextAlign
                                                                       .left,
                                                                   style: const TextStyle(
                                                                       fontFamily:
                                                                       'Montserrat',
                                                                       fontSize:
                                                                       12,
                                                                       fontWeight:
                                                                       FontWeight
                                                                           .bold)),
                                                             ),
                                                             Expanded(
                                                                 flex: 2,
                                                                 child: Text(
                                                                     stockPositionProductSearchResult.productRecentIMAccessTimeStamp,
                                                                     textAlign:
                                                                     TextAlign
                                                                         .left,
                                                                     style: const TextStyle(
                                                                         fontFamily:
                                                                         'Montserrat',
                                                                         color: Colors
                                                                             .deepOrangeAccent,
                                                                         fontSize:
                                                                         12,
                                                                         fontWeight:
                                                                         FontWeight.bold)))
                                                           ],
                                                         ),
                                                       ),
                                                     ),
                                                   ),
                                                   SizedBox(
                                                     height: appBar.preferredSize
                                                         .height /
                                                         2,
                                                     child: Padding(
                                                       padding: const EdgeInsets
                                                           .fromLTRB(
                                                         8,
                                                         2,
                                                         8,
                                                         2,
                                                       ),
                                                       child: Container(
                                                         decoration:
                                                         BoxDecoration(
                                                           shape: BoxShape
                                                               .rectangle,
                                                           color: const Color(
                                                               0xFFFFFFFF),
                                                           border: Border.all(
                                                               color: Colors
                                                                   .blueGrey),
                                                         ),
                                                         child: Row(
                                                           children: [
                                                             const Expanded(
                                                               flex: 2,
                                                               child: Text(
                                                                   'CATEGORY:',
                                                                   textAlign:
                                                                   TextAlign
                                                                       .left,
                                                                   style: const TextStyle(
                                                                       fontFamily:
                                                                       'Montserrat',
                                                                       fontSize:
                                                                       12,
                                                                       fontWeight:
                                                                       FontWeight
                                                                           .bold)),
                                                             ),
                                                             Expanded(
                                                                 flex: 2,
                                                                 child: Text(
                                                                     stockPositionProductSearchResult
                                                                         .productCategory,
                                                                     textAlign:
                                                                     TextAlign
                                                                         .left,
                                                                     style: const TextStyle(
                                                                         fontFamily:
                                                                         'Montserrat',
                                                                         fontSize:
                                                                         12,
                                                                         fontWeight:
                                                                         FontWeight.bold)))
                                                           ],
                                                         ),
                                                       ),
                                                     ),
                                                   ),
                                                   SizedBox(
                                                     height: appBar.preferredSize
                                                         .height /
                                                         2,
                                                     child: Padding(
                                                       padding: const EdgeInsets
                                                           .fromLTRB(
                                                         8,
                                                         2,
                                                         8,
                                                         2,
                                                       ),
                                                       child: Container(
                                                         decoration:
                                                         BoxDecoration(
                                                           shape: BoxShape
                                                               .rectangle,
                                                           color: const Color(
                                                               0xFFFFFFFF),
                                                           border: Border.all(
                                                               color: Colors
                                                                   .blueGrey),
                                                         ),
                                                         child: Row(
                                                           children: [
                                                             const Expanded(
                                                               flex: 2,
                                                               child: Text(
                                                                   'BRAND:',
                                                                   textAlign:
                                                                   TextAlign
                                                                       .left,
                                                                   style: const TextStyle(
                                                                       fontFamily:
                                                                       'Montserrat',
                                                                       fontSize:
                                                                       12,
                                                                       fontWeight:
                                                                       FontWeight
                                                                           .bold)),
                                                             ),
                                                             Expanded(
                                                                 flex: 2,
                                                                 child: Text(
                                                                     stockPositionProductSearchResult
                                                                         .productBrand,
                                                                     textAlign:
                                                                     TextAlign
                                                                         .left,
                                                                     style: const TextStyle(
                                                                         fontFamily:
                                                                         'Montserrat',
                                                                         fontSize:
                                                                         12,
                                                                         fontWeight:
                                                                         FontWeight.bold)))
                                                           ],
                                                         ),
                                                       ),
                                                     ),
                                                   ),
                                                   SizedBox(
                                                     height: appBar.preferredSize
                                                         .height /
                                                         2,
                                                     child: Padding(
                                                       padding: const EdgeInsets
                                                           .fromLTRB(
                                                         8,
                                                         2,
                                                         8,
                                                         2,
                                                       ),
                                                       child: Container(
                                                         decoration:
                                                         BoxDecoration(
                                                           shape: BoxShape
                                                               .rectangle,
                                                           color: const Color(
                                                               0xFFFFFFFF),
                                                           border: Border.all(
                                                               color: Colors
                                                                   .blueGrey),
                                                         ),
                                                         child: Row(
                                                           children: [
                                                             const Expanded(
                                                               flex: 2,
                                                               child: Text(
                                                                   'STATUS:',
                                                                   textAlign:
                                                                   TextAlign
                                                                       .left,
                                                                   style: const TextStyle(
                                                                       fontFamily:
                                                                       'Montserrat',
                                                                       fontSize:
                                                                       12,
                                                                       fontWeight:
                                                                       FontWeight
                                                                           .bold)),
                                                             ),
                                                             Expanded(
                                                                 flex: 2,
                                                                 child: Text(
                                                                     stockPositionProductSearchResult
                                                                         .productStatus,
                                                                     textAlign:
                                                                     TextAlign
                                                                         .left,
                                                                     style: const TextStyle(
                                                                         fontFamily:
                                                                         'Montserrat',
                                                                         fontSize:
                                                                         12,
                                                                         fontWeight:
                                                                         FontWeight.bold)))
                                                           ],
                                                         ),
                                                       ),
                                                     ),
                                                   ),
                                                   SizedBox(
                                                     height: appBar.preferredSize
                                                         .height /
                                                         2,
                                                     child: Padding(
                                                       padding: const EdgeInsets
                                                           .fromLTRB(
                                                         8,
                                                         2,
                                                         8,
                                                         2,
                                                       ),
                                                       child: Container(
                                                         decoration:
                                                         BoxDecoration(
                                                           shape: BoxShape
                                                               .rectangle,
                                                           color: const Color(
                                                               0xFFFFFFFF),
                                                           border: Border.all(
                                                               color: Colors
                                                                   .blueGrey),
                                                         ),
                                                         child: Row(
                                                           children: [
                                                             const Expanded(
                                                               flex: 2,
                                                               child: Text(
                                                                   'ONLINE STATUS:',
                                                                   textAlign:
                                                                   TextAlign
                                                                       .left,
                                                                   style: const TextStyle(
                                                                       fontFamily:
                                                                       'Montserrat',
                                                                       fontSize:
                                                                       12,
                                                                       fontWeight:
                                                                       FontWeight
                                                                           .bold)),
                                                             ),
                                                             Expanded(
                                                                 flex: 2,
                                                                 child: Text(
                                                                     stockPositionProductSearchResult
                                                                         .productOnlineStatus,
                                                                     textAlign:
                                                                     TextAlign
                                                                         .left,
                                                                     style: const TextStyle(
                                                                         fontFamily:
                                                                         'Montserrat',
                                                                         fontSize:
                                                                         12,
                                                                         fontWeight:
                                                                         FontWeight.bold)))
                                                           ],
                                                         ),
                                                       ),
                                                     ),
                                                   ),
                                                   SizedBox(
                                                     height: appBar.preferredSize
                                                         .height /
                                                         2,
                                                     child: Padding(
                                                       padding: const EdgeInsets
                                                           .fromLTRB(
                                                         8,
                                                         2,
                                                         8,
                                                         2,
                                                       ),
                                                       child: Container(
                                                         decoration:
                                                         BoxDecoration(
                                                           shape: BoxShape
                                                               .rectangle,
                                                           color: const Color(
                                                               0xFFFFFFFF),
                                                           border: Border.all(
                                                               color: Colors
                                                                   .blueGrey),
                                                         ),
                                                         child: Row(
                                                           children: [
                                                             const Expanded(
                                                               flex: 2,
                                                               child: Text(
                                                                   'STOCK POSITION:',
                                                                   textAlign:
                                                                   TextAlign
                                                                       .left,
                                                                   style: const TextStyle(
                                                                       fontFamily:
                                                                       'Montserrat',
                                                                       fontSize:
                                                                       12,
                                                                       fontWeight:
                                                                       FontWeight
                                                                           .bold)),
                                                             ),
                                                             Expanded(
                                                                 flex: 2,
                                                                 child: Text(
                                                                     "${stockPositionProductSearchResult.productStockInwardTillDate - stockPositionProductSearchResult.productStockOutwardTillDate}",
                                                                     textAlign:
                                                                     TextAlign
                                                                         .left,
                                                                     style: const TextStyle(
                                                                         color: Colors
                                                                             .red,
                                                                         fontFamily:
                                                                         'Montserrat',
                                                                         fontSize:
                                                                         12,
                                                                         fontWeight:
                                                                         FontWeight.bold)))
                                                           ],
                                                         ),
                                                       ),
                                                     ),
                                                   ),
                                                   SizedBox(
                                                     height: appBar.preferredSize
                                                         .height /
                                                         2,
                                                     child: Padding(
                                                       padding: const EdgeInsets
                                                           .fromLTRB(
                                                         8,
                                                         2,
                                                         8,
                                                         2,
                                                       ),
                                                       child: Container(
                                                         decoration:
                                                         BoxDecoration(
                                                           shape: BoxShape
                                                               .rectangle,
                                                           color: const Color(
                                                               0xFFFFFFFF),
                                                           border: Border.all(
                                                               color: Colors
                                                                   .blueGrey),
                                                         ),
                                                         child: Row(
                                                           children: [
                                                             const Expanded(
                                                               flex: 2,
                                                               child: Text(
                                                                   'I/W TILL DATE:',
                                                                   textAlign:
                                                                   TextAlign
                                                                       .left,
                                                                   style: const TextStyle(
                                                                       fontFamily:
                                                                       'Montserrat',
                                                                       fontSize:
                                                                       12,
                                                                       fontWeight:
                                                                       FontWeight
                                                                           .bold)),
                                                             ),
                                                             Expanded(
                                                                 flex: 2,
                                                                 child: Text(
                                                                     stockPositionProductSearchResult
                                                                         .productStockInwardTillDate
                                                                         .toString(),
                                                                     textAlign:
                                                                     TextAlign
                                                                         .left,
                                                                     style: const TextStyle(
                                                                         fontFamily:
                                                                         'Montserrat',
                                                                         fontSize:
                                                                         12,
                                                                         fontWeight:
                                                                         FontWeight.bold)))
                                                           ],
                                                         ),
                                                       ),
                                                     ),
                                                   ),
                                                   SizedBox(
                                                     height: appBar.preferredSize
                                                         .height /
                                                         2,
                                                     child: Padding(
                                                       padding: const EdgeInsets
                                                           .fromLTRB(
                                                         8,
                                                         2,
                                                         8,
                                                         2,
                                                       ),
                                                       child: Container(
                                                         decoration:
                                                         BoxDecoration(
                                                           shape: BoxShape
                                                               .rectangle,
                                                           color: const Color(
                                                               0xFFFFFFFF),
                                                           border: Border.all(
                                                               color: Colors
                                                                   .blueGrey),
                                                         ),
                                                         child: Row(
                                                           children: [
                                                             const Expanded(
                                                               flex: 2,
                                                               child: Text(
                                                                   'O/W TILL DATE:',
                                                                   textAlign:
                                                                   TextAlign
                                                                       .left,
                                                                   style: const TextStyle(
                                                                       fontFamily:
                                                                       'Montserrat',
                                                                       fontSize:
                                                                       12,
                                                                       fontWeight:
                                                                       FontWeight
                                                                           .bold)),
                                                             ),
                                                             Expanded(
                                                                 flex: 2,
                                                                 child: Text(
                                                                     stockPositionProductSearchResult
                                                                         .productStockOutwardTillDate
                                                                         .toString(),
                                                                     textAlign:
                                                                     TextAlign
                                                                         .left,
                                                                     style: const TextStyle(
                                                                         fontFamily:
                                                                         'Montserrat',
                                                                         fontSize:
                                                                         12,
                                                                         fontWeight:
                                                                         FontWeight.bold)))
                                                           ],
                                                         ),
                                                       ),
                                                     ),
                                                   ),
                                                   SizedBox(
                                                     height: appBar.preferredSize
                                                         .height /
                                                         2,
                                                     child: Padding(
                                                       padding: const EdgeInsets
                                                           .fromLTRB(
                                                         8,
                                                         2,
                                                         8,
                                                         2,
                                                       ),
                                                       child: Container(
                                                         decoration:
                                                         BoxDecoration(
                                                           shape: BoxShape
                                                               .rectangle,
                                                           color: const Color(
                                                               0xFFFFFFFF),
                                                           border: Border.all(
                                                               color: Colors
                                                                   .blueGrey),
                                                         ),
                                                         child: Row(
                                                           children: [
                                                             const Expanded(
                                                               flex: 2,
                                                               child: Text(
                                                                   'RESET DATE:',
                                                                   textAlign:
                                                                   TextAlign
                                                                       .left,
                                                                   style: const TextStyle(
                                                                       fontFamily:
                                                                       'Montserrat',
                                                                       fontSize:
                                                                       12,
                                                                       fontWeight:
                                                                       FontWeight
                                                                           .bold)),
                                                             ),
                                                             Expanded(
                                                                 flex: 2,
                                                                 child: Text(
                                                                     stockPositionProductSearchResult
                                                                         .productRecentStockPositionResetDate,
                                                                     textAlign:
                                                                     TextAlign
                                                                         .left,
                                                                     style: const TextStyle(
                                                                         fontFamily:
                                                                         'Montserrat',
                                                                         fontSize:
                                                                         12,
                                                                         fontWeight:
                                                                         FontWeight.bold)))
                                                           ],
                                                         ),
                                                       ),
                                                     ),
                                                   ),
                                                   SizedBox(
                                                     height: appBar.preferredSize
                                                         .height /
                                                         2,
                                                     child: Padding(
                                                       padding: const EdgeInsets
                                                           .fromLTRB(
                                                         8,
                                                         2,
                                                         8,
                                                         2,
                                                       ),
                                                       child: Container(
                                                         decoration:
                                                         BoxDecoration(
                                                           shape: BoxShape
                                                               .rectangle,
                                                           color: const Color(
                                                               0xFFFFFFFF),
                                                           border: Border.all(
                                                               color: Colors
                                                                   .blueGrey),
                                                         ),
                                                         child: Row(
                                                           children: [
                                                             const Expanded(
                                                               flex: 2,
                                                               child: Text(
                                                                   'RECENT O/W DATE:',
                                                                   textAlign:
                                                                   TextAlign
                                                                       .left,
                                                                   style: const TextStyle(
                                                                       fontFamily:
                                                                       'Montserrat',
                                                                       fontSize:
                                                                       12,
                                                                       fontWeight:
                                                                       FontWeight
                                                                           .bold)),
                                                             ),
                                                             Expanded(
                                                                 flex: 2,
                                                                 child: Text(
                                                                     stockPositionProductSearchResult
                                                                         .productRecentStockOutwardDate,
                                                                     textAlign:
                                                                     TextAlign
                                                                         .left,
                                                                     style: const TextStyle(
                                                                         fontFamily:
                                                                         'Montserrat',
                                                                         fontSize:
                                                                         12,
                                                                         fontWeight:
                                                                         FontWeight.bold)))
                                                           ],
                                                         ),
                                                       ),
                                                     ),
                                                   ),
                                                   SizedBox(
                                                     height: appBar.preferredSize
                                                         .height /
                                                         2,
                                                     child: Padding(
                                                       padding: const EdgeInsets
                                                           .fromLTRB(
                                                         8,
                                                         2,
                                                         8,
                                                         2,
                                                       ),
                                                       child: Container(
                                                         decoration:
                                                         BoxDecoration(
                                                           shape: BoxShape
                                                               .rectangle,
                                                           color: const Color(
                                                               0xFFFFFFFF),
                                                           border: Border.all(
                                                               color: Colors
                                                                   .blueGrey),
                                                         ),
                                                         child: Row(
                                                           children: [
                                                             const Expanded(
                                                               flex: 2,
                                                               child: Text(
                                                                   'RECENT I/W DATE:',
                                                                   textAlign:
                                                                   TextAlign
                                                                       .left,
                                                                   style: const TextStyle(
                                                                       fontFamily:
                                                                       'Montserrat',
                                                                       fontSize:
                                                                       12,
                                                                       fontWeight:
                                                                       FontWeight
                                                                           .bold)),
                                                             ),
                                                             Expanded(
                                                                 flex: 2,
                                                                 child: Text(
                                                                     stockPositionProductSearchResult
                                                                         .productRecentStockInwardDate,
                                                                     textAlign:
                                                                     TextAlign
                                                                         .left,
                                                                     style: const TextStyle(
                                                                         fontFamily:
                                                                         'Montserrat',
                                                                         fontSize:
                                                                         12,
                                                                         fontWeight:
                                                                         FontWeight.bold)))
                                                           ],
                                                         ),
                                                       ),
                                                     ),
                                                   ),
                                                   SizedBox(
                                                     height: appBar.preferredSize
                                                         .height /
                                                         2,
                                                     child: Padding(
                                                       padding: const EdgeInsets
                                                           .fromLTRB(
                                                         8,
                                                         2,
                                                         8,
                                                         2,
                                                       ),
                                                       child: Container(
                                                         decoration:
                                                         BoxDecoration(
                                                           shape: BoxShape
                                                               .rectangle,
                                                           color: const Color(
                                                               0xFFFFFFFF),
                                                           border: Border.all(
                                                               color: Colors
                                                                   .blueGrey),
                                                         ),
                                                         child: Row(
                                                           children: [
                                                             const Expanded(
                                                               flex: 2,
                                                               child: Text(
                                                                   'RECENT I/W QTY:',
                                                                   textAlign:
                                                                   TextAlign
                                                                       .left,
                                                                   style: const TextStyle(
                                                                       fontFamily:
                                                                       'Montserrat',
                                                                       fontSize:
                                                                       12,
                                                                       fontWeight:
                                                                       FontWeight
                                                                           .bold)),
                                                             ),
                                                             Expanded(
                                                                 flex: 2,
                                                                 child: Text(
                                                                     stockPositionProductSearchResult
                                                                         .productRecentStockInwardQty
                                                                         .toString(),
                                                                     textAlign:
                                                                     TextAlign
                                                                         .left,
                                                                     style: const TextStyle(
                                                                         fontFamily:
                                                                         'Montserrat',
                                                                         fontSize:
                                                                         12,
                                                                         fontWeight:
                                                                         FontWeight.bold)))
                                                           ],
                                                         ),
                                                       ),
                                                     ),
                                                   ),
                                                   SizedBox(
                                                     height: appBar.preferredSize
                                                         .height /
                                                         2,
                                                     child: Padding(
                                                       padding: const EdgeInsets
                                                           .fromLTRB(
                                                         8,
                                                         2,
                                                         8,
                                                         2,
                                                       ),
                                                       child: Container(
                                                         decoration:
                                                         BoxDecoration(
                                                           shape: BoxShape
                                                               .rectangle,
                                                           color: const Color(
                                                               0xFFFFFFFF),
                                                           border: Border.all(
                                                               color: Colors
                                                                   .blueGrey),
                                                         ),
                                                         child: Row(
                                                           children: [
                                                             const Expanded(
                                                               flex: 2,
                                                               child: Text(
                                                                   'RECENT ACCESS TIMESTAMP:',
                                                                   textAlign:
                                                                   TextAlign
                                                                       .left,
                                                                   style: const TextStyle(
                                                                       fontFamily:
                                                                       'Montserrat',
                                                                       fontSize:
                                                                       12,
                                                                       fontWeight:
                                                                       FontWeight
                                                                           .bold)),
                                                             ),
                                                             Expanded(
                                                                 flex: 2,
                                                                 child: Text(
                                                                     stockPositionProductSearchResult
                                                                         .productRecentIMAccessTimeStamp
                                                                         .toString(),
                                                                     textAlign:
                                                                     TextAlign
                                                                         .left,
                                                                     style: const TextStyle(
                                                                         fontFamily:
                                                                         'Montserrat',
                                                                         fontSize:
                                                                         12,
                                                                         fontWeight:
                                                                         FontWeight.bold)))
                                                           ],
                                                         ),
                                                       ),
                                                     ),
                                                   ),
                                                 ]),
                                           ),
                                         ),
                                       ),
                                     )
                                     )
                                   ),]),
                    );
                  else
                    return SingleChildScrollView(
                      child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            SizedBox(
                              height:appBar.preferredSize.height,
                              width: MediaQuery
                                  .of(context)
                                  .size
                                  .width,
                              child:TextField(
                                  focusNode: productBarcodeInputFocusNode,
                                  controller:productBarCodeTextEditingController,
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
                                    productBarCodeInput = value.toString().toLowerCase().trim();
                                  },
                                  onSubmitted: (value) {
                                    if (value != null && value
                                        .toString()
                                        .length > 0) {
                                      productBarCodeInput = value.toString();
                                      productBarCodeTextEditingController
                                          .text = '';
                                      // if(!kIsWeb)
                                      //   {
                                      print('productBarCodeInput:' + productBarCodeInput.toString());
                                      print('Calling getProductDetailsFromFirebase()');
                                      getProductDetailsFromFirebase();
                                      //   }
                                      // else
                                      //   {
                                      //     getProductDetailsFromCache();
                                      //   }

                                    }
                                    else {
                                      print(
                                          'Entered Barcode is either null,empty or invalid. Please check');
                                    }
                                  }
                              ),
                            ),
                            SizedBox(
                              width: MediaQuery.of(context).size.width,
                              height: appBar.preferredSize.height * 1,
                              child:
                              Center(
                                child:
                                Text(productBarCodeInput)
                              ),
                            ),
                            SizedBox(
                              width: MediaQuery.of(context).size.width,
                              height: appBar.preferredSize.height * 1,
                              child:
                              Center(
                                  child:
                                  Text('PRODUCT NOT FOUND!!')
                              ),
                            ),
                      ]
                    ));
                }),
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
                      icon: Icon(Icons.text_snippet_outlined,
                          color: Colors.white),
                      label: 'TEXT SEARCH',
                    ),
                    // BottomNavigationBarItem(
                    //   icon: Icon(Icons.home_outlined, color: Colors.white),
                    //   label: 'HOME',
                    // ),
                  ],
                  onTap: (index) {
                    switch (index) {
                      case 0:
                        Navigator.of(context).push<dynamic>(
                            MaterialPageRoute(builder: (BuildContext context) {
                          return BarCodeScanner();
                        })).then((value) {
                          if (value != null && value.toString().length > 0) {
                            print('Scanned BarCode:' + value.toString());
                            productBarCodeInput = value.toString();
                            productBarCodeTextEditingController.text = '';
                            // if(!kIsWeb)
                            // {
                              getProductDetailsFromFirebase();
                            // }
                            // else
                            // {
                            //   getProductDetailsFromCache();
                            // }
                          }
                        });
                        break;
                      case 1:
                        getBarCode();
                        break;
                      case 2:
                        showSearchDialog();
                        break;
                      // case 3:
                      //   Navigator.of(context).pop(null);
                      //   Navigator.of(context).push<dynamic>(
                      //     MaterialPageRoute(builder:(BuildContext context){
                      //       return AdminHomePage();
                      //     })
                      //   );
                      //   break;
                    }
                  },
                ),
              ),
            )));
  }
}
