import 'package:ansimart/admin-home-page.dart';
import 'package:ansimart/point-of-sale-android-ver1.dart';
import 'package:ansimart/point-of-sale/pos-android.dart';
import 'package:ansimart/show-billed-products-2.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:just_audio/just_audio.dart';
import 'package:ansimart/home-page-list-view-search.dart';
import 'package:ansimart/point-of-sale-2.dart';
import 'package:ansimart/point-of-sale/barcode-scanner.dart';
import 'package:ansimart/point-of-sale/pos-request-qty.dart';
import 'package:ansimart/product-update-options.dart';
import 'package:ansimart/product-update-request-barcode.dart';
import 'package:ansimart/request-number.dart';
import 'package:ansimart/retrieve-and-show-stock-inward-for-date-standalone2.dart';
import 'package:ansimart/select-supplier-and-show-stock-inwards.dart';
import 'package:ansimart/show-barcode-duplicates.dart';
import 'package:ansimart/show-customer-invoice-summary.dart';
import 'package:ansimart/show-customers.dart';
import 'package:ansimart/show-daily-payments.dart';
import 'package:ansimart/show-invoices-request-customer-mobile-number.dart';
import 'package:ansimart/show-stock-inward-invoices.dart';
import 'package:ansimart/show-stock-outward-invoices-pos.dart';
import 'package:ansimart/show-stock-outward-products-invoices-standalone.dart';
import 'package:ansimart/store-admin.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:intl/intl.dart';
import 'package:ansimart/add-payment.dart';
import 'package:ansimart/add-product-with-barcode.dart';
import 'package:ansimart/add-product-without-barcode.dart';
import 'dart:io' show Platform;
import 'algolia-product-name-lookup-standalone.dart';
import 'algolia-search-android.dart';
import 'inventory-cleaner.dart';
import 'inventory-manager-show-product-details.dart';
import 'main.dart';
import 'package:mobile_number/mobile_number.dart';
import 'message.dart';
import 'message_list.dart';
// import 'permissions.dart';
import 'token_monitor.dart';
import 'package:permission_handler/permission_handler.dart';
import 'firebase_options.dart';
// import 'package:print_bluetooth_thermal/print_bluetooth_thermal.dart';
import 'package:esc_pos_utils_plus/esc_pos_utils_plus.dart';

FocusNode productBarcodeInputFocusNode = new FocusNode();
FocusNode posBarCodeTextFormFieldFocusNode = new FocusNode();
FocusNode posBarCodeTextInputFocusNode = new FocusNode();

// Map<String, dynamic> selectedCustomerDetails = {};
bool creditCustomerDetailsAvailable = false;

FocusNode productImageFocusNode = new FocusNode();
FocusNode productDetailsFocusNode = new FocusNode();
FocusNode addProductWithBarCodeButtonFocusNode = new FocusNode();
FocusNode addProductWithoutBarCodeButtonFocusNode = new FocusNode();

bool productSnapshotListAvailable = false;
bool productSnapshotListLoading = false;

String adminMobileNumber = 'UNKNOWN NUMBER';
String _phoneStatePermission = 'NOT GRANTED';
String invoiceId = '';
String invoiceDate = '';
String invoiceTime = '';
// String customerMobileNumber = '';
String customerName = '';


// List<dynamic> productListFromSelectedInvoice = [];
// dynamic selectedStockOutwardInvoice = {};
// dynamic stockOutwardInvoiceDetails = {};

List<dynamic> productSnapshotList = [];
Map<dynamic, dynamic> productSnapshotMap = {};

int skuToUpdate = 0;

class InventoryManager extends StatefulWidget {
  final String title = "KIRANAWALA";

  const InventoryManager({super.key});


  @override
  _InventoryManagerState createState() =>
      _InventoryManagerState();
}

class _InventoryManagerState extends State<InventoryManager> {
  _InventoryManagerState() : super();
  bool showingNotification = false;
  String? _token;
  String? initialMessage;
  bool _resolved = false;

  String _mobileNumber = '';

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

  TextEditingController productBarCodeTextEditingController = new TextEditingController();
  TextEditingController noBarCodeProductPriceTextEditingController = new TextEditingController();


  List<dynamic> posSearchTextResultList = [];

  bool productSnapshotListAvailable = false;
  bool productSnapshotListLoading = false;


  TextEditingController posBarCodeSearchTextEditingController = new TextEditingController();

  // String productBarCodeInput = '';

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


  List<dynamic> billedProducts = [];
  double requiredQty = 1;
  bool searchingBarCode = false;
  bool processingCart = false;

