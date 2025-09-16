import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:just_audio/just_audio.dart';
import 'package:ansimart/point-of-sale/barcode-scanner.dart';
import 'package:ansimart/point-of-sale/pos-request-qty.dart';
import 'package:ansimart/request-cart-product-qty.dart';
import 'package:ansimart/request-pos-nobarcode-name-and-number.dart';
import 'package:ansimart/request-number.dart';
import 'package:ansimart/show-barcode-duplicates.dart';
import 'package:ansimart/show-carts-on-hold-2.dart';
import 'package:ansimart/pos-android-show-customers.dart';
import 'package:ansimart/show-customers.dart';
import 'package:ansimart/show-payment-modes-2.dart';
import 'package:ansimart/show-stock-outward-invoices-pos.dart';
import 'package:ansimart/show-stock-outward-invoices-live.dart';
import 'package:ansimart/show-stock-outward-products-invoices-standalone.dart';
import 'package:ansimart/text-based-product-lookup.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:intl/intl.dart';
import 'package:validators/validators.dart';
import 'add-product-request-barcode.dart';
import 'confirm-cart-delete.dart';
import 'package:barcode_scan2/barcode_scan2.dart';

import 'main.dart';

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
        'Stock Outward Invoice removed Successfully to Node: stockOutwardInvoicesByDateAsYYYYMMD. Invoice Id: ' +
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
  String productID;
  String productBarCode;
  num productPrice;
  String productImageURL;
  num qtyInCart;
  int timeStamp;
  String productCategory;
  String productBrand;

  CartProduct(this.productName, this.productID, this.productBarCode,
      this.productPrice, this.productImageURL, this.qtyInCart,this.timeStamp,this.productCategory, this.productBrand);
}

List<CartProduct> cartProducts = <CartProduct>[];
Map<String, CartProduct> cartProductMap = <String, CartProduct>{};

class ProductBasicDetails {
  String productName;
  int productID;
  String productBarCode;
  num productPrice;
  String productImageURL;
  String productCategory;
  String productBrand;
  String productStatus;
  String productParentStore;
  String productCreationTimeStamp;

  ProductBasicDetails(
      this.productName,
      this.productPrice,
      this.productID,
      this.productBarCode,
      this.productImageURL,
      this.productCategory,
      this.productBrand,
      this.productStatus,
      this.productParentStore,
      this.productCreationTimeStamp);
}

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

List<ProductBasicDetails> productBasicDetailsList = [];
Map<int,ProductBasicDetails> productCodeToProductBasicDetailsMap = {};
Map<String,ProductBasicDetails> productBarCodeToProductBasicDetailsMap = {};

List<ProductBasicDetails> barCodeSearchResults = <ProductBasicDetails>[];
Map<int, ProductBasicDetails> barCodeSearchResultsMap =
<int, ProductBasicDetails>{};

bool processingCart = false;
double customerWalletBalance = 0;
List<dynamic> customerWalletBalanceHistory = [];

Map<String, ProductBasicDetails> barCodeToProductDetailsMap = <String, ProductBasicDetails>{};

double cartTotal = 0.0;
bool clearCartEnabled = false;
bool processingCartUpdate = false;
bool retrievingCustomerInvoices = false;
int cartProductCount = 0;
double cartItemQty = 0;
int skuToUpdate = 0;
String productBarCodeInput = '';

class PointOfSale extends StatefulWidget {
  final String title = "KIRANAWALA";

  const PointOfSale({super.key});

  @override
  _PointOfSaleState createState() =>
      _PointOfSaleState();
}

class _PointOfSaleState extends State<PointOfSale> {
  _PointOfSaleState() : super();

  final GlobalKey<ScaffoldState> _key = GlobalKey();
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
  List<String>  paymentModeList = ['CASH', 'BANK-CARD', 'FOOD-CARD', 'UPI', 'CREDIT'];

  int cartsOnHoldCount = 0;

  int selectedPaymentModeIndex = 0;
  String selectedPaymentMode = 'CASH';
  String paymentStatus = 'PAID';

  ProductBasicDetails productSearchResult =
  ProductBasicDetails('', 0, 0, '', '', '', '', '', '', '');

  clearCart() {
    cartProducts.clear();
    cartProductMap = {};
    cartProductCount = 0;
    cartItemQty = 0;
    cartTotal = 0;

    creditCustomerDetailsAvailable = false;
    customerMobileNumber = '1234567890';

    // playSound();
    setState(() {
      processingCart = false;
      processingCartUpdate = false;
    });
  }

  List<dynamic> billedProducts = [];
  double requiredQty = 1;
  bool searchingBarCode = false;
  bool processingCart = false;

  final ItemScrollController cartProductListItemScrollController = ItemScrollController();
  final ScrollOffsetController cartProductListScrollOffsetController = ScrollOffsetController();
  final ItemPositionsListener cartProductListItemPositionsListener = ItemPositionsListener.create();

