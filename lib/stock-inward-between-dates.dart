import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:ansimart/confirm-product-stock-reset.dart';
import 'package:ansimart/stock-position-admin.dart';
import 'package:ansimart/show-billed-products.dart';
import 'package:just_audio/just_audio.dart';
import 'package:intl/intl.dart';
import 'package:ansimart/show-stock-outward-products-between-dates.dart';
import 'package:ansimart/stock-outward-dashboard.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';
import 'package:screenshot/screenshot.dart';

import 'package:ansimart/point-of-sale.dart';

import 'inventory-manager.dart';
import 'online-store-home.dart';

playSound() async {
  final player = AudioPlayer();
  // final duration = await player.setUrl('https://firebasestorage.googleapis.com/v0/b/oshop-21421.appspot.com/o/sounds%2Fjustgrocery%2Fbutton-14.mp3?alt=media&token=37886ea5-c43c-43af-bf2c-f2bd7ace14df');
  print('Playing from Assets Folder');
  final duration = await player.setAsset('assets/sounds/button-14.mp3');
  // final duration = await player.setAsset('sounds/button-14.mp3');
  player.play();
}

playAddToCartSound() async {
  final player = AudioPlayer();
  // final duration = await player.setUrl('https://firebasestorage.googleapis.com/v0/b/oshop-21421.appspot.com/o/sounds%2Fjustgrocery%2Fbutton-14.mp3?alt=media&token=37886ea5-c43c-43af-bf2c-f2bd7ace14df');
  print('Playing from Assets Folder');
  // final duration = await player.setAsset('sounds/button-14.mp3');
  final duration = await player.setAsset('assets/sounds/button-14.mp3');
  player.play();
}

playUpdateCartItemSound() async {
  final player = AudioPlayer();
  // final duration = await player.setUrl('https://firebasestorage.googleapis.com/v0/b/oshop-21421.appspot.com/o/sounds%2Fjustgrocery%2Fbutton-7.mp3?alt=media&token=06d200ef-acb7-40e9-9ec5-8d93f53b4177');
  print('Playing from Assets Folder');
  final duration = await player.setAsset('assets/sounds/button-7.mp3');
  // final duration = await player.setAsset('sounds/button-7.mp3');
  player.play();
}

playSaveToCartSound() async {
  final player = AudioPlayer();
  // final duration = await player.setUrl('https://firebasestorage.googleapis.com/v0/b/oshop-21421.appspot.com/o/sounds%2Fjustgrocery%2Fbutton-8.mp3?alt=media&token=fdd36754-d728-4b9c-a14b-4acca050993a');
  print('Playing from Assets Folder');
  final duration = await player.setAsset('assets/sounds/button-8.mp3');
  // final duration = await player.setAsset('sounds/button-8.mp3');
  player.play();
}

playRemoveFromCartSound() async {
  final player = AudioPlayer();
  // final duration = await player.setUrl('https://firebasestorage.googleapis.com/v0/b/oshop-21421.appspot.com/o/sounds%2Fjustgrocery%2Fbutton-4.mp3?alt=media&token=49c3003a-7e52-4ee7-ab13-ad72c1411eea');
  print('Playing from Assets Folder');
  final duration = await player.setAsset('assets/sounds/button-4.mp3');
  // final duration = await player.setAsset('sounds/button-4.mp3');
  player.play();
}

playWarningSound() async {
  final player = AudioPlayer();
  // final duration = await player.setUrl('https://firebasestorage.googleapis.com/v0/b/oshop-21421.appspot.com/o/sounds%2Fjustgrocery%2Fbeep-02.mp3?alt=media&token=e39181ce-b7f2-407b-81c0-0a705c03300d');
  print('Playing from Assets Folder');
  final duration = await player.setAsset('assets/sounds/beep-02.mp3');
  // final duration = await player.setAsset('sounds/beep-02.mp3');
  player.play();
}

bool stockInwardSearchByNameEnabled = false;
List<dynamic> stockInwardForDate = [];
List<dynamic> stockInwardFilteredResults = [];
int stockInwardFilteredProductCount = 0;
double stockInwardFilteredProductItemCount = 0;
int stockInwardForDateProductCount = 0;
double stockInwardForDateProductItemCount = 0;
double stockInwardForDateMRPValue = 0;
double stockInwardForDateInwardValue = 0;
double stockInwardFilteredProductMRPValue = 0;
double stockInwardFilteredProductInwardValue = 0;
String stockInwardForDateAsDDMMYYYY = '12042023';


final FocusNode scrollablePositionedListFocusNode = FocusNode();
final ItemScrollController inwardItemsScrollController = ItemScrollController();
final ScrollOffsetController inwardItemsScrollOffsetController = ScrollOffsetController();
final ItemPositionsListener inwardItemsPositionsListener = ItemPositionsListener.create();
int highlightedStockInwardListViewItemIndex  = 0;


TextEditingController productBarCodeTextEditingController = new TextEditingController();
TextEditingController noBarCodeProductPriceTextEditingController = new TextEditingController();

class StockInwardDashboard extends StatefulWidget {
  final String title = "KIRANAWALA";

const StockInwardDashboard({super.key});

@override
_StockInwardDashboardState createState() => _StockInwardDashboardState();
}

class _StockInwardDashboardState extends State<StockInwardDashboard> {
  _StockInwardDashboardState() : super();

  //
  Color stockOutwardListViewItemHighlightedColor = Colors.green;
  int highlightedStockOutwardListViewItemIndex = 0;
  String stockOutwardSearchTextInput = '';
  TextEditingController stockOutwardSearchTextEditingController =
  new TextEditingController();

//  START - STOCK OUTWARD PRODUCTS
  int stockOutwardProductCount = 0;
  double stockOutwardProductQty = 0;
  double stockOutwardValue = 0;

  int stockOutwardSearchTextResultCount = 0;
  double stockOutwardSearchTextResultQty = 0.0;
  double stockOutwardSearchTextResultValue = 0;

  final ItemScrollController stockOutwardListItemScrollController =
  ItemScrollController();
  final ScrollOffsetController stockOutwardListItemScrollOffsetController =
  ScrollOffsetController();
  final ItemPositionsListener stockOutwardListItemPositionsListener =
  ItemPositionsListener.create();


  final ItemScrollController stockPositionListItemScrollController =
  ItemScrollController();
  final ScrollOffsetController stockPositionListItemScrollOffsetController =
  ScrollOffsetController();
  final ItemPositionsListener stockPositionListItemPositionsListener =
  ItemPositionsListener.create();

  FocusNode stockOutwardListFocusNode = FocusNode();
  FocusNode stockOutwardSearchTextFormFieldFocusNode = FocusNode();
  FocusNode stockOutwardSearchTextInputFocusNode = FocusNode();
  FocusNode stockOutwardEndDateButtonFocusNode = FocusNode();
  FocusNode stockOutwardEndDateButtonContainerFocusNode = FocusNode();

  FocusNode stockOutwardStartDateButtonFocusNode = FocusNode();
  FocusNode stockOutwardStartDateButtonContainerFocusNode = FocusNode();

  FocusNode stockOutwardRefreshButtonFocusNode = FocusNode();
  FocusNode stockOutwardRefreshButtonContainerFocusNode = FocusNode();


  List<dynamic> stockOutwardProductList = [];
  List<dynamic> stockOutwardSearchTextResultList = [];

  Map<String, dynamic> stockOutwardProductMap = {};
  Map<String, dynamic> stockOutwardMapByDate = {};

  Map<String, dynamic> stockOutwardInvoiceMap = {};

  int stockOutwardProductsDayCount = 0;
  int stockOutwardProductsDaysProcessed = 0;

  DateTime stockOutwardStartDateAsDateTime = DateTime.now();
  DateTime stockOutwardEndDateAsDateTime = DateTime.now();
  String stockOutwardStartDateAsDDMMMYYYY = DateFormat('ddMMMyyyy').format(DateTime.now());
  String stockOutwardEndDateAsDDMMMYYYY = DateFormat('ddMMMyyyy').format(DateTime.now());
  String stockOutwardStartDateAsYYYYMMDD = DateFormat('yyyyMMdd').format(DateTime.now());
  String stockOutwardEndDateAsYYYYMMDD = DateFormat('yyyyMMdd').format(DateTime.now());


