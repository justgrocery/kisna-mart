import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:just_audio/just_audio.dart';
import 'package:ansimart/home-page-list-view-search.dart';
import 'package:ansimart/inventory-cleaner.dart';
import 'package:ansimart/inventory-manager.dart';
import 'package:ansimart/online-store-home.dart';
import 'package:ansimart/point-of-sale/barcode-scanner.dart';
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
import 'package:ansimart/show-customers.dart';
import 'package:ansimart/show-payment-modes-2.dart';
import 'package:ansimart/show-stock-inward-invoices.dart';
import 'package:ansimart/show-stock-outward-invoices-pos.dart';
import 'package:ansimart/show-stock-outward-invoices-live.dart';
import 'package:ansimart/show-stock-outward-products-invoices-standalone.dart';
import 'package:ansimart/stock-outward-between-dates.dart';
import 'package:ansimart/store-selection.dart';
import 'package:ansimart/text-based-product-lookup.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:intl/intl.dart';
import 'package:validators/validators.dart';
import 'package:ansimart/add-grn-step-1.dart';
import 'add-product-request-barcode.dart';
import 'algolia-product-name-lookup-standalone.dart';
import 'confirm-cart-delete.dart';
import 'dart:io' show Platform;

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

// class CartProduct {
//   String productName;
//   String productSKU;
//   String productBarCode;
//   num productPrice;
//   String productImageURL;
//   num qtyInCart;
//   int timeStamp;
//   String productCategory;
//   String productBrand;
//
//   CartProduct(this.productName, this.productSKU, this.productBarCode,
//       this.productPrice, this.productImageURL, this.qtyInCart,this.timeStamp,this.productCategory, this.productBrand);
// }

// List<CartProduct> cartProducts = <CartProduct>[];
// Map<String, CartProduct> cartProductMap = <String, CartProduct>{};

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

bool clearCartEnabled = false;
bool processingCartUpdate = false;
bool retrievingCustomerInvoices = false;
// int cartProductCount = 0;
// double cartItemQty = 0;
int skuToUpdate = 0;
String productBarCodeInput = '';

class OnlineStoreShowCart extends StatefulWidget {
  final String title = "KIRANAWALA";

  const OnlineStoreShowCart({super.key});

  @override
  OnlineStoreShowCartState createState() =>
      OnlineStoreShowCartState();
}

class OnlineStoreShowCartState extends State<OnlineStoreShowCart> {
  OnlineStoreShowCartState() : super();

  final GlobalKey<ScaffoldState> onlineStoreShowCartStateKey = GlobalKey();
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

  @override
  void initState() {
    WidgetsFlutterBinding.ensureInitialized();
    super.initState();
    productSnapshotListLoading = true;
    productSnapshotListAvailable = true;
    print(cartProducts);
    print(cartProducts.length);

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
    await player.setAsset('assets/sounds/button-14.mp3');
    player.play();
  }

  playAddToCartSound() async {
    if(kDebugMode)
      {
        print('Add To Cart Notification');
      }
    final player = AudioPlayer();
    await player.setAsset('assets/sounds/button-14.mp3');
    player.play();
  }

  playUpdateCartItemSound() async {
    if(kDebugMode)
    {
      print('Add To Cart Notification Sound');
    }
    final player = AudioPlayer();
    await player.setAsset('assets/sounds/button-10.mp3');
    player.play();
  }

  playSaveToCartSound() async {
    if(kDebugMode)
    {
      print('Save To Cart Notification Sound');
    }
    final player = AudioPlayer();
    await player.setAsset('assets/sounds/button-8.mp3');
    player.play();
  }

  playRemoveFromCartSound() async {
    if(kDebugMode)
    {
      print('Remove From Cart Notification Sound');
    }
    final player = AudioPlayer();
    await player.setAsset('assets/sounds/button-4.mp3');
    player.play();
  }