  Future getBarCode() async {

    setState(() {
      searchingBarCode = true;
      barCodeSearchResults = <ProductBasicDetails>[];
      barCodeSearchResultsMap = <int, ProductBasicDetails>{};
    });

    Navigator.of(context).push<dynamic>(
        MaterialPageRoute<dynamic>(builder: (BuildContext context) {
          return const AddProductRequestBarCode();
        })).then((dynamic value){
          print('PointOfSale -> getBarCode -> AddProductRequestBarCode -> returned Value -> ' + value.toString());
      if(value != null)
      {
        productBarCodeInput = value.toString().toLowerCase();
        if(productBarCodeInput.isNotEmpty)
        {
          getProductDetailsFromCache();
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
      // playSaveToCartSound();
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
      // playSaveToCartSound();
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
      // playSaveToCartSound();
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
      searchingBarCode = true;
      barCodeSearchResults = <ProductBasicDetails>[];
      barCodeSearchResultsMap = <int, ProductBasicDetails>{};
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
//        barCodeSearchResults = new List<ProductBasicDetails>();
//        barCodeSearchResultsMap = new Map<int, ProductBasicDetails>();
        Map<dynamic, dynamic> productSnapshotList =
        databaseEvent.snapshot.value as Map;
        productSnapshotList.forEach((dynamic key, dynamic value) {
          barCodeSearchResultsMap[int.parse(key)] = ProductBasicDetails(
              value['title'],
              value['price'],
              value['productcode'],
              value['barcode'],
              value['imageurl'],
              value['category'],
              value['brand'],
              'N/A',
              'N/A',
              'N/A');

          barCodeToProductDetailsMap[value['barcode'].toString()] =
              ProductBasicDetails(
                  value['title'],
                  value['price'],
                  value['productcode'],
                  value['barcode'],
                  value['imageurl'],
                  value['category'],
                  value['brand'],
                  'N/A',
                  'N/A',
                  'N/A');
        });
        // if (kDebugMode) {
        //   print(barCodeSearchResultsMap);
        // }
        // if (kDebugMode) {
        //   print(barCodeSearchResultsMap.length);
        // }

        barCodeSearchResultsMap.forEach((key, value) {
          barCodeSearchResults.add(value);
        });

        if (barCodeSearchResultsMap.isEmpty) {
          // if (kDebugMode) {
          //   print('Barcode Search returned no results!!');
          // }
          playWarningSound();
          // requestNumberMessage = 'PRICE';
          requestNumberMessage = 'PRICE';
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
                playUpdateCartItemSound();
                setState(() {
                  searchingBarCode = false;
                  barCodeSearchResultsMap = {};
                  barCodeSearchResults = [];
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
                // playRemoveFromCartSound();
                playUpdateCartItemSound();
                FocusScope.of(context).requestFocus(
                    productBarcodeInputFocusNode);
              }
            }
            else {
              // playRemoveFromCartSound();
              playUpdateCartItemSound();
              FocusScope.of(context).requestFocus(productBarcodeInputFocusNode);
            }

            setState(() {
              searchingBarCode = false;
            });
          });
        }
        else if (barCodeSearchResultsMap.length == 1) {
          barCodeSearchResultsMap.forEach((key, value) {
            // if (kDebugMode) {
            //   print(value.productCategory);
            // }
            productSearchResult = value;

            if (value.productCategory == 'NON-LEAFY VEG' ||
                value.productCategory == 'LOOSE GROCERY' ||
                value.productCategory == 'LEAFY VEG') {
              // if (kDebugMode) {
              //   print('Requesting Product Quantity');
              // }
              selectedCartProductName = value.productName;
              selectedCartProductImage = value.productImageURL;
              selectedCartProductPrice = value.productPrice.toDouble();
              selectedCartProductQty = 1.0;
              playWarningSound();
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
                      value.productID.toString())) {
                    cartProduct =
                    cartProductMap[value.productID
                        .toString()]!;
                    cartProduct.qtyInCart =
                        cartProduct.qtyInCart + requiredQty;
                    cartItemQty = cartItemQty + requiredQty;
                    cartProduct.timeStamp = int.parse(
                        DateFormat('yyyyMMddHHmmssSSS').format(DateTime.now()));
                    cartTotal = cartTotal +
                        (cartProduct.productPrice * requiredQty);
                    cartProductMap[value.productID
                        .toString()] = cartProduct;
                  }
                  else {
                    cartProductCount = cartProductCount + 1;
                    cartItemQty = cartItemQty + requiredQty;
                    cartProduct = CartProduct(
                        barCodeSearchResultsMap[value
                            .productID]!.productName
                            .toString(),
                        barCodeSearchResultsMap[value
                            .productID]!.productID
                            .toString(),
                        barCodeSearchResultsMap[value
                            .productID]!.productBarCode
                            .toString(),
                        barCodeSearchResultsMap[value
                            .productID]!.productPrice,
                        barCodeSearchResultsMap[value
                            .productID]!.productImageURL,
                        requiredQty,
                        int.parse(DateFormat('yyyyMMddHHmmssSSS').format(
                            DateTime.now())),
                        barCodeSearchResultsMap[value.productID]!
                            .productCategory,
                        barCodeSearchResultsMap[value.productID]!.productBrand
                    );
                    cartTotal = cartTotal +
                        cartProduct.productPrice *
                            requiredQty;
                    cartProductMap[value.productID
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
                  playUpdateCartItemSound();
                  setState(() {
                    searchingBarCode = false;
                    barCodeSearchResultsMap = {};
                    barCodeSearchResults = [];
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
                  playSound();
                  setState(() {
                    searchingBarCode = false;
                    barCodeSearchResultsMap = {};
                    barCodeSearchResults = [];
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
              if (cartProductMap.containsKey(value.productID.toString())) {
                cartProduct = cartProductMap[value.productID.toString()]!;
                cartProduct.qtyInCart = cartProduct.qtyInCart + 1;
                cartProduct.timeStamp = int.parse(
                    DateFormat('yyyyMMddHHmmssSSS').format(DateTime.now()));
                cartItemQty = cartItemQty + requiredQty;
                cartTotal = cartTotal + cartProduct.productPrice * requiredQty;
                cartProductMap[value.productID.toString()] = cartProduct;
              } else {
                cartProductCount = cartProductCount + 1;
                cartItemQty = cartItemQty + requiredQty;
                cartProduct = CartProduct(
                    barCodeSearchResultsMap[value.productID]!
                        .productName
                        .toString(),
                    barCodeSearchResultsMap[value.productID]!
                        .productID
                        .toString(),
                    barCodeSearchResultsMap[value.productID]!
                        .productBarCode
                        .toString(),
                    barCodeSearchResultsMap[value.productID]!.productPrice,
                    barCodeSearchResultsMap[value.productID]!.productImageURL,
                    requiredQty,
                    int.parse(DateFormat('yyyyMMddHHmmssSSS')
                        .format(DateTime.now())),
                    barCodeSearchResultsMap[value.productID]!.productCategory,
                    barCodeSearchResultsMap[value.productID]!.productBrand
                );
                cartTotal = cartTotal + cartProduct.productPrice * requiredQty;
                cartProductMap[value.productID.toString()] = cartProduct;
              }
              cartProducts.clear();
              for (int i = 0; i < cartProductMap.length; i++) {
                cartProducts.add(cartProductMap.values.elementAt(i));
              }
              cartProducts.sort((dynamic a, dynamic b) {
                return a.timeStamp.compareTo(b.timeStamp);
              });
              playAddToCartSound();
              setState(() {
                searchingBarCode = false;
                barCodeSearchResultsMap = {};
                barCodeSearchResults = [];
                productBarCodeInput = '';
                productBarCodeTextEditingController.clear();
                FocusScope.of(context).requestFocus(
                    productBarcodeInputFocusNode);

                // highlightedListViewItemIndex = 0;
                if (cartProducts.length > 1) {
                  highlightedCartProductListViewItemIndex = 0;
                  scrollToCartProductListViewItem(highlightedCartProductListViewItemIndex);
                }

                // playSound();
                // if (kDebugMode) {
                //   print(cartProducts);
                // }
              });
            }
          });
        }
        else if (barCodeSearchResultsMap.length > 1) {
          playWarningSound();
          Navigator.of(context).push<dynamic>(
              MaterialPageRoute(builder: (BuildContext context) {
                return ShowBarCodeDuplicates();
              })).then((value) {
            if (value != null) {
              requiredQty = 1;
              CartProduct cartProduct;
              if (cartProductMap.containsKey(value.productID.toString())) {
                cartProduct = cartProductMap[value.productID.toString()]!;
                cartProduct.qtyInCart = cartProduct.qtyInCart + 1;
                cartProduct.timeStamp = int.parse(
                    DateFormat('yyyyMMddHHmmssSSS').format(DateTime.now()));
                cartItemQty = cartItemQty + requiredQty;
                cartTotal = cartTotal + cartProduct.productPrice * requiredQty;
                cartProductMap[value.productID.toString()] = cartProduct;
              } else {
                cartProductCount = cartProductCount + 1;
                cartItemQty = cartItemQty + requiredQty;
                cartProduct = CartProduct(
                  barCodeSearchResultsMap[value.productID]!
                      .productName
                      .toString(),
                  barCodeSearchResultsMap[value.productID]!
                      .productID
                      .toString(),
                  barCodeSearchResultsMap[value.productID]!
                      .productBarCode
                      .toString(),
                  barCodeSearchResultsMap[value.productID]!.productPrice,
                  barCodeSearchResultsMap[value.productID]!.productImageURL,
                  requiredQty,
                  int.parse(DateFormat('yyyyMMddHHmmssSSS')
                      .format(DateTime.now())
                  ),
                  barCodeSearchResultsMap[value.productID]!.productCategory,
                  barCodeSearchResultsMap[value.productID]!.productBrand,

                );
                cartTotal = cartTotal + cartProduct.productPrice * requiredQty;
                cartProductMap[value.productID.toString()] = cartProduct;
              }
              cartProducts.clear();
              for (int i = 0; i < cartProductMap.length; i++) {
                cartProducts.add(cartProductMap.values.elementAt(i));
              }
              cartProducts.sort((dynamic a, dynamic b) {
                return a.timeStamp.compareTo(b.timeStamp);
              });
              playAddToCartSound();
              setState(() {
                searchingBarCode = false;
                barCodeSearchResultsMap = {};
                barCodeSearchResults = [];
                productBarCodeInput = '';
                productBarCodeTextEditingController.clear();
                FocusScope.of(context).requestFocus(
                    productBarcodeInputFocusNode);

                // highlightedListViewItemIndex = 0;
                if (cartProducts.length > 1) {
                  highlightedCartProductListViewItemIndex = 0;
                  scrollToCartProductListViewItem(highlightedCartProductListViewItemIndex);
                }

                // playSound();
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
        else {
          // if (kDebugMode) {
          //   print('barCodeSearchResultsMap is not Empty.');
          //   print('Barcode Search Returned nothing!!');
          // }
          playWarningSound();
          requestNumberMessage = 'PRICE';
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
                playUpdateCartItemSound();
                setState(() {
                  searchingBarCode = false;
                  barCodeSearchResultsMap = {};
                  barCodeSearchResults = [];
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
                // playRemoveFromCartSound();
                playUpdateCartItemSound();
                FocusScope.of(context).requestFocus(
                    productBarcodeInputFocusNode);
                if (cartProducts.length > 1) {
                  highlightedCartProductListViewItemIndex = 0;
                  scrollToCartProductListViewItem(highlightedCartProductListViewItemIndex);
                }
              }
            }
            else {
              // playRemoveFromCartSound();
              playUpdateCartItemSound();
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
      else {
        // print('databaseEvent.snapshot.value is null');
        // print('Barcode Search Returned nothing!!');
        playWarningSound();
        requestNumberMessage = 'PRICE';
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
              playUpdateCartItemSound();
              setState(() {
                searchingBarCode = false;
                barCodeSearchResultsMap = {};
                barCodeSearchResults = [];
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
              // playRemoveFromCartSound();
              playUpdateCartItemSound();
              FocusScope.of(context).requestFocus(productBarcodeInputFocusNode);
              if (cartProducts.length > 1) {
                highlightedCartProductListViewItemIndex = 0;
                scrollToCartProductListViewItem(highlightedCartProductListViewItemIndex);
              }
            }
          }
          else {
            // playRemoveFromCartSound();
            playUpdateCartItemSound();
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
      barCodeSearchResults = <ProductBasicDetails>[];
      barCodeSearchResultsMap = <int, ProductBasicDetails>{};
    });

    if (productBasicDetailsList.isNotEmpty)
    {
      if (
      productBasicDetailsList
          .where((element) => element.productBarCode.toString().toLowerCase() ==
          trimmedBarCode.toLowerCase()).isNotEmpty) {
        print('Product Found!!');

        productBasicDetailsList
            .where((element) =>
        element.productBarCode.toString()
            .toLowerCase() == trimmedBarCode.toLowerCase()).forEach((
            element) {
          // print(element);
          barCodeSearchResults.add(element);
          barCodeSearchResultsMap[element.productID] = element;
        });

        // if (kDebugMode) {
        //   print(barCodeSearchResultsMap);
        //   print(barCodeSearchResults);
        //   print(barCodeSearchResultsMap.length);
        //   print(barCodeSearchResults);
        // }

        if (barCodeSearchResultsMap.length == 1) {
          barCodeSearchResultsMap.forEach((key, value) {
            // if (kDebugMode) {
            //   print(value.productCategory);
            // }
            productSearchResult = value;
            print('PointOfSale:getProductDetailsFromCache:productSearchResult:');
            print(productSearchResult);
            print('PointOfSale:getProductDetailsFromCache:productSearchResult:productID:' + productSearchResult.productID.toString());
            print('PointOfSale:getProductDetailsFromCache:productSearchResult:productBarCode:' + productSearchResult.productBarCode.toString());
            print('PointOfSale:getProductDetailsFromCache:productSearchResult:productName:' + productSearchResult.productName.toString());
            print('PointOfSale:getProductDetailsFromCache:productSearchResult:productPrice:' + productSearchResult.productPrice.toString());

            if (value.productCategory == 'NON-LEAFY VEG' ||
                value.productCategory == 'LOOSE GROCERY' ||
                value.productCategory == 'LEAFY VEG') {
              // if (kDebugMode) {
              //   print('Requesting Product Quantity');
              // }
              selectedCartProductName = value.productName;
              selectedCartProductImage = value.productImageURL;
              selectedCartProductPrice = value.productPrice.toDouble();
              selectedCartProductQty = 1.0;
              playWarningSound();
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
                      value.productID.toString())) {
                    cartProduct =
                    cartProductMap[value.productID
                        .toString()]!;
                    cartProduct.qtyInCart =
                        cartProduct.qtyInCart + requiredQty;
                    cartItemQty = cartItemQty + requiredQty;
                    cartProduct.timeStamp = int.parse(
                        DateFormat('yyyyMMddHHmmssSSS').format(DateTime.now()));
                    cartTotal = cartTotal +
                        (cartProduct.productPrice * requiredQty);
                    cartProductMap[value.productID
                        .toString()] = cartProduct;
                  }
                  else {
                    cartProductCount = cartProductCount + 1;
                    cartItemQty = cartItemQty + requiredQty;
                    cartProduct = CartProduct(
                        barCodeSearchResultsMap[value
                            .productID]!.productName
                            .toString(),
                        barCodeSearchResultsMap[value
                            .productID]!.productID
                            .toString(),
                        barCodeSearchResultsMap[value
                            .productID]!.productBarCode
                            .toString(),
                        barCodeSearchResultsMap[value
                            .productID]!.productPrice,
                        barCodeSearchResultsMap[value
                            .productID]!.productImageURL,
                        requiredQty,
                        int.parse(DateFormat('yyyyMMddHHmmssSSS').format(
                            DateTime.now())),
                        barCodeSearchResultsMap[value.productID]!
                            .productCategory,
                        barCodeSearchResultsMap[value.productID]!.productBrand
                    );
                    cartTotal = cartTotal +
                        cartProduct.productPrice *
                            requiredQty;
                    cartProductMap[value.productID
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
                  playUpdateCartItemSound();
                  setState(() {
                    searchingBarCode = false;
                    barCodeSearchResultsMap = {};
                    barCodeSearchResults = [];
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
                  playSound();
                  setState(() {
                    searchingBarCode = false;
                    barCodeSearchResultsMap = {};
                    barCodeSearchResults = [];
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
              if (cartProductMap.containsKey(value.productID.toString())) {
                cartProduct = cartProductMap[value.productID.toString()]!;
                cartProduct.qtyInCart = cartProduct.qtyInCart + 1;
                cartProduct.timeStamp = int.parse(
                    DateFormat('yyyyMMddHHmmssSSS').format(DateTime.now()));
                cartItemQty = cartItemQty + requiredQty;
                cartTotal = cartTotal + cartProduct.productPrice * requiredQty;
                cartProductMap[value.productID.toString()] = cartProduct;
              } else {
                cartProductCount = cartProductCount + 1;
                cartItemQty = cartItemQty + requiredQty;
                cartProduct = CartProduct(
                    barCodeSearchResultsMap[value.productID]!
                        .productName
                        .toString(),
                    barCodeSearchResultsMap[value.productID]!
                        .productID
                        .toString(),
                    barCodeSearchResultsMap[value.productID]!
                        .productBarCode
                        .toString(),
                    barCodeSearchResultsMap[value.productID]!.productPrice,
                    barCodeSearchResultsMap[value.productID]!.productImageURL,
                    requiredQty,
                    int.parse(DateFormat('yyyyMMddHHmmssSSS')
                        .format(DateTime.now())),
                    barCodeSearchResultsMap[value.productID]!.productCategory,
                    barCodeSearchResultsMap[value.productID]!.productBrand
                );
                cartTotal = cartTotal + cartProduct.productPrice * requiredQty;
                cartProductMap[value.productID.toString()] = cartProduct;
              }
              cartProducts.clear();
              for (int i = 0; i < cartProductMap.length; i++) {
                cartProducts.add(cartProductMap.values.elementAt(i));
              }
              cartProducts.sort((dynamic a, dynamic b) {
                return a.timeStamp.compareTo(b.timeStamp);
              });
              playAddToCartSound();
              setState(() {
                searchingBarCode = false;
                barCodeSearchResultsMap = {};
                barCodeSearchResults = [];
                productBarCodeInput = '';
                productBarCodeTextEditingController.clear();
                FocusScope.of(context).requestFocus(
                    productBarcodeInputFocusNode);

                // highlightedListViewItemIndex = 0;
                if (cartProducts.length > 1) {
                  highlightedCartProductListViewItemIndex = 0;
                  scrollToCartProductListViewItem(highlightedCartProductListViewItemIndex);
                }

                // playSound();
                // if (kDebugMode) {
                //   print(cartProducts);
                // }
              });
            }
          });
        }
        else if (barCodeSearchResultsMap.length > 1) {
          playWarningSound();
          Navigator.of(context).push<dynamic>(
              MaterialPageRoute(builder: (BuildContext context) {
                return ShowBarCodeDuplicates();
              })).then((value) {
            if (value != null) {
              requiredQty = 1;
              CartProduct cartProduct;
              if (cartProductMap.containsKey(value.productID.toString())) {
                cartProduct = cartProductMap[value.productID.toString()]!;
                cartProduct.qtyInCart = cartProduct.qtyInCart + 1;
                cartProduct.timeStamp = int.parse(
                    DateFormat('yyyyMMddHHmmssSSS').format(DateTime.now()));
                cartItemQty = cartItemQty + requiredQty;
                cartTotal = cartTotal + cartProduct.productPrice * requiredQty;
                cartProductMap[value.productID.toString()] = cartProduct;
              } else {
                cartProductCount = cartProductCount + 1;
                cartItemQty = cartItemQty + requiredQty;
                cartProduct = CartProduct(
                  barCodeSearchResultsMap[value.productID]!
                      .productName
                      .toString(),
                  barCodeSearchResultsMap[value.productID]!
                      .productID
                      .toString(),
                  barCodeSearchResultsMap[value.productID]!
                      .productBarCode
                      .toString(),
                  barCodeSearchResultsMap[value.productID]!.productPrice,
                  barCodeSearchResultsMap[value.productID]!.productImageURL,
                  requiredQty,
                  int.parse(DateFormat('yyyyMMddHHmmssSSS')
                      .format(DateTime.now())
                  ),
                  barCodeSearchResultsMap[value.productID]!.productCategory,
                  barCodeSearchResultsMap[value.productID]!.productBrand,

                );
                cartTotal = cartTotal + cartProduct.productPrice * requiredQty;
                cartProductMap[value.productID.toString()] = cartProduct;
              }
              cartProducts.clear();
              for (int i = 0; i < cartProductMap.length; i++) {
                cartProducts.add(cartProductMap.values.elementAt(i));
              }
              cartProducts.sort((dynamic a, dynamic b) {
                return a.timeStamp.compareTo(b.timeStamp);
              });
              playAddToCartSound();
              setState(() {
                searchingBarCode = false;
                barCodeSearchResultsMap = {};
                barCodeSearchResults = [];
                productBarCodeInput = '';
                productBarCodeTextEditingController.clear();
                FocusScope.of(context).requestFocus(
                    productBarcodeInputFocusNode);

                // highlightedListViewItemIndex = 0;
                if (cartProducts.length > 1) {
                  highlightedCartProductListViewItemIndex = 0;
                  scrollToCartProductListViewItem(highlightedCartProductListViewItemIndex);
                }

                // playSound();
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
        playWarningSound();
        // requestNumberMessage = 'PRICE';
        requestNumberMessage = 'PRICE';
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
              playUpdateCartItemSound();
              setState(() {
                searchingBarCode = false;
                barCodeSearchResultsMap = {};
                barCodeSearchResults = [];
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
              // playRemoveFromCartSound();
              playUpdateCartItemSound();
              FocusScope.of(context).requestFocus(
                  productBarcodeInputFocusNode);
            }
          }
          else {
            // playRemoveFromCartSound();
            playUpdateCartItemSound();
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
      playWarningSound();
      requestNumberMessage = 'PRICE';
      Navigator.of(context).push<dynamic>(
          MaterialPageRoute(
              builder: (BuildContext context) {
                return RequestNumber();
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
            playUpdateCartItemSound();
            setState(() {
              searchingBarCode = false;
              barCodeSearchResultsMap = {};
              barCodeSearchResults = [];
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
            // playRemoveFromCartSound();
            playUpdateCartItemSound();
            FocusScope.of(context).requestFocus(productBarcodeInputFocusNode);
            if (cartProducts.length > 1) {
              highlightedCartProductListViewItemIndex = 0;
              scrollToCartProductListViewItem(highlightedCartProductListViewItemIndex);
            }
          }
        }
        else
        {
          // playRemoveFromCartSound();
          playUpdateCartItemSound();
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
        .ref('stores/' + storeId.toUpperCase() +  '/stockPosition/' + cartProduct.productID.toString())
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
          .ref('stores/' + storeId.toUpperCase() + '/stockPosition/' + cartProduct.productID.toString())
          .update(
          {
            'productBarCode': cartProduct.productBarCode,
            'productSKU': cartProduct.productID,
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
    //     .ref('stores/' + storeId.toUpperCase() + '/products/' + _cartProduct.productID.toString())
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
          'productCode': _cartProduct.productID,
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
        .child(storeId)
        .child('singleProductStockOutwardByDateAsYYYYMMDD')
        .child(stockOutwardDate)
        .child(posId+'_' + _cartProduct.timeStamp.toString())
        .set(
        {
          'productBarCode': _cartProduct.productBarCode,
          'productCode': _cartProduct.productID,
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

  saveCartToFirebase(List<CartProduct> _cartProducts) {
    playSaveToCartSound();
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
            'productCode': _cartProduct.productID,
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

  saveCartToCreditInvoiceList(List<CartProduct> _cartProducts) {
    playSaveToCartSound();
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
            'productCode': _cartProduct.productID,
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

  subscribeForLiveStream()
  {
    setState(() {
      productSnapshotListAvailable = false;
      productSnapshotListLoading = true;
    });


    DatabaseReference ref = FirebaseDatabase.instance.ref(
        'stores/KIRANAWALA_STORE_11/products');

// Get the Stream
    Stream<DatabaseEvent> stream = ref.onValue;

// Subscribe to the stream!
    stream.listen((DatabaseEvent databaseEvent) {
      // print('Event Type: ${databaseEvent.type}'); // DatabaseEventType.value;
      // print('Snapshot: ${databaseEvent.snapshot}'); // DataSnapshot
      // print(databaseEvent);
      if (databaseEvent != null && databaseEvent.snapshot.value != null) {
        // print(databaseEvent.snapshot.value);
        productSnapshotMap = databaseEvent.snapshot.value as Map;
        // print('productSnapshotMap:length:' +
        //     productSnapshotMap.length.toString());

        productSnapshotList = [];
        productBarCodeToProductBasicDetailsMap = {};
        productCodeToProductBasicDetailsMap = {};
        productSnapshotMap.forEach((key, value) {
          if(value['title'] != null && value['imageurl'] != null) {
            if (value['productcode'] != null) {
              // print(value);
              productSnapshotList.add(value);
              productCodeToProductBasicDetailsMap[int.parse(
                  value['productcode'].toString())] =
                  ProductBasicDetails(
                      value['title'],
                      value['price'],
                      value['productcode'],
                      value['barcode'],
                      value['imageurl'],
                      value['category'],
                      value['brand'],
                      'N/A',
                      'N/A',
                      'N/A');

              productBarCodeToProductBasicDetailsMap[value['barcode']
                  .toString()] =
                  ProductBasicDetails(
                      value['title'],
                      value['price'],
                      value['productcode'],
                      value['barcode'],
                      value['imageurl'],
                      value['category'],
                      value['brand'],
                      'N/A',
                      'N/A',
                      'N/A');

              productBasicDetailsList.add(
                  ProductBasicDetails(
                      value['title'],
                      value['price'],
                      value['productcode'],
                      value['barcode'],
                      value['imageurl'],
                      value['category'],
                      value['brand'],
                      'N/A',
                      'N/A',
                      'N/A'));
            }
            else
            {
              print('productcode is iffy!!. please check');
              print(key);
              print(value);
            }
           }
          else
          {
            print('Something wrong with Product Details JSON!!');
            print(key);
            print(value);
            setState(() {
              FocusScope.of(context).requestFocus(productBarcodeInputFocusNode);
            });
          }
        });
        FocusScope.of(context).requestFocus(productBarcodeInputFocusNode);
        setState(() {
          productSnapshotListAvailable = true;
          productSnapshotListLoading = false;
          FocusScope.of(context).requestFocus(productBarcodeInputFocusNode);
        });
      }
      else {
        FocusScope.of(context).requestFocus(productBarcodeInputFocusNode);
        setState(() {
          productSnapshotListAvailable = true;
          productSnapshotListLoading = false;
          FocusScope.of(context).requestFocus(productBarcodeInputFocusNode);
        });
      }
    });
  }

  @override
  void initState() {
    WidgetsFlutterBinding.ensureInitialized();
    super.initState();

    subscribeForLiveStream();

    cartsOnHold = 0;
    cart1OnHold = false;
    cart2OnHold = false;
    cart3OnHold = false;
    cart4OnHold = false;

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
      return FocusScope(
        autofocus: true,
        child:
        Focus(
          autofocus: true,
          canRequestFocus: true,
                    onKey: (data, event) {
            print(data);
            print(event);
            print('BarCode Input Node:' + productBarcodeInputFocusNode.hasFocus.toString());
            print('Cart Products List Node:' + cartProductListFocusNode.hasFocus.toString());
            print('SearchingBarCode Flag:' + searchingBarCode.toString());
              if (event.isKeyPressed(LogicalKeyboardKey.f1)) {

                // _refreshIndicatorKey.currentState!.show();
                print('FocusScope -> Focus ->F1:Handled');
                print('Showing Carts on Hold');
                print(cartsOnHoldList);
                print(cartsOnHoldList);

                if (cartProducts.isEmpty) {
                  if (cartsOnHoldList.isNotEmpty) {
                    Navigator.of(context).push<dynamic>(
                        MaterialPageRoute(builder: (BuildContext context) {
                          return ShowCartsOnHold();
                        }
                        )).then((result) {
                      // print('Selected Cart Details:');
                      // print('Selected Cart Details: Cart Total:' +
                      //     cartTotal.toString());
                      // print('Selected Cart Details: Cart Item Qty:' +
                      //     cartItemQty.toString());
                      // print('Selected Cart Details: Cart Product Count:' +
                      //     cartProductCount.toString());
                      // print('Selected Cart Details: Cart Products:');
                      // print(cartProducts);
                      setState(() {});
                    });
                  }
                }

                return KeyEventResult.handled;
              }
              if (event.isKeyPressed(LogicalKeyboardKey.f2)) {
                // _refreshIndicatorKey.currentState!.show();
                // print('FocusScope -> Focus ->F2:Handled');
                if (searchingBarCode == false) {
                  if (cartProducts.isNotEmpty) {
                    // print('Putting Cart on Hold.');
                    // print('No. Of Carts on Hold:' + cartsOnHold.toString());

                    if (cartsOnHoldList.length == 4) {
                      print('Cannot hold more than 4 Carts at a time!!');
                    }
                    else {
                      List<dynamic> _cartProducts = [];
                      cartProducts.forEach((element) {
                        _cartProducts.add(
                            {
                              'productName': element.productName,
                              'productCode': element.productID,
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
                  }
                }
                else {
                  print('Retrieving BarCode Details. Please Wait!!');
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
                if (cartProducts.length > 0) {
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
                                skuToUpdate = productSearchResult.productID;
                                return ShowModalBottomSheet();
                              });
                        });
                    future.then((dynamic value) {
                      print('Clear Cart Modal Bottom Sheet Returned:' +
                          value.toString());
                      bool clearCartEnabled = value;
                      if (clearCartEnabled) {
                        print('Clearing Cart');
                        playRemoveFromCartSound();
                        clearCart();
                      }
                      setState(() {
                        processingCartUpdate = false;
                        processingCart = false;
                      });
                    }
                    );
                  }
                }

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
                  //         'productCode': _cartProduct.productID,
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
                        playWarningSound();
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
                                    playSaveToCartSound();

                                    saveCartToFirebase(cartProducts);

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
                        saveCartToFirebase(cartProducts);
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
            if(event.isKeyPressed(LogicalKeyboardKey.f11)){
              print('PointOfSale -> F11 Captured');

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
                if (!productSnapshotListLoading &&
                    productSnapshotListAvailable) {
                  // print('Navigating to Text Search Page.');
                  Navigator.of(context).push<dynamic>(
                      MaterialPageRoute(builder: (BuildContext context) {
                        return TextBasedProductLookup();
                      })).then((POSTextBasedProductLookupReturnedValue) {
                    if (POSTextBasedProductLookupReturnedValue != null) {
                      ProductBasicDetails textBasedProductLookupResult = POSTextBasedProductLookupReturnedValue;
                      // print(textBasedProductLookupResult);
                      if (textBasedProductLookupResult.productCategory ==
                          'NON-LEAFY VEG' ||
                          textBasedProductLookupResult.productCategory ==
                              'LOOSE GROCERY' ||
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

                        playWarningSound();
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
                                textBasedProductLookupResult.productID
                                    .toString())) {
                              cartProduct =
                              cartProductMap[textBasedProductLookupResult
                                  .productID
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
                                  .productID
                                  .toString()] = cartProduct;
                            }
                            else {
                              cartProductCount = cartProductCount + 1;
                              cartItemQty = cartItemQty + requiredQty;
                              cartProduct = CartProduct(
                                  textBasedProductLookupResult.productName
                                      .toString(),
                                  textBasedProductLookupResult.productID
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
                                  .productID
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
                            playSound();
                            setState(() {
                              searchingBarCode = false;
                              barCodeSearchResultsMap = {};
                              barCodeSearchResults = [];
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
                            textBasedProductLookupResult.productID
                                .toString())) {
                          cartProduct =
                          cartProductMap[textBasedProductLookupResult
                              .productID.toString()]!;
                          cartProduct.qtyInCart = cartProduct.qtyInCart + 1;
                          cartProduct.timeStamp = int.parse(
                              DateFormat('yyyyMMddHHmmssSSS').format(DateTime
                                  .now()));
                          cartItemQty = cartItemQty + requiredQty;
                          cartTotal = cartTotal +
                              cartProduct.productPrice * requiredQty;
                          cartProductMap[textBasedProductLookupResult
                              .productID.toString()] = cartProduct;
                        } else {
                          cartProductCount = cartProductCount + 1;
                          cartItemQty = cartItemQty + requiredQty;
                          cartProduct = CartProduct(
                              textBasedProductLookupResult.productName
                                  .toString(),
                              textBasedProductLookupResult.productID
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
                              .productID.toString()] = cartProduct;
                        }
                        cartProducts.clear();
                        for (int i = 0; i < cartProductMap.length; i++) {
                          cartProducts.add(
                              cartProductMap.values.elementAt(i));
                        }
                        cartProducts.sort((dynamic a, dynamic b) {
                          return a.timeStamp.compareTo(b.timeStamp);
                        });
                        playSound();
                        setState(() {
                          searchingBarCode = false;
                          barCodeSearchResultsMap = {};
                          barCodeSearchResults = [];
                          productBarCodeInput = '';
                          productBarCodeTextEditingController.clear();
                          FocusScope.of(context).requestFocus(
                              productBarcodeInputFocusNode);

                          // highlightedListViewItemIndex = 0;
                          if (cartProducts.length > 1) {
                            highlightedCartProductListViewItemIndex = 0;
                            scrollToCartProductListViewItem(highlightedCartProductListViewItemIndex);
                          }

                          // playSound();
                          // if (kDebugMode) {
                          //   print(cartProducts);
                          // }
                        });
                      }
                    }
                    else {
                      setState(() {
                        searchingBarCode = false;
                        barCodeSearchResultsMap = {};
                        barCodeSearchResults = [];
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
                else {
                  // if(kDebugMode)
                  //   {
                  //     print(
                  //         'Either raw data is being downloaded or something went wrong. Please wait.');
                  //   }
                  return KeyEventResult.handled;
                }
                // print('FocusScope -> Focus ->Tab:Handled');
                // _refreshIndicatorKey.currentState!.show();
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
                  productBarCodeTextEditingController.text = '';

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
              if (event.isKeyPressed(LogicalKeyboardKey.enter) ||
                  event.isKeyPressed(LogicalKeyboardKey.numpadEnter)) {
                print('ENTER -> processingCart ->' + processingCart.toString());
                print('ENTER -> processingCartUpdate ->' + processingCartUpdate.toString());
                if(!processingCart && !processingCartUpdate)
                  {
                    if (cartProductListFocusNode.hasFocus) {
                      // print(
                      //     'FocusScope:_scrollablePositionedListFocusNode.hasFocus:' +
                      //         _scrollablePositionedListFocusNode.hasFocus
                      //             .toString());
                      // print('Highlighted Item Index:' +
                      //     highlightedListViewItemIndex.toString());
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

                      playWarningSound();
                      Navigator.of(context).push<dynamic>(
                          MaterialPageRoute(
                              builder: (BuildContext context) {
                                return POSRequestQty();
                              })).then((returnedQty) {
                        // print('Revised Qty:' + returnedQty.toString());
                        if (returnedQty != null) {
                          if (double.parse(returnedQty.toString()) > 0) {
                            double revisedQty = double.parse(
                                returnedQty.toString());
                            // print('Updating Product Details with Revised Qty');
                            cartItemQty =
                                cartItemQty - _cartProduct.qtyInCart +
                                    revisedQty;
                            cartTotal = cartTotal -
                                (_cartProduct.productPrice *
                                    _cartProduct.qtyInCart) +
                                (_cartProduct.productPrice * revisedQty);
                            _cartProduct.qtyInCart = revisedQty;
                            _cartProduct.timeStamp = int.parse(
                                DateFormat('yyyyMMddHHmmssSSS').format(
                                    DateTime.now()));

                            cartProductMap[_cartProduct.productID
                                .toString()] = _cartProduct;
                            playUpdateCartItemSound();
                          }
                          else if (double.parse(returnedQty.toString()) == 0) {
                            cartProductCount = cartProductCount - 1;
                            cartItemQty = cartItemQty - _cartProduct.qtyInCart;
                            cartTotal = cartTotal -
                                (_cartProduct.productPrice *
                                    _cartProduct.qtyInCart);
                            cartProductMap.remove(
                                _cartProduct.productID.toString());
                            // playRemoveFromCartSound();
                            playUpdateCartItemSound();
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

                        setState(() {
                          searchingBarCode = false;
                          barCodeSearchResultsMap = {};
                          barCodeSearchResults = [];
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
                  }
                // print('FocusScope -> Focus ->Enter:Handled');

                return KeyEventResult.handled;
              }

            return KeyEventResult.ignored;
          },
          child:
          WillPopScope(
            onWillPop: () async {
              return false;
            },
            child: Scaffold(
              appBar: AppBar(
                automaticallyImplyLeading: false,
                centerTitle: true,
                title: Container(
                  margin: const EdgeInsets.all(2.0),
                  child: Text(
                    'KIRANAWALA - POS',
                    style: const TextStyle(
                      fontFamily: 'Montserrat',
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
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
                      height: appBar.preferredSize.height * 1,
                      width: MediaQuery.of(context).size.width,
                      child: Container(
                          child: Row(children: [
                            SizedBox(
                              width: MediaQuery.of(context).size.width * 0.2,
                              height: appBar.preferredSize.height,
                              child:
                              FittedBox(
                                child: Text(cartProductCount.toStringAsFixed(0),
                                  style: const TextStyle(
                                    fontFamily: 'Montserrat',
                                    color: Colors.red,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 24.0,
                                    backgroundColor: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(
                              width: MediaQuery.of(context).size.width * 0.2,
                              height: appBar.preferredSize.height,
                              child:
                              FittedBox(
                                child: Text(cartItemQty.toStringAsFixed(2),
                                  style: const TextStyle(
                                    fontFamily: 'Montserrat',
                                    color: Colors.red,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 24.0,
                                    backgroundColor: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(
                              width: MediaQuery.of(context).size.width * 0.3,
                              height: appBar.preferredSize.height,
                              child:FittedBox(
                                child:
                              Text('\u20B9'  + cartTotal.toStringAsFixed(0) + '/-',
                                style: const TextStyle(
                                  fontFamily: 'Montserrat',
                                  color: Colors.red,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 24.0,
                                  backgroundColor: Colors.white,
                                ),
                              ),
                              ),
                            ),
                            SizedBox(
                              width: MediaQuery.of(context).size.width * 0.1,
                              height: appBar.preferredSize.height,
                              child:FittedBox(
                                child:
                                IconButton(
                                    style: ButtonStyle(
                                        backgroundColor: MaterialStatePropertyAll(Colors.white)
                                    ),
                                icon:Icon(Icons.shopping_cart),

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
                                          //         'productCode': _cartProduct.productID,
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
                                                playWarningSound();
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
                                                      playSaveToCartSound();

                                                      saveCartToFirebase(cartProducts);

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
                                                saveCartToFirebase(cartProducts);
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
                                          });
                                        }
                                        // print('FocusScope -> Focus ->F6:Handled');
                                      }
                                ),
                              ),
                            ),
                            SizedBox(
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
                                      Navigator.of(context).push<dynamic>(
                                          MaterialPageRoute(
                                              builder: (BuildContext context) {
                                                return ShowStockOutwardInvoicesPOS();
                                              }));
                                    }
                            ),
                              )
                            ),
                            SizedBox(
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
                  },
                                ),
                              ),
                            ),
                          ])),
                    ),
                    if(kIsWeb)
                        SizedBox(
                            width: MediaQuery
                                .of(context)
                                .size
                                .width,
                            height: appBar.preferredSize.height * 1,
                            child: RawKeyboardListener(
                                onKey: (key) {},
                                focusNode: posBarCodeTextFormFieldFocusNode,
                                autofocus: true,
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
                                    autofocus: true,
                                    textAlign: TextAlign.center,
                                    cursorColor: Colors.black,
                                    cursorWidth: 8.0,
                                    decoration: InputDecoration(
                                        hintStyle: TextStyle(
                                            fontFamily: 'Montserrat',
                                            fontSize: 30.0,
                                            fontWeight: FontWeight.bold)),
                                    onChanged: (value) {},
                                    onFieldSubmitted: (value) {
                                      if (value != null && value
                                          .toString()
                                          .length > 0) {
                                        productBarCodeInput = value.toString();
                                        productBarCodeTextEditingController
                                            .text = '';
                                        getProductDetailsFromCache();
                                      }
                                      else {
                                        // print(
                                        //     'Entered Barcode is either null,empty or invalid. Please check');
                                        {
                                          if (cartProductListFocusNode
                                              .hasFocus) {
                                            // print('Product List Node has Focus');
                                          }
                                          else {
                                            requestNumberMessage = 'PRICE';
                                            playWarningSound();
                                            Navigator.of(context).push<dynamic>(
                                                MaterialPageRoute(
                                                    builder: (
                                                        BuildContext context) {
                                                      return RequestNameNumber();
                                                    })).then((inputPrice) {
                                              print('Returned Price:' +
                                                  noBarCodePOSProductPrice.toString());
                                              if (noBarCodePOSProductPrice != null) {
                                                if (double.parse(
                                                    noBarCodePOSProductPrice.toString()) >
                                                    0) {
                                                  String timeStamp = DateFormat(
                                                      'yyyymmddHHmmssSSS')
                                                      .format(
                                                      DateTime.now().add(
                                                          const Duration(
                                                              days: 0)));

                                                  String noBarCodePOSProductCode = timeStamp;
                                                  String noBarCodePOSProductBarCode = timeStamp;
                                                  // String noBarCodePOSProductName = noBarCodePOSProductName;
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
                                                  playUpdateCartItemSound();
                                                  setState(() {
                                                    searchingBarCode = false;
                                                    barCodeSearchResultsMap =
                                                    {};
                                                    barCodeSearchResults = [];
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
                                                  // playRemoveFromCartSound();
                                                  playUpdateCartItemSound();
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
                                                playUpdateCartItemSound();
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
                                      }
                                    }
                                ))),
                    SizedBox(
                      height: (MediaQuery.of(context).size.height - (appBar.preferredSize.height * 3)),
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

                                    playWarningSound();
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

                                          cartProductMap[_cartProduct.productID
                                              .toString()] = _cartProduct;
                                          playUpdateCartItemSound();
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
                                              _cartProduct.productID.toString());
                                          // playRemoveFromCartSound();
                                          playUpdateCartItemSound();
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

                                      setState(() {
                                        searchingBarCode = false;
                                        barCodeSearchResultsMap = {};
                                        barCodeSearchResults = [];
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
                                onDoubleTap: (){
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

                                    playWarningSound();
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

                                          cartProductMap[_cartProduct.productID
                                              .toString()] = _cartProduct;
                                          playUpdateCartItemSound();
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
                                              _cartProduct.productID.toString());
                                          // playRemoveFromCartSound();
                                          playUpdateCartItemSound();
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

                                      setState(() {
                                        searchingBarCode = false;
                                        barCodeSearchResultsMap = {};
                                        barCodeSearchResults = [];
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
                                            child: Padding(
                                              padding: const EdgeInsets.all(8.0),
                                              child: Container(
                                                //margin: new EdgeInsets.only(left: 46.0),
                                                decoration: BoxDecoration(
                                                  shape: BoxShape.rectangle,
                                                  borderRadius:
                                                  BorderRadius.circular(8.0),
                                                  image: DecorationImage(
                                                    image: NetworkImage(cartProducts[
                                                    cartProducts.length -
                                                        index -
                                                        1]
                                                        .productImageURL),
                                                    fit: BoxFit.contain,
                                                  ),
                                                ),
                                              ),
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
                                                        fontSize: 16.0,
                                                        fontWeight: FontWeight.bold,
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
                                                        flex: 2,
                                                        child: Padding(
                                                          padding:
                                                          const EdgeInsets.all(2.0),
                                                          child: Container(
                                                            decoration: BoxDecoration(
                                                                shape: BoxShape.rectangle,
                                                                borderRadius:
                                                                BorderRadius.circular(
                                                                    4.0),
                                                                border: Border.all(
                                                                    color: Colors.black),
                                                                color: Colors.white),
                                                            child: Center(
                                                              child: FittedBox(
                                                                fit: BoxFit.contain,
                                                                child: Text(
                                                                  "\u20B9${cartProducts[cartProducts.length - index - 1].productPrice}/-",
                                                                  style: const TextStyle(
                                                                    fontFamily:
                                                                    'Montserrat',
                                                                    color: Colors.black,
                                                                    fontWeight:
                                                                    FontWeight.bold,
                                                                    fontSize: 36.0,
                                                                  ),
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                      ),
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
                   ]))  ;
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
                        Navigator.of(context).push<dynamic>(
                            MaterialPageRoute<dynamic>(builder: (
                                BuildContext context) {
                              return const BarCodeScanner();
                            })).then((dynamic value) {
                          if (kDebugMode) {
                            print('Value Returned By Scanner:');
                            print(value);
                            print('Bar Code From Scanner:' + value);
                          }

                          productBarCodeInput = value
                              .toString()
                              .trim().toLowerCase();
                          print('Fetching details for Bar Code:' +
                              productBarCodeInput);
                          getProductDetailsFromCache();
                        });
                      }
                      break;
                    case 1:
                      if(!kIsWeb) {
                        getBarCode();
                      }
                      break;
                    case 2:
                      if(!kIsWeb) {
                        if (!productSnapshotListLoading &&
                            productSnapshotListAvailable) {
                          // print('Navigating to Text Search Page.');
                          Navigator.of(context).push<dynamic>(
                              MaterialPageRoute(
                                  builder: (BuildContext context) {
                                    return TextBasedProductLookup();
                                  })).then((
                              POSTextBasedProductLookupReturnedValue) {
                            if (POSTextBasedProductLookupReturnedValue !=
                                null) {
                              ProductBasicDetails textBasedProductLookupResult = POSTextBasedProductLookupReturnedValue;
                              // print(textBasedProductLookupResult);
                              if (textBasedProductLookupResult
                                  .productCategory ==
                                  'NON-LEAFY VEG' ||
                                  textBasedProductLookupResult
                                      .productCategory ==
                                      'LOOSE GROCERY' ||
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

                                playWarningSound();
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
                                        textBasedProductLookupResult.productID
                                            .toString())) {
                                      cartProduct =
                                      cartProductMap[textBasedProductLookupResult
                                          .productID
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
                                          .productID
                                          .toString()] = cartProduct;
                                    }
                                    else {
                                      cartProductCount = cartProductCount + 1;
                                      cartItemQty = cartItemQty + requiredQty;
                                      cartProduct = CartProduct(
                                          textBasedProductLookupResult
                                              .productName
                                              .toString(),
                                          textBasedProductLookupResult.productID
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
                                          .productID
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
                                    playSound();
                                    setState(() {
                                      searchingBarCode = false;
                                      barCodeSearchResultsMap = {};
                                      barCodeSearchResults = [];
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
                                    textBasedProductLookupResult.productID
                                        .toString())) {
                                  cartProduct =
                                  cartProductMap[textBasedProductLookupResult
                                      .productID.toString()]!;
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
                                      .productID.toString()] = cartProduct;
                                } else {
                                  cartProductCount = cartProductCount + 1;
                                  cartItemQty = cartItemQty + requiredQty;
                                  cartProduct = CartProduct(
                                      textBasedProductLookupResult.productName
                                          .toString(),
                                      textBasedProductLookupResult.productID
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
                                      .productID.toString()] = cartProduct;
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
                                playSound();
                                setState(() {
                                  searchingBarCode = false;
                                  barCodeSearchResultsMap = {};
                                  barCodeSearchResults = [];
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

                                  // playSound();
                                  // if (kDebugMode) {
                                  //   print(cartProducts);
                                  // }
                                });
                              }
                            }
                            else {
                              setState(() {
                                searchingBarCode = false;
                                barCodeSearchResultsMap = {};
                                barCodeSearchResults = [];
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
                      }
                      break;
                    case 3:
                    if(!kIsWeb)
                  {
                  if (kDebugMode) {
                  print('Product Not Found!!');
                  }
                  playWarningSound();
                  // requestNumberMessage = 'PRICE';
                  requestNumberMessage = 'PRICE';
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
                  playUpdateCartItemSound();
                  setState(() {
                  searchingBarCode = false;
                  barCodeSearchResultsMap = {};
                  barCodeSearchResults = [];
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
                  // playRemoveFromCartSound();
                  playUpdateCartItemSound();
                  FocusScope.of(context).requestFocus(
                  productBarcodeInputFocusNode);
                  }
                  }
                  else {
                  // playRemoveFromCartSound();
                  playUpdateCartItemSound();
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
    }
  }