  String stockPositionSearchTextInput = '';
  TextEditingController stockPositionSearchTextEditingController =  new TextEditingController();

  List<dynamic> stockPositionList = [];
  List<dynamic> filteredStockPositionList = [];
  Map<String, dynamic> stockPositionMap = {};

  final FocusNode scrollablePositionedListFocusNode = FocusNode();
  final ItemScrollController inwardItemsScrollController = ItemScrollController();
  final ScrollOffsetController inwardItemsScrollOffsetController =
  ScrollOffsetController();
  final ItemPositionsListener inwardItemsPositionsListener =
  ItemPositionsListener.create();
  int highlightedStockPositionListViewItemIndex = 0;

  int stockPositionProductCount = 0;
  double stockPositionProductQty = 0;
  double stockPositionValue = 0;

  int stockPositionSearchTextResultCount = 0;
  double stockPositionSearchTextResultQty = 0.0;
  double stockPositionSearchTextResultValue = 0;

  FocusNode stockPositionListFocusNode = FocusNode();
  FocusNode stockPositionSearchTextFormFieldFocusNode = FocusNode();
  FocusNode stockPositionSearchTextInputFocusNode = FocusNode();
  FocusNode stockPositionEndDateButtonFocusNode = FocusNode();
  FocusNode stockPositionEndDateButtonContainerFocusNode = FocusNode();

  FocusNode stockPositionStartDateButtonFocusNode = FocusNode();
  FocusNode stockPositionStartDateButtonContainerFocusNode = FocusNode();

  FocusNode stockPositionRefreshButtonFocusNode = FocusNode();
  FocusNode stockPositionRefreshButtonContainerFocusNode = FocusNode();

  retrieveStockPosition() {
    // print('stockInwardForDate:Retrieving Stock Position');

    DatabaseReference ref = FirebaseDatabase.instance
        .ref('stores/KIRANAWALA_STORE_11/stockPosition/');

// Get the Stream
    Stream<DatabaseEvent> stream = ref.onValue;

// Subscribe to the stream!
    stream.listen((DatabaseEvent databaseEvent) {
      // print('Event Type: ${databaseEvent.type}'); // DatabaseEventType.value;
      // print('Snapshot: ${databaseEvent.snapshot}'); // DataSnapshot
      // print(databaseEvent.type);
      // print('Database Event Triggered!!');
      if (databaseEvent != null && databaseEvent.snapshot.value != null) {
        Map<dynamic, dynamic> singlePositionMap = databaseEvent.snapshot.value as Map;
        Map<String, dynamic> stockPositionMap = {};
        stockPositionList = [];
        filteredStockPositionList = [];

        // print(databaseEvent.snapshot.value);
        stockPositionMap = Map<String, dynamic>.from(databaseEvent.snapshot.value as Map);
        // print('Stock Position Map Size:' + stockPositionMap.length.toString());
        stockPositionList = stockPositionMap.values.toList();

        // print('Stock Position Map Length:' + stockPositionMap.length.toString());
        filteredStockPositionList = stockPositionList;
        // print('Stock Position List Length:' + stockPositionList.length.toString());
        // print('Filtered Stock Position List Length:' + filteredStockPositionList.length.toString());
        stockPositionSearchTextResultCount = filteredStockPositionList.length;

        setState(() {

        });
      }
    });
  }

  getStockOutwardProductsForDate(dateAsYYYYMMDD)
  {
    // print('getStockOutwardProductsForDate:Retrieving StockOutward For Date(YYYYMMDD):' + dateAsYYYYMMDD);
    // print('InitState:Retrieving Sale Position for Date(YYYYMMDD):' + dateAsYYYYMMDD);

    DatabaseReference ref = FirebaseDatabase.instance.ref(
        'stores/KIRANAWALA_STORE_11/singleProductStockOutwardByDateAsYYYYMMDD/' + dateAsYYYYMMDD);

    // Get the Stream
    Stream<DatabaseEvent> stream = ref.onValue;

    // Subscribe to the stream!
    stream.listen((DatabaseEvent databaseEvent) {
      // print('getStockOutwardProductsForDate:Event Type: ${databaseEvent.type}'); // DatabaseEventType.value;
      // print('getStockOutwardProductsForDate:Snapshot: ${databaseEvent.snapshot}'); // DataSnapshot
      // print(databaseEvent);
      if (databaseEvent != null && databaseEvent.snapshot.value != null) {

        // productSnapshotMap = databaseEvent.snapshot.value as Map;
        // print(databaseEvent.snapshot.value);
        Map<dynamic, dynamic> singleProductStockOutwardMap = databaseEvent.snapshot.value as Map;
        Map<String, dynamic> stockOutwardMap = {};
        if(stockOutwardMapByDate.containsKey(dateAsYYYYMMDD)){
          if(stockOutwardProductsDaysProcessed > 0) {
            stockOutwardProductsDaysProcessed = stockOutwardProductsDaysProcessed - 1;
          }
          else
          {
            stockOutwardProductsDaysProcessed = 0;
          }
          stockOutwardMapByDate.remove(dateAsYYYYMMDD);
          stockOutwardMap = {};
        }

        // stockOutwardValue = 0;
        // stockOutwardProductQty = 0;
        // stockOutwardProductCount = 0;
        double l_stockOutwardValue = 0;
        double l_stockOutwardProductQty = 0;
        double l_stockOutwardProductCount = 0;

        singleProductStockOutwardMap.forEach((key, value) {
          if (stockOutwardMap.containsKey(value['productCode'])) {
            dynamic stockOutwardEntry = stockOutwardMap[value['productCode']];
            double stockOutwardQty = stockOutwardEntry['productBilledQty'] + value['productBilledQty'];
            stockOutwardEntry['productBilledQty'] = stockOutwardQty;
            stockOutwardMap.remove(value['productCode']);
            stockOutwardMap[value['productCode']] = stockOutwardEntry;

            l_stockOutwardProductQty = l_stockOutwardProductQty + value['productBilledQty'];
            l_stockOutwardValue = l_stockOutwardValue +
                (stockOutwardEntry['productPrice'] * value['productBilledQty']);
          } else {

            stockOutwardMap[value['productCode']] = value;

            dynamic l_stockOutwardEntry = stockOutwardMap[value['productCode']];
            l_stockOutwardProductCount = l_stockOutwardProductCount + 1;
            l_stockOutwardProductQty = l_stockOutwardProductQty + value['productBilledQty'];
            l_stockOutwardValue = l_stockOutwardValue +
                l_stockOutwardEntry['productPrice'] * value['productBilledQty'];
          }
          // stockOutwardList.add(value);
        });

        // print('Stock Outward Product Count For Date:' + dateAsYYYYMMDD + ': ' + l_stockOutwardProductCount.toString());
        // print('Stock Outward Product Qty For Date:' + dateAsYYYYMMDD + ': ' + l_stockOutwardProductQty.toString());
        // print('Stock Outward ValueFor Date:' + dateAsYYYYMMDD + ': ' + l_stockOutwardValue.toString());


        // print(stockOutwardMap);
        // print('Stock Outward (stockOutwardMap) Product Count For Date:' + dateAsYYYYMMDD + ': ' + stockOutwardMap.length.toString());
        stockOutwardMapByDate[dateAsYYYYMMDD] = stockOutwardMap;
        stockOutwardProductsDaysProcessed = stockOutwardProductsDaysProcessed + 1;
        // print('Days Processed: ' + stockOutwardProductsDaysProcessed.toString());
        // print('Day Count: ' + stockOutwardProductsDayCount.toString());
        if(stockOutwardProductsDaysProcessed == stockOutwardProductsDayCount)
        {
          stockOutwardProductMap = {};
          stockOutwardProductCount = 0;
          stockOutwardProductQty = 0;
          stockOutwardValue = 0;

          // print('Stock Outward Retrieved Successfully For All Dates');
          // print(stockOutwardMapByDate.length);

          // print('Started: Aggregating Stock Outward For Selected Period');
          stockOutwardMapByDate.forEach((key, value) {
            // print('Processing Now -> Date: ' + key.toString() + '-> Stock Outward Product Count:' + value.length.toString());
            Map<String, dynamic> stockOutwardProductMapForDate = value;
            // print(value);
            stockOutwardProductMapForDate.forEach((key, value) {
              // print(value);
              if (stockOutwardProductMap.containsKey(value['productCode'])) {
                dynamic stockOutwardEntry = stockOutwardProductMap[value['productCode']];
                double stockOutwardQty = stockOutwardEntry['productBilledQty'] +
                    value['productBilledQty'];
                stockOutwardEntry['productBilledQty'] = stockOutwardQty;
                stockOutwardMap[value['productCode']] = stockOutwardEntry;

                stockOutwardProductQty =
                    stockOutwardProductQty + value['productBilledQty'];
                stockOutwardValue = stockOutwardValue +
                    (stockOutwardEntry['productPrice'] * value['productBilledQty']);
              }
              else
              {
                stockOutwardProductMap[value['productCode']] = value;

                dynamic stockOutwardEntry = stockOutwardProductMap[value['productCode']];
                stockOutwardProductCount = stockOutwardProductCount + 1;
                stockOutwardProductQty =
                    stockOutwardProductQty + value['productBilledQty'];
                stockOutwardValue = stockOutwardValue +
                    stockOutwardEntry['productPrice'] * value['productBilledQty'];
              }
            });
          });

          // print('Finished: Aggregating Stock Outward For Selected Period');

          stockOutwardProductList = [];
          stockOutwardProductMap.forEach((key, value) {
            stockOutwardProductList.add(value);
          });

          stockOutwardSearchTextResultList = [];
          stockOutwardProductList.reversed.forEach((element) {
            stockOutwardSearchTextResultList.add(element);
          });

          // print('Total Stock Outward Product Count For the Selected Period: ' + stockOutwardProductCount.toString());
          // print('Total Stock Outward Product Qty For the Selected Period: ' + stockOutwardProductQty.toString());
          // print('Total Stock Outward Value For the Selected Period: ' + stockOutwardValue.toString());

          stockOutwardSearchTextResultValue = stockOutwardValue;
          stockOutwardSearchTextResultCount = stockOutwardProductCount;
          stockOutwardSearchTextResultQty = stockOutwardProductQty;

          setState(() {

          });
        }
      }
      else {
        // print('No Stock Outward for Selected Period:');
        stockOutwardProductsDaysProcessed = stockOutwardProductsDaysProcessed + 1;
        // print('Days Processed: ' + stockOutwardProductsDaysProcessed.toString());
        // print('Day Count: ' + stockOutwardProductsDayCount.toString());
      }
      // print('Done Retrieving StockOutward Details For Date:' + dateAsYYYYMMDD);
    });
  }
  //FINISH - STOCK OUTWARD PRODUCTS