  final ItemScrollController cartProductListItemScrollController = ItemScrollController();
  final ScrollOffsetController cartProductListScrollOffsetController = ScrollOffsetController();
  final ItemPositionsListener cartProductListItemPositionsListener = ItemPositionsListener.create();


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
          return AlgoliaSearchAndroid();
        })).then((POSTextBasedProductLookupReturnedValue) {
      if (POSTextBasedProductLookupReturnedValue != null) {
        stockPositionProductDetails textBasedProductLookupResult = POSTextBasedProductLookupReturnedValue;

        stockPositionProductSearchResult = POSTextBasedProductLookupReturnedValue;
        print(stockPositionProductSearchResult.productSKU.toString());
        print(stockPositionProductSearchResult.productName.toString());

          // playAddToCartSound();
          imProductFound = true;
          stockPositionBarCodeSearchResultsMap = {};
          stockPositionBarCodeSearchResultsList = [];


          Navigator.of(context).pop(null);
          Navigator.of(context).push<dynamic>(
              MaterialPageRoute(builder: (BuildContext context) {
                return InventoryManagerShowProductDetails();
              }));
      }
      {
        setState(() {
          retrievingProductDetails = false;
          searchingBarCode = false;
          FocusScope.of(context).requestFocus(productBarcodeInputFocusNode);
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
          print('PointOfSale -> getBarCode -> UpdateProductRequestBarCode -> returned Value -> ' + value.toString());
      if(value != null)
      {
        productBarCodeInput = value.toString().toLowerCase();
        if(productBarCodeInput.isNotEmpty)
        {
          // if(!kIsWeb)
          // {
            getProductDetailsFromFirebase();
          // }
          // else
          // {
          //   getProductDetailsFromCache();
          // }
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
          stockPositionBarCodeSearchResultsMap = {};
          stockPositionBarCodeSearchResultsList = [];

          Navigator.of(context).pop(null);
          Navigator.of(context).push<dynamic>(
              MaterialPageRoute(builder: (BuildContext context) {
                return InventoryManagerShowProductDetails();
              }));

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
              stockPositionBarCodeSearchResultsMap = {};
              stockPositionBarCodeSearchResultsList = [];

              Navigator.of(context).pop(null);
              Navigator.of(context).push<dynamic>(
                  MaterialPageRoute(builder: (BuildContext context) {
                    return InventoryManagerShowProductDetails();
                  }));
            }
            else {
              imProductFound = false;
              searchingBarCode = false;
              Navigator.of(context).pop(null);
              Navigator.of(context).push<dynamic>(
                  MaterialPageRoute<dynamic>(
                      builder:(BuildContext context){
                        return InventoryManager();
                      }
                  )
              );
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
        setState(() {
          FocusScope.of(context).requestFocus(productBarcodeInputFocusNode);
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
        });
  }

  Future scrollToCartProductListViewItem(int index) async {
    cartProductListItemScrollController.scrollTo(
        index: index, duration: Duration(seconds: 1));
    // productBarcodeInputFocusNode.requestFocus();
  }

  @override
  void initState() {
    print('Inventory Manager: Message Received');
    WidgetsFlutterBinding.ensureInitialized();
    super.initState();
    productSnapshotListLoading = true;
    productSnapshotListAvailable = true;

    // print('Trying to connect to bluetooth printer');
    // PrintBluetoothThermal.connect(macPrinterAddress: '03:BD:88:AB:A1:18').then((connectionStatus){
    //   print('Bluetooth Printer Connection Status:' + connectionStatus.toString());
    //    CapabilityProfile.load().then((loadResult){
    //      print('CapabilityProfile load returned:');
    //      CapabilityProfile profile = loadResult;
    //      print(profile.name);
    //      Generator generator = Generator(PaperSize.mm80, profile);
    //      List<int> bytes = [];
    //      bytes += generator.text("My First Printing",
    //      styles: const PosStyles(bold: true, underline: true));
    //      PrintBluetoothThermal.writeBytes(bytes);
    //    });
    //
    // });
    //
    //
    // requestPhoneStatePermission().then((returnedPhoneStatePermission) {
    //   print('PHONE STATE PERMISSION STATE RECEIVED');
    //   print('PHONE STATE PERMISSION STATUS :' + returnedPhoneStatePermission);
    //   _phoneStatePermission = returnedPhoneStatePermission;
    //   setState(() {});
    //   MobileNumber.mobileNumber?.then((returnedValue) {
    //     print('Mobile Number:' + returnedValue);
    //     _mobileNumber = returnedValue.substring(5, 15);
    //     print('Mobile Number:' + _mobileNumber);
    //     FirebaseMessaging.instance
    //         .getToken(
    //         vapidKey:
    //         'BNKkaUWxyP_yC_lki1kYazgca0TNhuzt2drsOrL6WrgGbqnMnr8ZMLzg_rSPDm6HKphABS0KzjPfSqCXHXEd06Y')
    //         .then((fcmTokenObject) {
    //       print(fcmTokenObject);
    //       print('FCM Token: $fcmTokenObject');
    //       FirebaseDatabase
    //           .instance
    //           .ref()
    //           .child('stores')
    //           .child('KIRANAWALA_STORE_11')
    //           .child('storeAdmins')
    //           .child(_mobileNumber)
    //           .child('fcmToken')
    //           .set(fcmTokenObject.toString())
    //           .then((onValue) {
    //         print('Admin FCM Token pushed to Firebase successfully');
    //       });
    //     });
    //     setState(() {
    //
    //     });
    //   });
    // });
    //
    //
    // FirebaseMessaging.instance.requestPermission(
    //   alert: true,
    //   announcement: false,
    //   badge: true,
    //   carPlay: false,
    //   criticalAlert: false,
    //   provisional: false,
    //   sound: true,
    // ).then((returnedSettings) {
    //   NotificationSettings settings = returnedSettings;
    //   if (settings.authorizationStatus == AuthorizationStatus.authorized) {
    //     print('GRANTED - NOTIFICATIONS PERMISSIONS');
    //     _notificationsPermissionStatus = 'GRANTED';
    //   } else
    //   if (settings.authorizationStatus == AuthorizationStatus.provisional) {
    //     print('PROVISIONAL - NOTIFICATIONS PERMISSIONS');
    //     _notificationsPermissionStatus = 'PROVISIONAL';
    //   } else {
    //     print('DECLINED - NOTIFICATIONS PERMISSIONS');
    //     _notificationsPermissionStatus = 'DECLINED';
    //   }
    //   setState(() {
    //
    //   });
    // });
    //
    // // GetPhoneNumber().getPhoneNumber().then((_returnedValue){
    // //   print('GetPhoneNumber Returned Value:' + _returnedValue);
    // //   adminMobileNumber = _returnedValue;
    // //   setState(() {
    // //
    // //   });
    // // });
    // //
    // // FirebaseMessaging.instance.getInitialMessage().then(
    // //       (value) => setState(
    // //         () {
    // //       _resolved = true;
    // //       initialMessage = value?.data.toString();
    // //     },
    // //   ),
    // // );
    // //
    // FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
    // FirebaseMessaging.onMessage.listen(showFlutterNotification);
    //
    // FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
    //   print('A new onMessageOpenedApp event was published!');
    //   print('Printing message from Remote Cloud Function.');
    //
    //   stockOutwardInvoiceFromNotification = {};
    //   productListFromInvoiceFromNotification = [];
    //
    //
    //   setState((){
    //     showingNotification = true;
    //   });

      // Scaffold.of(context).showSnackBar(snackdemo);


    //   String stockOutwardDateAsYYYYMMDD = DateFormat('yyyyMMdd').format(
    //       DateTime.now()).toUpperCase();
    //   String stockOutwardInvoiceId = message.data['orderId'];
    //   print(stockOutwardDateAsYYYYMMDD);
    //   print(stockOutwardInvoiceId);
    //
    //   FirebaseDatabase.instance.ref()
    //   .child('stores')
    //   .child('KIRANAWALA_STORE_11')
    //   .child('stockOutwardInvoicesByDateAsYYYYMMDD')
    //   .child(stockOutwardDateAsYYYYMMDD)
    //   .child(stockOutwardInvoiceId)
    //       .once().then((DatabaseEvent databaseEvent) {
    //     if (databaseEvent != null && databaseEvent.snapshot.value != null) {
    //       // productSnapshotMap = databaseEvent.snapshot.value as Map;
    //       // print(databaseEvent.snapshot.value);
    //
    //       print('Calling ShowBilledProductsViewWithArguments with arguments as Invoice Snapshot');
    //       Navigator.pushNamed(
    //         context,
    //         ShowBilledProductsViewWithArguments.routeName,
    //         arguments: ShowBilledProductsViewArguments(
    //             databaseEvent.snapshot.value
    //         ),
    //       );
    //     }
    //   });
    // });


    // if(kIsWeb ) {
      WidgetsBinding.instance?.addPostFrameCallback((_) {
       FocusScope.of(context).requestFocus(productBarcodeInputFocusNode);
      });
    // }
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
    if(!showingNotification)
      return FocusScope(
        autofocus: true,
        child:
        Focus(
          autofocus: true,
          canRequestFocus: true,
                    onKey: (data, event) {
            // print(data);
            // print(event);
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
              if(event.isKeyPressed(LogicalKeyboardKey.numpad3))
                {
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
                return KeyEventResult.handled;
              }
            if(event.isKeyPressed(LogicalKeyboardKey.f11)){
              if(kDebugMode)
                {
                  print('PointOfSale -> F11 Captured');
                  print('Switching to POS MODE');
                }
              Navigator.pop(context);
              Navigator.of(context).push<dynamic>(
                  MaterialPageRoute<dynamic>(
                      builder:(BuildContext context){
                        return const POSAndroid();
                      }
                  )
              );
              return KeyEventResult.handled;
            }
              if (event.isKeyPressed(LogicalKeyboardKey.f12)) {
                return KeyEventResult.handled;
              }
              if (event.isKeyPressed(LogicalKeyboardKey.arrowDown)) {

                if(productBarcodeInputFocusNode.hasFocus)
                  {
                    setState(() {
                      FocusScope.of(context).requestFocus(addProductWithBarCodeButtonFocusNode);
                    });
                  }
                if(addProductWithBarCodeButtonFocusNode.hasFocus)
                {
                  setState(() {
                    FocusScope.of(context).requestFocus(addProductWithoutBarCodeButtonFocusNode);
                  });
                }
                if(addProductWithoutBarCodeButtonFocusNode.hasFocus)
                {
                  setState(() {
                    FocusScope.of(context).requestFocus(productBarcodeInputFocusNode);
                  });
                }
                return KeyEventResult.handled;
              }
              if (event.isKeyPressed(LogicalKeyboardKey.arrowUp)) {
                if(productBarcodeInputFocusNode.hasFocus)
                {
                  setState(() {
                    FocusScope.of(context).requestFocus(addProductWithoutBarCodeButtonFocusNode);
                  });
                }
                if(addProductWithoutBarCodeButtonFocusNode.hasFocus)
                {
                  setState(() {
                    FocusScope.of(context).requestFocus(addProductWithBarCodeButtonFocusNode);
                  });
                }
                if(addProductWithBarCodeButtonFocusNode.hasFocus)
                {
                  setState(() {
                    FocusScope.of(context).requestFocus(productBarcodeInputFocusNode);
                  });
                }
                return KeyEventResult.handled;
              }
              if (event.isKeyPressed(LogicalKeyboardKey.tab)) {
                {
                  if(productBarcodeInputFocusNode.hasFocus)
                  {
                    searchTextInput = '';
                    searchTextInputTextEditingController.text = searchTextInput;
                    stockPositionTextSearchResultList = [];
                    stockPositionSKUToProductDetailsMap.forEach((key, value) {
                      stockPositionTextSearchResultList.add(value);
                    });
                    showSearchDialog();
                  }
                  if(addProductWithBarCodeButtonFocusNode.hasFocus)
                  {
                    setState(() {
                      FocusScope.of(context).requestFocus(addProductWithoutBarCodeButtonFocusNode);
                      FocusScope.of(context).requestFocus(addProductWithoutBarCodeButtonFocusNode);
                    });
                  }
                  if(addProductWithoutBarCodeButtonFocusNode.hasFocus)
                  {
                    setState(() {
                      FocusScope.of(context).requestFocus(productBarcodeInputFocusNode);
                    });
                  }

                  print('FocusScope -> Focus ->Tab:Handled');
                  return KeyEventResult.handled;
                }
                return KeyEventResult.handled;
              }
              if (event.isKeyPressed(LogicalKeyboardKey.escape)) {
                // print('FocusScope -> Focus ->Escape:Handled');
                return KeyEventResult.handled;
              }
              if (event.isKeyPressed(LogicalKeyboardKey.enter) ||
                  event.isKeyPressed(LogicalKeyboardKey.numpadEnter)) {
                if (addProductWithBarCodeButtonFocusNode.hasFocus) {
                  nextBarCode = imBarCodeToSearch;
                  nextBarCodeAvailable = true;

                  newProductBarCodeAvailable = false;
                  newProductBarCode = 'BARCODE';
                  newProductNameAvailable = false;
                  newProductPriceAvailable = false;

                  focusProductBarCodeButton = true;
                  focusProductNameButton = false;
                  focusProductPriceButton = false;
                  focusProductCategoryButton = false;
                  focusProductBrandButton = false;
                  focusAddProductButton = false;

                  Navigator.of(context).pop();
                  Navigator.of(context).push<dynamic>(
                      MaterialPageRoute<dynamic>(
                          builder: (BuildContext context) {
                            return AddNewProduct();
                          }));
                }

                if (addProductWithoutBarCodeButtonFocusNode.hasFocus) {
                  nextBarCode = imBarCodeToSearch;
                  nextBarCodeAvailable = true;

                  newProductBarCodeAvailable = false;
                  newProductBarCode = 'BARCODE';
                  newProductNameAvailable = false;
                  newProductPriceAvailable = false;

                  newProductBarCodeAvailable = false;
                  newProductBarCode = 'BARCODE';
                  newProductNameAvailable = false;
                  newProductPriceAvailable = false;

                  focusProductBarCodeButton = true;
                  focusProductNameButton = false;
                  focusProductPriceButton = false;
                  focusProductCategoryButton = false;
                  focusProductBrandButton = false;
                  focusAddProductButton = false;

                  Navigator.of(context).pop();
                  Navigator.of(context).push<dynamic>(
                      MaterialPageRoute<dynamic>(
                          builder: (BuildContext context) {
                            return AddNewProduct();
                          }));
                }
                if(productBarcodeInputFocusNode.hasFocus)
                  {
                    print('productBarCodeInput:' + productBarCodeInput.toString());
                    print('Calling getProductDetailsFromFirebase()');
                    getProductDetailsFromFirebase();
                  }
                  return KeyEventResult.handled;
              }

            return KeyEventResult.ignored;
          },
          child:
          WillPopScope(
            onWillPop: () async {
              Navigator.of(context).pop();
              Navigator.of(context).push<dynamic>(
                MaterialPageRoute<dynamic>(builder: (BuildContext context){
                  return AdminHomePage();
                })
              );
              return false;
            },
            child: Scaffold(
              key: _pointOfSale2StateKey,
              appBar: AppBar(
                automaticallyImplyLeading: false,
                centerTitle: true,
                title: Container(
                  margin: const EdgeInsets.all(2.0),
                  child: Text(
                    'INVENTORY MANAGER',
                    style: const TextStyle(
                      fontFamily: 'Montserrat',
                      fontSize: 16.0,
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                leading: IconButton(
                  icon:Icon(Icons.home),
                  onPressed: (){
                    Navigator.of(context).pop();
                    Navigator.of(context).push<dynamic>(
                      MaterialPageRoute(builder: (BuildContext context){
                        return AdminHomePage();
                      })
                    );
                  },
                ),
              ),
              body:
              Builder(
                builder: (context) {
                  // if(imProductFound)
                  //   return Column(
                  //     mainAxisAlignment: MainAxisAlignment.center,
                  //     crossAxisAlignment: CrossAxisAlignment.center,
                  //   children: [
                  //     SizedBox(
                  //         width: MediaQuery
                  //             .of(context)
                  //             .size
                  //             .width,
                  //         height: appBar.preferredSize.height * 1,
                  //         child: RawKeyboardListener(
                  //             onKey: (key) {},
                  //             focusNode: posBarCodeTextFormFieldFocusNode,
                  //             autofocus: true,
                  //             child: TextFormField(
                  //                 focusNode: productBarcodeInputFocusNode,
                  //                 controller: productBarCodeTextEditingController,
                  //                 textCapitalization: TextCapitalization
                  //                     .characters,
                  //                 keyboardType: TextInputType.text,
                  //                 style: TextStyle(
                  //                   fontFamily: 'Montserrat',
                  //                   fontWeight: FontWeight.bold,
                  //                   fontSize: 24.0,
                  //                   color: Colors.black,
                  //                 ),
                  //                 autofocus: true,
                  //                 textAlign: TextAlign.center,
                  //                 cursorColor: Colors.black,
                  //                 cursorWidth: 8.0,
                  //                 decoration: InputDecoration(
                  //                     hintStyle: TextStyle(
                  //                         fontFamily: 'Montserrat',
                  //                         fontSize: 30.0,
                  //                         fontWeight: FontWeight.bold)),
                  //                 onChanged: (value) {},
                  //                 onFieldSubmitted: (value) {
                  //                   if (value != null && value
                  //                       .toString()
                  //                       .length > 0) {
                  //                     productBarCodeInput = value.toString();
                  //                     productBarCodeTextEditingController
                  //                         .text = '';
                  //                     if(!kIsWeb)
                  //                       {
                  //                         getProductDetailsFromFirebase();
                  //                       }
                  //                     else
                  //                       {
                  //                         getProductDetailsFromCache();
                  //                       }
                  //
                  //                   }
                  //                   else {
                  //                     print(
                  //                         'Entered Barcode is either null,empty or invalid. Please check');
                  //                   }
                  //                 }
                  //             )
                  //         )
                  //     ),
                  //   SizedBox(
                  //   height: MediaQuery.of(context).size.height - appBar.preferredSize.height * 4,
                  //   width: MediaQuery.of(context).size.width,
                  //   child:
                  //   Column(
                  //   crossAxisAlignment: CrossAxisAlignment.center,
                  //   mainAxisAlignment: MainAxisAlignment.center,
                  //   children: [
                  //   RawKeyboardListener(
                  //   focusNode: productImageFocusNode,
                  //   onKey: null,
                  //   child:
                  //   SizedBox(
                  //   height:(MediaQuery.of(context).size.height - appBar.preferredSize.height * 2) * 0.25,
                  //   child:Container(
                  //   decoration: BoxDecoration(color:(productImageFocusNode.hasFocus?Colors.blue:Colors.white)),
                  //   child: Padding(
                  //   padding: const EdgeInsets.all(8.0),
                  //   child: Center(
                  //   child: Image.network(
                  //   stockPositionProductSearchResult.productImageURL,
                  //   height: (MediaQuery.of(context).size.height - appBar.preferredSize.height * 2) * 0.25,
                  //   fit: BoxFit.contain
                  //   )
                  //   ),
                  //   ),
                  //   ),
                  //   ),
                  //   ),
                  //   RawKeyboardListener(
                  //   focusNode: productDetailsFocusNode,
                  //   child: SizedBox(
                  //   height:(MediaQuery.of(context).size.height - appBar.preferredSize.height * 2) * 0.5,
                  //   child:
                  //   GestureDetector(
                  //   onTap: (){
                  //   // Future<void> future = showModalBottomSheet(
                  //   //     context: context,
                  //   //     builder: (BuildContext context) {
                  //   //       return BottomSheet(
                  //   //           onClosing: () {},
                  //   //           builder: (BuildContext context) {
                  //   //             imSKUToUpdate = imProductSearchResult.productID;
                  //   //             return ProductUpdateOptions();
                  //   //           });
                  //   //     });
                  //   // future.then((void value) => {setState(() {})});
                  //
                  //   // Navigator.of(context).pop();
                  //   print('ShowProductDetails -> ProductUpdateOptions -> Invoking now...');
                  //   Navigator.of(context).pop();
                  //   Navigator.of(context).push<dynamic>(
                  //   MaterialPageRoute<dynamic>(
                  //   builder: (BuildContext context) {
                  //   return ProductUpdateOptions();
                  //   }
                  //   )
                  //   );
                  //   // .then((value){
                  //   // print('Product Update Status:' + value.toString());
                  //   // print(stockPositionProductSearchResult.productName);
                  //   // print(imProductSearchResult.productName);
                  //   // print('Returned from ProductUpdateOptions()');
                  //   // print('Refreshing State.....');
                  //   // setState(() {
                  //   //
                  //   // });
                  //   // });
                  //   },
                  //   child: Container(
                  //   decoration: BoxDecoration(
                  //   color:(productDetailsFocusNode.hasFocus?Colors.blue:Colors.white)
                  //   ),
                  //   child: Padding(
                  //   padding: const EdgeInsets.all(8.0),
                  //   child: Column(
                  //   crossAxisAlignment: CrossAxisAlignment.center,
                  //   mainAxisAlignment: MainAxisAlignment.center,
                  //   children: <Widget>[
                  //   SizedBox(
                  //   height: appBar.preferredSize.height / 2 ,
                  //   child: Center(
                  //   child:
                  //   Text(stockPositionProductSearchResult.productName.toString(),
                  //   style: const TextStyle(
                  //   fontFamily: 'Montserrat',
                  //   fontSize: 12.0,
                  //   fontWeight: FontWeight.bold)
                  //   )),
                  //   ),
                  //   SizedBox(
                  //   height: appBar.preferredSize.height / 2,
                  //   child: Padding(
                  //   padding: const EdgeInsets.fromLTRB(
                  //   8,
                  //   2,
                  //   8,
                  //   2,
                  //   ),
                  //   child: Container(
                  //   decoration: BoxDecoration(
                  //   shape: BoxShape.rectangle,
                  //   color: const Color(0xFFFFFFFF),
                  //   border: Border.all(color: Colors.blueGrey),
                  //   ),
                  //   child: Row(
                  //   children: [
                  //   const Expanded(
                  //   flex:2,
                  //   child: Text(
                  //   'SKU:',
                  //   textAlign: TextAlign.left,
                  //   style: const TextStyle(
                  //   fontFamily: 'Montserrat',
                  //   fontSize: 12,
                  //   fontWeight: FontWeight.bold)
                  //   ),
                  //   ),
                  //   Expanded(
                  //   flex:2,
                  //   child: Text(stockPositionProductSearchResult.productSKU.toString(),
                  //   textAlign: TextAlign.left,
                  //   style: const TextStyle(
                  //   fontFamily: 'Montserrat',
                  //   fontSize: 12,
                  //   fontWeight: FontWeight.bold)))
                  //   ],
                  //   ),
                  //   ),
                  //   ),
                  //   ),
                  //   SizedBox(
                  //   height: appBar.preferredSize.height / 2,
                  //   child: Padding(
                  //   padding: const EdgeInsets.fromLTRB(
                  //   8,
                  //   2,
                  //   8,
                  //   2,
                  //   ),
                  //   child: Container(
                  //   decoration: BoxDecoration(
                  //   shape: BoxShape.rectangle,
                  //   color: const Color(0xFFFFFFFF),
                  //   border: Border.all(color: Colors.blueGrey),
                  //   ),
                  //   child: Row(
                  //   children: [
                  //   const Expanded(
                  //   flex:2,
                  //   child: Text(
                  //   'BARCODE:',
                  //   textAlign: TextAlign.left,
                  //   style: const TextStyle(
                  //   fontFamily: 'Montserrat',
                  //   fontSize: 12,
                  //   fontWeight: FontWeight.bold)
                  //   ),
                  //   ),
                  //   Expanded(
                  //   flex:2,
                  //   child: Text(
                  //   stockPositionProductSearchResult.productBarCode
                  //       .toString()
                  //       .toUpperCase(),
                  //   textAlign: TextAlign.left,
                  //   style: const TextStyle(
                  //   fontFamily: 'Montserrat',
                  //   fontSize: 12,
                  //   fontWeight: FontWeight.bold)))
                  //   ],
                  //   ),
                  //   ),
                  //   ),
                  //   ),
                  //   SizedBox(
                  //   height: appBar.preferredSize.height / 2,
                  //   child: Padding(
                  //   padding: const EdgeInsets.fromLTRB(
                  //   8,
                  //   2,
                  //   8,
                  //   2,
                  //   ),
                  //   child: Container(
                  //   decoration: BoxDecoration(
                  //   shape: BoxShape.rectangle,
                  //   color: const Color(0xFFFFFFFF),
                  //   border: Border.all(color: Colors.blueGrey),
                  //   ),
                  //   child: Row(
                  //   children: [
                  //   const Expanded(
                  //   flex:2,
                  //   child: Text(
                  //   'PRICE:',
                  //   textAlign: TextAlign.left,
                  //   style: const TextStyle(
                  //   fontFamily: 'Montserrat',
                  //   fontSize: 12,
                  //   fontWeight: FontWeight.bold)
                  //   ),
                  //   ),
                  //   Expanded(
                  //   flex:2,
                  //   child: Text(
                  //   'Rs.${stockPositionProductSearchResult.productPrice}/-',
                  //   textAlign: TextAlign.left,
                  //   style: const TextStyle(
                  //   fontFamily: 'Montserrat',
                  //   color:Colors.deepOrangeAccent,
                  //   fontSize: 12,
                  //   fontWeight: FontWeight.bold)))
                  //   ],
                  //   ),
                  //   ),
                  //   ),
                  //   ),
                  //   SizedBox(
                  //   height: appBar.preferredSize.height / 2,
                  //   child: Padding(
                  //   padding: const EdgeInsets.fromLTRB(
                  //   8,
                  //   2,
                  //   8,
                  //   2,
                  //   ),
                  //   child: Container(
                  //   decoration: BoxDecoration(
                  //   shape: BoxShape.rectangle,
                  //   color: const Color(0xFFFFFFFF),
                  //   border: Border.all(color: Colors.blueGrey),
                  //   ),
                  //   child: Row(
                  //   children: [
                  //   const Expanded(
                  //   flex:2,
                  //   child: Text(
                  //   'CATEGORY:',
                  //   textAlign: TextAlign.left,
                  //   style: const TextStyle(
                  //   fontFamily: 'Montserrat',
                  //   fontSize: 12,
                  //   fontWeight: FontWeight.bold)
                  //   ),
                  //   ),
                  //   Expanded(
                  //   flex:2,
                  //   child: Text(stockPositionProductSearchResult.productCategory,
                  //   textAlign: TextAlign.left,
                  //   style: const TextStyle(
                  //   fontFamily: 'Montserrat',
                  //   fontSize: 12,
                  //   fontWeight: FontWeight.bold)))
                  //   ],
                  //   ),
                  //   ),
                  //   ),
                  //   ),
                  //   SizedBox(
                  //   height: appBar.preferredSize.height / 2,
                  //   child: Padding(
                  //   padding: const EdgeInsets.fromLTRB(
                  //   8,
                  //   2,
                  //   8,
                  //   2,
                  //   ),
                  //   child: Container(
                  //   decoration: BoxDecoration(
                  //   shape: BoxShape.rectangle,
                  //   color: const Color(0xFFFFFFFF),
                  //   border: Border.all(color: Colors.blueGrey),
                  //   ),
                  //   child: Row(
                  //   children: [
                  //   const Expanded(
                  //   flex:2,
                  //   child: Text(
                  //   'BRAND:',
                  //   textAlign: TextAlign.left,
                  //   style: const TextStyle(
                  //   fontFamily: 'Montserrat',
                  //   fontSize: 12,
                  //   fontWeight: FontWeight.bold)
                  //   ),
                  //   ),
                  //   Expanded(
                  //   flex:2,
                  //   child: Text(stockPositionProductSearchResult.productBrand,
                  //   textAlign: TextAlign.left,
                  //   style: const TextStyle(
                  //   fontFamily: 'Montserrat',
                  //   fontSize: 12,
                  //   fontWeight: FontWeight.bold)
                  //   ))
                  //   ],
                  //   ),
                  //   ),
                  //   ),
                  //   ),
                  //   SizedBox(
                  //   height: appBar.preferredSize.height / 2,
                  //   child: Padding(
                  //   padding: const EdgeInsets.fromLTRB(
                  //   8,
                  //   2,
                  //   8,
                  //   2,
                  //   ),
                  //   child: Container(
                  //   decoration: BoxDecoration(
                  //   shape: BoxShape.rectangle,
                  //   color: const Color(0xFFFFFFFF),
                  //   border: Border.all(color: Colors.blueGrey),
                  //   ),
                  //   child: Row(
                  //   children: [
                  //   const Expanded(
                  //   flex:2,
                  //   child: Text(
                  //   'STOCK POSITION:',
                  //   textAlign: TextAlign.left,
                  //   style: const TextStyle(
                  //   fontFamily: 'Montserrat',
                  //   fontSize: 12,
                  //   fontWeight: FontWeight.bold)
                  //   ),
                  //   ),
                  //   Expanded(
                  //   flex:2,
                  //   child:
                  //   Text("${stockPositionProductSearchResult.productStockInwardTillDate -stockPositionProductSearchResult.productStockOutwardTillDate}",
                  //   textAlign: TextAlign.left,
                  //   style: const TextStyle(
                  //   color:Colors.red,
                  //   fontFamily: 'Montserrat',
                  //   fontSize: 12,
                  //   fontWeight: FontWeight.bold)
                  //   ))
                  //   ],
                  //   ),
                  //   ),
                  //   ),
                  //   ),
                  //   SizedBox(
                  //   height: appBar.preferredSize.height / 2,
                  //   child: Padding(
                  //   padding: const EdgeInsets.fromLTRB(
                  //   8,
                  //   2,
                  //   8,
                  //   2,
                  //   ),
                  //   child: Container(
                  //   decoration: BoxDecoration(
                  //   shape: BoxShape.rectangle,
                  //   color: const Color(0xFFFFFFFF),
                  //   border: Border.all(color: Colors.blueGrey),
                  //   ),
                  //   child: Row(
                  //   children: [
                  //   const Expanded(
                  //   flex:2,
                  //   child: Text(
                  //   'I/W TILL DATE:',
                  //   textAlign: TextAlign.left,
                  //   style: const TextStyle(
                  //   fontFamily: 'Montserrat',
                  //   fontSize: 12,
                  //   fontWeight: FontWeight.bold)
                  //   ),
                  //   ),
                  //   Expanded(
                  //   flex:2,
                  //   child: Text(stockPositionProductSearchResult.productStockInwardTillDate.toString(),
                  //   textAlign: TextAlign.left,
                  //   style: const TextStyle(
                  //   fontFamily: 'Montserrat',
                  //   fontSize: 12,
                  //   fontWeight: FontWeight.bold)
                  //   ))
                  //   ],
                  //   ),
                  //   ),
                  //   ),
                  //   ),
                  //   SizedBox(
                  //   height: appBar.preferredSize.height / 2,
                  //   child: Padding(
                  //   padding: const EdgeInsets.fromLTRB(
                  //   8,
                  //   2,
                  //   8,
                  //   2,
                  //   ),
                  //   child: Container(
                  //   decoration: BoxDecoration(
                  //   shape: BoxShape.rectangle,
                  //   color: const Color(0xFFFFFFFF),
                  //   border: Border.all(color: Colors.blueGrey),
                  //   ),
                  //   child: Row(
                  //   children: [
                  //   const Expanded(
                  //   flex:2,
                  //   child: Text(
                  //   'O/W TILL DATE:',
                  //   textAlign: TextAlign.left,
                  //   style: const TextStyle(
                  //   fontFamily: 'Montserrat',
                  //   fontSize: 12,
                  //   fontWeight: FontWeight.bold)
                  //   ),
                  //   ),
                  //   Expanded(
                  //   flex:2,
                  //   child: Text(stockPositionProductSearchResult.productStockOutwardTillDate.toString(),
                  //   textAlign: TextAlign.left,
                  //   style: const TextStyle(
                  //   fontFamily: 'Montserrat',
                  //   fontSize: 12,
                  //   fontWeight: FontWeight.bold)
                  //   ))
                  //   ],
                  //   ),
                  //   ),
                  //   ),
                  //   ),
                  //   SizedBox(
                  //   height: appBar.preferredSize.height / 2,
                  //   child: Padding(
                  //   padding: const EdgeInsets.fromLTRB(
                  //   8,
                  //   2,
                  //   8,
                  //   2,
                  //   ),
                  //   child: Container(
                  //   decoration: BoxDecoration(
                  //   shape: BoxShape.rectangle,
                  //   color: const Color(0xFFFFFFFF),
                  //   border: Border.all(color: Colors.blueGrey),
                  //   ),
                  //   child: Row(
                  //   children: [
                  //   const Expanded(
                  //   flex:2,
                  //   child: Text(
                  //   'RESET DATE:',
                  //   textAlign: TextAlign.left,
                  //   style: const TextStyle(
                  //   fontFamily: 'Montserrat',
                  //   fontSize: 12,
                  //   fontWeight: FontWeight.bold)
                  //   ),
                  //   ),
                  //   Expanded(
                  //   flex:2,
                  //   child: Text(stockPositionProductSearchResult.productRecentStockPositionResetDate,
                  //   textAlign: TextAlign.left,
                  //   style: const TextStyle(
                  //   fontFamily: 'Montserrat',
                  //   fontSize: 12,
                  //   fontWeight: FontWeight.bold)
                  //   ))
                  //   ],
                  //   ),
                  //   ),
                  //   ),
                  //   ),
                  //   SizedBox(
                  //   height: appBar.preferredSize.height / 2,
                  //   child: Padding(
                  //   padding: const EdgeInsets.fromLTRB(
                  //   8,
                  //   2,
                  //   8,
                  //   2,
                  //   ),
                  //   child: Container(
                  //   decoration: BoxDecoration(
                  //   shape: BoxShape.rectangle,
                  //   color: const Color(0xFFFFFFFF),
                  //   border: Border.all(color: Colors.blueGrey),
                  //   ),
                  //   child: Row(
                  //   children: [
                  //   const Expanded(
                  //   flex:2,
                  //   child: Text(
                  //   'RECENT O/W DATE:',
                  //   textAlign: TextAlign.left,
                  //   style: const TextStyle(
                  //   fontFamily: 'Montserrat',
                  //   fontSize: 12,
                  //   fontWeight: FontWeight.bold)
                  //   ),
                  //   ),
                  //   Expanded(
                  //   flex:2,
                  //   child: Text(stockPositionProductSearchResult.productRecentStockOutwardDate,
                  //   textAlign: TextAlign.left,
                  //   style: const TextStyle(
                  //   fontFamily: 'Montserrat',
                  //   fontSize: 12,
                  //   fontWeight: FontWeight.bold)
                  //   ))
                  //   ],
                  //   ),
                  //   ),
                  //   ),
                  //   ),
                  //   SizedBox(
                  //   height: appBar.preferredSize.height / 2,
                  //   child: Padding(
                  //   padding: const EdgeInsets.fromLTRB(
                  //   8,
                  //   2,
                  //   8,
                  //   2,
                  //   ),
                  //   child: Container(
                  //   decoration: BoxDecoration(
                  //   shape: BoxShape.rectangle,
                  //   color: const Color(0xFFFFFFFF),
                  //   border: Border.all(color: Colors.blueGrey),
                  //   ),
                  //   child: Row(
                  //   children: [
                  //   const Expanded(
                  //   flex:2,
                  //   child: Text(
                  //   'RECENT I/W DATE:',
                  //   textAlign: TextAlign.left,
                  //   style: const TextStyle(
                  //   fontFamily: 'Montserrat',
                  //   fontSize: 12,
                  //   fontWeight: FontWeight.bold)
                  //   ),
                  //   ),
                  //   Expanded(
                  //   flex:2,
                  //   child: Text(stockPositionProductSearchResult.productRecentStockInwardDate,
                  //   textAlign: TextAlign.left,
                  //   style: const TextStyle(
                  //   fontFamily: 'Montserrat',
                  //   fontSize: 12,
                  //   fontWeight: FontWeight.bold)
                  //   ))
                  //   ],
                  //   ),
                  //   ),
                  //   ),
                  //   ),
                  //   SizedBox(
                  //   height: appBar.preferredSize.height / 2,
                  //   child: Padding(
                  //   padding: const EdgeInsets.fromLTRB(
                  //   8,
                  //   2,
                  //   8,
                  //   2,
                  //   ),
                  //   child: Container(
                  //   decoration: BoxDecoration(
                  //   shape: BoxShape.rectangle,
                  //   color: const Color(0xFFFFFFFF),
                  //   border: Border.all(color: Colors.blueGrey),
                  //   ),
                  //   child: Row(
                  //   children: [
                  //   const Expanded(
                  //   flex:2,
                  //   child: Text(
                  //   'RECENT I/W QTY:',
                  //   textAlign: TextAlign.left,
                  //   style: const TextStyle(
                  //   fontFamily: 'Montserrat',
                  //   fontSize: 12,
                  //   fontWeight: FontWeight.bold)
                  //   ),
                  //   ),
                  //   Expanded(
                  //   flex:2,
                  //   child: Text(stockPositionProductSearchResult.productRecentStockInwardQty.toString(),
                  //   textAlign: TextAlign.left,
                  //   style: const TextStyle(
                  //   fontFamily: 'Montserrat',
                  //   fontSize: 12,
                  //   fontWeight: FontWeight.bold)
                  //   ))
                  //   ],
                  //   ),
                  //   ),
                  //   ),
                  //   ),
                  //   ]),
                  //   ),
                  //   ),
                  //   )
                  //   ),
                  //   )
                  //   ],
                  //   )
                  //   ),]
                  //   );
                  // else
                  {
                    return SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: <Widget>[
                      // if(kIsWeb)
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

                      //   SizedBox(
                      //     width: MediaQuery
                      //         .of(context)
                      //         .size
                      //         .width,
                      //     height: appBar.preferredSize.height * 1,
                      //     child: RawKeyboardListener(
                      //         onKey: (key) {},
                      //         focusNode: posBarCodeTextFormFieldFocusNode,
                      //         autofocus: true,
                      //         child: TextFormField(
                      //             focusNode: productBarcodeInputFocusNode,
                      //             controller: productBarCodeTextEditingController,
                      //             textCapitalization: TextCapitalization
                      //                 .characters,
                      //             keyboardType: TextInputType.text,
                      //             style: TextStyle(
                      //               fontFamily: 'Montserrat',
                      //               fontWeight: FontWeight.bold,
                      //               fontSize: 24.0,
                      //               color: Colors.black,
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
                      //               productBarCodeInput = value.toString().toLowerCase().trim();
                      //             },
                      //             onFieldSubmitted: (value) {
                      //               if (value != null && value
                      //                   .toString()
                      //                   .length > 0) {
                      //                 productBarCodeInput = value.toString();
                      //                 productBarCodeTextEditingController
                      //                     .text = '';
                      //                 // if(!kIsWeb)
                      //                 //   {
                      //                     print('productBarCodeInput:' + productBarCodeInput.toString());
                      //                     print('Calling getProductDetailsFromFirebase()');
                      //                     getProductDetailsFromFirebase();
                      //                 //   }
                      //                 // else
                      //                 //   {
                      //                 //     getProductDetailsFromCache();
                      //                 //   }
                      //
                      //               }
                      //               else {
                      //                 print(
                      //                     'Entered Barcode is either null,empty or invalid. Please check');
                      //               }
                      //             }
                      //             )
                      //     )
                      // ),

                    // ),
                          // A button that navigates to a named route.
                          // The named route extracts the arguments
                          // by itself.
                          // ElevatedButton(
                          //   onPressed: () {
                          //     // When the user taps the button,
                          //     // navigate to a named route and
                          //     // provide the arguments as an optional
                          //     // parameter.
                          //     Navigator.pushNamed(
                          //       context,
                          //       ExtractArgumentsScreen.routeName,
                          //       arguments: ScreenArguments(
                          //         'Extract Arguments Screen',
                          //         'This message is extracted in the build method.',
                          //       ),
                          //     );
                          //   },
                          //   child: const Text('Navigate to screen that extracts arguments'),
                          // ),
                          // Center(
                          //   child: Text(
                          //     'NOTIFICATIONS PERMISSION STATUS:' + _notificationsPermissionStatus,
                          //     style: TextStyle(
                          //       fontFamily: 'Montserrat',
                          //       fontWeight: FontWeight.bold,
                          //     ),
                          //   ),
                          // ),
                          // Center(
                          //   child: Text(
                          //     'PHONE STATE PERMISSION:' + _phoneStatePermission,
                          //     style: TextStyle(
                          //       fontFamily: 'Montserrat',
                          //       fontWeight: FontWeight.bold,
                          //     ),
                          //   ),
                          // ),
                          // Center(
                          //   child: Text(
                          //     'MOBILE NUMBER:' + _mobileNumber,
                          //     style: TextStyle(
                          //       fontFamily: 'Montserrat',
                          //       fontWeight: FontWeight.bold,
                          //     ),
                          //   ),
                          // ),
                        SizedBox(
                          height:appBar.preferredSize.height,
                          width: MediaQuery
                              .of(context)
                              .size
                              .width,
                          child: Center(
                          child: Text(
                            productBarCodeInput,
                          style: TextStyle(
                          fontFamily: 'Montserrat',
                          fontWeight: FontWeight.bold,
                          ),
                          ),
                          ),
                        ),
                        SizedBox(
                          height:appBar.preferredSize.height,
                          width: MediaQuery
                              .of(context)
                              .size
                              .width,
                          child: Center(
                          child: Text(
                          'NO PRODUCT(S) IN SYSTEM',
                          style: TextStyle(
                          fontFamily: 'Montserrat',
                          fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.center,
                          ),
                          ),
                        ),
                        SizedBox(
                          height:appBar.preferredSize.height,
                          width: MediaQuery
                              .of(context)
                              .size
                              .width,
                          child: RawKeyboardListener(
                          focusNode:addProductWithBarCodeButtonFocusNode,
                          onKey: null,
                          child: Container(
                          padding: EdgeInsets.all(8.0),
                          decoration: BoxDecoration(
                          color: ((addProductWithBarCodeButtonFocusNode
                              .hasFocus)
                          ? Colors.blueGrey
                              : Colors.white)),
                          width: MediaQuery.of(context).size.width,
                          child: ElevatedButton(
                          // color: Colors.blue,
                          // elevation: 4.0,
                          onPressed: () {
                          nextBarCode = imBarCodeToSearch;
                          nextBarCodeAvailable = true;

                          newProductBarCodeAvailable = false;
                          newProductBarCode = 'BARCODE';
                          newProductNameAvailable = false;
                          newProductPriceAvailable = false;
                          newProductImageAvailable = false;

                          newProductBarCode = 'BARCODE';
                          newProductName = 'PRODUCT NAME';
                          newProductPrice = 1.0;
                          newProductImageURL =
                          'https://firebasestorage.googleapis.com/v0/b/oshop-21421.appspot.com/o/organization%2Fkiranawala.jpg?alt=media&token=07614d66-6dbc-4e09-a2c5-7db7bf4efdad';
                          newProductBrand = 'NO BRAND';
                          newProductCategory = 'NO CATEGORY';

                          Navigator.of(context).pop();
                          Navigator.of(context).push<dynamic>(
                          MaterialPageRoute<dynamic>(
                          builder: (BuildContext context) {
                          return AddNewProduct();
                          }));
                          },
                          child: Text(
                          'ADD PRODUCT',
                          style: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                          fontFamily: 'Montserrat'),
                          ),
                          ),
                          ),
                          ),
                        ),
                        // SizedBox(
                        //   height:appBar.preferredSize.height,
                        //   width: MediaQuery
                        //       .of(context)
                        //       .size
                        //       .width,
                        //   child: RawKeyboardListener(
                        //   focusNode:addProductWithoutBarCodeButtonFocusNode,
                        //   onKey:null,
                        //   child: Container(
                        //   padding: EdgeInsets.all(8.0),
                        //   decoration: BoxDecoration(
                        //   color: (addProductWithoutBarCodeButtonFocusNode
                        //       .hasFocus
                        //   ? Colors.blueGrey
                        //       : Colors.white)),
                        //   width: MediaQuery.of(context).size.width,
                        //   child: ElevatedButton(
                        //   // color: Colors.blue,
                        //   // elevation: 4.0,
                        //   onPressed: () {
                        //   Navigator.of(context).pop();
                        //   Navigator.of(context).push<dynamic>(
                        //   MaterialPageRoute<dynamic>(
                        //   builder: (BuildContext context) {
                        //   return AddProductWithoutBarcode();
                        //   }));
                        //   },
                        //   child: Text(
                        //   'ADD PRODUCT(NO BARCODE)',
                        //   style: TextStyle(
                        //   color: Colors.black,
                        //   fontWeight: FontWeight.bold,
                        //   fontFamily: 'Montserrat'),
                        //   ),
                        //   ),
                        //   ),
                        //   ),
                        // ),
                  ],
                  ),
                    );
                  }
                }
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
                    icon: Icon(Icons.home_outlined, color: Colors.white),
                    label: 'HOME',
                  ),
                ],
                onTap: (index) {
                  switch (index) {
                    case 0:
                      Navigator.of(context).push<dynamic>(
                          MaterialPageRoute(builder: (BuildContext context){
                            return BarCodeScanner();
                          })).then((value){
                        if (value != null && value
                            .toString()
                            .length > 0) {
                          print('Scanned BarCode:' + value.toString());
                          productBarCodeInput = value.toString();
                          productBarCodeTextEditingController.text = '';
                          // if(!kIsWeb)
                          //   {
                              getProductDetailsFromFirebase();
                          //   }
                          // else {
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
                    case 3:
                      break;
                  }
                },
              ),

            ),
          )));
    else
      return
          Scaffold(
            body:Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children:[
                        Text('Switching to Notification Page...'),
                        LinearProgressIndicator()
                        ]
                      ));

    }
  }