  playWarningSound() async {
    if(kDebugMode)
    {
      print('Warning Notification Sound');
    }
    final player = AudioPlayer();
    await player.setAsset('assets/sounds/beep-02.mp3');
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
          'YOUR CART',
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
      return FocusScope(
        autofocus: true,
        child:
        Focus(
          autofocus: true,
          canRequestFocus: true,
                    onKey: (data, event) {
              if (event.isKeyPressed(LogicalKeyboardKey.f1)) {
                return KeyEventResult.handled;
              }
              if (event.isKeyPressed(LogicalKeyboardKey.f2)) {
                return KeyEventResult.handled;
              }
              if (event.isKeyPressed(LogicalKeyboardKey.f3)) {
                return KeyEventResult.handled;
              }
              if (event.isKeyPressed(LogicalKeyboardKey.f4)) {
                return KeyEventResult.handled;
              }
              if (event.isKeyPressed(LogicalKeyboardKey.f5)) {
                return KeyEventResult.handled;
              }
              if(event.isKeyPressed(LogicalKeyboardKey.numpad3))
                {
                  return KeyEventResult.ignored;
                }
              if (event.isKeyPressed(LogicalKeyboardKey.f6)) {
                return KeyEventResult.handled;
              }
              if (event.isKeyPressed(LogicalKeyboardKey.f7)) {
                return KeyEventResult.handled;
              }
              if (event.isKeyPressed(LogicalKeyboardKey.f8)) {
                return KeyEventResult.handled;
              }
              if (event.isKeyPressed(LogicalKeyboardKey.f9)) {
                return KeyEventResult.handled;
              }
              if (event.isKeyPressed(LogicalKeyboardKey.f10)) {
                return KeyEventResult.handled;
              }
              if(event.isKeyPressed(LogicalKeyboardKey.f11)) {
                return KeyEventResult.handled;
              }
              if (event.isKeyPressed(LogicalKeyboardKey.f12)) {
                return KeyEventResult.handled;
              }
              if (event.isKeyPressed(LogicalKeyboardKey.arrowDown)) {
                return KeyEventResult.handled;
              }
              if (event.isKeyPressed(LogicalKeyboardKey.arrowUp)) {
                return KeyEventResult.handled;
              }
              if (event.isKeyPressed(LogicalKeyboardKey.tab)) {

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
              key: onlineStoreShowCartStateKey,
              appBar: AppBar(
                automaticallyImplyLeading: false,
                centerTitle: true,
                title:SizedBox(
                  height: appBar.preferredSize.height * 1,
                  width: MediaQuery.of(context).size.width,
                  child: Center(
                    child: Container(
                        child: Text('YOUR CART')
                        ),
                  ),
                ),
                actions: [
                  IconButton(
                      onPressed: (){
                        print('Clearing Cart');
                        cartProductMap.clear();
                        cartProducts.clear();
                        cartProductCount = 0;
                        cartItemQty = 0;
                        cartTotal = 0;
                        setState(() {

                        });
                      },
                      icon: Icon(Icons.delete_forever_rounded)),
                  IconButton(
                    onPressed: (){
                      Navigator.of(context).pop();
                      Navigator.of(context).push<dynamic>(
                        MaterialPageRoute(builder: (BuildContext context){
                          return OnlineStoreHome();
                        })
                      );
                    },
                    icon: Icon(Icons.home))
                ],
              ),
              body:
              Builder(
                builder: (context) {
                  return
                  (cartProductCount > 0)?
                 SingleChildScrollView(
                       child:
                     Column(
                       children: [
                      SizedBox(
                      height: appBar.preferredSize.height * 1,
                      width: MediaQuery.of(context).size.width,
                      child: Container(

                          child: Row(
                            children:[
                              Expanded(
                            flex:4,
                            child: Container(
                              margin: const EdgeInsets.all(2.0),
                              height: appBar.preferredSize.height * 1,
                              width: double.infinity,
                              decoration: BoxDecoration(
                                  color: Colors.lightGreen,
                                  // color:(_scrollablePositionedListFocusNode.hasFocus && highlightedListViewItemIndex == index) ? Colors.blue:Colors.white,
                                  borderRadius:
                                  const BorderRadius.all(Radius.circular(5.0)),
                                  border: Border.all(color: Colors.blueGrey)),
                              child: FittedBox(
                                child: Text('PRODUCT COUNT',
                                  style: const TextStyle(
                                    fontFamily: 'Montserrat',
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16.0,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          Expanded(
                          flex:2,
                          child: Container(
                          margin: const EdgeInsets.all(2.0),
                          decoration: BoxDecoration(
                              color: Colors.lightGreen,
                              // color:(_scrollablePositionedListFocusNode.hasFocus && highlightedListViewItemIndex == index) ? Colors.blue:Colors.white,
                              borderRadius:
                              const BorderRadius.all(Radius.circular(5.0)),
                              border: Border.all(color: Colors.blueGrey)),
                          child: FittedBox(
                            child: Text(cartProductCount.toStringAsFixed(0),
                              style: const TextStyle(
                                fontFamily: 'Montserrat',
                                color: Colors.black,
                                fontWeight: FontWeight.bold,
                                fontSize: 16.0,
                              ),
                            ),
                          ),
                          ),
                            ),
                            ]
                          )),
                    ),
                         SizedBox(
                           height: appBar.preferredSize.height * 1,
                           width: MediaQuery.of(context).size.width,
                           child: Container(

                               child: Row(
                                   children:[
                                     Expanded(
                                       flex:4,
                                       child: Container(
                                         margin: const EdgeInsets.all(2.0),
                                         height: appBar.preferredSize.height * 1,
                                         width: double.infinity,
                                         decoration: BoxDecoration(
                                             color: Colors.lightGreen,
                                             // color:(_scrollablePositionedListFocusNode.hasFocus && highlightedListViewItemIndex == index) ? Colors.blue:Colors.white,
                                             borderRadius:
                                             const BorderRadius.all(Radius.circular(5.0)),
                                             border: Border.all(color: Colors.blueGrey)),
                                         child: FittedBox(
                                           child: Text('ITEM COUNT',
                                             style: const TextStyle(
                                               fontFamily: 'Montserrat',
                                               color: Colors.black,
                                               fontWeight: FontWeight.bold,
                                               fontSize: 16.0,
                                             ),
                                           ),
                                         ),
                                       ),
                                     ),
                                     Expanded(
                                       flex:2,
                                       child: Container(
                                         margin: const EdgeInsets.all(2.0),
                                         decoration: BoxDecoration(
                                             color: Colors.lightGreen,
                                             // color:(_scrollablePositionedListFocusNode.hasFocus && highlightedListViewItemIndex == index) ? Colors.blue:Colors.white,
                                             borderRadius:
                                             const BorderRadius.all(Radius.circular(5.0)),
                                             border: Border.all(color: Colors.blueGrey)),
                                         child: FittedBox(
                                           child: Text(cartItemQty.toStringAsFixed(0),
                                             style: const TextStyle(
                                               fontFamily: 'Montserrat',
                                               color: Colors.black,
                                               fontWeight: FontWeight.bold,
                                               fontSize: 16.0,
                                             ),
                                           ),
                                         ),
                                       ),
                                     ),
                                   ]
                               )),
                         ),
                         SizedBox(
                           height: appBar.preferredSize.height * 1,
                           width: MediaQuery.of(context).size.width,
                           child: Container(

                               child: Row(
                                   children:[
                                     Expanded(
                                       flex:4,
                                       child: Container(
                                         margin: const EdgeInsets.all(2.0),
                                         height: appBar.preferredSize.height * 1,
                                         width: double.infinity,
                                         decoration: BoxDecoration(
                                             color: Colors.lightGreen,
                                             // color:(_scrollablePositionedListFocusNode.hasFocus && highlightedListViewItemIndex == index) ? Colors.blue:Colors.white,
                                             borderRadius:
                                             const BorderRadius.all(Radius.circular(5.0)),
                                             border: Border.all(color: Colors.blueGrey)),
                                         child:
                                         FittedBox(
                                           child: Text('CART TOTAL',
                                             style: const TextStyle(
                                               fontFamily: 'Montserrat',
                                               color: Colors.black,
                                               fontWeight: FontWeight.bold,
                                               fontSize: 16.0,
                                             ),
                                           ),
                                         ),
                                       ),
                                     ),
                                     Expanded(
                                       flex:2,
                                       child: Container(
                                         margin: const EdgeInsets.all(2.0),
                                         decoration: BoxDecoration(
                                             color: Colors.lightGreen,
                                             // color:(_scrollablePositionedListFocusNode.hasFocus && highlightedListViewItemIndex == index) ? Colors.blue:Colors.white,
                                             borderRadius:
                                             const BorderRadius.all(Radius.circular(5.0)),
                                             border: Border.all(color: Colors.blueGrey)),
                                         child: FittedBox(
                                           child: Text('\u20B9' + cartTotal.toStringAsFixed(0) + '/-',
                                             style: const TextStyle(
                                               fontFamily: 'Montserrat',
                                               color: Colors.black,
                                               fontWeight: FontWeight.bold,
                                               fontSize: 16.0,
                                             ),
                                           ),
                                         ),
                                       ),
                                     ),
                                   ]
                               )),
                         ),
                         SizedBox(
                           height: (MediaQuery.of(context).size.height - (appBar.preferredSize.height * 6)),
                           width: MediaQuery.of(context).size.width,
                           child: ListView.builder(
                               // itemScrollController: categoryProductSearchResultItemScrollController,
                               // itemPositionsListener: categoryProductSearchResultItemPositionsListener,
                               // scrollOffsetController: categoryProductSearchResultScrollOffsetController,
                               reverse: false,
                               // initialScrollIndex: 0,
                               scrollDirection: Axis.vertical,
                               itemCount: cartProducts.length,
                               itemBuilder: (BuildContext context, int index) {
                                 print(cartProducts[index].productSKU.toString());
                                 num productCartValue = 0;
                                 CartProduct? cartProduct = cartProducts[index];
                                 productCartValue = cartProduct!.productPrice * cartProduct.qtyInCart;
                                 print(productCartValue.toString());
                                 return InkWell(
                                     focusColor: Colors.blue,
                                     hoverColor: Colors.blue,
                                     onTap: (){
                                       // print('clicked item $index');
                                       // highlightedCategoryProductsListItemIndex = index;
                                       // print('FocusScope:_scrollablePositionedListFocusNode.hasFocus:' + categoryProductListFocusNode.hasFocus.toString());
                                       // print('Highlighted Item Index:' + highlightedCategoryProductsListItemIndex.toString());
                                       // setState(() {
                                       //
                                       // });
                                     },
                                     onDoubleTap: (){
                                       // print('clicked item $index');
                                       // highlightedCategoryProductsListItemIndex = index;
                                       // print('FocusScope:_scrollablePositionedListFocusNode.hasFocus:' + categoryProductListFocusNode.hasFocus.toString());
                                       // print('Highlighted Item Index:' + highlightedCategoryProductsListItemIndex.toString());
                                       //
                                       // stockPositionCategoryProductToUpdate = stockPositionCategoryProductsSearchResultList[highlightedCategoryProductsListItemIndex];
                                       // stockPositionCategoryProductSKUToUpdate = stockPositionCategoryProductToUpdate.productSKU;
                                       // // Navigator.of(context).pop();
                                       //
                                       // print(productMapForCategory.length.toString());
                                       // imProductSearchResult = productMapForCategory[stockPositionCategoryProductToUpdate.productSKU]!;
                                       // imSKUToUpdate = stockPositionCategoryProductToUpdate.productSKU;
                                       //
                                       // Navigator.of(context).pop();
                                       //
                                       // Navigator.of(context).push<dynamic>(
                                       //     MaterialPageRoute<dynamic>(
                                       //         builder: (BuildContext context) {
                                       //           return ProductUpdateOptions();
                                       //         }
                                       //     )
                                       // );

                                     },
                                     child:
                                     Container(
                                       margin: const EdgeInsets.all(2.0),
                                       decoration: BoxDecoration(
                                         // color: (highlightedListViewItemIndex == index)
                                         //     ? listViewItemHighlightedColor
                                         //     : Colors.grey,
                                         //   color:(highlightedCategoryProductsListItemIndex == index && cartProductListFocusNode.hasFocus) ? Colors.lightGreen:
                                         //   ((highlightedCategoryProductsListItemIndex == index && categoryProductSearchTextInputFocusNode.hasFocus) ? Colors.blue:Colors.white),
                                           borderRadius:
                                           const BorderRadius.all(Radius.circular(5.0)),
                                           border: Border.all(color: Colors.blueGrey)),
                                       child: Column(
                                         children: [
                                           SizedBox(
                                             height: appBar.preferredSize.height * 4,
                                             child: Row(
                                                 children: <Widget>[
                                                   Expanded(
                                                     flex: 4,
                                                     child: Padding(
                                                       padding: const EdgeInsets.all(8.0),
                                                       child:
                                                       // Container(
                                                       //   //margin: new EdgeInsets.only(left: 46.0),
                                                       //   decoration: BoxDecoration(
                                                       //     shape: BoxShape.rectangle,
                                                       //     borderRadius:
                                                       //     BorderRadius.circular(8.0),
                                                       //     image: DecorationImage(
                                                       //       image: NetworkImage(stockPositionCategoryProductsSearchResultList[index]
                                                       //           .productImageURL),
                                                       //       fit: BoxFit.contain,
                                                       //     ),
                                                       //   ),
                                                       // ),
                                                       Column(
                                                         children: <Widget>[
                                                           //   Expanded(
                                                           // flex:1,
                                                           //     child:
                                                           //   Container(
                                                           //     height:appBar.preferredSize.height * 1,
                                                           //     decoration: new BoxDecoration(
                                                           //       shape: BoxShape.rectangle,
                                                           //       borderRadius:
                                                           //       new BorderRadius.circular(8.0),
                                                           //     ),
                                                           //     child: ElevatedButton(
                                                           //       style:ButtonStyle(
                                                           //         backgroundColor:MaterialStatePropertyAll(Colors.yellow),
                                                           //       ),
                                                           //       onPressed: (){
                                                           //       },
                                                           //       child: Text(
                                                           //         "\u20B9" +
                                                           //             stockPositionCategoryProductsSearchResultList[index]
                                                           //                 .productPrice.toString(),
                                                           //         maxLines: 4,
                                                           //         style: TextStyle(
                                                           //             color: Colors.black,
                                                           //             fontSize: 18.0,
                                                           //             fontWeight: FontWeight.bold,
                                                           //             fontFamily: "Montserrat"),
                                                           //       ),
                                                           //     ),
                                                           //   )),
                                                           //   Expanded(
                                                           //       flex:2,
                                                           //       child:
                                                           //       Container(
                                                           //         height:appBar.preferredSize.height * 1,
                                                           //         decoration: new BoxDecoration(
                                                           //           shape: BoxShape.rectangle,
                                                           //           borderRadius:
                                                           //           new BorderRadius.circular(8.0),
                                                           //         ),
                                                           //         child: ElevatedButton(
                                                           //           style:ButtonStyle(
                                                           //             backgroundColor:MaterialStatePropertyAll(Colors.yellow),
                                                           //           ),
                                                           //           onPressed: (){
                                                           //           },
                                                           //           child: Text(
                                                           //             "\u20B9" +
                                                           //                 stockPositionCategoryProductsSearchResultList[index]
                                                           //                     .productPrice.toString(),
                                                           //             maxLines: 4,
                                                           //             style: TextStyle(
                                                           //                 color: Colors.black,
                                                           //                 fontSize: 18.0,
                                                           //                 fontWeight: FontWeight.bold,
                                                           //                 fontFamily: "Montserrat"),
                                                           //           ),
                                                           //         ),
                                                           //       )),
                                                           Expanded(
                                                               flex:1,
                                                               child:
                                                               Container(
                                                                 width: double.infinity,
                                                                 height:appBar.preferredSize.height * 1,
                                                                 decoration: new BoxDecoration(
                                                                   shape: BoxShape.rectangle,
                                                                   borderRadius:
                                                                   new BorderRadius.circular(8.0),
                                                                 ),
                                                                 child: Text(
                                                                   "\u20B9" +
                                                                       cartProducts[index]
                                                                           .productPrice.toString(),
                                                                   maxLines: 4,
                                                                   style: TextStyle(
                                                                       color: Colors.black,
                                                                       fontSize: 18.0,
                                                                       fontWeight: FontWeight.bold,
                                                                       fontFamily: "Montserrat"),
                                                                 ),
                                                               )),
                                                           Expanded(
                                                             flex:2,
                                                             child: Container(
                                                               width: double.infinity,
                                                               height:appBar.preferredSize.height * 2,
                                                               decoration: new BoxDecoration(
                                                                 shape: BoxShape.rectangle,
                                                                 color: new Color(0xFFFFFFFF),
                                                                 borderRadius:
                                                                 new BorderRadius.circular(8.0),
                                                                 image: DecorationImage(
                                                                   image: NetworkImage(
                                                                       cartProducts[index]
                                                                           .productImageURL),
                                                                   fit: BoxFit.contain,
                                                                 ),
                                                               ),
                                                             ),
                                                           ),
                                                           Expanded(
                                                               flex:1,
                                                               child:
                                                               Container(
                                                                 width:double.infinity,
                                                                 height:appBar.preferredSize.height * 1,
                                                                 decoration: new BoxDecoration(
                                                                   color:Colors.yellow,
                                                                   shape: BoxShape.rectangle,
                                                                   borderRadius:
                                                                   new BorderRadius.circular(0.0),
                                                                 ),
                                                                 child: FittedBox(
                                                                   fit:BoxFit.contain,
                                                                   child: Text(
                                                                     "\u20B9" +
                                                                         productCartValue.toString() + '/-',
                                                                     maxLines: 4,
                                                                     style: TextStyle(
                                                                         color: Colors.black,
                                                                         fontSize: 12.0,
                                                                         fontWeight: FontWeight.bold,
                                                                         fontFamily: "Montserrat"),
                                                                   ),
                                                                 ),
                                                               )),
                                                           // Container(
                                                           //   height:appBar.preferredSize.height * 2,
                                                           //   decoration: new BoxDecoration(
                                                           //     shape: BoxShape.rectangle,
                                                           //     borderRadius:
                                                           //     new BorderRadius.circular(8.0),
                                                           //   ),
                                                           //   child: ElevatedButton(
                                                           //     style:ButtonStyle(
                                                           //       backgroundColor:MaterialStatePropertyAll(Colors.yellow),
                                                           //     ),
                                                           //     onPressed: (){
                                                           //       // singleProductInfoUpdateInProgress = true;
                                                           //       // stockPositionProductSearchResult = stockPositionTextSearchResultList[index];
                                                           //       //
                                                           //       // Navigator.of(context).push<dynamic>(
                                                           //       //     MaterialPageRoute<dynamic>(
                                                           //       //         builder:(BuildContext context){
                                                           //       //           return ProductUpdateOverwritePrice();
                                                           //       //         }
                                                           //       //     )
                                                           //       // ).then((dynamic value) {
                                                           //       //
                                                           //       //   print('Product Update Options -> New Price ->' +  newPrice.toString());
                                                           //       //
                                                           //       //   if (value != null &&
                                                           //       //       value.toString().length > 0) {
                                                           //       //
                                                           //       //     newPrice = double.parse(value.toString());
                                                           //       //     OverwritePrice();
                                                           //       //
                                                           //       //   }
                                                           //       // });
                                                           //     },
                                                           //     child: Text(
                                                           //       "\u20B9" +
                                                           //           stockPositionCategoryProductsSearchResultList[index]
                                                           //               .productPrice.toString(),
                                                           //       maxLines: 4,
                                                           //       style: TextStyle(
                                                           //           color: Colors.black,
                                                           //           fontSize: 18.0,
                                                           //           fontWeight: FontWeight.bold,
                                                           //           fontFamily: "Montserrat"),
                                                           //     ),
                                                           //   ),
                                                           // ),
                                                           // Container(
                                                           //   height:appBar.preferredSize.height * 1,
                                                           //   decoration: new BoxDecoration(
                                                           //     shape: BoxShape.rectangle,
                                                           //     borderRadius:
                                                           //     new BorderRadius.circular(8.0),
                                                           //   ),
                                                           //   child: ElevatedButton(
                                                           //     style:ButtonStyle(
                                                           //       backgroundColor:MaterialStatePropertyAll(Colors.yellow),
                                                           //     ),
                                                           //     onPressed: (){
                                                           //       // singleProductInfoUpdateInProgress = true;
                                                           //       // stockPositionProductSearchResult = stockPositionTextSearchResultList[index];
                                                           //       //
                                                           //       // Navigator.of(context).push<dynamic>(
                                                           //       //     MaterialPageRoute<dynamic>(
                                                           //       //         builder:(BuildContext context){
                                                           //       //           return ProductUpdateOverwritePrice();
                                                           //       //         }
                                                           //       //     )
                                                           //       // ).then((dynamic value) {
                                                           //       //
                                                           //       //   print('Product Update Options -> New Price ->' +  newPrice.toString());
                                                           //       //
                                                           //       //   if (value != null &&
                                                           //       //       value.toString().length > 0) {
                                                           //       //
                                                           //       //     newPrice = double.parse(value.toString());
                                                           //       //     OverwritePrice();
                                                           //       //
                                                           //       //   }
                                                           //       // });
                                                           //     },
                                                           //     child: Text(
                                                           //       "\u20B9" +
                                                           //           stockPositionCategoryProductsSearchResultList[index]
                                                           //               .productPrice.toString(),
                                                           //       maxLines: 4,
                                                           //       style: TextStyle(
                                                           //           color: Colors.black,
                                                           //           fontSize: 18.0,
                                                           //           fontWeight: FontWeight.bold,
                                                           //           fontFamily: "Montserrat"),
                                                           //     ),
                                                           //   ),
                                                           // ),
                                                           // Container(
                                                           //   height:appBar.preferredSize.height * 2,
                                                           //   decoration: new BoxDecoration(
                                                           //     shape: BoxShape.rectangle,
                                                           //     color: new Color(0xFFFFFFFF),
                                                           //     borderRadius:
                                                           //     new BorderRadius.circular(8.0),
                                                           //     image: DecorationImage(
                                                           //       image: NetworkImage(
                                                           //           stockPositionCategoryProductsSearchResultList[index]
                                                           //               .productImageURL),
                                                           //       fit: BoxFit.contain,
                                                           //     ),
                                                           //   ),
                                                           // ),


                                                           // Container(
                                                           //   height:appBar.preferredSize.height * 1,
                                                           // decoration: BoxDecoration(
                                                           // shape: BoxShape.rectangle,
                                                           // border: Border.all(
                                                           // color: Colors.black),
                                                           // color: Colors.grey
                                                           // ),
                                                           // child: Center(
                                                           // child: FittedBox(
                                                           // fit: BoxFit.contain,
                                                           //
                                                           //                                   child: Text(
                                                           //                                       '\u20B9' + productCartValue.toString() + '/-',
                                                           //                                     style: const TextStyle(
                                                           //                                       fontFamily:
                                                           //                                       'Montserrat',
                                                           //                                       color: Colors.black,
                                                           //                                       fontWeight:
                                                           //                                       FontWeight.bold,
                                                           //                                       fontSize: 12.0,
                                                           //                                     ),
                                                           //                               ),
                                                           //                             ),
                                                           //                           ),
                                                           // ),

                                                         ],
                                                       ),
                                                     ),
                                                   ),
                                                   Expanded(
                                                     flex: 8,
                                                     child: Column(
                                                       children: <Widget>[
                                                         Expanded(
                                                           flex: 4,
                                                           child: Row(
                                                             children: [
                                                               Expanded(
                                                                 flex:8,
                                                                 child:
                                                                 Center(
                                                                   child: Text(
                                                                     cartProducts[index].productName.toUpperCase(),
                                                                     maxLines: 3,
                                                                     style: const TextStyle(
                                                                         color: Colors.black,
                                                                         fontSize: 16.0,
                                                                         fontWeight: FontWeight.bold,
                                                                         fontFamily: "Montserrat"),
                                                                   ),
                                                                 ),
                                                               ),
                                                               // Expanded(
                                                               //   flex:2,
                                                               //   child:
                                                               //   Center(
                                                               //     child: IconButton(
                                                               //       icon:Icon(Icons.delete_outline),
                                                               //       onPressed: (){
                                                               //         setState(() {
                                                               //           highlightedCategoryProductsListItemIndex = index;
                                                               //         });
                                                               //
                                                               //         print('InventoryManagerTextBasedProductLookup:Product List -> Delete Icon Pressed');
                                                               //         print('InventoryManagerTextBasedProductLookup:Product List -> Retrieving Stock Position');
                                                               //         imSKUToUpdate = stockPositionCategoryProductsSearchResultList[index].productSKU;
                                                               //         stockPositionProductSearchResult = stockPositionCategoryProductsSearchResultList[index];
                                                               //         String _productName = stockPositionCategoryProductsSearchResultList[index].productName.toString();
                                                               //
                                                               //         imRecentStockOutwardDate = 'N/A';
                                                               //         imProductCreationTimeStamp = 'N/A';
                                                               //
                                                               //         FirebaseDatabase.instance
                                                               //             .ref()
                                                               //             .child('stores')
                                                               //             .child('KIRANAWALA_STORE_11')
                                                               //             .child('stockPosition')
                                                               //             .child(imSKUToUpdate.toString())
                                                               //             .child('recentStockOutwardDate')
                                                               //             .get()
                                                               //             .then((DataSnapshot dataSnapshot)
                                                               //         {
                                                               //           print(_productName + '->  Recent Stock Outward Date -> ' + dataSnapshot.value.toString());
                                                               //           print(_productName + '->  Product Creation Date -> ' + imProductCreationTimeStamp);
                                                               //           if(dataSnapshot != null && dataSnapshot.value != null)
                                                               //           {
                                                               //             imRecentStockOutwardDate = dataSnapshot.value.toString();
                                                               //           }
                                                               //
                                                               //           confirmIMProductDeletion = false;
                                                               //           Future<void> future =  showModalBottomSheet(
                                                               //               context: context,
                                                               //               builder: (BuildContext context) {
                                                               //                 return BottomSheet(
                                                               //                     onClosing: () {
                                                               //
                                                               //                     },
                                                               //                     builder: (BuildContext context) {
                                                               //                       return InventoryManagerShowProductStockPosition();
                                                               //                     });
                                                               //               });
                                                               //           future.then((void value){
                                                               //             print('PRODUCT DELETE CONFIRMATION:' + confirmIMProductDeletion.toString());
                                                               //             if(confirmIMProductDeletion)
                                                               //             {
                                                               //               FirebaseDatabase.instance
                                                               //                   .ref()
                                                               //                   .child('stores')
                                                               //                   .child('KIRANAWALA_STORE_11')
                                                               //                   .child('products')
                                                               //                   .child(imSKUToUpdate.toString())
                                                               //                   .remove()
                                                               //                   .then((value) {
                                                               //                 if (kDebugMode) {
                                                               //                   print('Product Removed Successfully!!');
                                                               //                 }
                                                               //                 FirebaseFirestore.instance.collection('stores/KIRANAWALA_STORE_11/PRODUCTS').doc(imSKUToUpdate.toString()).delete().then((value)
                                                               //                 {
                                                               //                   if (kDebugMode) {
                                                               //                     print('Product Removed Successfully');
                                                               //                   }
                                                               //
                                                               //                   productMapForCategory.remove(imSKUToUpdate);
                                                               //                   categoryProducts.clear();
                                                               //                   productMapForCategory.forEach((key, value) {
                                                               //                     categoryProducts.add(value);
                                                               //                   });
                                                               //
                                                               //                   setState(() {
                                                               //                     FocusScope.of(context).requestFocus(categoryProductListFocusNode);
                                                               //                     scrollToItem(highlightedCategoryProductsListItemIndex);
                                                               //                   });
                                                               //                 }).catchError((value) {
                                                               //                   if (kDebugMode) {
                                                               //                     print('Product Could Not Be Removed. Please try again later!!');
                                                               //                   }
                                                               //                   setState(() {
                                                               //                   });
                                                               //                 });
                                                               //               }).catchError((value){
                                                               //                 if (kDebugMode) {
                                                               //                   print('Product Could not be removed.');
                                                               //                 }
                                                               //               });
                                                               //             }
                                                               //           });
                                                               //         });
                                                               //
                                                               //
                                                               //       },
                                                               //     ),
                                                               //   ),
                                                               // )
                                                             ],
                                                           ),
                                                         ),
                                                         Expanded(
                                                             flex:2,
                                                             child:
                                                             SizedBox(
                                                               height: 60,
                                                               child: Padding(
                                                                 padding:
                                                                 const EdgeInsets.all(2.0),
                                                                 child: Container(
                                                                   decoration: BoxDecoration(
                                                                       shape: BoxShape.rectangle,
                                                                       border: Border.all(
                                                                           color: Colors.black),
                                                                       color: Colors.grey
                                                                   ),
                                                                   child:
                                                                   Center(
                                                                     child: Row(
                                                                         children:[
                                                                           Expanded(
                                                                             child:
                                                                             Container(
                                                                               decoration: BoxDecoration(
                                                                                   shape: BoxShape.rectangle,
                                                                                   border: Border.all(
                                                                                       color: Colors.black),
                                                                                   color: Colors.grey
                                                                               ),
                                                                               child: ElevatedButton(
                                                                                 style: ElevatedButton.styleFrom(
                                                                                   shape: RoundedRectangleBorder(
                                                                                     borderRadius: BorderRadius.zero,
                                                                                   ),
                                                                                 ),
                                                                                 onPressed:(){},
                                                                                 child: Center(
                                                                                   child: FittedBox(
                                                                                       fit: BoxFit.contain,
                                                                                       child:
                                                                                       IconButton(
                                                                                         icon:Icon(Icons.remove),
                                                                                         onPressed: () {

                                                                                           CartProduct cartProduct = cartProducts[index];
                                                                                           if(cartProduct.qtyInCart > 0) {
                                                                                             cartItemQty = cartItemQty - 1;
                                                                                             cartProduct
                                                                                                 .qtyInCart =
                                                                                                 cartProduct
                                                                                                     .qtyInCart -
                                                                                                     1;
                                                                                             cartTotal =
                                                                                                 cartTotal -
                                                                                                     cartProduct
                                                                                                         .productPrice *
                                                                                                         1;

                                                                                             if(cartProduct.qtyInCart == 0)
                                                                                             {
                                                                                               cartProductMap.remove(cartProduct.productSKU.toString());
                                                                                               cartProductCount = cartProductCount - 1;
                                                                                             }
                                                                                             else
                                                                                             {
                                                                                               cartProduct
                                                                                                   .timeStamp =
                                                                                                   int
                                                                                                       .parse(
                                                                                                       DateFormat(
                                                                                                           'yyyyMMddHHmmssSSS')
                                                                                                           .format(
                                                                                                           DateTime
                                                                                                               .now()));


                                                                                               cartProductMap[cartProduct.productSKU.toString()] =
                                                                                                   cartProduct;
                                                                                             }

                                                                                           }
                                                                                           else
                                                                                           {
                                                                                             cartItemQty = cartItemQty - 1;
                                                                                             cartProductCount = cartProductCount - 1;
                                                                                             cartTotal =
                                                                                                 cartTotal -
                                                                                                     cartProduct
                                                                                                         .productPrice *
                                                                                                         1;
                                                                                             cartProductMap.remove(cartProduct
                                                                                                 .productSKU
                                                                                                 .toString());
                                                                                           }

                                                                                           cartProducts
                                                                                               .clear();
                                                                                           for (int i = 0; i <
                                                                                               cartProductMap
                                                                                                   .length; i++) {
                                                                                             cartProducts
                                                                                                 .add(
                                                                                                 cartProductMap
                                                                                                     .values
                                                                                                     .elementAt(
                                                                                                     i));
                                                                                           }
                                                                                           cartProducts
                                                                                               .sort((
                                                                                               dynamic a,
                                                                                               dynamic b) {
                                                                                             return a
                                                                                                 .timeStamp
                                                                                                 .compareTo(
                                                                                                 b
                                                                                                     .timeStamp);
                                                                                           });
                                                                                           cartProducts
                                                                                               .forEach((
                                                                                               element) {
                                                                                             print(
                                                                                                 element
                                                                                                     .productName);
                                                                                             print(
                                                                                                 element
                                                                                                     .qtyInCart);
                                                                                           });
                                                                                           setState(() {

                                                                                           });
                                                                                         },                                                                        )
                                                                                     // Text(
                                                                                     //   'ADD TO CART',
                                                                                     //   style: const TextStyle(
                                                                                     //     fontFamily:
                                                                                     //     'Montserrat',
                                                                                     //     color: Colors.black,
                                                                                     //     fontWeight:
                                                                                     //     FontWeight.bold,
                                                                                     //   ),
                                                                                     // ),
                                                                                   ),
                                                                                 ),
                                                                               ),
                                                                             ),
                                                                           ),
                                                                           Expanded(
                                                                             child: Container(
                                                                               decoration: BoxDecoration(
                                                                                 shape: BoxShape.rectangle,
                                                                                 border: Border.all(
                                                                                     color: Colors.black),
                                                                               ),
                                                                               child: Center(
                                                                                   child: Text(
                                                                                     cartProducts[index].qtyInCart.toString(),
                                                                                     style: const TextStyle(
                                                                                       fontFamily:
                                                                                       'Montserrat',
                                                                                       color: Colors.black,
                                                                                       fontWeight:
                                                                                       FontWeight.bold,
                                                                                       fontSize: 24.0,
                                                                                     ),
                                                                                   )

                                                                               ),
                                                                             ),
                                                                           ),
                                                                           Expanded(
                                                                             child: Container(
                                                                               decoration: BoxDecoration(
                                                                                   shape: BoxShape.rectangle,
                                                                                   border: Border.all(
                                                                                       color: Colors.black),
                                                                                   color: Colors.grey
                                                                               ),
                                                                               child: ElevatedButton(
                                                                                 style: ElevatedButton.styleFrom(
                                                                                   shape: RoundedRectangleBorder(
                                                                                     borderRadius: BorderRadius.zero,
                                                                                   ),
                                                                                 ),
                                                                                 onPressed:(){},
                                                                                 child: Center(
                                                                                   child: FittedBox(
                                                                                       fit: BoxFit.contain,
                                                                                       child:
                                                                                       IconButton(
                                                                                         icon:Icon(Icons.add),
                                                                                         onPressed: () {

                                                                                           cartItemQty = cartItemQty + 1;

                                                                                           CartProduct cartProduct = cartProducts[index];


                                                                                           cartProduct
                                                                                               .qtyInCart =
                                                                                               cartProduct
                                                                                                   .qtyInCart +
                                                                                                   1;
                                                                                           cartProduct
                                                                                               .timeStamp =
                                                                                               int
                                                                                                   .parse(
                                                                                                   DateFormat(
                                                                                                       'yyyyMMddHHmmssSSS')
                                                                                                       .format(
                                                                                                       DateTime
                                                                                                           .now()));


                                                                                           cartTotal =
                                                                                               cartTotal +
                                                                                                   cartProduct
                                                                                                       .productPrice *
                                                                                                       1;
                                                                                           cartProductMap[cartProduct
                                                                                               .productSKU
                                                                                               .toString()] =
                                                                                               cartProduct;



                                                                                           cartProducts
                                                                                               .clear();
                                                                                           for (int i = 0; i <
                                                                                               cartProductMap
                                                                                                   .length; i++) {
                                                                                             cartProducts
                                                                                                 .add(
                                                                                                 cartProductMap
                                                                                                     .values
                                                                                                     .elementAt(
                                                                                                     i));
                                                                                           }
                                                                                           cartProducts
                                                                                               .sort((
                                                                                               dynamic a,
                                                                                               dynamic b) {
                                                                                             return a
                                                                                                 .timeStamp
                                                                                                 .compareTo(
                                                                                                 b
                                                                                                     .timeStamp);
                                                                                           });
                                                                                           cartProducts
                                                                                               .forEach((
                                                                                               element) {
                                                                                             print(
                                                                                                 element
                                                                                                     .productName);
                                                                                             print(
                                                                                                 element
                                                                                                     .qtyInCart);
                                                                                           });
                                                                                           setState(() {

                                                                                           });
                                                                                         },                                                                        )
                                                                                     // Text(
                                                                                     //   'ADD TO CART',
                                                                                     //   style: const TextStyle(
                                                                                     //     fontFamily:
                                                                                     //     'Montserrat',
                                                                                     //     color: Colors.black,
                                                                                     //     fontWeight:
                                                                                     //     FontWeight.bold,
                                                                                     //   ),
                                                                                     // ),
                                                                                   ),
                                                                                 ),
                                                                               ),
                                                                             ),
                                                                           ),
                                                                           // Expanded(
                                                                           //   child: Container(
                                                                           //     decoration: BoxDecoration(
                                                                           //         shape: BoxShape.rectangle,
                                                                           //         border: Border.all(
                                                                           //             color: Colors.black),
                                                                           //         color: Colors.grey
                                                                           //     ),
                                                                           //     child: ElevatedButton(
                                                                           //       style: ElevatedButton.styleFrom(
                                                                           //         shape: RoundedRectangleBorder(
                                                                           //           borderRadius: BorderRadius.zero,
                                                                           //         ),
                                                                           //       ),
                                                                           //       onPressed: () {
                                                                           //         if (cartProductMap
                                                                           //             .containsKey(
                                                                           //             stockPositionCategoryProductsSearchResultList[index]
                                                                           //                 .productSKU
                                                                           //                 .toString())) {
                                                                           //           CartProduct cartProduct = cartProductMap[stockPositionCategoryProductsSearchResultList[index]
                                                                           //               .productSKU
                                                                           //               .toString()]!;
                                                                           //           cartProduct
                                                                           //               .qtyInCart =
                                                                           //               cartProduct
                                                                           //                   .qtyInCart +
                                                                           //                   1;
                                                                           //           cartProduct
                                                                           //               .timeStamp =
                                                                           //               int
                                                                           //                   .parse(
                                                                           //                   DateFormat(
                                                                           //                       'yyyyMMddHHmmssSSS')
                                                                           //                       .format(
                                                                           //                       DateTime
                                                                           //                           .now()));
                                                                           //
                                                                           //
                                                                           //           cartTotal =
                                                                           //               cartTotal +
                                                                           //                   cartProduct
                                                                           //                       .productPrice *
                                                                           //                       requiredQty;
                                                                           //           cartProductMap[stockPositionCategoryProductsSearchResultList[index]
                                                                           //               .productSKU
                                                                           //               .toString()] =
                                                                           //               cartProduct;
                                                                           //
                                                                           //         }
                                                                           //         else {
                                                                           //           cartProductCount =
                                                                           //               cartProductCount +
                                                                           //                   1;
                                                                           //
                                                                           //           cartItemQty =
                                                                           //               cartItemQty +
                                                                           //                   1;
                                                                           //
                                                                           //           CartProduct cartProduct = CartProduct(
                                                                           //               stockPositionCategoryProductsSearchResultList[index]
                                                                           //                   .productName
                                                                           //                   .toString(),
                                                                           //               stockPositionCategoryProductsSearchResultList[index]
                                                                           //                   .productSKU
                                                                           //                   .toString(),
                                                                           //               stockPositionCategoryProductsSearchResultList[index]
                                                                           //                   .productBarCode,
                                                                           //               stockPositionCategoryProductsSearchResultList[index]
                                                                           //                   .productPrice,
                                                                           //               stockPositionCategoryProductsSearchResultList[index]
                                                                           //                   .productImageURL
                                                                           //                   .toString(),
                                                                           //               1,
                                                                           //               int
                                                                           //                   .parse(
                                                                           //                   DateFormat(
                                                                           //                       'yyyyMMddHHmmssSSS')
                                                                           //                       .format(
                                                                           //                       DateTime
                                                                           //                           .now())),
                                                                           //               stockPositionCategoryProductsSearchResultList[index]
                                                                           //                   .productCategory,
                                                                           //               stockPositionCategoryProductsSearchResultList[index]
                                                                           //                   .productBrand
                                                                           //           );
                                                                           //           cartTotal =
                                                                           //               cartTotal +
                                                                           //                   cartProduct
                                                                           //                       .productPrice *
                                                                           //                       requiredQty;
                                                                           //           cartProductMap[stockPositionCategoryProductsSearchResultList[index]
                                                                           //               .productSKU
                                                                           //               .toString()] =
                                                                           //               cartProduct;
                                                                           //
                                                                           //         }
                                                                           //
                                                                           //         cartProducts
                                                                           //             .clear();
                                                                           //         for (int i = 0; i <
                                                                           //             cartProductMap
                                                                           //                 .length; i++) {
                                                                           //           cartProducts
                                                                           //               .add(
                                                                           //               cartProductMap
                                                                           //                   .values
                                                                           //                   .elementAt(
                                                                           //                   i));
                                                                           //         }
                                                                           //         cartProducts
                                                                           //             .sort((
                                                                           //             dynamic a,
                                                                           //             dynamic b) {
                                                                           //           return a
                                                                           //               .timeStamp
                                                                           //               .compareTo(
                                                                           //               b
                                                                           //                   .timeStamp);
                                                                           //         });
                                                                           //         cartProducts
                                                                           //             .forEach((
                                                                           //             element) {
                                                                           //           print(
                                                                           //               element
                                                                           //                   .productName);
                                                                           //           print(
                                                                           //               element
                                                                           //                   .qtyInCart);
                                                                           //         });
                                                                           //       },
                                                                           //       child: IconButton(
                                                                           //           onPressed: () {
                                                                           //             if (cartProductMap
                                                                           //                 .containsKey(
                                                                           //                 stockPositionCategoryProductsSearchResultList[index]
                                                                           //                     .productSKU
                                                                           //                     .toString())) {
                                                                           //               CartProduct cartProduct = cartProductMap[stockPositionCategoryProductsSearchResultList[index]
                                                                           //                   .productSKU
                                                                           //                   .toString()]!;
                                                                           //               cartProduct
                                                                           //                   .qtyInCart =
                                                                           //                   cartProduct
                                                                           //                       .qtyInCart +
                                                                           //                       1;
                                                                           //               cartProduct
                                                                           //                   .timeStamp =
                                                                           //                   int
                                                                           //                       .parse(
                                                                           //                       DateFormat(
                                                                           //                           'yyyyMMddHHmmssSSS')
                                                                           //                           .format(
                                                                           //                           DateTime
                                                                           //                               .now()));
                                                                           //
                                                                           //
                                                                           //               cartTotal =
                                                                           //                   cartTotal +
                                                                           //                       cartProduct
                                                                           //                           .productPrice *
                                                                           //                           requiredQty;
                                                                           //               cartProductMap[stockPositionCategoryProductsSearchResultList[index]
                                                                           //                   .productSKU
                                                                           //                   .toString()] =
                                                                           //                   cartProduct;
                                                                           //
                                                                           //             }
                                                                           //             else {
                                                                           //               cartProductCount =
                                                                           //                   cartProductCount +
                                                                           //                       1;
                                                                           //
                                                                           //               cartItemQty =
                                                                           //                   cartItemQty +
                                                                           //                       1;
                                                                           //
                                                                           //               CartProduct cartProduct = CartProduct(
                                                                           //                   stockPositionCategoryProductsSearchResultList[index]
                                                                           //                       .productName
                                                                           //                       .toString(),
                                                                           //                   stockPositionCategoryProductsSearchResultList[index]
                                                                           //                       .productSKU
                                                                           //                       .toString(),
                                                                           //                   stockPositionCategoryProductsSearchResultList[index]
                                                                           //                       .productBarCode,
                                                                           //                   stockPositionCategoryProductsSearchResultList[index]
                                                                           //                       .productPrice,
                                                                           //                   stockPositionCategoryProductsSearchResultList[index]
                                                                           //                       .productImageURL
                                                                           //                       .toString(),
                                                                           //                   1,
                                                                           //                   int
                                                                           //                       .parse(
                                                                           //                       DateFormat(
                                                                           //                           'yyyyMMddHHmmssSSS')
                                                                           //                           .format(
                                                                           //                           DateTime
                                                                           //                               .now())),
                                                                           //                   stockPositionCategoryProductsSearchResultList[index]
                                                                           //                       .productCategory,
                                                                           //                   stockPositionCategoryProductsSearchResultList[index]
                                                                           //                       .productBrand
                                                                           //               );
                                                                           //               cartTotal =
                                                                           //                   cartTotal +
                                                                           //                       cartProduct
                                                                           //                           .productPrice *
                                                                           //                           requiredQty;
                                                                           //               cartProductMap[stockPositionCategoryProductsSearchResultList[index]
                                                                           //                   .productSKU
                                                                           //                   .toString()] =
                                                                           //                   cartProduct;
                                                                           //
                                                                           //             }
                                                                           //
                                                                           //             cartProducts
                                                                           //                 .clear();
                                                                           //             for (int i = 0; i <
                                                                           //                 cartProductMap
                                                                           //                     .length; i++) {
                                                                           //               cartProducts
                                                                           //                   .add(
                                                                           //                   cartProductMap
                                                                           //                       .values
                                                                           //                       .elementAt(
                                                                           //                       i));
                                                                           //             }
                                                                           //             cartProducts
                                                                           //                 .sort((
                                                                           //                 dynamic a,
                                                                           //                 dynamic b) {
                                                                           //               return a
                                                                           //                   .timeStamp
                                                                           //                   .compareTo(
                                                                           //                   b
                                                                           //                       .timeStamp);
                                                                           //             });
                                                                           //             cartProducts
                                                                           //                 .forEach((
                                                                           //                 element) {
                                                                           //               print(
                                                                           //                   element
                                                                           //                       .productName);
                                                                           //               print(
                                                                           //                   element
                                                                           //                       .qtyInCart);
                                                                           //             });
                                                                           //             setState(() {
                                                                           //
                                                                           //             });
                                                                           //           },
                                                                           //           icon:Icon(Icons.add)
                                                                           //         // child: FittedBox(
                                                                           //         //   fit: BoxFit.contain,
                                                                           //         //   child: Text(
                                                                           //         //     'ADD TO CART',
                                                                           //         //     style: const TextStyle(
                                                                           //         //       fontFamily:
                                                                           //         //       'Montserrat',
                                                                           //         //       color: Colors.black,
                                                                           //         //       fontWeight:
                                                                           //         //       FontWeight.bold,
                                                                           //         //     ),
                                                                           //         //   ),
                                                                           //         // ),
                                                                           //       ),
                                                                           //     ),
                                                                           //   ),
                                                                           // ),
                                                                         ]
                                                                     ),
                                                                   ),
                                                                 ),
                                                               ),
                                                             )
                                                         )

                                                         // Expanded(
                                                         //     flex: 2,
                                                         //     child:
                                                         //     Row(
                                                         //       children: [
                                                         //         Expanded(
                                                         //             flex: 2,
                                                         //             child: SizedBox(
                                                         //               height: 60,
                                                         //               child: Padding(
                                                         //                 padding:
                                                         //                 const EdgeInsets.all(2.0),
                                                         //                 child: Container(
                                                         //                   decoration: BoxDecoration(
                                                         //                     shape: BoxShape.rectangle,
                                                         //                     borderRadius:
                                                         //                     BorderRadius.circular(
                                                         //                         4.0),
                                                         //                     border: Border.all(
                                                         //                         color: Colors.black),
                                                         //                     // color: Colors.grey
                                                         //                   ),
                                                         //                   child:
                                                         //                       ElevatedButton(
                                                         //                       style:ButtonStyle(
                                                         //                       backgroundColor:MaterialStatePropertyAll(Colors.yellow),
                                                         //                       ),
                                                         //                       onPressed: (){
                                                         //                                   Future<void> future =  showModalBottomSheet(
                                                         //                                       context: context,
                                                         //                                       builder: (BuildContext context) {
                                                         //                                         return BottomSheet(
                                                         //                                             onClosing: () {
                                                         //
                                                         //                                             },
                                                         //                                             builder: (BuildContext context) {
                                                         //                                               return ShowModalConfirmProductStatusUpdate();
                                                         //                                             });
                                                         //                                       });
                                                         //                                   future.then((dynamic value){
                                                         //                                     bool confirmProductStatusUpdate = value;
                                                         //                                     print(stockPositionCategoryProductsSearchResultList[index].productSKU.toString());
                                                         //                                     print(stockPositionCategoryProductsSearchResultList[index].productBarCode.toString());
                                                         //                                     print(stockPositionCategoryProductsSearchResultList[index].productName.toString());
                                                         //                                     print('PRODUCT STATUS UPDATE CONFIRMATION:' + confirmProductStatusUpdate.toString());
                                                         //                                     if(confirmProductStatusUpdate)
                                                         //                                       {
                                                         //                                         print('Product Status Before:' + stockPositionCategoryProductsSearchResultList[index].productStatus);
                                                         //                                         if(stockPositionCategoryProductsSearchResultList[index].productStatus == 'INACTIVE')
                                                         //                                           {
                                                         //                                             FirebaseDatabase.instance
                                                         //                                                 .ref()
                                                         //                                                 .child('stores')
                                                         //                                                 .child('KIRANAWALA_STORE_11')
                                                         //                                                 .child('stockPosition')
                                                         //                                                 .child(stockPositionCategoryProductsSearchResultList[index].productSKU.toString())
                                                         //                                                 .set({
                                                         //                                                       'milliSecondsSinceEpoch': stockPositionCategoryProductsSearchResultList[index].productRecentStockOutwardTimeAsMilliSecondsSinceEpoch,
                                                         //                                                       'productBarCode': stockPositionCategoryProductsSearchResultList[index].productBarCode.toString(),
                                                         //                                                       'productBrand': stockPositionCategoryProductsSearchResultList[index].productBrand.toString(),
                                                         //                                                       'productCategory': stockPositionCategoryProductsSearchResultList[index].productCategory.toString(),
                                                         //                                                       'productImageURL': stockPositionCategoryProductsSearchResultList[index].productImageURL.toString(),
                                                         //                                                       'productName': stockPositionCategoryProductsSearchResultList[index].productName.toUpperCase(),
                                                         //                                                       'productPrice': stockPositionCategoryProductsSearchResultList[index].productPrice,
                                                         //                                                       'productSKU': stockPositionCategoryProductsSearchResultList[index].productSKU ,
                                                         //                                                       'recentStockInwardDate': stockPositionCategoryProductsSearchResultList[index].productRecentStockInwardDate,
                                                         //                                                       'recentStockInwardQty': stockPositionCategoryProductsSearchResultList[index].productRecentStockInwardQty,
                                                         //                                                       'recentStockInwardTime': stockPositionCategoryProductsSearchResultList[index].productRecentStockInwardTime,
                                                         //                                                       'recentStockInwardTimeAsMilliSecondsSinceEpoch': stockPositionCategoryProductsSearchResultList[index].productRecentStockInwardTime,
                                                         //                                                       'recentStockInwardTimeStamp': stockPositionCategoryProductsSearchResultList[index].productRecentStockOutwardTimeAsMilliSecondsSinceEpoch,
                                                         //                                                       'recentStockOutwardDate': stockPositionCategoryProductsSearchResultList[index].productRecentStockOutwardDate,
                                                         //                                                       'recentStockOutwardQty': stockPositionCategoryProductsSearchResultList[index].productRecentStockOutwardQty,
                                                         //                                                       'recentStockOutwardTime': stockPositionCategoryProductsSearchResultList[index].productRecentStockOutwardTime,
                                                         //                                                       'recentStockOutwardTimeAsMilliSecondsSinceEpoch': stockPositionCategoryProductsSearchResultList[index].productRecentStockOutwardTimeAsMilliSecondsSinceEpoch,
                                                         //                                                       'recentStockOutwardTimeStamp': stockPositionCategoryProductsSearchResultList[index].productRecentStockOutwardTimeStamp,
                                                         //                                                       'recentStockPositionResetDate': stockPositionCategoryProductsSearchResultList[index].productRecentStockPositionResetDate,
                                                         //                                                       'recentStockPositionResetTime': stockPositionCategoryProductsSearchResultList[index].productRecentStockPositionResetTime,
                                                         //                                                       'recentStockPositionResetTimeStamp': stockPositionCategoryProductsSearchResultList[index].productRecentUpdateTimeStamp,
                                                         //                                                       'stockInwardTillDate': stockPositionCategoryProductsSearchResultList[index].productStockInwardTillDate,
                                                         //                                                       'stockOutwardTillDate': stockPositionCategoryProductsSearchResultList[index].productStockOutwardTillDate,
                                                         //                                                       'productStatus':'ACTIVE',
                                                         //                                                       'productOnlineStatus':stockPositionCategoryProductsSearchResultList[index].productOnlineStatus,
                                                         //                                                     })
                                                         //                                                 .then((value) {
                                                         //                                                     if (kDebugMode) {
                                                         //                                                       print(
                                                         //                                                           'Product Status Updated Successfully!!');
                                                         //                                                     }
                                                         //                                                     stockPositionCategoryProductsSearchResultList[index].productStatus = 'ACTIVE';
                                                         //                                                     print('Product Status After:' + stockPositionCategoryProductsSearchResultList[index].productStatus);
                                                         //                                                     setState(() {
                                                         //                                                     });
                                                         //                                                 });
                                                         //                                           }
                                                         //                                         else
                                                         //                                           {
                                                         //                                             FirebaseDatabase.instance
                                                         //                                                 .ref()
                                                         //                                                 .child('stores')
                                                         //                                                 .child('KIRANAWALA_STORE_11')
                                                         //                                                 .child('stockPosition')
                                                         //                                                 .child(stockPositionCategoryProductsSearchResultList[index].productSKU.toString())
                                                         //                                                 .set({
                                                         //                                                       'milliSecondsSinceEpoch': stockPositionCategoryProductsSearchResultList[index].productRecentStockOutwardTimeAsMilliSecondsSinceEpoch,
                                                         //                                                       'productBarCode': stockPositionCategoryProductsSearchResultList[index].productBarCode.toString(),
                                                         //                                                       'productBrand': stockPositionCategoryProductsSearchResultList[index].productBrand.toString(),
                                                         //                                                       'productCategory': stockPositionCategoryProductsSearchResultList[index].productCategory.toString(),
                                                         //                                                       'productImageURL': stockPositionCategoryProductsSearchResultList[index].productImageURL.toString(),
                                                         //                                                       'productName': stockPositionCategoryProductsSearchResultList[index].productName.toUpperCase(),
                                                         //                                                       'productPrice': stockPositionCategoryProductsSearchResultList[index].productPrice,
                                                         //                                                       'productSKU': stockPositionCategoryProductsSearchResultList[index].productSKU ,
                                                         //                                                       'recentStockInwardDate': stockPositionCategoryProductsSearchResultList[index].productRecentStockInwardDate,
                                                         //                                                       'recentStockInwardQty': stockPositionCategoryProductsSearchResultList[index].productRecentStockInwardQty,
                                                         //                                                       'recentStockInwardTime': stockPositionCategoryProductsSearchResultList[index].productRecentStockInwardTime,
                                                         //                                                       'recentStockInwardTimeAsMilliSecondsSinceEpoch': stockPositionCategoryProductsSearchResultList[index].productRecentStockInwardTime,
                                                         //                                                       'recentStockInwardTimeStamp': stockPositionCategoryProductsSearchResultList[index].productRecentStockOutwardTimeAsMilliSecondsSinceEpoch,
                                                         //                                                       'recentStockOutwardDate': stockPositionCategoryProductsSearchResultList[index].productRecentStockOutwardDate,
                                                         //                                                       'recentStockOutwardQty': stockPositionCategoryProductsSearchResultList[index].productRecentStockOutwardQty,
                                                         //                                                       'recentStockOutwardTime': stockPositionCategoryProductsSearchResultList[index].productRecentStockOutwardTime,
                                                         //                                                       'recentStockOutwardTimeAsMilliSecondsSinceEpoch': stockPositionCategoryProductsSearchResultList[index].productRecentStockOutwardTimeAsMilliSecondsSinceEpoch,
                                                         //                                                       'recentStockOutwardTimeStamp': stockPositionCategoryProductsSearchResultList[index].productRecentStockOutwardTimeStamp,
                                                         //                                                       'recentStockPositionResetDate': stockPositionCategoryProductsSearchResultList[index].productRecentStockPositionResetDate,
                                                         //                                                       'recentStockPositionResetTime': stockPositionCategoryProductsSearchResultList[index].productRecentStockPositionResetTime,
                                                         //                                                       'recentStockPositionResetTimeStamp': stockPositionCategoryProductsSearchResultList[index].productRecentUpdateTimeStamp,
                                                         //                                                       'stockInwardTillDate': stockPositionCategoryProductsSearchResultList[index].productStockInwardTillDate,
                                                         //                                                       'stockOutwardTillDate': stockPositionCategoryProductsSearchResultList[index].productStockOutwardTillDate,
                                                         //                                                       'productStatus':'INACTIVE',
                                                         //                                                       'productOnlineStatus':stockPositionCategoryProductsSearchResultList[index].productOnlineStatus,
                                                         //                                                     })
                                                         //                                                 .then((value) {
                                                         //                                                   if (kDebugMode) {
                                                         //                                                     print(
                                                         //                                                         'Product Status Updated Successfully!!');
                                                         //                                                   }
                                                         //                                                   stockPositionCategoryProductsSearchResultList[index].productStatus = 'INACTIVE';
                                                         //                                                   print('Product Status After:' + stockPositionCategoryProductsSearchResultList[index].productStatus);
                                                         //                                                   setState(() {
                                                         //
                                                         //                                                   });
                                                         //                                                 });
                                                         //                                           }
                                                         //                                       }
                                                         //                         //             if(confirmIMProductDeletion)
                                                         //                         //             {
                                                         //                         //               FirebaseDatabase.instance
                                                         //                         //                   .ref()
                                                         //                         //                   .child('stores')
                                                         //                         //                   .child('KIRANAWALA_STORE_11')
                                                         //                         //                   .child('products')
                                                         //                         //                   .child(imSKUToUpdate.toString())
                                                         //                         //                   .remove()
                                                         //                         //                   .then((value) {
                                                         //                         //                 if (kDebugMode) {
                                                         //                         //                   print('Product Removed Successfully!!');
                                                         //                         //                 }
                                                         //                         //                 FirebaseFirestore.instance.collection('stores/KIRANAWALA_STORE_11/PRODUCTS').doc(imSKUToUpdate.toString()).delete().then((value)
                                                         //                         //                 {
                                                         //                         //                   if (kDebugMode) {
                                                         //                         //                     print('Product Removed Successfully');
                                                         //                         //                   }
                                                         //                         //
                                                         //                         //                   productMapForCategory.remove(imSKUToUpdate);
                                                         //                         //                   categoryProducts.clear();
                                                         //                         //                   productMapForCategory.forEach((key, value) {
                                                         //                         //                     categoryProducts.add(value);
                                                         //                         //                   });
                                                         //                         //
                                                         //                         //                   setState(() {
                                                         //                         //                     FocusScope.of(context).requestFocus(categoryProductListFocusNode);
                                                         //                         //                     scrollToItem(highlightedCategoryProductsListItemIndex);
                                                         //                         //                   });
                                                         //                         //                 }).catchError((value) {
                                                         //                         //                   if (kDebugMode) {
                                                         //                         //                     print('Product Could Not Be Removed. Please try again later!!');
                                                         //                         //                   }
                                                         //                         //                   setState(() {
                                                         //                         //                   });
                                                         //                         //                 });
                                                         //                         //               }).catchError((value){
                                                         //                         //                 if (kDebugMode) {
                                                         //                         //                   print('Product Could not be removed.');
                                                         //                         //                 }
                                                         //                         //               });
                                                         //                         //             }
                                                         //                         //           });
                                                         //                                 });
                                                         //                       },
                                                         //                       child: Center(
                                                         //                         child: FittedBox(
                                                         //                           fit: BoxFit.contain,
                                                         //                           child: Text(
                                                         //                             stockPositionCategoryProductsSearchResultList[index].productStatus,
                                                         //                             style: const TextStyle(
                                                         //                               fontFamily:
                                                         //                               'Montserrat',
                                                         //                               color: Colors.black,
                                                         //                               fontWeight:
                                                         //                               FontWeight.bold,
                                                         //                               fontSize: 36.0,
                                                         //                             ),
                                                         //                           ),
                                                         //                         ),
                                                         //                       ),
                                                         //                     ),
                                                         //                 ),
                                                         //               ),
                                                         //             )),
                                                         //         Expanded(
                                                         //             flex: 2,
                                                         //             child: SizedBox(
                                                         //               height: 60,
                                                         //               child: Padding(
                                                         //                 padding:
                                                         //                 const EdgeInsets.all(2.0),
                                                         //                 child: Container(
                                                         //                   decoration: BoxDecoration(
                                                         //                     shape: BoxShape.rectangle,
                                                         //                     borderRadius:
                                                         //                     BorderRadius.circular(
                                                         //                         4.0),
                                                         //                     border: Border.all(
                                                         //                         color: Colors.black),
                                                         //                     // color: Colors.grey
                                                         //                   ),
                                                         //                   child: Center(
                                                         //                     child: FittedBox(
                                                         //                       fit: BoxFit.contain,
                                                         //                       child: Text(
                                                         //                         stockPositionCategoryProductsSearchResultList[index].productOnlineStatus,
                                                         //                         style: const TextStyle(
                                                         //                           fontFamily:
                                                         //                           'Montserrat',
                                                         //                           color: Colors.black,
                                                         //                           fontWeight:
                                                         //                           FontWeight.bold,
                                                         //                           fontSize: 36.0,
                                                         //                         ),
                                                         //                       ),
                                                         //                     ),
                                                         //                   ),
                                                         //                 ),
                                                         //               ),
                                                         //             )),
                                                         //       ],
                                                         //     )
                                                         // ),
                                                         // Expanded(
                                                         //     flex: 2,
                                                         //     child:
                                                         //     Row(
                                                         //       children: [
                                                         //         Expanded(
                                                         //             flex: 2,
                                                         //             child: SizedBox(
                                                         //               height: 60,
                                                         //               child: Padding(
                                                         //                 padding:
                                                         //                 const EdgeInsets.all(2.0),
                                                         //                 child: Container(
                                                         //                   decoration: BoxDecoration(
                                                         //                       shape: BoxShape.rectangle,
                                                         //                       borderRadius:
                                                         //                       BorderRadius.circular(
                                                         //                           4.0),
                                                         //                       border: Border.all(
                                                         //                           color: Colors.black),
                                                         //                       // color: Colors.grey
                                                         //                   ),
                                                         //                   child: Center(
                                                         //                     child: FittedBox(
                                                         //                       fit: BoxFit.contain,
                                                         //                       child: Text(
                                                         //                         "${stockPositionCategoryProductsSearchResultList[index].productSKU}",
                                                         //                         style: const TextStyle(
                                                         //                           fontFamily:
                                                         //                           'Montserrat',
                                                         //                           color: Colors.black,
                                                         //                           fontWeight:
                                                         //                           FontWeight.bold,
                                                         //                           fontSize: 36.0,
                                                         //                         ),
                                                         //                       ),
                                                         //                     ),
                                                         //                   ),
                                                         //                 ),
                                                         //               ),
                                                         //             )),
                                                         //         Expanded(
                                                         //             flex: 2,
                                                         //             child: SizedBox(
                                                         //               height: 60,
                                                         //               child: Padding(
                                                         //                 padding:
                                                         //                 const EdgeInsets.all(2.0),
                                                         //                 child: Container(
                                                         //                   decoration: BoxDecoration(
                                                         //                       shape: BoxShape.rectangle,
                                                         //                       borderRadius:
                                                         //                       BorderRadius.circular(
                                                         //                           4.0),
                                                         //                       border: Border.all(
                                                         //                           color: Colors.black),
                                                         //                       // color: Colors.grey
                                                         //                   ),
                                                         //                   child: Center(
                                                         //                     child: FittedBox(
                                                         //                       fit: BoxFit.contain,
                                                         //                       child: Text(
                                                         //                         "${stockPositionCategoryProductsSearchResultList[index].productBarCode}",
                                                         //                         style: const TextStyle(
                                                         //                           fontFamily:
                                                         //                           'Montserrat',
                                                         //                           color: Colors.black,
                                                         //                           fontWeight:
                                                         //                           FontWeight.bold,
                                                         //                           fontSize: 36.0,
                                                         //                         ),
                                                         //                       ),
                                                         //                     ),
                                                         //                   ),
                                                         //                 ),
                                                         //               ),
                                                         //             )),
                                                         //       ],
                                                         //     )
                                                         // ),
                                                         // Expanded(
                                                         //     flex: 2,
                                                         //     child:
                                                         //     Row(
                                                         //       children: [
                                                         //         Expanded(
                                                         //             flex: 2,
                                                         //             child: SizedBox(
                                                         //               height: 60,
                                                         //               child: Padding(
                                                         //                 padding:
                                                         //                 const EdgeInsets.all(2.0),
                                                         //                 child: Container(
                                                         //                   decoration: BoxDecoration(
                                                         //                       shape: BoxShape.rectangle,
                                                         //                       borderRadius:
                                                         //                       BorderRadius.circular(
                                                         //                           4.0),
                                                         //                       border: Border.all(
                                                         //                           color: Colors.black),
                                                         //                       // color: Colors.grey
                                                         //                   ),
                                                         //                   child: Center(
                                                         //                     child: FittedBox(
                                                         //                       fit: BoxFit.contain,
                                                         //                       child: Text(
                                                         //                         "${stockPositionCategoryProductsSearchResultList[index].productCategory}",
                                                         //                         style: const TextStyle(
                                                         //                           fontFamily:
                                                         //                           'Montserrat',
                                                         //                           color: Colors.black,
                                                         //                           fontWeight:
                                                         //                           FontWeight.bold,
                                                         //                           fontSize: 36.0,
                                                         //                         ),
                                                         //                       ),
                                                         //                     ),
                                                         //                   ),
                                                         //                 ),
                                                         //               ),
                                                         //             )),
                                                         //         Expanded(
                                                         //             flex: 2,
                                                         //             child: SizedBox(
                                                         //               height: 60,
                                                         //               child: Padding(
                                                         //                 padding:
                                                         //                 const EdgeInsets.all(2.0),
                                                         //                 child: Container(
                                                         //                   decoration: BoxDecoration(
                                                         //                       shape: BoxShape.rectangle,
                                                         //                       borderRadius:
                                                         //                       BorderRadius.circular(
                                                         //                           4.0),
                                                         //                       border: Border.all(
                                                         //                           color: Colors.black),
                                                         //                       // color: Colors.grey
                                                         //                   ),
                                                         //                   child: Center(
                                                         //                     child: FittedBox(
                                                         //                       fit: BoxFit.contain,
                                                         //                       child: Text(
                                                         //                         "${stockPositionCategoryProductsSearchResultList[index].productBrand}",
                                                         //                         style: const TextStyle(
                                                         //                           fontFamily:
                                                         //                           'Montserrat',
                                                         //                           color: Colors.black,
                                                         //                           fontWeight:
                                                         //                           FontWeight.bold,
                                                         //                           fontSize: 36.0,
                                                         //                         ),
                                                         //                       ),
                                                         //                     ),
                                                         //                   ),
                                                         //                 ),
                                                         //               ),
                                                         //             )),
                                                         //       ],
                                                         //     )
                                                         // ),
                                                         // Expanded(
                                                         //     flex: 2,
                                                         //     child:
                                                         //     Row(
                                                         //       children: [
                                                         //         Expanded(
                                                         //             flex: 2,
                                                         //             child: SizedBox(
                                                         //               height: 60,
                                                         //               child: Padding(
                                                         //                 padding:
                                                         //                 const EdgeInsets.all(2.0),
                                                         //                 child: Container(
                                                         //                   decoration: BoxDecoration(
                                                         //                     shape: BoxShape.rectangle,
                                                         //                     borderRadius:
                                                         //                     BorderRadius.circular(
                                                         //                         4.0),
                                                         //                     border: Border.all(
                                                         //                         color: Colors.black),
                                                         //                     // color: Colors.grey
                                                         //                   ),
                                                         //                   child: Center(
                                                         //                     child: FittedBox(
                                                         //                       fit: BoxFit.contain,
                                                         //                       child: Text(
                                                         //                         "${stockPositionCategoryProductsSearchResultList[index].productStockInwardTillDate}",
                                                         //                         style: const TextStyle(
                                                         //                           fontFamily:
                                                         //                           'Montserrat',
                                                         //                           color: Colors.black,
                                                         //                           fontWeight:
                                                         //                           FontWeight.bold,
                                                         //                           fontSize: 36.0,
                                                         //                         ),
                                                         //                       ),
                                                         //                     ),
                                                         //                   ),
                                                         //                 ),
                                                         //               ),
                                                         //             )),
                                                         //         Expanded(
                                                         //             flex: 2,
                                                         //             child: SizedBox(
                                                         //               height: 60,
                                                         //               child: Padding(
                                                         //                 padding:
                                                         //                 const EdgeInsets.all(2.0),
                                                         //                 child: Container(
                                                         //                   decoration: BoxDecoration(
                                                         //                     shape: BoxShape.rectangle,
                                                         //                     borderRadius:
                                                         //                     BorderRadius.circular(
                                                         //                         4.0),
                                                         //                     border: Border.all(
                                                         //                         color: Colors.black),
                                                         //                     // color: Colors.grey
                                                         //                   ),
                                                         //                   child: Center(
                                                         //                     child: FittedBox(
                                                         //                       fit: BoxFit.contain,
                                                         //                       child: Text(
                                                         //                         "${stockPositionCategoryProductsSearchResultList[index].productStockOutwardTillDate }",
                                                         //                         style: const TextStyle(
                                                         //                           fontFamily:
                                                         //                           'Montserrat',
                                                         //                           color: Colors.black,
                                                         //                           fontWeight:
                                                         //                           FontWeight.bold,
                                                         //                           fontSize: 36.0,
                                                         //                         ),
                                                         //                       ),
                                                         //                     ),
                                                         //                   ),
                                                         //                 ),
                                                         //               ),
                                                         //             )),
                                                         //       ],
                                                         //     )
                                                         // ),
                                                         // Expanded(
                                                         //     flex: 2,
                                                         //     child:
                                                         //     Row(
                                                         //       children: [
                                                         //         Expanded(
                                                         //             flex: 2,
                                                         //             child: SizedBox(
                                                         //               height: 60,
                                                         //               child: Padding(
                                                         //                 padding:
                                                         //                 const EdgeInsets.all(2.0),
                                                         //                 child: Container(
                                                         //                   decoration: BoxDecoration(
                                                         //                     shape: BoxShape.rectangle,
                                                         //                     borderRadius:
                                                         //                     BorderRadius.circular(
                                                         //                         4.0),
                                                         //                     border: Border.all(
                                                         //                         color: Colors.black),
                                                         //                     // color: Colors.grey
                                                         //                   ),
                                                         //                   child: Center(
                                                         //                     child: FittedBox(
                                                         //                       fit: BoxFit.contain,
                                                         //                       child: Text(
                                                         //                         "${stockPositionCategoryProductsSearchResultList[index].productRecentStockPositionResetDate}",
                                                         //                         style: const TextStyle(
                                                         //                           fontFamily:
                                                         //                           'Montserrat',
                                                         //                           color: Colors.black,
                                                         //                           fontWeight:
                                                         //                           FontWeight.bold,
                                                         //                           fontSize: 36.0,
                                                         //                         ),
                                                         //                       ),
                                                         //                     ),
                                                         //                   ),
                                                         //                 ),
                                                         //               ),
                                                         //             )),
                                                         //         Expanded(
                                                         //             flex: 2,
                                                         //             child: SizedBox(
                                                         //               height: 60,
                                                         //               child: Padding(
                                                         //                 padding:
                                                         //                 const EdgeInsets.all(2.0),
                                                         //                 child: Container(
                                                         //                   decoration: BoxDecoration(
                                                         //                     shape: BoxShape.rectangle,
                                                         //                     borderRadius:
                                                         //                     BorderRadius.circular(
                                                         //                         4.0),
                                                         //                     border: Border.all(
                                                         //                         color: Colors.black),
                                                         //                     // color: Colors.grey
                                                         //                   ),
                                                         //                   child: Center(
                                                         //                     child: FittedBox(
                                                         //                       fit: BoxFit.contain,
                                                         //                       child: Text(
                                                         //                         "${stockPositionCategoryProductsSearchResultList[index].productRecentStockOutwardDate}",
                                                         //                         style: const TextStyle(
                                                         //                           fontFamily:
                                                         //                           'Montserrat',
                                                         //                           color: Colors.black,
                                                         //                           fontWeight:
                                                         //                           FontWeight.bold,
                                                         //                           fontSize: 36.0,
                                                         //                         ),
                                                         //                       ),
                                                         //                     ),
                                                         //                   ),
                                                         //                 ),
                                                         //               ),
                                                         //             )),
                                                         //       ],
                                                         //     )
                                                         // ),
                                                         // Expanded(
                                                         //     flex: 2,
                                                         //     child:
                                                         //     Row(
                                                         //       children: [
                                                         //         Expanded(
                                                         //             flex: 2,
                                                         //             child: SizedBox(
                                                         //               height: 60,
                                                         //               child: Padding(
                                                         //                 padding:
                                                         //                 const EdgeInsets.all(2.0),
                                                         //                 child: Container(
                                                         //                   decoration: BoxDecoration(
                                                         //                     shape: BoxShape.rectangle,
                                                         //                     borderRadius:
                                                         //                     BorderRadius.circular(
                                                         //                         4.0),
                                                         //                     border: Border.all(
                                                         //                         color: Colors.black),
                                                         //                     // color: Colors.grey
                                                         //                   ),
                                                         //                   child:
                                                         //                       ElevatedButton(
                                                         //                       style:ButtonStyle(
                                                         //                       backgroundColor:MaterialStatePropertyAll(Colors.yellow),
                                                         //                       ),
                                                         //                       onPressed: (){
                                                         //                                   Future<void> future =  showModalBottomSheet(
                                                         //                                       context: context,
                                                         //                                       builder: (BuildContext context) {
                                                         //                                         return BottomSheet(
                                                         //                                             onClosing: () {
                                                         //
                                                         //                                             },
                                                         //                                             builder: (BuildContext context) {
                                                         //                                               return ShowModalConfirmProductStatusUpdate();
                                                         //                                             });
                                                         //                                       });
                                                         //                                   future.then((dynamic value){
                                                         //                                     bool confirmProductStatusUpdate = value;
                                                         //                                     print(stockPositionCategoryProductsSearchResultList[index].productSKU.toString());
                                                         //                                     print(stockPositionCategoryProductsSearchResultList[index].productBarCode.toString());
                                                         //                                     print(stockPositionCategoryProductsSearchResultList[index].productName.toString());
                                                         //                                     print('PRODUCT STATUS UPDATE CONFIRMATION:' + confirmProductStatusUpdate.toString());
                                                         //                                     if(confirmProductStatusUpdate)
                                                         //                                       {
                                                         //                                         print('Product Status Before:' + stockPositionCategoryProductsSearchResultList[index].productStatus);
                                                         //                                         if(stockPositionCategoryProductsSearchResultList[index].productStatus == 'INACTIVE')
                                                         //                                           {
                                                         //                                             FirebaseDatabase.instance
                                                         //                                                 .ref()
                                                         //                                                 .child('stores')
                                                         //                                                 .child('KIRANAWALA_STORE_11')
                                                         //                                                 .child('stockPosition')
                                                         //                                                 .child(stockPositionCategoryProductsSearchResultList[index].productSKU.toString())
                                                         //                                                 .set({
                                                         //                                                       'milliSecondsSinceEpoch': stockPositionCategoryProductsSearchResultList[index].productRecentStockOutwardTimeAsMilliSecondsSinceEpoch,
                                                         //                                                       'productBarCode': stockPositionCategoryProductsSearchResultList[index].productBarCode.toString(),
                                                         //                                                       'productBrand': stockPositionCategoryProductsSearchResultList[index].productBrand.toString(),
                                                         //                                                       'productCategory': stockPositionCategoryProductsSearchResultList[index].productCategory.toString(),
                                                         //                                                       'productImageURL': stockPositionCategoryProductsSearchResultList[index].productImageURL.toString(),
                                                         //                                                       'productName': stockPositionCategoryProductsSearchResultList[index].productName.toUpperCase(),
                                                         //                                                       'productPrice': stockPositionCategoryProductsSearchResultList[index].productPrice,
                                                         //                                                       'productSKU': stockPositionCategoryProductsSearchResultList[index].productSKU ,
                                                         //                                                       'recentStockInwardDate': stockPositionCategoryProductsSearchResultList[index].productRecentStockInwardDate,
                                                         //                                                       'recentStockInwardQty': stockPositionCategoryProductsSearchResultList[index].productRecentStockInwardQty,
                                                         //                                                       'recentStockInwardTime': stockPositionCategoryProductsSearchResultList[index].productRecentStockInwardTime,
                                                         //                                                       'recentStockInwardTimeAsMilliSecondsSinceEpoch': stockPositionCategoryProductsSearchResultList[index].productRecentStockInwardTime,
                                                         //                                                       'recentStockInwardTimeStamp': stockPositionCategoryProductsSearchResultList[index].productRecentStockOutwardTimeAsMilliSecondsSinceEpoch,
                                                         //                                                       'recentStockOutwardDate': stockPositionCategoryProductsSearchResultList[index].productRecentStockOutwardDate,
                                                         //                                                       'recentStockOutwardQty': stockPositionCategoryProductsSearchResultList[index].productRecentStockOutwardQty,
                                                         //                                                       'recentStockOutwardTime': stockPositionCategoryProductsSearchResultList[index].productRecentStockOutwardTime,
                                                         //                                                       'recentStockOutwardTimeAsMilliSecondsSinceEpoch': stockPositionCategoryProductsSearchResultList[index].productRecentStockOutwardTimeAsMilliSecondsSinceEpoch,
                                                         //                                                       'recentStockOutwardTimeStamp': stockPositionCategoryProductsSearchResultList[index].productRecentStockOutwardTimeStamp,
                                                         //                                                       'recentStockPositionResetDate': stockPositionCategoryProductsSearchResultList[index].productRecentStockPositionResetDate,
                                                         //                                                       'recentStockPositionResetTime': stockPositionCategoryProductsSearchResultList[index].productRecentStockPositionResetTime,
                                                         //                                                       'recentStockPositionResetTimeStamp': stockPositionCategoryProductsSearchResultList[index].productRecentUpdateTimeStamp,
                                                         //                                                       'stockInwardTillDate': stockPositionCategoryProductsSearchResultList[index].productStockInwardTillDate,
                                                         //                                                       'stockOutwardTillDate': stockPositionCategoryProductsSearchResultList[index].productStockOutwardTillDate,
                                                         //                                                       'productStatus':'ACTIVE',
                                                         //                                                       'productOnlineStatus':stockPositionCategoryProductsSearchResultList[index].productOnlineStatus,
                                                         //                                                     })
                                                         //                                                 .then((value) {
                                                         //                                                     if (kDebugMode) {
                                                         //                                                       print(
                                                         //                                                           'Product Status Updated Successfully!!');
                                                         //                                                     }
                                                         //                                                     stockPositionCategoryProductsSearchResultList[index].productStatus = 'ACTIVE';
                                                         //                                                     print('Product Status After:' + stockPositionCategoryProductsSearchResultList[index].productStatus);
                                                         //                                                     setState(() {
                                                         //                                                     });
                                                         //                                                 });
                                                         //                                           }
                                                         //                                         else
                                                         //                                           {
                                                         //                                             FirebaseDatabase.instance
                                                         //                                                 .ref()
                                                         //                                                 .child('stores')
                                                         //                                                 .child('KIRANAWALA_STORE_11')
                                                         //                                                 .child('stockPosition')
                                                         //                                                 .child(stockPositionCategoryProductsSearchResultList[index].productSKU.toString())
                                                         //                                                 .set({
                                                         //                                                       'milliSecondsSinceEpoch': stockPositionCategoryProductsSearchResultList[index].productRecentStockOutwardTimeAsMilliSecondsSinceEpoch,
                                                         //                                                       'productBarCode': stockPositionCategoryProductsSearchResultList[index].productBarCode.toString(),
                                                         //                                                       'productBrand': stockPositionCategoryProductsSearchResultList[index].productBrand.toString(),
                                                         //                                                       'productCategory': stockPositionCategoryProductsSearchResultList[index].productCategory.toString(),
                                                         //                                                       'productImageURL': stockPositionCategoryProductsSearchResultList[index].productImageURL.toString(),
                                                         //                                                       'productName': stockPositionCategoryProductsSearchResultList[index].productName.toUpperCase(),
                                                         //                                                       'productPrice': stockPositionCategoryProductsSearchResultList[index].productPrice,
                                                         //                                                       'productSKU': stockPositionCategoryProductsSearchResultList[index].productSKU ,
                                                         //                                                       'recentStockInwardDate': stockPositionCategoryProductsSearchResultList[index].productRecentStockInwardDate,
                                                         //                                                       'recentStockInwardQty': stockPositionCategoryProductsSearchResultList[index].productRecentStockInwardQty,
                                                         //                                                       'recentStockInwardTime': stockPositionCategoryProductsSearchResultList[index].productRecentStockInwardTime,
                                                         //                                                       'recentStockInwardTimeAsMilliSecondsSinceEpoch': stockPositionCategoryProductsSearchResultList[index].productRecentStockInwardTime,
                                                         //                                                       'recentStockInwardTimeStamp': stockPositionCategoryProductsSearchResultList[index].productRecentStockOutwardTimeAsMilliSecondsSinceEpoch,
                                                         //                                                       'recentStockOutwardDate': stockPositionCategoryProductsSearchResultList[index].productRecentStockOutwardDate,
                                                         //                                                       'recentStockOutwardQty': stockPositionCategoryProductsSearchResultList[index].productRecentStockOutwardQty,
                                                         //                                                       'recentStockOutwardTime': stockPositionCategoryProductsSearchResultList[index].productRecentStockOutwardTime,
                                                         //                                                       'recentStockOutwardTimeAsMilliSecondsSinceEpoch': stockPositionCategoryProductsSearchResultList[index].productRecentStockOutwardTimeAsMilliSecondsSinceEpoch,
                                                         //                                                       'recentStockOutwardTimeStamp': stockPositionCategoryProductsSearchResultList[index].productRecentStockOutwardTimeStamp,
                                                         //                                                       'recentStockPositionResetDate': stockPositionCategoryProductsSearchResultList[index].productRecentStockPositionResetDate,
                                                         //                                                       'recentStockPositionResetTime': stockPositionCategoryProductsSearchResultList[index].productRecentStockPositionResetTime,
                                                         //                                                       'recentStockPositionResetTimeStamp': stockPositionCategoryProductsSearchResultList[index].productRecentUpdateTimeStamp,
                                                         //                                                       'stockInwardTillDate': stockPositionCategoryProductsSearchResultList[index].productStockInwardTillDate,
                                                         //                                                       'stockOutwardTillDate': stockPositionCategoryProductsSearchResultList[index].productStockOutwardTillDate,
                                                         //                                                       'productStatus':'INACTIVE',
                                                         //                                                       'productOnlineStatus':stockPositionCategoryProductsSearchResultList[index].productOnlineStatus,
                                                         //                                                     })
                                                         //                                                 .then((value) {
                                                         //                                                   if (kDebugMode) {
                                                         //                                                     print(
                                                         //                                                         'Product Status Updated Successfully!!');
                                                         //                                                   }
                                                         //                                                   stockPositionCategoryProductsSearchResultList[index].productStatus = 'INACTIVE';
                                                         //                                                   print('Product Status After:' + stockPositionCategoryProductsSearchResultList[index].productStatus);
                                                         //                                                   setState(() {
                                                         //
                                                         //                                                   });
                                                         //                                                 });
                                                         //                                           }
                                                         //                                       }
                                                         //                         //             if(confirmIMProductDeletion)
                                                         //                         //             {
                                                         //                         //               FirebaseDatabase.instance
                                                         //                         //                   .ref()
                                                         //                         //                   .child('stores')
                                                         //                         //                   .child('KIRANAWALA_STORE_11')
                                                         //                         //                   .child('products')
                                                         //                         //                   .child(imSKUToUpdate.toString())
                                                         //                         //                   .remove()
                                                         //                         //                   .then((value) {
                                                         //                         //                 if (kDebugMode) {
                                                         //                         //                   print('Product Removed Successfully!!');
                                                         //                         //                 }
                                                         //                         //                 FirebaseFirestore.instance.collection('stores/KIRANAWALA_STORE_11/PRODUCTS').doc(imSKUToUpdate.toString()).delete().then((value)
                                                         //                         //                 {
                                                         //                         //                   if (kDebugMode) {
                                                         //                         //                     print('Product Removed Successfully');
                                                         //                         //                   }
                                                         //                         //
                                                         //                         //                   productMapForCategory.remove(imSKUToUpdate);
                                                         //                         //                   categoryProducts.clear();
                                                         //                         //                   productMapForCategory.forEach((key, value) {
                                                         //                         //                     categoryProducts.add(value);
                                                         //                         //                   });
                                                         //                         //
                                                         //                         //                   setState(() {
                                                         //                         //                     FocusScope.of(context).requestFocus(categoryProductListFocusNode);
                                                         //                         //                     scrollToItem(highlightedCategoryProductsListItemIndex);
                                                         //                         //                   });
                                                         //                         //                 }).catchError((value) {
                                                         //                         //                   if (kDebugMode) {
                                                         //                         //                     print('Product Could Not Be Removed. Please try again later!!');
                                                         //                         //                   }
                                                         //                         //                   setState(() {
                                                         //                         //                   });
                                                         //                         //                 });
                                                         //                         //               }).catchError((value){
                                                         //                         //                 if (kDebugMode) {
                                                         //                         //                   print('Product Could not be removed.');
                                                         //                         //                 }
                                                         //                         //               });
                                                         //                         //             }
                                                         //                         //           });
                                                         //                                 });
                                                         //                       },
                                                         //                       child: Center(
                                                         //                         child: FittedBox(
                                                         //                           fit: BoxFit.contain,
                                                         //                           child: Text(
                                                         //                             stockPositionCategoryProductsSearchResultList[index].productStatus,
                                                         //                             style: const TextStyle(
                                                         //                               fontFamily:
                                                         //                               'Montserrat',
                                                         //                               color: Colors.black,
                                                         //                               fontWeight:
                                                         //                               FontWeight.bold,
                                                         //                               fontSize: 36.0,
                                                         //                             ),
                                                         //                           ),
                                                         //                         ),
                                                         //                       ),
                                                         //                     ),
                                                         //                 ),
                                                         //               ),
                                                         //             )),
                                                         //         Expanded(
                                                         //             flex: 2,
                                                         //             child: SizedBox(
                                                         //               height: 60,
                                                         //               child: Padding(
                                                         //                 padding:
                                                         //                 const EdgeInsets.all(2.0),
                                                         //                 child: Container(
                                                         //                   decoration: BoxDecoration(
                                                         //                     shape: BoxShape.rectangle,
                                                         //                     borderRadius:
                                                         //                     BorderRadius.circular(
                                                         //                         4.0),
                                                         //                     border: Border.all(
                                                         //                         color: Colors.black),
                                                         //                     // color: Colors.grey
                                                         //                   ),
                                                         //                   child: Center(
                                                         //                     child: FittedBox(
                                                         //                       fit: BoxFit.contain,
                                                         //                       child: Text(
                                                         //                         stockPositionCategoryProductsSearchResultList[index].productOnlineStatus,
                                                         //                         style: const TextStyle(
                                                         //                           fontFamily:
                                                         //                           'Montserrat',
                                                         //                           color: Colors.black,
                                                         //                           fontWeight:
                                                         //                           FontWeight.bold,
                                                         //                           fontSize: 36.0,
                                                         //                         ),
                                                         //                       ),
                                                         //                     ),
                                                         //                   ),
                                                         //                 ),
                                                         //               ),
                                                         //             )),
                                                         //       ],
                                                         //     )
                                                         // ),
                                                         // Expanded(
                                                         //     flex: 2,
                                                         //     child:
                                                         //     Row(
                                                         //       children: [
                                                         //         Expanded(
                                                         //             flex: 2,
                                                         //             child: SizedBox(
                                                         //               height: 60,
                                                         //               child: Padding(
                                                         //                 padding:
                                                         //                 const EdgeInsets.all(2.0),
                                                         //                 child: Container(
                                                         //                   decoration: BoxDecoration(
                                                         //                       shape: BoxShape.rectangle,
                                                         //                       borderRadius:
                                                         //                       BorderRadius.circular(
                                                         //                           4.0),
                                                         //                       border: Border.all(
                                                         //                           color: Colors.black),
                                                         //                       // color: Colors.grey
                                                         //                   ),
                                                         //                   child: Center(
                                                         //                     child: FittedBox(
                                                         //                       fit: BoxFit.contain,
                                                         //                       child: Text(
                                                         //                         "${stockPositionCategoryProductsSearchResultList[index].productSKU}",
                                                         //                         style: const TextStyle(
                                                         //                           fontFamily:
                                                         //                           'Montserrat',
                                                         //                           color: Colors.black,
                                                         //                           fontWeight:
                                                         //                           FontWeight.bold,
                                                         //                           fontSize: 36.0,
                                                         //                         ),
                                                         //                       ),
                                                         //                     ),
                                                         //                   ),
                                                         //                 ),
                                                         //               ),
                                                         //             )),
                                                         //         Expanded(
                                                         //             flex: 2,
                                                         //             child: SizedBox(
                                                         //               height: 60,
                                                         //               child: Padding(
                                                         //                 padding:
                                                         //                 const EdgeInsets.all(2.0),
                                                         //                 child: Container(
                                                         //                   decoration: BoxDecoration(
                                                         //                       shape: BoxShape.rectangle,
                                                         //                       borderRadius:
                                                         //                       BorderRadius.circular(
                                                         //                           4.0),
                                                         //                       border: Border.all(
                                                         //                           color: Colors.black),
                                                         //                       // color: Colors.grey
                                                         //                   ),
                                                         //                   child: Center(
                                                         //                     child: FittedBox(
                                                         //                       fit: BoxFit.contain,
                                                         //                       child: Text(
                                                         //                         "${stockPositionCategoryProductsSearchResultList[index].productBarCode}",
                                                         //                         style: const TextStyle(
                                                         //                           fontFamily:
                                                         //                           'Montserrat',
                                                         //                           color: Colors.black,
                                                         //                           fontWeight:
                                                         //                           FontWeight.bold,
                                                         //                           fontSize: 36.0,
                                                         //                         ),
                                                         //                       ),
                                                         //                     ),
                                                         //                   ),
                                                         //                 ),
                                                         //               ),
                                                         //             )),
                                                         //       ],
                                                         //     )
                                                         // ),
                                                         // Expanded(
                                                         //     flex: 2,
                                                         //     child:
                                                         //     Row(
                                                         //       children: [
                                                         //         Expanded(
                                                         //             flex: 2,
                                                         //             child: SizedBox(
                                                         //               height: 60,
                                                         //               child: Padding(
                                                         //                 padding:
                                                         //                 const EdgeInsets.all(2.0),
                                                         //                 child: Container(
                                                         //                   decoration: BoxDecoration(
                                                         //                       shape: BoxShape.rectangle,
                                                         //                       borderRadius:
                                                         //                       BorderRadius.circular(
                                                         //                           4.0),
                                                         //                       border: Border.all(
                                                         //                           color: Colors.black),
                                                         //                       // color: Colors.grey
                                                         //                   ),
                                                         //                   child: Center(
                                                         //                     child: FittedBox(
                                                         //                       fit: BoxFit.contain,
                                                         //                       child: Text(
                                                         //                         "${stockPositionCategoryProductsSearchResultList[index].productCategory}",
                                                         //                         style: const TextStyle(
                                                         //                           fontFamily:
                                                         //                           'Montserrat',
                                                         //                           color: Colors.black,
                                                         //                           fontWeight:
                                                         //                           FontWeight.bold,
                                                         //                           fontSize: 36.0,
                                                         //                         ),
                                                         //                       ),
                                                         //                     ),
                                                         //                   ),
                                                         //                 ),
                                                         //               ),
                                                         //             )),
                                                         //         Expanded(
                                                         //             flex: 2,
                                                         //             child: SizedBox(
                                                         //               height: 60,
                                                         //               child: Padding(
                                                         //                 padding:
                                                         //                 const EdgeInsets.all(2.0),
                                                         //                 child: Container(
                                                         //                   decoration: BoxDecoration(
                                                         //                       shape: BoxShape.rectangle,
                                                         //                       borderRadius:
                                                         //                       BorderRadius.circular(
                                                         //                           4.0),
                                                         //                       border: Border.all(
                                                         //                           color: Colors.black),
                                                         //                       // color: Colors.grey
                                                         //                   ),
                                                         //                   child: Center(
                                                         //                     child: FittedBox(
                                                         //                       fit: BoxFit.contain,
                                                         //                       child: Text(
                                                         //                         "${stockPositionCategoryProductsSearchResultList[index].productBrand}",
                                                         //                         style: const TextStyle(
                                                         //                           fontFamily:
                                                         //                           'Montserrat',
                                                         //                           color: Colors.black,
                                                         //                           fontWeight:
                                                         //                           FontWeight.bold,
                                                         //                           fontSize: 36.0,
                                                         //                         ),
                                                         //                       ),
                                                         //                     ),
                                                         //                   ),
                                                         //                 ),
                                                         //               ),
                                                         //             )),
                                                         //       ],
                                                         //     )
                                                         // ),
                                                         // Expanded(
                                                         //     flex: 2,
                                                         //     child:
                                                         //     Row(
                                                         //       children: [
                                                         //         Expanded(
                                                         //             flex: 2,
                                                         //             child: SizedBox(
                                                         //               height: 60,
                                                         //               child: Padding(
                                                         //                 padding:
                                                         //                 const EdgeInsets.all(2.0),
                                                         //                 child: Container(
                                                         //                   decoration: BoxDecoration(
                                                         //                     shape: BoxShape.rectangle,
                                                         //                     borderRadius:
                                                         //                     BorderRadius.circular(
                                                         //                         4.0),
                                                         //                     border: Border.all(
                                                         //                         color: Colors.black),
                                                         //                     // color: Colors.grey
                                                         //                   ),
                                                         //                   child: Center(
                                                         //                     child: FittedBox(
                                                         //                       fit: BoxFit.contain,
                                                         //                       child: Text(
                                                         //                         "${stockPositionCategoryProductsSearchResultList[index].productStockInwardTillDate}",
                                                         //                         style: const TextStyle(
                                                         //                           fontFamily:
                                                         //                           'Montserrat',
                                                         //                           color: Colors.black,
                                                         //                           fontWeight:
                                                         //                           FontWeight.bold,
                                                         //                           fontSize: 36.0,
                                                         //                         ),
                                                         //                       ),
                                                         //                     ),
                                                         //                   ),
                                                         //                 ),
                                                         //               ),
                                                         //             )),
                                                         //         Expanded(
                                                         //             flex: 2,
                                                         //             child: SizedBox(
                                                         //               height: 60,
                                                         //               child: Padding(
                                                         //                 padding:
                                                         //                 const EdgeInsets.all(2.0),
                                                         //                 child: Container(
                                                         //                   decoration: BoxDecoration(
                                                         //                     shape: BoxShape.rectangle,
                                                         //                     borderRadius:
                                                         //                     BorderRadius.circular(
                                                         //                         4.0),
                                                         //                     border: Border.all(
                                                         //                         color: Colors.black),
                                                         //                     // color: Colors.grey
                                                         //                   ),
                                                         //                   child: Center(
                                                         //                     child: FittedBox(
                                                         //                       fit: BoxFit.contain,
                                                         //                       child: Text(
                                                         //                         "${stockPositionCategoryProductsSearchResultList[index].productStockOutwardTillDate }",
                                                         //                         style: const TextStyle(
                                                         //                           fontFamily:
                                                         //                           'Montserrat',
                                                         //                           color: Colors.black,
                                                         //                           fontWeight:
                                                         //                           FontWeight.bold,
                                                         //                           fontSize: 36.0,
                                                         //                         ),
                                                         //                       ),
                                                         //                     ),
                                                         //                   ),
                                                         //                 ),
                                                         //               ),
                                                         //             )),
                                                         //       ],
                                                         //     )
                                                         // ),
                                                         // Expanded(
                                                         //     flex: 2,
                                                         //     child:
                                                         //     Row(
                                                         //       children: [
                                                         //         Expanded(
                                                         //             flex: 2,
                                                         //             child: SizedBox(
                                                         //               height: 60,
                                                         //               child: Padding(
                                                         //                 padding:
                                                         //                 const EdgeInsets.all(2.0),
                                                         //                 child: Container(
                                                         //                   decoration: BoxDecoration(
                                                         //                     shape: BoxShape.rectangle,
                                                         //                     borderRadius:
                                                         //                     BorderRadius.circular(
                                                         //                         4.0),
                                                         //                     border: Border.all(
                                                         //                         color: Colors.black),
                                                         //                     // color: Colors.grey
                                                         //                   ),
                                                         //                   child: Center(
                                                         //                     child: FittedBox(
                                                         //                       fit: BoxFit.contain,
                                                         //                       child: Text(
                                                         //                         "${stockPositionCategoryProductsSearchResultList[index].productRecentStockPositionResetDate}",
                                                         //                         style: const TextStyle(
                                                         //                           fontFamily:
                                                         //                           'Montserrat',
                                                         //                           color: Colors.black,
                                                         //                           fontWeight:
                                                         //                           FontWeight.bold,
                                                         //                           fontSize: 36.0,
                                                         //                         ),
                                                         //                       ),
                                                         //                     ),
                                                         //                   ),
                                                         //                 ),
                                                         //               ),
                                                         //             )),
                                                         //         Expanded(
                                                         //             flex: 2,
                                                         //             child: SizedBox(
                                                         //               height: 60,
                                                         //               child: Padding(
                                                         //                 padding:
                                                         //                 const EdgeInsets.all(2.0),
                                                         //                 child: Container(
                                                         //                   decoration: BoxDecoration(
                                                         //                     shape: BoxShape.rectangle,
                                                         //                     borderRadius:
                                                         //                     BorderRadius.circular(
                                                         //                         4.0),
                                                         //                     border: Border.all(
                                                         //                         color: Colors.black),
                                                         //                     // color: Colors.grey
                                                         //                   ),
                                                         //                   child: Center(
                                                         //                     child: FittedBox(
                                                         //                       fit: BoxFit.contain,
                                                         //                       child: Text(
                                                         //                         "${stockPositionCategoryProductsSearchResultList[index].productRecentStockOutwardDate}",
                                                         //                         style: const TextStyle(
                                                         //                           fontFamily:
                                                         //                           'Montserrat',
                                                         //                           color: Colors.black,
                                                         //                           fontWeight:
                                                         //                           FontWeight.bold,
                                                         //                           fontSize: 36.0,
                                                         //                         ),
                                                         //                       ),
                                                         //                     ),
                                                         //                   ),
                                                         //                 ),
                                                         //               ),
                                                         //             )),
                                                         //       ],
                                                         //     )
                                                         // ),
                                                       ],
                                                     ),
                                                   ),
                                                 ]
                                             ),
                                           ),
                                         ],
                                       ),
                                     ));
                               }),
                         ),
                         SizedBox(
                           height: appBar.preferredSize.height * 1,
                           width: MediaQuery.of(context).size.width,
                           child:
                            Container(
                                margin: const EdgeInsets.all(2.0),
                            decoration: BoxDecoration(
                            shape: BoxShape.rectangle,
                            border: Border.all(
                            color: Colors.black),
                            color: Colors.grey
                            ),
                            child: ElevatedButton(

                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.grey,
                              shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.zero,
                            ),
                            ),
                            onPressed:(){},
                            child: Center(
                              child: FittedBox(
                                fit: BoxFit.contain,
                                child: Text('CONFIRM ORDER',
                                  style: const TextStyle(
                                    fontFamily: 'Montserrat',
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 24.0,
                                  ),
                                )
                              ),
                            )))
                  )
                  ])):
                 Column(
                   mainAxisAlignment: MainAxisAlignment.center,
                   crossAxisAlignment: CrossAxisAlignment.center,
                     children: [
                       SizedBox(
                         height: appBar.preferredSize.height * 1,
                         width: MediaQuery.of(context).size.width,
                         child:
                         Container(
                           decoration: BoxDecoration(
                               shape: BoxShape.rectangle,
                               border: Border.all(
                                   color: Colors.black),
                               color: Colors.grey
                           ),
                           child: ElevatedButton(
                             style: ElevatedButton.styleFrom(
                               shape: RoundedRectangleBorder(
                                 borderRadius: BorderRadius.zero,
                               ),
                             ),
                             onPressed:(){
                               Navigator.of(context).pop(null);
                               Navigator.of(context).push<dynamic>(
                                 MaterialPageRoute<dynamic>(
                                   builder:(BuildContext context){
                                     return OnlineStoreHome();
                                   }
                                 )
                               );
                             },
                             child: Center(
                               child:
                               FittedBox(
                                   fit: BoxFit.contain,
                                   child:
                                     Text('START SHOPPING',
                                       style: TextStyle(
                                         fontFamily:
                                         'Montserrat',
                                         color: Colors.black,
                                         fontWeight:
                                         FontWeight.bold,
                                       ),
                                     ),
                                   ),
                             )
                               ),
                             ),)
                  ]
                           );
                  }
                            ),
                          )
    ))
    );
    }
  }