  //START - STOCK OUTWARD INVOICES
  double stockOutwardInvoiceValue = 0;
  int stockOutwardInvoiceCount = 0;
  double stockOutwardInvoiceProductQty = 0;

  final ItemScrollController stockOutwardInvoiceListItemScrollController =
  ItemScrollController();
  final ScrollOffsetController stockOutwardInvoiceListItemScrollOffsetController =
  ScrollOffsetController();
  final ItemPositionsListener stockOutwardInvoiceListItemPositionsListener =
  ItemPositionsListener.create();

  FocusNode stockOutwardInvoiceDateFocusNode = FocusNode();

  FocusNode stockOutwardInvoiceListFocusNode = FocusNode();
  int highlightedStockOutwardInvoiceListViewItemIndex = 0;
  List<GlobalKey> stockOutwardInvoiceListItemKeys = [];

  Map<String, dynamic> stockOutwardMap = {};
  // Map<String, dynamic> stockOutwardInvoiceMap = {};

  String stockOutwardInvoiceStartDateShortFormat =
  DateFormat('yyyyMMdd').format(DateTime.now().add(const Duration(days:0)));
  String stockOutwardInvoiceStartDateLongFormat =
  DateFormat('dd/MM/yyyy').format(DateTime.now().add(const Duration(days:0)));
  String stockOutwardInvoiceEndDateShortFormat =
  DateFormat('yyyyMMdd').format(DateTime.now().add(const Duration(days:0)));
  String stockOutwardInvoiceEndDateLongFormat =
  DateFormat('dd/MM/yyyy').format(DateTime.now().add(const Duration(days:0)));

  Map<dynamic, dynamic> productSnapshotMap = {};
  List<dynamic> stockOutwardInvoiceList = [];
  // List<dynamic> billedProductList = [];

  getStockOutwardInvoicesForDate()
  {
    // print('InitState:Retrieving Sale Position for Date:' +
    //     stockOutwardInvoiceStartDateShortFormat);

    DatabaseReference ref = FirebaseDatabase.instance.ref(
        'stores/KIRANAWALA_STORE_11/stockOutwardInvoicesByDateAsYYYYMMDD/' + stockOutwardInvoiceStartDateShortFormat);

// Get the Stream
    Stream<DatabaseEvent> stream = ref.onValue;

// Subscribe to the stream!
    stream.listen((DatabaseEvent databaseEvent) {
      // print('Event Type: ${databaseEvent.type}'); // DatabaseEventType.value;
      // print('Snapshot: ${databaseEvent.snapshot}'); // DataSnapshot
      // print(databaseEvent);
      if (databaseEvent != null && databaseEvent.snapshot.value != null) {
        productSnapshotMap = databaseEvent.snapshot.value as Map;

        stockOutwardValue = 0;
        stockOutwardInvoiceCount = 0;
        stockOutwardProductCount = 0;
        stockOutwardProductQty = 0;

        // print(databaseEvent.snapshot.value);
        Map<dynamic, dynamic> stockOutwardInvoiceMap = databaseEvent.snapshot.value as Map;
        // print(stockOutwardInvoiceMap.values.length);

        // print('No. Of Invoices:' + stockOutwardInvoiceMap.length.toString());
        stockOutwardValue = 0;

        stockOutwardInvoiceMap.forEach((key, value) {
          stockOutwardProductCount = stockOutwardProductCount + int.parse(value['productCount'].toString());
          stockOutwardProductQty = stockOutwardProductQty + double.parse(value['productBilledQty'].toString());
          stockOutwardValue = stockOutwardValue + double.parse(value['stockOutwardValue'].toString());
        });

        stockOutwardInvoiceList = [];
        List<dynamic> tempStockOutwardInvoiceList = [];
        stockOutwardInvoiceList = List.from(stockOutwardInvoiceMap.values);


        stockOutwardInvoiceList.sort((dynamic a, dynamic b) {
          return (b['invoiceTime'].substring(0, 2) +
              b['invoiceTime'].substring(3, 5) +
              b['invoiceTime'].substring(6, 8) +
              b['invoiceTime'].substring(9, 12))
              .compareTo(
              a['invoiceTime'].substring(0, 2) +
                  a['invoiceTime'].substring(3, 5) +
                  a['invoiceTime'].substring(6, 8) +
                  a['invoiceTime'].substring(9, 12)
          );
        });

        stockOutwardInvoiceCount = stockOutwardInvoiceList.length;
        setState(() {

        });
      }
      else {
        // print('No Stock Outward Invoices for Selected Period:');
      }
    });
  }

  List<dynamic> billedProductList = [];

  //FINISH - STOCK OUTWARD INVOICES

  ScreenshotController screenshotController = ScreenshotController();
  final GlobalKey<ScaffoldState> _key = GlobalKey();

  late AppBar appBar;
  Color listViewItemHighlightedColor = Colors.green;
  Color highlightedDuplicateListViewItemColor = Colors.green;
  int highlightedListViewItemIndex = 0;
  int latestListViewItemIndex = 0;
  int highlightedDuplicateListViewItemIndex = 0;

  final ItemScrollController itemsScrollController = ItemScrollController();
  final ScrollOffsetController itemsScrollOffsetController = ScrollOffsetController();
  final ItemPositionsListener itemsPositionsListener = ItemPositionsListener
      .create();

  final ItemScrollController duplicateItemsScrollController = ItemScrollController();
  final ScrollOffsetController duplicateItemsScrollOffsetController = ScrollOffsetController();
  final ItemPositionsListener duplicateItemsPositionsListener = ItemPositionsListener
      .create();

  TextEditingController smsMessageTextController = TextEditingController();

  getStockOutwardInvoices()
  {

  }

  retrieveStockInwardForDate(String dateAsDDMMYYYY)
  {
    // if(kDebugMode)
    // {
    //   print('stockInwardForDate:Retrieving Stock Inward For Date:$dateAsDDMMYYYY');
    // }

    stockInwardForDate = [];
    stockInwardForDateProductCount = 0;
    stockInwardForDateProductItemCount = 0;
    stockInwardForDateMRPValue = 0;
    stockInwardForDateInwardValue = 0;

    stockInwardFilteredResults = [];
    stockInwardFilteredProductMRPValue = 0;
    stockInwardFilteredProductInwardValue = 0;
    stockInwardFilteredProductCount = 0;
    stockInwardFilteredProductItemCount = 0;


    DatabaseReference ref = FirebaseDatabase.instance.ref('stores/KIRANAWALA_STORE_11/singleProductStockInwardInvoices/');

// Get the Stream
    Stream<DatabaseEvent> stream = ref.onValue;

// Subscribe to the stream!
    stream.listen((DatabaseEvent databaseEvent) {
          if (databaseEvent != null && databaseEvent.snapshot.value != null) {
        // if(kDebugMode)
        //   {
        //     print(databaseEvent.snapshot.value);
        //   }
        //
        Map<dynamic, dynamic> stockInwardSnapshotMap = databaseEvent.snapshot
            .value as Map;
        stockInwardForDate = [];
        stockInwardForDateProductCount = 0;
        stockInwardForDateProductItemCount = 0;
        stockInwardForDateMRPValue = 0;
        stockInwardForDateInwardValue = 0;
        stockInwardFilteredResults = [];
        stockInwardFilteredProductCount = 0;
        stockInwardFilteredProductMRPValue = 0.0;
        stockInwardFilteredProductInwardValue = 0.0;
        stockInwardSnapshotMap.forEach((key, value) {
          if (value['stockInwardDate'] == DateFormat('ddMMyyyy').format(DateTime.now())) {
            // if (kDebugMode) {
            //   print('${value['productName']}:${value['stockInwardQty']}');
            // }
            var supplier = 'N/A';
            var landingPrice = value['productPrice'].toString();
            var margin = 0.0;
            var marginAsPercent = 0.0;
            if (value['supplier'] != null) {
              supplier = value['supplier'];
            }
            if (value['landingPrice'] != null) {
              landingPrice = value['landingPrice'].toString();
            }
            stockInwardForDate.add(
                {
                  'productName': value['productName'].toString(),
                  'productPrice': value['productPrice'].toString(),
                  'productImageURL': value['productImageURL'].toString(),
                  'stockInwardQuantity': value['stockInwardQty'],
                  'landingPrice': landingPrice,
                  'supplier': supplier,
                  'productCode': value['productCode'],
                  'productBarCode': value['productBarCode'],
                  'productBrand': value['productBrand'],
                  'productCategory': value['productCategory'],
                  'margin': value['margin'],
                  'marginAsPercentage': value['marginAsPercentage'],
                  'stockInwardInvoiceId': value['stockInwardInvoiceId']
                });
            stockInwardForDateMRPValue = stockInwardForDateMRPValue +
                (double.parse(value['productPrice'].toString()) *
                    double.parse(value['stockInwardQty'].toString()));
            if (value['landingPrice'] != null) {
              stockInwardForDateInwardValue = stockInwardForDateInwardValue +
                  (double.parse(value['landingPrice'].toString()) *
                      double.parse(value['stockInwardQty'].toString()));
            }
            else {
              stockInwardForDateInwardValue = stockInwardForDateInwardValue +
                  (value['productPrice'] * value['stockInwardQty']);
            }
            stockInwardForDateProductItemCount =
                stockInwardForDateProductItemCount + value['stockInwardQty'];
          }
        });

        stockInwardForDateProductCount = stockInwardForDate.length;

        stockInwardFilteredResults = stockInwardForDate;
        stockInwardFilteredProductMRPValue = stockInwardForDateMRPValue;
        stockInwardFilteredProductInwardValue = stockInwardForDateInwardValue;
        stockInwardFilteredProductCount = stockInwardForDateProductCount;
        stockInwardFilteredProductItemCount =
            stockInwardForDateProductItemCount;

        // if (kDebugMode) {
        //   print(stockInwardFilteredResults);
        //   print(stockInwardFilteredResults.length);
        //   print(stockInwardFilteredProductMRPValue);
        //   print(stockInwardFilteredProductInwardValue);
        // }
        // if (kDebugMode) {
        //   print(stockInwardForDateProductCount);
        //   print(stockInwardForDateMRPValue);
        //   print(stockInwardForDateInwardValue);
        // }

        setState(() {

        });
      }
    });
  }

 @override
  void initState() {
    WidgetsFlutterBinding.ensureInitialized();
    super.initState();

    stockInwardForDateAsDDMMYYYY = DateFormat('ddMMyyyy').format(DateTime.now());
    // print('InitState:Retrieving Stock Inward for Date:' +
    //     stockInwardForDateAsDDMMYYYY);
    retrieveStockInwardForDate(stockInwardForDateAsDDMMYYYY);


    // print('InitState:Retrieving Sale Position for Date:' +
    //     stockOutwardInvoiceStartDateShortFormat);
    getStockOutwardInvoicesForDate();
    getStockOutwardInvoices();

    // print('Stock Outward Start Date:' + stockOutwardStartDateAsDDMMMYYYY);
    // print('Stock Outward End Date:' + stockOutwardEndDateAsDDMMMYYYY);

    stockOutwardProductsDayCount = stockOutwardEndDateAsDateTime.difference(stockOutwardStartDateAsDateTime).inDays + 1;
    stockOutwardProductsDaysProcessed = 0;
    stockOutwardMapByDate = {};
    stockOutwardProductCount = 0;
    stockOutwardProductQty = 0;

    // print('Days to be Processed:' + stockOutwardProductsDayCount.toString());

    for(int i = 0; i < stockOutwardEndDateAsDateTime.difference(stockOutwardStartDateAsDateTime).inDays + 1; ++i)
    {
      var dateAsYYYYMMDD = DateFormat('yyyyMMdd').format(stockOutwardStartDateAsDateTime.add(Duration(days:i)));
      // print('Requesting StockOutward Details For Date:' + dateAsYYYYMMDD);
      getStockOutwardProductsForDate(dateAsYYYYMMDD);
    }

    retrieveStockPosition();

    WidgetsBinding.instance?.addPostFrameCallback((_) {
      // do something
      // print("Build Completed");
      // FocusScope.of(context).requestFocus(productBarcodeInputFocusNode);
    });
  }

  bool updatingProductQty = false;

  @override
  void dispose() {
    super.dispose();
  }

  Future scrollToItem(int index) async {
    itemsScrollController.scrollTo(
        index: index, duration: Duration(seconds: 1));
  }

  Future scrollToDuplicateItem(int index) async {
    duplicateItemsScrollController.scrollTo(
        index: index, duration: Duration(seconds: 1));
  }

  final itemkey = GlobalKey();


  Future<void> _onEventKey(RawKeyEvent event) async {
      return;
  }

  final GlobalKey<AnimatedListState> listKey = GlobalKey<AnimatedListState>();
  final GlobalKey<RefreshIndicatorState> _refreshIndicatorKey = new GlobalKey<RefreshIndicatorState>();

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
          'KIRANAWALA',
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
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Container(
          margin: const EdgeInsets.all(2.0),
          child: Text(
            'STOCK INWARD - LIVE',
            style: const TextStyle(
              fontFamily: 'Montserrat',
              color: Colors.black,
              fontWeight: FontWeight.bold,
              fontSize: 30.0,
            ),
          ),
        ),
      ),
      drawer:Drawer(
        child:ListView(
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(
                color: Colors.blue,
              ),
              child: Text('INVENTORY MANAGER'),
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
              title: const Text('STOCK OUTWARD - LIVE'),
              onTap: () {
                Navigator.of(context).push<dynamic>(
                    MaterialPageRoute(builder: (BuildContext context){
                      return StockOutwardDashboard();
                    }));
              },
            ),
            ListTile(
              title: const Text('STOCK INWARD - LIVE'),
              onTap: () {
                Navigator.of(context).push<dynamic>(
                    MaterialPageRoute(builder: (BuildContext context){
                      return StockInwardDashboard();
                    }));
              },
            ),
            ListTile(
              title: const Text('STOCK OUTWARD HISTORY'),
              onTap: () {
                Navigator.of(context).push<dynamic>(
                    MaterialPageRoute(builder: (BuildContext context){
                      return ShowStockOutwardProductsBetweenDates();
                    }));
              },
            ),
            ListTile(
              title: const Text('STOCK INWARD HISTORY'),
              onTap: () {
                // Update the state of the app.
                // ...
              },
            ),
            ListTile(
              title: const Text('STOCK POSITION'),
              onTap: () {
                // Update the state of the app.
                // ...
              },
            ),
          ],
        ),
      ),
      body:
          Row(
            children:
                [
                  Expanded(
                      flex:2,
                      child:
                      Column(
                        children: [
                          SizedBox(
                              width: MediaQuery.of(context).size.width,
                              height: appBar.preferredSize.height,
                              child: RawKeyboardListener(
                                  onKey: (key) {},
                                  focusNode: stockOutwardSearchTextFormFieldFocusNode,
                                  child: TextFormField(
                                      focusNode: stockOutwardSearchTextInputFocusNode,
                                      controller: stockOutwardSearchTextEditingController,
                                      textCapitalization: TextCapitalization.characters,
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
                                      onChanged: (value) {
                                        if (kDebugMode) {
                                          print(value);
                                        }
                                        if(value.isNotEmpty)
                                        {
                                          stockInwardFilteredResults = [];
                                          stockInwardFilteredProductCount = 0;
                                          stockInwardFilteredProductMRPValue = 0;
                                          stockInwardFilteredProductInwardValue = 0;
                                          stockInwardFilteredProductItemCount = 0;

                                          for (var stockInwardEntry in stockInwardForDate) {
                                            if(stockInwardEntry['productName'].toLowerCase().contains(value.toLowerCase()) || stockInwardEntry['supplier'].toLowerCase().contains(value.toLowerCase()))
                                            {
                                              print(stockInwardEntry);
                                              print(stockInwardEntry['productPrice']);
                                              print(stockInwardEntry['landingPrice']);
                                              print(stockInwardEntry['stockInwardQty']);
                                              stockInwardFilteredResults.add(stockInwardEntry);

                                              stockInwardFilteredProductCount = stockInwardFilteredProductCount + 1;

                                              stockInwardFilteredProductMRPValue = stockInwardFilteredProductMRPValue +
                                                  (double.parse(stockInwardEntry['productPrice'].toString()) *
                                                      double.parse(stockInwardEntry['stockInwardQuantity'].toString()));
                                              if (stockInwardEntry['landingPrice'] != null) {
                                                stockInwardFilteredProductInwardValue = stockInwardFilteredProductInwardValue +
                                                    (double.parse(stockInwardEntry['landingPrice'].toString()) *
                                                        double.parse(stockInwardEntry['stockInwardQuantity'].toString()));
                                              }
                                              else {
                                                stockInwardFilteredProductInwardValue = stockInwardFilteredProductInwardValue  +
                                                    (double.parse(stockInwardEntry['productPrice'].toString()) *
                                                        double.parse(stockInwardEntry['stockInwardQuantity'].toString()));
                                              }
                                              stockInwardFilteredProductItemCount =
                                                  stockInwardFilteredProductItemCount + stockInwardEntry['stockInwardQuantity'];
                                            }
                                          }
                                          // setState(() {
                                          //
                                          // });
                                        }
                                        else
                                        {
                                          stockInwardForDateProductCount = stockInwardForDate.length;

                                          stockInwardFilteredResults = stockInwardForDate;
                                          stockInwardFilteredProductMRPValue = stockInwardForDateMRPValue;
                                          stockInwardFilteredProductInwardValue = stockInwardForDateInwardValue;
                                          stockInwardFilteredProductCount = stockInwardForDateProductCount;
                                          stockInwardFilteredProductItemCount =
                                              stockInwardForDateProductItemCount;
                                        }
                                        setState(() {

                                        });
                                      }))),
                          Expanded(
                            flex:2,
                            child: Column(
                              children: [
                                SizedBox(
                                  width: MediaQuery.of(context).size.width,
                                  height: appBar.preferredSize.height * 1,
                                  child: FittedBox(
                                    fit: BoxFit.contain,
                                    child: Text(
                                      stockInwardFilteredProductCount.toStringAsFixed(0) +
                                          ' / ' +
                                          stockInwardFilteredProductItemCount.toStringAsFixed(2) +
                                          ' @ ' +
                                          '\u20B9${stockInwardFilteredProductInwardValue.toStringAsFixed(2)}/-'
                                          '/' +
                                          '\u20B9${stockInwardFilteredProductMRPValue.toStringAsFixed(2)}/-',
                                      style: const TextStyle(
                                        fontFamily: 'Montserrat',
                                        color: Colors.red,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 48.0,
                                        backgroundColor: Colors.white,
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(
                                    height: ( (MediaQuery.of(context).size.height) - (appBar.preferredSize.height * 3)),
                                    child:SizedBox(
                                      height: MediaQuery.of(context).size.height,
                                      child: RawKeyboardListener
                                        (
                                        focusNode: scrollablePositionedListFocusNode,
                                        onKey: _onEventKey,
                                        child: ScrollablePositionedList.builder(
                                            itemScrollController: inwardItemsScrollController,
                                            itemPositionsListener: inwardItemsPositionsListener,
                                            scrollOffsetController: inwardItemsScrollOffsetController,
                                            reverse: false,
                                            initialScrollIndex: 0,
                                            scrollDirection: Axis.vertical,
                                            itemCount: stockInwardFilteredResults.length,
                                            itemBuilder: (BuildContext context, int index) {
                                              return InkWell(
                                                  focusColor: Colors.blue,
                                                  hoverColor: Colors.blue,
                                                  onTap: (){
                                                    print('clicked item $index');
                                                    highlightedStockInwardListViewItemIndex = index;
                                                    setState(() {

                                                    });
                                                  },
                                                  child:
                                                  Container(
                                                    margin: const EdgeInsets.all(2.0),
                                                    decoration: BoxDecoration(
                                                        color: (highlightedStockInwardListViewItemIndex == index && scrollablePositionedListFocusNode.hasFocus)
                                                            ? Colors.lightGreen:((highlightedStockInwardListViewItemIndex == index)?Colors.blue:Colors.white),
                                                        // color:(_scrollablePositionedListFocusNode.hasFocus && highlightedListViewItemIndex == index) ? Colors.blue:Colors.white,
                                                        borderRadius:
                                                        const BorderRadius.all(Radius.circular(5.0)),
                                                        border: Border.all(color: Colors.blueGrey)),
                                                    child: Column(
                                                      children: [
                                                        SizedBox(
                                                          height: 120,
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
                                                                        image: NetworkImage(stockInwardFilteredResults[stockInwardFilteredResults.length - index - 1]['productImageURL']),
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
                                                                        stockInwardFilteredResults[stockInwardFilteredResults.length -
                                                                            index -
                                                                            1]
                                                                        ['productName']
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
                                                                      height: 60,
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
                                                                                    color: Colors.grey),
                                                                                child: Center(
                                                                                  child: FittedBox(
                                                                                    fit: BoxFit.contain,
                                                                                    child: Text(
                                                                                      "\u20B9${stockInwardFilteredResults[stockInwardFilteredResults.length - index - 1]['landingPrice']}/-",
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
                                                                                    color: Colors.white),
                                                                                child: Center(
                                                                                  child: FittedBox(
                                                                                    fit: BoxFit.contain,
                                                                                    child: Text(
                                                                                      stockInwardFilteredResults[stockInwardFilteredResults
                                                                                          .length -
                                                                                          index -
                                                                                          1]
                                                                                      ['stockInwardQuantity']
                                                                                          .toStringAsFixed(2),
                                                                                      style: const TextStyle(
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
                                                                                      color: Colors.lightGreen),
                                                                                  child: Center(
                                                                                    child: FittedBox(
                                                                                      fit: BoxFit.contain,
                                                                                      child: Text(
                                                                                        '\u20B9${(double.parse(stockInwardFilteredResults[stockInwardFilteredResults.length - index - 1]['landingPrice'].toString()) * double.parse(stockInwardFilteredResults[stockInwardFilteredResults.length - index - 1]['stockInwardQuantity'].toString())).toStringAsFixed(2)}/-',
                                                                                        style:
                                                                                        const TextStyle(
                                                                                          fontFamily:
                                                                                          'Montserrat',
                                                                                          color: Colors.black,
                                                                                          fontWeight:
                                                                                          FontWeight.bold,
                                                                                          fontSize: 36.0,
                                                                                          // backgroundColor: Colors.white,
                                                                                        ),
                                                                                      ),
                                                                                    ),

                                                                                    // Text(
                                                                                    //   "\u20B9${cartProducts[cartProducts
                                                                                    //       .length -
                                                                                    //       index - 1]
                                                                                    //       .productPrice *
                                                                                    //       cartProducts[cartProducts
                                                                                    //           .length -
                                                                                    //           index - 1]
                                                                                    //           .qtyInCart}/-",
                                                                                    //   style: const TextStyle(
                                                                                    //       color: Colors
                                                                                    //           .black,
                                                                                    //       fontSize: 24.0,
                                                                                    //       fontWeight: FontWeight
                                                                                    //           .bold,
                                                                                    //       fontFamily: "Montserrat"),),
                                                                                  ),
                                                                                ),
                                                                              )),
                                                                        ],
                                                                      ),
                                                                    ),
                                                                  ),
                                                                  Expanded(
                                                                    flex: 2,
                                                                    child: SizedBox(
                                                                      height: 60,
                                                                      child: Row(
                                                                        children: [
                                                                          Expanded(
                                                                            child: Row(
                                                                                children:[
                                                                                  Expanded(
                                                                                    flex:2,
                                                                                    child: Icon(Icons.arrow_circle_down_sharp,
                                                                                        color: Colors
                                                                                            .lightBlueAccent),
                                                                                  ),
                                                                                  Expanded(
                                                                                    flex: 2,
                                                                                    child: Text(
                                                                                      stockInwardFilteredResults[stockInwardFilteredResults.length - index - 1]['stockInwardQuantity'].toString(),
                                                                                      style: const TextStyle(
                                                                                          color: Colors.black,
                                                                                          fontWeight: FontWeight.bold,
                                                                                          fontSize: 16.0,
                                                                                          fontFamily: "Montserrat"),
                                                                                    ),
                                                                                  ),
                                                                                  Expanded(
                                                                                    flex: 4,
                                                                                    child: Text(
                                                                                      (double.parse(stockInwardFilteredResults[stockInwardFilteredResults.length - index - 1]
                                                                                      ['landingPrice'].toString()) * double.parse(stockInwardFilteredResults[stockInwardFilteredResults.length - index - 1]['stockInwardQuantity'].toString())).toStringAsFixed(2),
                                                                                      style: const TextStyle(
                                                                                          color: Colors.black,
                                                                                          fontWeight: FontWeight.bold,
                                                                                          fontSize: 16.0,
                                                                                          fontFamily: "Montserrat"),
                                                                                    ),
                                                                                  ),
                                                                                ]),
                                                                          ),
                                                                          Expanded(
                                                                            child: Row(
                                                                                children:[
                                                                                  Expanded(
                                                                                    flex: 4,
                                                                                    child: Text(
                                                                                      '\u20B9' + stockInwardFilteredResults[stockInwardFilteredResults.length - index - 1]['margin'].toString() + '/-',
                                                                                      style: const TextStyle(
                                                                                          color: Colors.black,
                                                                                          fontWeight: FontWeight.bold,
                                                                                          fontSize: 16.0,
                                                                                          fontFamily: "Montserrat"),
                                                                                    ),
                                                                                  ),
                                                                                  Expanded(
                                                                                    flex: 4,
                                                                                    child: Text(
                                                                                      stockInwardFilteredResults[stockInwardFilteredResults.length - index - 1]['marginAsPercentage'].toString() + '%',
                                                                                      style: const TextStyle(
                                                                                          color: Colors.black,
                                                                                          fontWeight: FontWeight.bold,
                                                                                          fontSize: 16.0,
                                                                                          fontFamily: "Montserrat"),
                                                                                    ),
                                                                                  ),
                                                                                ]),
                                                                          ),
                                                                        ],
                                                                      ),
                                                                    ),
                                                                  ),
                                                                  Expanded(
                                                                    flex: 2,
                                                                    child: Center(
                                                                      child: Text(
                                                                        stockInwardFilteredResults[stockInwardFilteredResults.length -
                                                                            index -
                                                                            1]
                                                                        ['supplier']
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
                                                                ]),
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ));
                                            }),
                                      ),
                                    ),
                                    )  ],),
                          ),
                        ],
                      ),),
                  Expanded(
                    flex:2,
                    child:
                    Column(
                        children: [
                          Column(children: [
                            SizedBox(
                              width: MediaQuery.of(context).size.width,
                              height: appBar.preferredSize.height * 1,
                              child: FittedBox(
                                fit: BoxFit.contain,
                                child: Text(
                                  stockPositionSearchTextResultCount.toStringAsFixed(0),
                                  style: const TextStyle(
                                    fontFamily: 'Montserrat',
                                    color: Colors.red,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 48.0,
                                    backgroundColor: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(
                                width: MediaQuery.of(context).size.width,
                                height: appBar.preferredSize.height,
                                child: RawKeyboardListener(
                                    onKey: (key) {
                                    },
                                    focusNode: stockPositionSearchTextFormFieldFocusNode,
                                    child: TextFormField(
                                        focusNode: stockPositionSearchTextInputFocusNode,
                                        controller: stockPositionSearchTextEditingController,
                                        textCapitalization: TextCapitalization.characters,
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
                                        onChanged: (value) {
                                          // print(value);

                                          filteredStockPositionList = [];
                                          if (value != null && value.toString().length > 3) {                              // print(value);
                                            // print(stockPositionList.length);
                                            // print(filteredStockPositionList.length);
                                            stockPositionSearchTextInput = value.toString();
                                            // print('stockOutwardSearchTextInput:' + stockPositionSearchTextInput);

                                            stockPositionSearchTextResultCount = 0;
                                            stockPositionSearchTextResultQty = 0;
                                            stockPositionSearchTextResultValue = 0;
                                            stockPositionList.forEach((element) {
                                              // print(element['productName']);
                                              if (element['productName'] != null &&
                                                  element['productName']
                                                      .toString()
                                                      .toLowerCase()
                                                      .contains(stockPositionSearchTextInput
                                                      .toLowerCase())) {
                                                // print('Product Found');
                                                // print(element);
                                                filteredStockPositionList.add(element);
                                              }
                                            });

                                            stockPositionSearchTextResultCount = filteredStockPositionList.length;

                                            // print(filteredStockPositionList.length);
                                            setState(() {});
                                          } else {
                                            // print(
                                            //     'Entered Text / Info is insufficient for search. Please enter more info.');
                                            filteredStockPositionList = stockPositionList;
                                            stockPositionSearchTextResultCount = filteredStockPositionList.length;
                                            setState(() {});
                                          }
                                        }))),
                            SizedBox(
                              height: ((MediaQuery.of(context).size.height ) - (appBar.preferredSize.height * 2)),
                              child: RawKeyboardListener(
                                focusNode: stockPositionListFocusNode,
                                onKey: _onEventKey,
                                child: ScrollablePositionedList.builder(
                                    itemScrollController:
                                    stockPositionListItemScrollController,
                                    itemPositionsListener:
                                    stockPositionListItemPositionsListener,
                                    scrollOffsetController:
                                    stockPositionListItemScrollOffsetController,
                                    reverse: false,
                                    initialScrollIndex: 0,
                                    scrollDirection: Axis.vertical,
                                    itemCount: filteredStockPositionList.length,
                                    itemBuilder: (BuildContext context, int index) {
                                      return InkWell(
                                          focusColor: Colors.blue,
                                          hoverColor: Colors.blue,
                                          onTap:(){
                                            // print('Single Click / Tap on Item $index');
                                            highlightedStockPositionListViewItemIndex = index;
                                            setState(() {});
                                          },
                                          onDoubleTap: () {
                                             // print('Double Click / Tap on Item $index');
                                             highlightedStockPositionListViewItemIndex = index;
                                             if(kDebugMode)
                                               {
                                                 print(filteredStockPositionList[index]);
                                               }
                                            Future<void> future = showModalBottomSheet(
                                            context: context,
                                            builder: (BuildContext context) {
                                              return BottomSheet(
                                              onClosing: () {

                                              },
                                              builder: (BuildContext context) {
                                              skuToReset = filteredStockPositionList[highlightedStockPositionListViewItemIndex];
                                              return ProductStockPositionResetModalBottomSheet();
                                              });
                                            });
                                            future.then((dynamic value) {
                                              // print('Product Stock Position Reset Modal Bottom Sheet Returned:resetProductStocPositionEnabled' + resetProductStocPositionEnabled.toString());
                                              // print('Product Stock Position Reset Modal Bottom Sheet Returned:value' + value.toString());
                                              if (resetProductStockPositionEnabled) {
                                                // print('Product Stock Position being reset to Defaults(0:0)');
                                                // Navigator.of(context).push<dynamic>(
                                                //   MaterialPageRoute(builder:(BuildContext context){
                                                //     return ResetProductStockPosition();
                                                // }));
                                                FirebaseDatabase
                                                    .instance
                                                    .ref('stores/' + storeId.toUpperCase() +  '/stockPosition/' + skuToReset['productSKU'].toString())
                                                    .remove()
                                                    .then((dynamic value){
                                                  // print(value.toString());
                                                  // print('Stock Position Reset Successful');
                                                  // // productStockPositionResetInProgress = false;
                                                  // print('Go Back & Show Latest Stock Position');
                                                  setState(() {

                                                  });
                                                }).catchError((dynamic error){
                                                  print(error.toString());
                                                  // print('Stock Position Resest UnSuccessful:');
                                                  setState(() {

                                                  });
                                                });
                                              }
                                            });
                                          },
                                          child: Container(
                                            margin: const EdgeInsets.all(2.0),
                                            decoration: BoxDecoration(
                                                color: (stockPositionListFocusNode.hasFocus &&
                                                    highlightedStockPositionListViewItemIndex ==
                                                        index)
                                                    ? Colors.blue
                                                    : Colors.white,
                                                borderRadius: const BorderRadius.all(
                                                    Radius.circular(5.0)),
                                                border: Border.all(color: Colors.blueGrey)),
                                            child: Column(
                                              children: [
                                                SizedBox(
                                                  height: 120,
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
                                                                image: NetworkImage(
                                                                    filteredStockPositionList[index]
                                                                    ['productImageURL']),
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
                                                                filteredStockPositionList[index]
                                                                ['productName']
                                                                    .toUpperCase(),
                                                                maxLines: 3,
                                                                style: const TextStyle(
                                                                    color: Colors.black,
                                                                    fontSize: 16.0,
                                                                    fontWeight:
                                                                    FontWeight.bold,
                                                                    fontFamily: "Montserrat"),
                                                              ),
                                                            ),
                                                          ),
                                                          Expanded(
                                                            flex: 2,
                                                            child: SizedBox(
                                                              height: 60,
                                                              child: Row(
                                                                children: [
                                                                  Expanded(
                                                                    flex: 2,
                                                                    child: Padding(
                                                                      padding:
                                                                      const EdgeInsets
                                                                          .all(2.0),
                                                                      child: Container(
                                                                        decoration: BoxDecoration(
                                                                            shape: BoxShape
                                                                                .rectangle,
                                                                            borderRadius:
                                                                            BorderRadius
                                                                                .circular(
                                                                                4.0),
                                                                            border: Border.all(
                                                                                color: Colors
                                                                                    .black),
                                                                            color:
                                                                            Colors.grey),
                                                                        child: Center(
                                                                          child: FittedBox(
                                                                            fit: BoxFit
                                                                                .contain,
                                                                            child: Text(
                                                                              "\u20B9${filteredStockPositionList[index]['productPrice'].toStringAsFixed(2)}/-",
                                                                              style:
                                                                              const TextStyle(
                                                                                fontFamily:
                                                                                'Montserrat',
                                                                                color: Colors
                                                                                    .black,
                                                                                fontWeight:
                                                                                FontWeight
                                                                                    .bold,
                                                                                fontSize:
                                                                                36.0,
                                                                              ),
                                                                            ),
                                                                          ),
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ],
                                                              ),
                                                            ),
                                                          ),
                                                          Expanded(
                                                            flex: 2,
                                                            child: SizedBox(
                                                              height: 60,
                                                              child: Row(
                                                                children: [
                                                                  Expanded(
                                                                    flex: 2,
                                                                    child: Padding(
                                                                      padding:
                                                                      const EdgeInsets
                                                                          .all(2.0),
                                                                      child: Container(
                                                                        decoration: BoxDecoration(
                                                                            shape: BoxShape
                                                                                .rectangle,
                                                                            borderRadius:
                                                                            BorderRadius
                                                                                .circular(
                                                                                4.0),
                                                                            border: Border.all(
                                                                                color: Colors
                                                                                    .black),
                                                                            color:
                                                                            Colors.white),
                                                                        child:
                                                                        Center(
                                                                          child: FittedBox(
                                                                            fit: BoxFit
                                                                                .contain,
                                                                            child: Icon(Icons.arrow_downward_sharp,
                                                                                color: Colors
                                                                                    .blue)
                                                                          ),
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ),
                                                                  if(filteredStockPositionList[index]['stockInwardTillDate'] != null)
                                                                    Expanded(
                                                                      flex: 2,
                                                                      child: Padding(
                                                                        padding:
                                                                        const EdgeInsets
                                                                            .all(2.0),
                                                                        child: Container(
                                                                          decoration: BoxDecoration(
                                                                              shape: BoxShape
                                                                                  .rectangle,
                                                                              borderRadius:
                                                                              BorderRadius
                                                                                  .circular(
                                                                                  4.0),
                                                                              border: Border.all(
                                                                                  color: Colors
                                                                                      .black),
                                                                              color:
                                                                              Colors.grey),
                                                                          child:
                                                                          Center(
                                                                            child: FittedBox(
                                                                              fit: BoxFit
                                                                                  .contain,
                                                                              child: Text(
                                                                                "${filteredStockPositionList[index]['stockInwardTillDate']}",
                                                                                style:
                                                                                const TextStyle(
                                                                                  fontFamily:
                                                                                  'Montserrat',
                                                                                  color: Colors
                                                                                      .black,
                                                                                  fontWeight:
                                                                                  FontWeight
                                                                                      .bold,
                                                                                  fontSize:
                                                                                  36.0,
                                                                                ),
                                                                              ),
                                                                            ),
                                                                          ),
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  if(filteredStockPositionList[index]['stockInwardTillDate'] == null)
                                                                    Expanded(
                                                                      flex: 2,
                                                                      child: SizedBox(
                                                                        height: 60,
                                                                        child: Row(
                                                                          children: [
                                                                            Expanded(
                                                                              flex: 2,
                                                                              child: Padding(
                                                                                padding:
                                                                                const EdgeInsets
                                                                                    .all(2.0),
                                                                                child: Container(
                                                                                  decoration: BoxDecoration(
                                                                                      shape: BoxShape
                                                                                          .rectangle,
                                                                                      borderRadius:
                                                                                      BorderRadius
                                                                                          .circular(
                                                                                          4.0),
                                                                                      border: Border.all(
                                                                                          color: Colors
                                                                                              .black),
                                                                                      color:
                                                                                      Colors.grey),
                                                                                  child: Center(
                                                                                    child: FittedBox(
                                                                                      fit: BoxFit
                                                                                          .contain,
                                                                                      child: Text(
                                                                                        "0.00",
                                                                                        style:
                                                                                        const TextStyle(
                                                                                          fontFamily:
                                                                                          'Montserrat',
                                                                                          color: Colors
                                                                                              .black,
                                                                                          fontWeight:
                                                                                          FontWeight
                                                                                              .bold,
                                                                                          fontSize:
                                                                                          36.0,
                                                                                        ),
                                                                                      ),
                                                                                    ),
                                                                                  ),
                                                                                ),
                                                                              ),
                                                                            ),
                                                                            Expanded(
                                                                              flex: 2,
                                                                              child: Padding(
                                                                                padding:
                                                                                const EdgeInsets
                                                                                    .all(2.0),
                                                                                child: Container(
                                                                                  decoration: BoxDecoration(
                                                                                      shape: BoxShape
                                                                                          .rectangle,
                                                                                      borderRadius:
                                                                                      BorderRadius
                                                                                          .circular(
                                                                                          4.0),
                                                                                      border: Border.all(
                                                                                          color: Colors
                                                                                              .black),
                                                                                      color:
                                                                                      Colors.grey),
                                                                                  child: Center(
                                                                                    child: FittedBox(
                                                                                      fit: BoxFit
                                                                                          .contain,
                                                                                      child: Text(
                                                                                        "0.00",
                                                                                        style:
                                                                                        const TextStyle(
                                                                                          fontFamily:
                                                                                          'Montserrat',
                                                                                          color: Colors
                                                                                              .black,
                                                                                          fontWeight:
                                                                                          FontWeight
                                                                                              .bold,
                                                                                          fontSize:
                                                                                          36.0,
                                                                                        ),
                                                                                      ),
                                                                                    ),
                                                                                  ),
                                                                                ),
                                                                              ),
                                                                            ),
                                                                          ],
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  Expanded(
                                                                    flex: 2,
                                                                    child: Padding(
                                                                      padding:
                                                                      const EdgeInsets
                                                                          .all(2.0),
                                                                      child: Container(
                                                                        decoration: BoxDecoration(
                                                                            shape: BoxShape
                                                                                .rectangle,
                                                                            borderRadius:
                                                                            BorderRadius
                                                                                .circular(
                                                                                4.0),
                                                                            border: Border.all(
                                                                                color: Colors
                                                                                    .black),
                                                                            color:
                                                                            Colors.white),
                                                                        child:
                                                                        Center(
                                                                          child: FittedBox(
                                                                            fit: BoxFit
                                                                                .contain,
                                                                            child: Icon(Icons.arrow_upward_sharp,
                                                                                color: Colors.red)
                                                                          ),
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ),
                                                                  if(filteredStockPositionList[index]['stockOutwardTillDate'] != null)
                                                                    Expanded(
                                                                      flex: 2,
                                                                      child: SizedBox(
                                                                        height: 60,
                                                                        child: Row(
                                                                          children: [
                                                                            Expanded(
                                                                              flex: 2,
                                                                              child: Padding(
                                                                                padding:
                                                                                const EdgeInsets
                                                                                    .all(2.0),
                                                                                child: Container(
                                                                                  decoration: BoxDecoration(
                                                                                      shape: BoxShape
                                                                                          .rectangle,
                                                                                      borderRadius:
                                                                                      BorderRadius
                                                                                          .circular(
                                                                                          4.0),
                                                                                      border: Border.all(
                                                                                          color: Colors
                                                                                              .black),
                                                                                      color:
                                                                                      Colors.grey),
                                                                                  child: Center(
                                                                                    child: FittedBox(
                                                                                      fit: BoxFit
                                                                                          .contain,
                                                                                      child: Text(
                                                                                        "${filteredStockPositionList[index]['stockOutwardTillDate']}",
                                                                                        style:
                                                                                        const TextStyle(
                                                                                          fontFamily:
                                                                                          'Montserrat',
                                                                                          color: Colors
                                                                                              .black,
                                                                                          fontWeight:
                                                                                          FontWeight
                                                                                              .bold,
                                                                                          fontSize:
                                                                                          36.0,
                                                                                        ),
                                                                                      ),
                                                                                    ),
                                                                                  ),
                                                                                ),
                                                                              ),
                                                                            ),
                                                                            Expanded(
                                                                              flex: 2,
                                                                              child: Padding(
                                                                                padding:
                                                                                const EdgeInsets
                                                                                    .all(2.0),
                                                                                child: Container(
                                                                                  decoration: BoxDecoration(
                                                                                      shape: BoxShape
                                                                                          .rectangle,
                                                                                      borderRadius:
                                                                                      BorderRadius
                                                                                          .circular(
                                                                                          4.0),
                                                                                      border: Border.all(
                                                                                          color: Colors
                                                                                              .black),
                                                                                      color:
                                                                                      Colors.grey),
                                                                                  child: Center(
                                                                                    child: FittedBox(
                                                                                      fit: BoxFit
                                                                                          .contain,
                                                                                      child: Text(
                                                                                        "${filteredStockPositionList[index]['stockOutwardTillDate']}",
                                                                                        style:
                                                                                        const TextStyle(
                                                                                          fontFamily:
                                                                                          'Montserrat',
                                                                                          color: Colors
                                                                                              .black,
                                                                                          fontWeight:
                                                                                          FontWeight
                                                                                              .bold,
                                                                                          fontSize:
                                                                                          36.0,
                                                                                        ),
                                                                                      ),
                                                                                    ),
                                                                                  ),
                                                                                ),
                                                                              ),
                                                                            ),
                                                                          ],
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  if(filteredStockPositionList[index]['stockOutwardTillDate'] == null)
                                                                    Expanded(
                                                                      flex: 2,
                                                                      child: SizedBox(
                                                                        height: 60,
                                                                        child: Row(
                                                                          children: [
                                                                            Expanded(
                                                                              flex: 2,
                                                                              child: Padding(
                                                                                padding:
                                                                                const EdgeInsets
                                                                                    .all(2.0),
                                                                                child: Container(
                                                                                  decoration: BoxDecoration(
                                                                                      shape: BoxShape
                                                                                          .rectangle,
                                                                                      borderRadius:
                                                                                      BorderRadius
                                                                                          .circular(
                                                                                          4.0),
                                                                                      border: Border.all(
                                                                                          color: Colors
                                                                                              .black),
                                                                                      color:
                                                                                      Colors.grey),
                                                                                  child: Center(
                                                                                    child: FittedBox(
                                                                                      fit: BoxFit
                                                                                          .contain,
                                                                                      child: Text(
                                                                                        "${filteredStockPositionList[index]['stockOutwardTillDate']}",
                                                                                        style:
                                                                                        const TextStyle(
                                                                                          fontFamily:
                                                                                          'Montserrat',
                                                                                          color: Colors
                                                                                              .black,
                                                                                          fontWeight:
                                                                                          FontWeight
                                                                                              .bold,
                                                                                          fontSize:
                                                                                          36.0,
                                                                                        ),
                                                                                      ),
                                                                                    ),
                                                                                  ),
                                                                                ),
                                                                              ),
                                                                            ),
                                                                            Expanded(
                                                                              flex: 2,
                                                                              child: Padding(
                                                                                padding:
                                                                                const EdgeInsets
                                                                                    .all(2.0),
                                                                                child: Container(
                                                                                  decoration: BoxDecoration(
                                                                                      shape: BoxShape
                                                                                          .rectangle,
                                                                                      borderRadius:
                                                                                      BorderRadius
                                                                                          .circular(
                                                                                          4.0),
                                                                                      border: Border.all(
                                                                                          color: Colors
                                                                                              .black),
                                                                                      color:
                                                                                      Colors.grey),
                                                                                  child: Center(
                                                                                    child: FittedBox(
                                                                                      fit: BoxFit
                                                                                          .contain,
                                                                                      child: Text(
                                                                                        "0.00",
                                                                                        style:
                                                                                        const TextStyle(
                                                                                          fontFamily:
                                                                                          'Montserrat',
                                                                                          color: Colors
                                                                                              .black,
                                                                                          fontWeight:
                                                                                          FontWeight
                                                                                              .bold,
                                                                                          fontSize:
                                                                                          36.0,
                                                                                        ),
                                                                                      ),
                                                                                    ),
                                                                                  ),
                                                                                ),
                                                                              ),
                                                                            ),
                                                                          ],
                                                                        ),
                                                                      ),
                                                                    ),
                                                                ],
                                                              ),
                                                            ),
                                                          ),
                                                        ]),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ));
                                    }),
                              ),
                            )
                          ]),
                    ]),
                  ),
                ],
          ),
    );
  }
}
