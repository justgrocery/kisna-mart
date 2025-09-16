import 'package:ansimart/point-of-sale-android-ver1.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:ansimart/point-of-sale-2.dart';
import 'package:ansimart/request-date.dart';
import 'package:ansimart/retrieve-and-show-stock-inward-for-date-standalone2.dart';
import 'package:ansimart/select-supplier-and-show-stock-inwards.dart';
import 'package:ansimart/show-billed-products-2.dart';
import 'package:ansimart/show-daily-payments.dart';
import 'package:ansimart/show-stock-inward-invoices.dart';
import 'package:ansimart/show-stock-outward-invoices-2.dart';
import 'package:ansimart/stock-outward-between-dates-invoiced-products.dart';
import 'package:ansimart/stock-outward-between-dates-invoices.dart';
import 'package:ansimart/stock-outward-between-dates-request-stock-inward-date.dart';
import 'package:ansimart/store-admin.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:intl/intl.dart';

import 'package:ansimart/add-grn-step-1.dart';
import 'package:ansimart/add-payment.dart';
import 'admin-home-page.dart';
import 'inventory-cleaner.dart';
import 'inventory-manager.dart';
import 'main.dart';
import 'online-store-home.dart';


List<Map<String,dynamic>> stockOutwardAggregatesByDateList = [];


Color stockOutwardListViewItemHighlightedColor = Colors.green;
int stockOutwardInvoicesBetweenDatesHighlightedListViewItemIndex = 0;
int stockOutwardInvoicesBetweenDatesHighlightedProductListViewItemIndex = 0;
String  stockOutwardInvoicesBetweenDatesSearchTextInput = '';
TextEditingController stockOutwardInvoicesBetweenDatesSearchTextEditingController =
new TextEditingController();

bool showingInvoices = false;
bool showingFilters = false;
bool showingInvoicedProducts = false;
bool showingStockOutwardValueByDate = false;
bool retrievingStockOutwardDataBetweenDates = false;

int stockOutwardInvoicesBetweenDatesSearchTextResultCount = 0;
double stockOutwardInvoicesBetweenDatesSearchTextResultQty = 0.0;
double stockOutwardInvoicesBetweenDatesSearchTextResultStockOutwardValue = 0;

List<dynamic> stockOutwardInvoicesBetweenDatesProductList = [];
List<dynamic> stockOutwardInvoicesBetweenDatesSearchTextResultProductList = [];
List<dynamic> stockOutwardInvoicesBetweenDatesSearchTextResultList = [];

double stockOutwardInvoicesBetweenDatesStockOutwardValue = 0;

int stockOutwardInvoicesBetweenDatesProductCount = 0;
double stockOutwardInvoicesBetweenDatesProductQty = 0;
double stockOutwardInvoicesBetweenDatesProductStockOutwardValue = 0;

int stockOutwardInvoicesBetweenDatesSearchTextResultProductCount = 0;
double stockOutwardInvoicesBetweenDatesSearchTextResultProductQty = 0;
double stockOutwardInvoicesBetweenDatesSearchTextResultProductStockOutwardValue = 0;

Map<int, dynamic> stockOutwardInvoicesBetweenDatesProductMap = {};
Map<String, Map<String,dynamic>> stockOutwardInvoicesBetweenDatesStockOutwardMapByDate = new Map<String, Map<String, dynamic>>();
Map<String, dynamic> stockOutwardInvoicesBetweenDatesStockOutwardInvoiceMap = {};
Map<String, dynamic> stockOutwardInvoicesBetweenDatesStockOutwardValueByDateMap = {};
List<dynamic> stockOutwardInvoicesBetweenDatesStockOutwardValueByDateList = [];

List<dynamic> stockOutwardInvoicesBetweenDatesInvoiceList = [];
List<int> stockOutwardInvoicesBetweenDatesSKUList = [];
List<dynamic> billedProductList = [];

List<int>  stockOutwardInvoicesBetweenDatesSearchTextResultSKUList = [];
int stockOutwardInvoicesBetweenDatesSearchTextResultSKUCount = 0;

String stockOutwardInvoicesBetweenDatesStartDateShortFormat =
DateFormat('yyyyMMdd').format(DateTime.now());
String stockOutwardInvoicesBetweenDatesStartDateLongFormat =
DateFormat('dd/MM/yyyy').format(DateTime.now());
String stockOutwardInvoicesBetweenDatesEndDateShortFormat =
DateFormat('yyyyMMdd').format(DateTime.now());
String stockOutwardInvoicesBetweenDatesEndDateLongFormat =
DateFormat('dd/MM/yyyy').format(DateTime.now());

int dayCount = 0;
int daysProcessed = 0;
DateTime stockOutwardInvoicesBetweenDatesStartDateAsDateTime = DateTime.now();
DateTime stockOutwardInvoicesBetweenDatesEndDateAsDateTime = DateTime.now();
String stockOutwardInvoicesBetweenDatesStartDateAsDDMMMYYYY = DateFormat('ddMMMyyyy').format(DateTime.now()).toUpperCase();
String stockOutwardInvoicesBetweenDatesEndDateAsDDMMMYYYY = DateFormat('ddMMMyyyy').format(DateTime.now()).toUpperCase();
String stockOutwardInvoicesBetweenDatesStartDateAsYYYYMMDD = DateFormat('yyyyMMdd').format(DateTime.now()).toUpperCase();
String stockOutwardInvoicesBetweenDatesEndDateAsYYYYMMDD = DateFormat('yyyyMMdd').format(DateTime.now()).toUpperCase();


class ShowStockOutwardBetweenDates extends StatefulWidget {
  final String title = "KIRANAWALA";

  const ShowStockOutwardBetweenDates({super.key});

  @override
  _ShowStockOutwardBetweenDatesState createState() =>
      _ShowStockOutwardBetweenDatesState();
}

class _ShowStockOutwardBetweenDatesState extends State<ShowStockOutwardBetweenDates> {
  _ShowStockOutwardBetweenDatesState() : super();

  final GlobalKey<ScaffoldState> showStockOutwardBetweenDatesScaffoldKey = GlobalKey();
  List<GlobalKey> salePositionListItemKeys = [];

  late AppBar appBar;


  final ItemScrollController stockOutwardInvoicesBetweenDatesListItemScrollController =
      ItemScrollController();
  final ScrollOffsetController stockOutwardInvoicesBetweenDatesListItemScrollOffsetController =
      ScrollOffsetController();
  final ItemPositionsListener stockOutwardInvoicesBetweenDatesListItemPositionsListener =
      ItemPositionsListener.create();


  final ItemScrollController stockOutwardInvoicesBetweenDatesProductListItemScrollController =
  ItemScrollController();
  final ScrollOffsetController stockOutwardInvoicesBetweenDatesProductListItemScrollOffsetController =
  ScrollOffsetController();
  final ItemPositionsListener stockOutwardInvoicesBetweenDatesProductListItemPositionsListener =
  ItemPositionsListener.create();


  FocusNode stockOutwardInvoicesBetweenDatesStockOutwardValueByDateListFocusNode = FocusNode();
  final ItemScrollController stockOutwardInvoicesBetweenDatesStockOutwardValueByDateListItemScrollController =
  ItemScrollController();
  final ScrollOffsetController stockOutwardInvoicesBetweenDatesStockOutwardValueByDateListItemScrollOffsetController =
  ScrollOffsetController();
  final ItemPositionsListener stockOutwardInvoicesBetweenDatesStockOutwardValueByDateListItemPositionsListener =
  ItemPositionsListener.create();

  FocusNode stockOutwardInvoicesBetweenDatesListFocusNode = FocusNode();
  FocusNode stockOutwardInvoicesBetweenDatesSearchTextFormFieldFocusNode = FocusNode();
  FocusNode stockOutwardInvoicesBetweenDatesSearchTextInputFocusNode = FocusNode();
  FocusNode stockOutwardInvoicesBetweenDatesEndDateButtonFocusNode = FocusNode();
  FocusNode stockOutwardInvoicesBetweenDatesEndDateButtonContainerFocusNode = FocusNode();

  FocusNode stockOutwardInvoicesBetweenDatesProductListFocusNode = FocusNode();

  FocusNode stockOutwardInvoicesBetweenDatesStartDateButtonFocusNode = FocusNode();
  FocusNode stockOutwardInvoicesBetweenDatesStartDateButtonContainerFocusNode = FocusNode();

  FocusNode stockOutwardInvoicesBetweenDatesRefreshButtonFocusNode = FocusNode();
  FocusNode stockOutwardInvoicesBetweenDatesRefreshButtonContainerFocusNode = FocusNode();


  getStockOutwardInvoicesBetweenSelectedDates()
  {
    setState(() {
      retrievingStockOutwardDataBetweenDates = true;
      showingInvoices = true;
      showingInvoicedProducts = false;
      showingStockOutwardValueByDate = false;
    });

    print('Stock Outward Start Date:' + stockOutwardInvoicesBetweenDatesStartDateAsDDMMMYYYY);
    print('Stock Outward End Date:' + stockOutwardInvoicesBetweenDatesEndDateAsDDMMMYYYY);

    dayCount = stockOutwardInvoicesBetweenDatesEndDateAsDateTime.difference(stockOutwardInvoicesBetweenDatesStartDateAsDateTime).inDays + 1;
    print('Days to be Processed:' + dayCount.toString());
    daysProcessed = 0;

    stockOutwardInvoicesBetweenDatesStockOutwardValue = 0;
    stockOutwardInvoicesBetweenDatesInvoiceList = [];
    stockOutwardInvoicesBetweenDatesStockOutwardValueByDateMap = {};
    stockOutwardInvoicesBetweenDatesStockOutwardValueByDateList = [];
    stockOutwardInvoicesBetweenDatesSKUList = [];

    stockOutwardInvoicesBetweenDatesProductMap = {};
    stockOutwardInvoicesBetweenDatesProductList = [];
    stockOutwardInvoicesBetweenDatesProductCount = 0;
    stockOutwardInvoicesBetweenDatesProductQty = 0;
    stockOutwardInvoicesBetweenDatesProductStockOutwardValue = 0;


    stockOutwardInvoicesBetweenDatesSearchTextResultProductCount = 0;
    stockOutwardInvoicesBetweenDatesSearchTextResultProductQty = 0;
    stockOutwardInvoicesBetweenDatesSearchTextResultProductStockOutwardValue = 0;

    stockOutwardInvoicesBetweenDatesStockOutwardMapByDate = {};


    for(int i = 0; i < stockOutwardInvoicesBetweenDatesEndDateAsDateTime.difference(stockOutwardInvoicesBetweenDatesStartDateAsDateTime).inDays + 1; ++i)
    {
      var dateAsYYYYMMDD = DateFormat('yyyyMMdd').format(stockOutwardInvoicesBetweenDatesStartDateAsDateTime.add(Duration(days:i)));
      print('Requesting StockOutward Details For Date:' + dateAsYYYYMMDD);
      getStockOutwardInvoicesForDate(dateAsYYYYMMDD);
    }
  }

  getStockOutwardInvoicesForDate(String stockOutwardInvoiceDateShortFormat)
  {
    print('getStockOutwardInvoicesForDate:Retrieving Sale Position for Date:' +
        stockOutwardInvoicesBetweenDatesStartDateShortFormat);

    double stockOutwardValueForDate = 0.0;

    FirebaseDatabase.instance
        .ref()
        .child('stores')
        .child('KIRANAWALA_STORE_11')
        .child('stockOutwardInvoicesByDateAsYYYYMMDD')
        .child(stockOutwardInvoiceDateShortFormat)
        .get()
        .then((databaseSnapshot) {
      if (databaseSnapshot.value != null)
      {
        Map<dynamic, dynamic> stockOutwardInvoiceMap = databaseSnapshot.value as Map;

        print('No. Of Invoices For Date(' + stockOutwardInvoiceDateShortFormat + '):' + stockOutwardInvoicesBetweenDatesStockOutwardInvoiceMap.length.toString());

        num stockOutwardProductSnapshotCount = 0;

        stockOutwardInvoiceMap.forEach((key, value) {
          stockOutwardInvoicesBetweenDatesInvoiceList.add(value);
          stockOutwardInvoicesBetweenDatesStockOutwardInvoiceMap[key.toString()] = value;
          if(value['billedProducts'] != null && value['billedProducts'].length >0) {
            stockOutwardProductSnapshotCount = stockOutwardProductSnapshotCount + value['billedProducts'].length;
            value['billedProducts'].forEach((productObject) {
              // print(productObject);
              print(productObject['productCode'].toString());
              if (stockOutwardInvoicesBetweenDatesProductMap.containsKey(
                  int.parse(productObject['productCode'].toString()))) {
                print('Product already in Map:' + productObject['productCode'].toString());
                dynamic tempProductObject = stockOutwardInvoicesBetweenDatesProductMap[int
                    .parse(productObject['productCode'].toString())];
                double productBilledQty = double.parse(
                    tempProductObject['productBilledQty'].toString()) +
                    double.parse(productObject['productBilledQty'].toString());
                tempProductObject['productBilledQty'] = productBilledQty;
                stockOutwardInvoicesBetweenDatesProductMap[int.parse(
                    productObject['productCode'].toString())] =
                    tempProductObject;
              }
              else {
                print('Product NOT already in Map:' + productObject['productCode'].toString());
                stockOutwardInvoicesBetweenDatesProductMap[int.parse(
                    productObject['productCode'].toString())] = productObject;
              }
            });
          }
          stockOutwardValueForDate = stockOutwardValueForDate + double.parse(value['stockOutwardValue'].toString());
          stockOutwardInvoicesBetweenDatesStockOutwardValue = stockOutwardInvoicesBetweenDatesStockOutwardValue + double.parse(value['stockOutwardValue'].toString());
        });

        print('Stock Outward Products Map:');
        print('Stock Outward Product Snapshot Map Size:' + stockOutwardProductSnapshotCount.toString());
        print('Stock Outward Product Map Size:' + stockOutwardInvoicesBetweenDatesProductMap.length.toString());

        stockOutwardInvoicesBetweenDatesStockOutwardValueByDateMap[stockOutwardInvoiceDateShortFormat] = {
          'stockOutwardValue': stockOutwardValueForDate,
          'stockOutwardDate':stockOutwardInvoiceDateShortFormat
        };

        daysProcessed = daysProcessed + 1;
        if(daysProcessed == dayCount)
          {
            print('Total No. Of Invoices For the Selected Period:' + stockOutwardInvoicesBetweenDatesInvoiceList.length.toString());
            print('Stock Outward Value For Selected Period:' + stockOutwardInvoicesBetweenDatesStockOutwardValue.toStringAsFixed(2));

            stockOutwardInvoicesBetweenDatesStockOutwardValueByDateMap.forEach((key, value) {
              print('Stock Outward Value For ' + key.toString() + ' is ' +
                  value['stockOutwardValue'].toStringAsFixed(2));
              stockOutwardInvoicesBetweenDatesStockOutwardValueByDateList.add(value);
            });

            print('stockOutwardInvoicesBetweenDatesStockOutwardValueByDateList:Length:' + stockOutwardInvoicesBetweenDatesStockOutwardValueByDateList.length.toString());

            stockOutwardInvoicesBetweenDatesInvoiceList.sort((dynamic a, dynamic b) {
              return (b['invoiceDate'] + b['invoiceTime'].substring(0, 2) +
                  b['invoiceTime'].substring(3, 5) +
                  b['invoiceTime'].substring(6, 8) +
                  b['invoiceTime'].substring(9, 12))
                  .compareTo(
                  a['invoiceDate'] + a['invoiceTime'].substring(0, 2) +
                      a['invoiceTime'].substring(3, 5) +
                      a['invoiceTime'].substring(6, 8) +
                      a['invoiceTime'].substring(9, 12)
              );
            });

            stockOutwardInvoicesBetweenDatesProductList = [];
            stockOutwardInvoicesBetweenDatesProductQty = 0;
            stockOutwardInvoicesBetweenDatesProductCount = 0;


            stockOutwardInvoicesBetweenDatesProductMap.forEach((key, value) {
              stockOutwardInvoicesBetweenDatesProductList.add(value);
              stockOutwardInvoicesBetweenDatesProductStockOutwardValue = stockOutwardInvoicesBetweenDatesProductStockOutwardValue +  (double.parse(value['productPrice'].toString()) * double.parse(value['productBilledQty'].toString()));
              stockOutwardInvoicesBetweenDatesProductQty = stockOutwardInvoicesBetweenDatesProductQty + (double.parse(value['productBilledQty'].toString()));
            });

            stockOutwardInvoicesBetweenDatesProductCount = stockOutwardInvoicesBetweenDatesProductList.length;

            print('Stock Outward Products (Count):' + stockOutwardInvoicesBetweenDatesProductCount.toString());
            print('Stock Outward Products (Qty):' + stockOutwardInvoicesBetweenDatesProductQty.toString());
            print('Stock Outward Products (Stock Outward Value):' + stockOutwardInvoicesBetweenDatesStockOutwardValue.toString());

            stockOutwardInvoicesBetweenDatesSearchTextResultProductCount = stockOutwardInvoicesBetweenDatesProductCount;
            stockOutwardInvoicesBetweenDatesSearchTextResultProductQty = stockOutwardInvoicesBetweenDatesProductQty;
            stockOutwardInvoicesBetweenDatesSearchTextResultProductStockOutwardValue = stockOutwardInvoicesBetweenDatesProductStockOutwardValue;



            stockOutwardInvoicesBetweenDatesSearchTextResultList = stockOutwardInvoicesBetweenDatesInvoiceList;
            stockOutwardInvoicesBetweenDatesSearchTextResultStockOutwardValue = stockOutwardInvoicesBetweenDatesStockOutwardValue;
            stockOutwardInvoicesBetweenDatesSearchTextResultCount = stockOutwardInvoicesBetweenDatesSearchTextResultList.length;
            stockOutwardInvoicesBetweenDatesSearchTextResultSKUList = stockOutwardInvoicesBetweenDatesSKUList;
            stockOutwardInvoicesBetweenDatesSearchTextResultSKUCount = stockOutwardInvoicesBetweenDatesProductMap.length;

            stockOutwardInvoicesBetweenDatesSearchTextResultProductList = stockOutwardInvoicesBetweenDatesProductList;

            print('StockOutwardProduct Map Size: ' + stockOutwardInvoicesBetweenDatesProductMap.length.toString());
            setState(() {
                retrievingStockOutwardDataBetweenDates = false;
            });
          }

        // setState(() {
        //
        // });
      }
      else {
        print('No Stock Outward Invoices for Selected Period:');
        daysProcessed = daysProcessed + 1;
        if(daysProcessed == dayCount)
        {
          print('Total No. Of Invoices For the Selected Period:' + stockOutwardInvoicesBetweenDatesInvoiceList.length.toString());
          print('Stock Outward Value For Selected Period:' + stockOutwardInvoicesBetweenDatesStockOutwardValue.toStringAsFixed(2));

          stockOutwardInvoicesBetweenDatesStockOutwardValueByDateMap.forEach((key, value) {
            print('Stock Outward Value For ' + key.toString() + ' is ' +
                value['stockOutwardValue'].toStringAsFixed(2));
            stockOutwardInvoicesBetweenDatesStockOutwardValueByDateList.add(value);
          });

          print('stockOutwardInvoicesBetweenDatesStockOutwardValueByDateList:Length:' + stockOutwardInvoicesBetweenDatesStockOutwardValueByDateList.length.toString());

          stockOutwardInvoicesBetweenDatesInvoiceList.sort((dynamic a, dynamic b) {
            return (b['invoiceDate'] + b['invoiceTime'].substring(0, 2) +
                b['invoiceTime'].substring(3, 5) +
                b['invoiceTime'].substring(6, 8) +
                b['invoiceTime'].substring(9, 12))
                .compareTo(
                a['invoiceDate'] + a['invoiceTime'].substring(0, 2) +
                    a['invoiceTime'].substring(3, 5) +
                    a['invoiceTime'].substring(6, 8) +
                    a['invoiceTime'].substring(9, 12)
            );
          });

          stockOutwardInvoicesBetweenDatesProductList = [];
          stockOutwardInvoicesBetweenDatesProductQty = 0;
          stockOutwardInvoicesBetweenDatesProductCount = 0;


          stockOutwardInvoicesBetweenDatesProductMap.forEach((key, value) {
            stockOutwardInvoicesBetweenDatesProductList.add(value);
            stockOutwardInvoicesBetweenDatesProductStockOutwardValue = stockOutwardInvoicesBetweenDatesProductStockOutwardValue +  (double.parse(value['productPrice'].toString()) * double.parse(value['productBilledQty'].toString()));
            stockOutwardInvoicesBetweenDatesProductQty = stockOutwardInvoicesBetweenDatesProductQty + (double.parse(value['productBilledQty'].toString()));
          });

          stockOutwardInvoicesBetweenDatesProductCount = stockOutwardInvoicesBetweenDatesProductList.length;

          print('Stock Outward Products (Count):' + stockOutwardInvoicesBetweenDatesProductCount.toString());
          print('Stock Outward Products (Qty):' + stockOutwardInvoicesBetweenDatesProductQty.toString());
          print('Stock Outward Products (Stock Outward Value):' + stockOutwardInvoicesBetweenDatesStockOutwardValue.toString());

          stockOutwardInvoicesBetweenDatesSearchTextResultProductCount = stockOutwardInvoicesBetweenDatesProductCount;
          stockOutwardInvoicesBetweenDatesSearchTextResultProductQty = stockOutwardInvoicesBetweenDatesProductQty;
          stockOutwardInvoicesBetweenDatesSearchTextResultProductStockOutwardValue = stockOutwardInvoicesBetweenDatesProductStockOutwardValue;



          stockOutwardInvoicesBetweenDatesSearchTextResultList = stockOutwardInvoicesBetweenDatesInvoiceList;
          stockOutwardInvoicesBetweenDatesSearchTextResultStockOutwardValue = stockOutwardInvoicesBetweenDatesStockOutwardValue;
          stockOutwardInvoicesBetweenDatesSearchTextResultCount = stockOutwardInvoicesBetweenDatesSearchTextResultList.length;
          stockOutwardInvoicesBetweenDatesSearchTextResultSKUList = stockOutwardInvoicesBetweenDatesSKUList;
          stockOutwardInvoicesBetweenDatesSearchTextResultSKUCount = stockOutwardInvoicesBetweenDatesProductMap.length;

          stockOutwardInvoicesBetweenDatesSearchTextResultProductList = stockOutwardInvoicesBetweenDatesProductList;

          print('StockOutwardProduct Map Size: ' + stockOutwardInvoicesBetweenDatesProductMap.length.toString());
          setState(() {
            retrievingStockOutwardDataBetweenDates = false;
          });
        }

        setState(() {

        });
      }
    });
  }



  // final GlobalKey<ScaffoldState> _stockOutwardBetweenDatesScaffoldKey = GlobalKey();

  @override
  void initState() {
    WidgetsFlutterBinding.ensureInitialized();
    super.initState();

    print('Stock Outward Start Date:' + stockOutwardInvoicesBetweenDatesStartDateAsDDMMMYYYY);
    print('Stock Outward End Date:' + stockOutwardInvoicesBetweenDatesEndDateAsDDMMMYYYY);

    dayCount = stockOutwardInvoicesBetweenDatesEndDateAsDateTime.difference(stockOutwardInvoicesBetweenDatesStartDateAsDateTime).inDays + 1;
    daysProcessed = 0;
    stockOutwardInvoicesBetweenDatesStockOutwardMapByDate = {};
    stockOutwardInvoicesBetweenDatesProductCount = 0;
    stockOutwardInvoicesBetweenDatesProductQty = 0;
    stockOutwardInvoicesBetweenDatesStockOutwardValue = 0;
    showingInvoicedProducts = false;
    showingStockOutwardValueByDate = false;
    showingInvoices = true;

    print('Days to be Processed:' + dayCount.toString());

    getStockOutwardInvoicesBetweenSelectedDates();

    WidgetsBinding.instance?.addPostFrameCallback((_) {
      // do something
      print("Build Completed");
      FocusScope.of(context).requestFocus(stockOutwardInvoicesBetweenDatesSearchTextInputFocusNode);
    });
  }

 @override
  void dispose() {
    super.dispose();
  }


  Future<void> _onEventKey(RawKeyEvent event) async {

    return;
  }

  final GlobalKey<AnimatedListState> listKey = GlobalKey<AnimatedListState>();
  final GlobalKey<RefreshIndicatorState> _refreshIndicatorKey =
      new GlobalKey<RefreshIndicatorState>();

  Future scrollToStockOutwardInvoicesBetweenDatesListItem(int index) async {
    stockOutwardInvoicesBetweenDatesListItemScrollController.scrollTo(
        index: index, duration: Duration(milliseconds: 500));
  }

  Future jumpToStockOutwardInvoicesBetweenDatesListItem(int index) async {
    stockOutwardInvoicesBetweenDatesListItemScrollController.jumpTo(
        index: index,alignment: 0);
  }


  Future scrollToStockOutwardInvoicesBetweenDatesProductListItem(int index) async {
    stockOutwardInvoicesBetweenDatesProductListItemScrollController.scrollTo(
        index: index, duration: Duration(milliseconds: 500));
  }

  Future jumpToStockOutwardInvoicesBetweenDatesProductListItem(int index) async {
    stockOutwardInvoicesBetweenDatesProductListItemScrollController.jumpTo(
        index: index,alignment: 0);
  }


  @override
   Widget build(BuildContext context) {

    AppBar appBar = AppBar(
      centerTitle: true,

      title: Container(
        margin: const EdgeInsets.all(2.0),
        child: Text('STOCK OUTWARD HISTORY',
          style: const TextStyle(
            fontFamily: 'Montserrat',
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 24.0,
          ),
        ),
      ),
    );

    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
    if(!retrievingStockOutwardDataBetweenDates)
    return FocusScope(
        autofocus: true,
        child: Focus(
          autofocus: true,
          canRequestFocus: true,
          onKey: (data, event) {
            // print(data);
            // print(event);
            if (event.isKeyPressed(LogicalKeyboardKey.f1)) {
              print('FocusScope -> Focus ->F1:Handled');
              return KeyEventResult.handled;
            }
            if (event.isKeyPressed(LogicalKeyboardKey.f2)) {
              print('FocusScope -> Focus ->F2:Handled');
              print('Showing Bills...');
              // showingProducts = true;
              // setState(() {
              //
              // });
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
              print('FocusScope -> Focus ->F5:Handled');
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

              if(stockOutwardInvoicesBetweenDatesSearchTextInputFocusNode.hasFocus)
                {
                  print('Search Text Input Focus Node Has Focus');
                  if(showingInvoicedProducts)
                    {
                      if (stockOutwardInvoicesBetweenDatesSearchTextResultProductList.length > 0) {
                        stockOutwardInvoicesBetweenDatesHighlightedProductListViewItemIndex = 0;

                        FocusScope.of(context).requestFocus(stockOutwardInvoicesBetweenDatesProductListFocusNode);

                        scrollToStockOutwardInvoicesBetweenDatesProductListItem(
                            stockOutwardInvoicesBetweenDatesHighlightedProductListViewItemIndex);

                        setState(() {

                        });
                      }
                    }
                }

              if(stockOutwardInvoicesBetweenDatesProductListFocusNode.hasFocus)
                {
                  print('Product List Focus Node has Focus');
                  if (stockOutwardInvoicesBetweenDatesSearchTextResultProductList.length > 0) {
                    stockOutwardInvoicesBetweenDatesHighlightedProductListViewItemIndex =
                        stockOutwardInvoicesBetweenDatesHighlightedProductListViewItemIndex +
                            1;
                    if (stockOutwardInvoicesBetweenDatesHighlightedProductListViewItemIndex ==
                        stockOutwardInvoicesBetweenDatesSearchTextResultProductList
                            .length) {
                      stockOutwardInvoicesBetweenDatesHighlightedProductListViewItemIndex =
                      0;
                    }

                    FocusScope.of(context).requestFocus(stockOutwardInvoicesBetweenDatesProductListFocusNode);

                    print('Highlighted Index:'  + stockOutwardInvoicesBetweenDatesHighlightedProductListViewItemIndex.toString());

                    scrollToStockOutwardInvoicesBetweenDatesProductListItem(
                        stockOutwardInvoicesBetweenDatesHighlightedProductListViewItemIndex);

                    setState(() {

                    });
                  }
                }

              print('FocusScope -> Focus ->arrowDown:Handled');
              return KeyEventResult.handled;
            }
            if (event.isKeyPressed(LogicalKeyboardKey.arrowUp)) {
              print('FocusScope:Arrow Key Up Pressed.');

              if(stockOutwardInvoicesBetweenDatesSearchTextInputFocusNode.hasFocus)
              {
                print('Search Text Input Focus Node Has Focus');
                if(showingInvoicedProducts)
                  {
                    stockOutwardInvoicesBetweenDatesHighlightedProductListViewItemIndex = stockOutwardInvoicesBetweenDatesSearchTextResultProductList.length - 1;
                    FocusScope.of(context).requestFocus(stockOutwardInvoicesBetweenDatesProductListFocusNode);

                    scrollToStockOutwardInvoicesBetweenDatesProductListItem(
                          stockOutwardInvoicesBetweenDatesHighlightedProductListViewItemIndex);

                    setState(() {});
                  }
              }

              else if(stockOutwardInvoicesBetweenDatesProductListFocusNode.hasFocus)
              {
                print('Product List Focus Node has Focus');
                if (stockOutwardInvoicesBetweenDatesSearchTextResultProductList.length > 0) {
                  stockOutwardInvoicesBetweenDatesHighlightedProductListViewItemIndex =
                      stockOutwardInvoicesBetweenDatesHighlightedProductListViewItemIndex -
                          1;
                  if(stockOutwardInvoicesBetweenDatesHighlightedProductListViewItemIndex < 0)
                    {
                      stockOutwardInvoicesBetweenDatesHighlightedProductListViewItemIndex = stockOutwardInvoicesBetweenDatesSearchTextResultProductList.length - 1;
                    }

                  print('Highlighted Index:'  + stockOutwardInvoicesBetweenDatesHighlightedProductListViewItemIndex.toString());

                  scrollToStockOutwardInvoicesBetweenDatesProductListItem(
                      stockOutwardInvoicesBetweenDatesHighlightedProductListViewItemIndex);

                  setState(() {
                  });
                }
              }
              else if (stockOutwardInvoicesBetweenDatesListFocusNode.hasFocus) {
                print(
                    'FocusScope:_scrollablePositionedListFocusNode.hasFocus:' +
                        stockOutwardInvoicesBetweenDatesListFocusNode.hasFocus.toString());
                if (stockOutwardInvoicesBetweenDatesSearchTextResultList.length > 0) {
                  stockOutwardInvoicesBetweenDatesHighlightedListViewItemIndex =
                      stockOutwardInvoicesBetweenDatesHighlightedListViewItemIndex - 1;
                  if (stockOutwardInvoicesBetweenDatesHighlightedListViewItemIndex < 0) {
                    stockOutwardInvoicesBetweenDatesHighlightedListViewItemIndex =
                        stockOutwardInvoicesBetweenDatesSearchTextResultList.length - 1;
                  }
                  setState(() {
                    scrollToStockOutwardInvoicesBetweenDatesListItem(
                        stockOutwardInvoicesBetweenDatesHighlightedListViewItemIndex);
                    // scrollToStockOutwardListItem(
                    //     highlightedStockOutwardListViewItemIndex);
                  });
                }
              }
              else {
                if (stockOutwardInvoicesBetweenDatesSearchTextInputFocusNode.hasFocus) {
                  if (stockOutwardInvoicesBetweenDatesSearchTextResultList.length > 0) {
                    FocusScope.of(context)
                        .requestFocus(stockOutwardInvoicesBetweenDatesListFocusNode);

                    stockOutwardInvoicesBetweenDatesHighlightedListViewItemIndex =
                        stockOutwardInvoicesBetweenDatesSearchTextResultList.length - 1;
                    setState(() {
                      scrollToStockOutwardInvoicesBetweenDatesListItem(
                          stockOutwardInvoicesBetweenDatesHighlightedListViewItemIndex);
                    });
                  }
                }
              }
              print('FocusScope -> Focus ->arrowUp:Handled');
              return KeyEventResult.handled;
            }
            if (event.isKeyPressed(LogicalKeyboardKey.tab)) {
              print('FocusScope -> Focus ->Tab -> Captured');
              if(stockOutwardInvoicesBetweenDatesSearchTextInputFocusNode.hasFocus)
                {
                  print('stockOutwardSearchTextInputFocusNode.hasFocus' + stockOutwardInvoicesBetweenDatesSearchTextInputFocusNode.hasFocus.toString());
                  FocusScope.of(context).requestFocus(stockOutwardInvoicesBetweenDatesStartDateButtonFocusNode);
                }

              if(stockOutwardInvoicesBetweenDatesStartDateButtonFocusNode.hasFocus)
              {
                print('stockOutwardStartDateButtonFocusNode.hasFocus:' + stockOutwardInvoicesBetweenDatesStartDateButtonFocusNode.hasFocus.toString());
                FocusScope.of(context).requestFocus(stockOutwardInvoicesBetweenDatesEndDateButtonFocusNode);
                setState(() {
                });
              }

              if(stockOutwardInvoicesBetweenDatesEndDateButtonFocusNode.hasFocus)
              {
                print('salePositionEndDateButtonFocusNode.hasFocus:' + stockOutwardInvoicesBetweenDatesEndDateButtonFocusNode.hasFocus.toString());
                FocusScope.of(context).requestFocus(stockOutwardInvoicesBetweenDatesRefreshButtonFocusNode);
                setState(() {
                });
              }

              if(stockOutwardInvoicesBetweenDatesRefreshButtonFocusNode.hasFocus)
              {
                print('stockOutwardRefreshButtonFocusNode.hasFocus:' + stockOutwardInvoicesBetweenDatesRefreshButtonFocusNode.hasFocus.toString());
                FocusScope.of(context).requestFocus(stockOutwardInvoicesBetweenDatesSearchTextInputFocusNode);
                setState(() {
                });
              }

              return KeyEventResult.handled;
            }
            if (event.isKeyPressed(LogicalKeyboardKey.escape)) {
              print('FocusScope -> Focus ->Escape:Handled');

              if(stockOutwardInvoicesBetweenDatesProductListFocusNode.hasFocus)
                {
                  if(stockOutwardInvoicesBetweenDatesHighlightedProductListViewItemIndex > 0)
                  {
                    stockOutwardInvoicesBetweenDatesHighlightedProductListViewItemIndex = 0;
                    scrollToStockOutwardInvoicesBetweenDatesProductListItem(stockOutwardInvoicesBetweenDatesHighlightedProductListViewItemIndex);
                    setState(() {});
                  }
                  else if(stockOutwardInvoicesBetweenDatesHighlightedProductListViewItemIndex == 0)
                  {
                    stockOutwardInvoicesBetweenDatesHighlightedProductListViewItemIndex = 0;
                    scrollToStockOutwardInvoicesBetweenDatesProductListItem(stockOutwardInvoicesBetweenDatesHighlightedProductListViewItemIndex);
                    FocusScope.of(context).requestFocus(stockOutwardInvoicesBetweenDatesSearchTextInputFocusNode);
                    setState(() {});
                  }
                }
              if (stockOutwardInvoicesBetweenDatesListFocusNode.hasFocus) {
                if(stockOutwardInvoicesBetweenDatesHighlightedListViewItemIndex > 0)
                  {
                    stockOutwardInvoicesBetweenDatesHighlightedListViewItemIndex = 0;
                    scrollToStockOutwardInvoicesBetweenDatesListItem(stockOutwardInvoicesBetweenDatesHighlightedListViewItemIndex);
                    setState(() {});
                  }
                else
                  {

                    stockOutwardInvoicesBetweenDatesSearchTextResultList = stockOutwardInvoicesBetweenDatesInvoiceList;
                    stockOutwardInvoicesBetweenDatesSearchTextResultStockOutwardValue = stockOutwardInvoicesBetweenDatesStockOutwardValue;
                    stockOutwardInvoicesBetweenDatesSearchTextResultCount = stockOutwardInvoicesBetweenDatesSearchTextResultList.length;
                    stockOutwardInvoicesBetweenDatesSearchTextResultSKUList = stockOutwardInvoicesBetweenDatesSKUList;
                    stockOutwardInvoicesBetweenDatesSearchTextResultSKUCount = stockOutwardInvoicesBetweenDatesProductMap.length;

                    FocusScope.of(context)
                        .requestFocus(stockOutwardInvoicesBetweenDatesSearchTextInputFocusNode);
                    setState(() {});
                  }
                // scrollToStockOutwardListItem(0);

              }
              if (stockOutwardInvoicesBetweenDatesSearchTextInputFocusNode.hasFocus) {

                  stockOutwardInvoicesBetweenDatesSearchTextInput = '';
                  stockOutwardInvoicesBetweenDatesSearchTextEditingController.clear();

                  stockOutwardInvoicesBetweenDatesSearchTextResultProductList = stockOutwardInvoicesBetweenDatesProductList;
                  stockOutwardInvoicesBetweenDatesSearchTextResultProductStockOutwardValue = stockOutwardInvoicesBetweenDatesProductStockOutwardValue;
                  stockOutwardInvoicesBetweenDatesSearchTextResultProductCount = stockOutwardInvoicesBetweenDatesProductCount;
                  stockOutwardInvoicesBetweenDatesSearchTextResultProductCount = stockOutwardInvoicesBetweenDatesProductCount;

                  stockOutwardInvoicesBetweenDatesSearchTextResultSKUList = stockOutwardInvoicesBetweenDatesSKUList;
                  stockOutwardInvoicesBetweenDatesSearchTextResultSKUCount = stockOutwardInvoicesBetweenDatesProductMap.length;

                  FocusScope.of(context)
                      .requestFocus(stockOutwardInvoicesBetweenDatesSearchTextInputFocusNode);
                  setState(() {});
              }
              return KeyEventResult.handled;
            }
            if (event.isKeyPressed(LogicalKeyboardKey.enter) ||
                event.isKeyPressed(LogicalKeyboardKey.numpadEnter)) {
              print('FocusScope -> Focus ->Enter -> Captured');
              if(stockOutwardInvoicesBetweenDatesEndDateButtonFocusNode.hasFocus){
                print('End Date Button has Focus');
                Navigator.of(context).push<dynamic>(
                  MaterialPageRoute(builder: (BuildContext context){
                    return RequestDate();
                  })
                ).then((value) {
                  print('Returned End Date:' + value.toString());
                  stockOutwardInvoicesBetweenDatesEndDateAsYYYYMMDD = value.toString();
                  String dateString = value.toString().substring(0,4) + '-' + value.toString().substring(4,6) + '-' + value.toString().substring(6,8) + ' ' + '00:00:00';
                  stockOutwardInvoicesBetweenDatesEndDateAsDDMMMYYYY = DateFormat('ddMMMyyyy').format(DateTime.parse(dateString)).toUpperCase();
                  stockOutwardInvoicesBetweenDatesEndDateAsDateTime = DateTime.parse(dateString);
                  print('End Date -> Short Format' + stockOutwardInvoicesBetweenDatesEndDateAsYYYYMMDD);
                  print('End Date -> Long Format' + stockOutwardInvoicesBetweenDatesEndDateAsDDMMMYYYY);
                });
              }
              if(stockOutwardInvoicesBetweenDatesStartDateButtonFocusNode.hasFocus){
                print('Start Date Button has Focus');
                Navigator.of(context).push<dynamic>(
                    MaterialPageRoute(builder: (BuildContext context){
                      return RequestDate();
                    })
                ).then((value) {
                  print('Returned Start Date:' + value.toString());
                  stockOutwardInvoicesBetweenDatesStartDateAsYYYYMMDD = value.toString();
                  String dateString = value.toString().substring(0,4) + '-' + value.toString().substring(4,6) + '-' + value.toString().substring(6,8) + ' ' + '00:00:00';
                  stockOutwardInvoicesBetweenDatesStartDateAsDDMMMYYYY = DateFormat('ddMMMyyyy').format(DateTime.parse(value.toString())).toUpperCase();
                  stockOutwardInvoicesBetweenDatesStartDateAsDateTime = DateTime.parse(value.toString());
                  print('Start Date -> Short Format' + stockOutwardInvoicesBetweenDatesStartDateAsYYYYMMDD);
                  print('Start Date -> Long Format' + stockOutwardInvoicesBetweenDatesStartDateAsDDMMMYYYY);
                });
              }
              if(stockOutwardInvoicesBetweenDatesRefreshButtonFocusNode.hasFocus){
                print('Refresh Button has Focus');
                }
              if(stockOutwardInvoicesBetweenDatesListFocusNode.hasFocus)
                {
                  if(stockOutwardInvoicesBetweenDatesSearchTextResultList.length > 0)
                    {
                      selectedStockOutwardInvoice2 = stockOutwardInvoicesBetweenDatesSearchTextResultList[stockOutwardInvoicesBetweenDatesHighlightedListViewItemIndex];
                      // print(selectedStockOutwardInvoice2);
                      Navigator.of(context).push<dynamic>(MaterialPageRoute<dynamic>(
                          builder:(BuildContext context){
                            return ShowBilledProducts();
                          }
                      ));
                    }
                }
              return KeyEventResult.handled;
            }
            return KeyEventResult.ignored;
          },
          child: WillPopScope(
            onWillPop: () async {
              // Navigator.pop(context, false);
              //we need to return a future
              Navigator.of(context).pop();
              Navigator.of(context).push<dynamic>(
                  MaterialPageRoute<dynamic>(
                      builder:(BuildContext context){
                        return AdminHomePage();
                      }
                  )
              );
              return Future.value(false);
            },
            child: Scaffold(
              key: showStockOutwardBetweenDatesScaffoldKey,
              appBar: AppBar(
                  automaticallyImplyLeading: false,
                  centerTitle: true,
                  title: const Text('STOCK OUTWARD SUMMARY',
                    style: TextStyle(
                        fontFamily: 'Montserrat',
                        fontWeight: FontWeight.bold,
                        color:Colors.black,
                        fontSize: 12.0
                    ),
                  ),

                  actions: <Widget>[
                  InkWell(
                    onTap: (){
                      showStockOutwardBetweenDatesScaffoldKey.currentState!.openDrawer();
                      },
                    child: const Icon(Icons.menu,),
                  ),
                  InkWell(
                    onTap: (){
                      if(showingFilters) {
                        setState(() {
                          showingFilters = false;
                        });
                      }
                      else
                        {
                          setState(() {
                            showingFilters = true;
                          });
                        }

                    },
                    child: const Icon(Icons.filter_sharp,),
                  ),
            ]
          ),
              // appBar: appBar,
              body:
              Column(
                  children: [
                // SizedBox(
                //   height: appBar.preferredSize.height * 1,
                //   width: MediaQuery.of(context).size.width,
                //   child: Container(
                //       decoration: BoxDecoration(
                //           shape: BoxShape.rectangle,
                //           borderRadius: BorderRadius.circular(4.0),
                //           border: Border.all(color: Colors.black),
                //           color: Colors.grey),
                //       child: Row(children: [
                //         Expanded(
                //           child:  SizedBox(
                //             width: MediaQuery.of(context).size.width ,
                //             height: appBar.preferredSize.height,
                //             child:
                //             RawKeyboardListener(
                //                 onKey:(key){
                //
                //                 },
                //                 focusNode: stockOutwardInvoicesBetweenDatesStartDateButtonContainerFocusNode,
                //                 child: TextButton(
                //                   focusNode: stockOutwardInvoicesBetweenDatesStartDateButtonFocusNode,
                //                   onPressed: (){
                //                     print('INVOICES Button Pressed');
                //                     showingStockOutwardValueByDate = false;
                //                     showingInvoices = true;
                //                     showingInvoicedProducts = false;
                //                     setState(() {
                //
                //                     });
                //                   } ,
                //                   style: ButtonStyle(
                //                     backgroundColor:(stockOutwardInvoicesBetweenDatesStartDateButtonFocusNode.hasFocus?MaterialStateProperty.all(Colors.blue):MaterialStateProperty.all(Colors.white)),
                //                     shape: MaterialStateProperty.all(RoundedRectangleBorder(side: BorderSide(color: Colors.green),borderRadius: BorderRadius.circular(2))),
                //                   ),
                //                   child: Text('INVOICES'),
                //                 )
                //             ),
                //           ),
                //         ),
                //         Expanded(
                //           child:  SizedBox(
                //             width: MediaQuery.of(context).size.width,
                //             height: appBar.preferredSize.height,
                //             child:
                //             RawKeyboardListener(
                //                 onKey:(key){
                //                 },
                //                 focusNode: stockOutwardInvoicesBetweenDatesEndDateButtonContainerFocusNode,
                //                 child: TextButton(
                //                   focusNode: stockOutwardInvoicesBetweenDatesEndDateButtonFocusNode,
                //                   onPressed: (){
                //                     print('PRODUCTS Button Pressed');
                //                     showingStockOutwardValueByDate = false;
                //                     showingInvoices = false;
                //                     showingInvoicedProducts = true;
                //                     setState(() {
                //
                //                     });
                //                   }      ,
                //                   style: ButtonStyle(
                //                     backgroundColor:(stockOutwardInvoicesBetweenDatesEndDateButtonFocusNode.hasFocus?MaterialStateProperty.all(Colors.blue):MaterialStateProperty.all(Colors.white)),
                //                     shape: MaterialStateProperty.all(RoundedRectangleBorder(side: BorderSide(color: Colors.green),borderRadius: BorderRadius.circular(2))),
                //                   ),
                //                   child: Text('PRODUCTS'),
                //                 )
                //             ),
                //           ),
                //         ),
                //         Expanded(
                //           child:  SizedBox(
                //             width: MediaQuery.of(context).size.width,
                //             height: appBar.preferredSize.height,
                //             child:
                //             RawKeyboardListener(
                //                 onKey:(key){
                //
                //                 },
                //                 focusNode: stockOutwardInvoicesBetweenDatesRefreshButtonContainerFocusNode,
                //                 child: TextButton(
                //                   focusNode: stockOutwardInvoicesBetweenDatesRefreshButtonFocusNode,
                //                   onPressed: (){
                //                     print('DATES Button Pressed');
                //                     // getStockOutwardInvoicesBetweenSelectedDates();
                //                     showingStockOutwardValueByDate = true;
                //                     showingInvoices = false;
                //                     showingInvoicedProducts = false;
                //                     setState(() {
                //
                //                     });
                //                   }      ,
                //                   style: ButtonStyle(
                //                     backgroundColor:(stockOutwardInvoicesBetweenDatesRefreshButtonFocusNode.hasFocus?MaterialStateProperty.all(Colors.blue):MaterialStateProperty.all(Colors.white)),
                //                     shape: MaterialStateProperty.all(RoundedRectangleBorder(side: BorderSide(color: Colors.green),borderRadius: BorderRadius.circular(2))),
                //                   ),
                //                   child: Text('DATES'),
                //                 )
                //             ),
                //           ),
                //         ),
                //       ])),
                // ),
                SizedBox(
                  height: appBar.preferredSize.height * 1,
                  width: MediaQuery.of(context).size.width,
                  child: Container(
                      decoration: BoxDecoration(
                          shape: BoxShape.rectangle,
                          borderRadius: BorderRadius.circular(4.0),
                          border: Border.all(color: Colors.black),
                          color: Colors.grey),
                      child: Row(children: [
                        Expanded(
                          child:  Column(
                            children: [
                              Expanded(
                                flex:2,
                                child:
                                Center(
                                  child: Container(
                                    width: MediaQuery.of(context).size.width,
                                    decoration: BoxDecoration(
                                      color:Colors.white,
                                    borderRadius:
                                      const BorderRadius.all(Radius.circular(0.0)),
                                      border: Border.all(color: Colors.blueGrey)),

                                    child: SizedBox(
                                      width: MediaQuery.of(context).size.width,
                                      child: FittedBox(
                                        fit:BoxFit.contain,
                                        child: Text('START DATE',
                                          style: const TextStyle(
                                            fontFamily: 'Montserrat',
                                            color: Colors.black,
                                            fontWeight: FontWeight.bold,
                                            fontSize: 8.0,
                                            backgroundColor: Colors.white,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              Expanded(
                                flex:6,
                                child:
                                Container(
                                  width: MediaQuery.of(context).size.width,
                                  decoration: BoxDecoration(
                                    color:Colors.white,
                                    borderRadius:
                                    const BorderRadius.all(Radius.circular(0.0)),
                                    border: Border.all(color: Colors.blueGrey)),
                                  child: RawKeyboardListener(
                                      onKey:(key){

                                      },
                                      focusNode: stockOutwardInvoicesBetweenDatesStartDateButtonContainerFocusNode,
                                      child: TextButton(
                                        focusNode: stockOutwardInvoicesBetweenDatesStartDateButtonFocusNode,
                                        onPressed: (){
                                          print('Start Date Button Pressed');
                                          Navigator.of(context).push<dynamic>(
                                              MaterialPageRoute(builder: (BuildContext context){
                                                return StockOutwardBetweenDatesRequestDate();
                                              })
                                          ).then((value) {
                                            print('Returned Start Date:' + value.toString());
                                            stockOutwardInvoicesBetweenDatesStartDateAsYYYYMMDD = value.toString();
                                            String dateString = value.toString().substring(0,4) + '-' + value.toString().substring(4,6) + '-' + value.toString().substring(6,8) + ' ' + '00:00:00';
                                            stockOutwardInvoicesBetweenDatesStartDateAsDDMMMYYYY = DateFormat('ddMMMyyyy').format(DateTime.parse(dateString)).toUpperCase();
                                            stockOutwardInvoicesBetweenDatesStartDateAsDateTime = DateTime.parse(dateString);
                                            print('Start Date -> Short Format' + stockOutwardInvoicesBetweenDatesStartDateAsYYYYMMDD);
                                            print('Start Date -> Long Format' + stockOutwardInvoicesBetweenDatesStartDateAsDDMMMYYYY);
                                            setState(() {

                                            });
                                          });
                                        } ,
                                        style: ButtonStyle(
                                            backgroundColor:(stockOutwardInvoicesBetweenDatesStartDateButtonFocusNode.hasFocus?MaterialStateProperty.all(Colors.blue):MaterialStateProperty.all(Colors.white)),
                                            shape: MaterialStateProperty.all(RoundedRectangleBorder(side: BorderSide(color: Colors.green),borderRadius: BorderRadius.circular(2))),
                                        ),
                                        child: Text(stockOutwardInvoicesBetweenDatesStartDateAsDDMMMYYYY),
                                      )
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Expanded(
                          child:  Column(
                            children: [
                              Expanded(
                                flex:2,
                                child:
                                Container(
                                  width: MediaQuery.of(context).size.width,
                                  decoration:BoxDecoration(
                                    color:Colors.white,
                                      borderRadius:
                                      const BorderRadius.all(Radius.circular(0.0)),
                                      border: Border.all(color: Colors.blueGrey)
                                  ),
                                  child: Center(
                                    child:
                                    FittedBox(
                                      fit: BoxFit
                                          .contain,
                                      child:Text('END DATE',
                                      style: const TextStyle(
                                                  fontFamily: 'Montserrat',
                                                  color: Colors.black,
                                                  fontWeight: FontWeight.bold,
                                                  fontSize: 8.0,
                                                  backgroundColor: Colors.white,
                                                ),
                                                ),),
                                  ),
                                ),
                              ),
                              Expanded(
                                flex:6,
                                child:
                                Container(
                                  width:MediaQuery.of(context).size.width,
                                  decoration:BoxDecoration(
                                    color:Colors.white,
                                  ),
                                  child: RawKeyboardListener(
                                      onKey:(key){
                                      },
                                      focusNode: stockOutwardInvoicesBetweenDatesEndDateButtonContainerFocusNode,
                                      child: TextButton(
                                        focusNode: stockOutwardInvoicesBetweenDatesEndDateButtonFocusNode,
                                        onPressed: (){
                                          print('End Date Button Pressed');
                                          Navigator.of(context).push<dynamic>(
                                              MaterialPageRoute(builder: (BuildContext context){
                                                return StockOutwardBetweenDatesRequestDate();
                                              })
                                          ).then((value) {
                                            print('Returned End Date:' + value.toString());
                                            stockOutwardInvoicesBetweenDatesEndDateAsYYYYMMDD = value.toString();
                                            String dateString = value.toString().substring(0,4) + '-' + value.toString().substring(4,6) + '-' + value.toString().substring(6,8) + ' ' + '00:00:00';
                                            stockOutwardInvoicesBetweenDatesEndDateAsDDMMMYYYY = DateFormat('ddMMMyyyy').format(DateTime.parse(dateString)).toUpperCase();
                                            stockOutwardInvoicesBetweenDatesEndDateAsDateTime = DateTime.parse(dateString);
                                            print('End Date -> Short Format' + stockOutwardInvoicesBetweenDatesEndDateAsYYYYMMDD);
                                            print('End Date -> Long Format' + stockOutwardInvoicesBetweenDatesEndDateAsDDMMMYYYY);
                                            setState(() {

                                            });
                                          });
                                        }      ,
                                        style: ButtonStyle(
                                          backgroundColor:(stockOutwardInvoicesBetweenDatesEndDateButtonFocusNode.hasFocus?MaterialStateProperty.all(Colors.blue):MaterialStateProperty.all(Colors.white)),
                                          shape: MaterialStateProperty.all(RoundedRectangleBorder(side: BorderSide(color: Colors.green),borderRadius: BorderRadius.circular(2))),
                                        ),
                                        child: Text(stockOutwardInvoicesBetweenDatesEndDateAsDDMMMYYYY),
                                      )
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Expanded(
                          child:  SizedBox(
                            width: MediaQuery.of(context).size.width,
                            height: appBar.preferredSize.height,
                            child:
                            RawKeyboardListener(
                                onKey:(key){

                                },
                                focusNode: stockOutwardInvoicesBetweenDatesRefreshButtonContainerFocusNode,
                                child: TextButton(
                                  focusNode: stockOutwardInvoicesBetweenDatesRefreshButtonFocusNode,
                                  onPressed: (){
                                    print('Refresh Button Pressed');
                                    getStockOutwardInvoicesBetweenSelectedDates();
                                  }      ,
                                  style: ButtonStyle(
                                    backgroundColor:(stockOutwardInvoicesBetweenDatesRefreshButtonFocusNode.hasFocus?MaterialStateProperty.all(Colors.blue):MaterialStateProperty.all(Colors.white)),
                                    shape: MaterialStateProperty.all(RoundedRectangleBorder(side: BorderSide(color: Colors.green),borderRadius: BorderRadius.circular(2))),
                                  ),
                                  child: Text('REFRESH'),
                                )
                            ),
                          ),
                        ),
                      ])),
                ),
                // SizedBox(
                //   width: MediaQuery.of(context).size.width,
                //   height: appBar.preferredSize.height * 1,
                //   child: FittedBox(
                //     fit: BoxFit.contain,
                //     child: InkWell(
                //       onTap: (){
                //         if(kDebugMode)
                //           {
                //             print('Double Tap On Aggregates');
                //             // Navigator.of(context).push<dynamic>(MaterialPageRoute(builder: (BuildContext context){
                //             //   return ShowStockOutwardSaleBetweenDates();
                //             // }));
                //           }
                //         showingInvoicedProducts = true;
                //         showingInvoices = false;
                //         showingStockOutwardValueByDate = false;
                //         FocusScope.of(context)
                //             .requestFocus(stockOutwardInvoicesBetweenDatesSearchTextInputFocusNode);
                //         setState(() {});
                //       },
                //       child: Text(
                //         stockOutwardInvoicesBetweenDatesSearchTextResultCount.toStringAsFixed(0) +
                //             ' / ' +
                //             stockOutwardInvoicesBetweenDatesSearchTextResultSKUCount.toStringAsFixed(0) +
                //             ' @ ' +
                //             '\u20B9${stockOutwardInvoicesBetweenDatesSearchTextResultStockOutwardValue.toStringAsFixed(0)}/-',
                //         style: const TextStyle(
                //           fontFamily: 'Montserrat',
                //           color: Colors.red,
                //           fontWeight: FontWeight.bold,
                //           fontSize: 48.0,
                //           backgroundColor: Colors.white,
                //         ),
                //       ),
                //     ),
                //   ),
                // ),
                SizedBox(
                    width: MediaQuery.of(context).size.width,
                    height: MediaQuery.of(context).size.height - (appBar.preferredSize.height * 3),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              flex:8,
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.zero,
                                  ),
                                ),
                                onPressed:(){
                                Navigator.of(context).push<dynamic>(
                                    MaterialPageRoute<dynamic>(
                                        builder:(BuildContext context){
                                          return ShowStockOutwardBetweenDatesInvoicedProducts();
                                        }
                                    )
                                );
                              },
                              child: Text(
                                'No. Of Products:',
                                style: const TextStyle(
                                  fontFamily: 'Montserrat',
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 12.0,
                                  // backgroundColor: Colors.white,
                                ),
                              ),
                            ),
                            ),
                            Expanded(
                              flex:4,
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.zero,
                                  ),
                                ),
                                onPressed:(){
                                  if(kDebugMode)
                                  {
                                    print('Showing Invoices...');
                                  }
                                  Navigator.of(context).push<dynamic>(
                                      MaterialPageRoute<dynamic>(
                                          builder:(BuildContext context){
                                            return ShowStockOutwardBetweenDatesInvoicedProducts();
                                          }
                                      )
                                  );
                                },
                                child: Text(
                                  stockOutwardInvoicesBetweenDatesSearchTextResultProductCount.toStringAsFixed(0),
                                  style: const TextStyle(
                                    fontFamily: 'Montserrat',
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 12.0,
                                    // backgroundColor: Colors.white,
                                  ),
                                ),
                              ),
                            )
                          ],
                        ),
                        Row(
                          children: [
                            Expanded(
                              flex:8,
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.zero,
                                  ),
                                ),
                                onPressed:(){
                                },
                                child: Text(
                                  'No. Of Units:',
                                  style: const TextStyle(
                                    fontFamily: 'Montserrat',
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 12.0,
                                    // backgroundColor: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                            Expanded(
                              flex:4,
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.zero,
                                  ),
                                ),
                                onPressed:(){
                                },
                                child: Text(
                                  stockOutwardInvoicesBetweenDatesSearchTextResultProductQty.toStringAsFixed(0),
                                  style: const TextStyle(
                                    fontFamily: 'Montserrat',
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 12.0,
                                    // backgroundColor: Colors.white,
                                  ),
                                ),
                              ),
                            )
                          ],
                        ),
                        Row(
                          children: [
                            Expanded(
                              flex:8,
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.zero,
                                  ),
                                ),
                                onPressed:(){

                                },
                                child: Text(
                                  'Stock Outward Value:',
                                  style: const TextStyle(
                                    fontFamily: 'Montserrat',
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 12.0,
                                    // backgroundColor: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                            Expanded(
                              flex:4,
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.zero,
                                  ),
                                ),
                                onPressed:(){
                                  if(kDebugMode)
                                  {
                                    print('Double Tap On Aggregates');
                                  }
                                },
                                child: Text(
                                  '\u20B9${stockOutwardInvoicesBetweenDatesSearchTextResultProductStockOutwardValue.toStringAsFixed(0)}/-',
                                  style: const TextStyle(
                                    fontFamily: 'Montserrat',
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 12.0,
                                    // backgroundColor: Colors.white,
                                  ),
                                ),
                              ),
                            )
                          ],
                        ),
                        Row(
                          children: [
                            Expanded(
                              flex:8,
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.zero,
                                ),
                                ),
                                onPressed:(){
                                  if(kDebugMode)
                                  {
                                    print('Showing Invoices...');
                                  }
                                  Navigator.of(context).push<dynamic>(
                                    MaterialPageRoute<dynamic>(
                                      builder:(BuildContext context){
                                        return ShowStockOutwardBetweenDatesInvoices();
                                      }
                                    )
                                  );
                                },
                                child: Text(
                                  'No. Of Walkins/Invoices:',
                                  style: const TextStyle(
                                    fontFamily: 'Montserrat',
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 12.0,
                                    // backgroundColor: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                            Expanded(
                              flex:4,
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.zero,
                                  ),
                                ),
                                onPressed:(){
                                  if(kDebugMode)
                                  {
                                    print('Showing Invoices...');
                                  }
                                  Navigator.of(context).push<dynamic>(
                                      MaterialPageRoute<dynamic>(
                                          builder:(BuildContext context){
                                            return ShowStockOutwardBetweenDatesInvoices();
                                          }
                                      )
                                  );
                                },
                                child: Text(
                                  stockOutwardInvoicesBetweenDatesSearchTextResultList.length.toStringAsFixed(0),
                                  style: const TextStyle(
                                    fontFamily: 'Montserrat',
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 12.0,
                                    // backgroundColor: Colors.white,
                                  ),
                                ),
                              ),
                            )
                          ],
                        ),
                        Row(
                          children: [
                            Expanded(
                              flex:8,
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.zero,
                                  ),
                                ),
                                onPressed:(){
                                  if(kDebugMode)
                                  {
                                    print('Double Tap On Aggregates');
                                  }
                                  showingInvoicedProducts = false;
                                  showingStockOutwardValueByDate = false;
                                  showingInvoices = true;
                                  setState(() {

                                  });
                                },
                                child: Text(
                                  'Avg. Cart Value:',
                                  style: const TextStyle(
                                    fontFamily: 'Montserrat',
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 12.0,
                                    // backgroundColor: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                            Expanded(
                              flex:4,
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.zero,
                                  ),
                                ),
                                onPressed:(){
                                  if(kDebugMode)
                                  {
                                    print('Double Tap On Aggregates');
                                  }
                                  showingInvoicedProducts = false;
                                  showingStockOutwardValueByDate = false;
                                  showingInvoices = true;
                                  setState(() {

                                  });
                                },
                                child: Text(
                                  '\u20B9' + (stockOutwardInvoicesBetweenDatesSearchTextResultProductStockOutwardValue / stockOutwardInvoicesBetweenDatesSearchTextResultList.length).toStringAsFixed(0) + '/-',
                                  style: const TextStyle(
                                    fontFamily: 'Montserrat',
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 12.0,
                                    // backgroundColor: Colors.white,
                                  ),
                                ),
                              ),
                            )
                          ],
                        ),
                      ],
                    ),
                  ),
                // SizedBox(
                //     width: MediaQuery.of(context).size.width,
                //     height: appBar.preferredSize.height,
                //     child: RawKeyboardListener(
                //         onKey: (key) {
                //         },
                //         focusNode: stockOutwardInvoicesBetweenDatesSearchTextFormFieldFocusNode,
                //         child: TextFormField(
                //             focusNode: stockOutwardInvoicesBetweenDatesSearchTextInputFocusNode,
                //             controller: stockOutwardInvoicesBetweenDatesSearchTextEditingController,
                //             textCapitalization: TextCapitalization.characters,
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
                //               if (value != null && value.toString().length > 3) {
                //                 // print(value);
                //
                //                 stockOutwardInvoicesBetweenDatesSearchTextInput = value.toString();
                //                 print('stockOutwardSearchTextInput:' +
                //                     stockOutwardInvoicesBetweenDatesSearchTextInput);
                //                 if(showingInvoices)
                //                   {
                //                     stockOutwardInvoicesBetweenDatesSearchTextResultList.clear();
                //                     stockOutwardInvoicesBetweenDatesSearchTextResultCount = 0;
                //                     stockOutwardInvoicesBetweenDatesSearchTextResultQty = 0;
                //                     stockOutwardInvoicesBetweenDatesSearchTextResultStockOutwardValue = 0;
                //                     stockOutwardInvoicesBetweenDatesInvoiceList.forEach((invoiceObject) {
                //                       List<
                //                           dynamic> billedProductObjects = invoiceObject['billedProducts'];
                //                       billedProductObjects.forEach((
                //                           billedProductObject) {
                //                         if (billedProductObject['productName']
                //                             .toString().toLowerCase()
                //                             .contains(
                //                             stockOutwardInvoicesBetweenDatesSearchTextInput.toString()
                //                                 .toLowerCase())) {
                //                           stockOutwardInvoicesBetweenDatesSearchTextResultList.add(invoiceObject);
                //                           stockOutwardInvoicesBetweenDatesSearchTextResultCount =  stockOutwardInvoicesBetweenDatesSearchTextResultCount + 1;
                //                           // // stockOutwardSearchTextResultQty = stockOutwardSearchTextResultQty + billedProductObject['productBilledQty'];
                //                           stockOutwardInvoicesBetweenDatesSearchTextResultStockOutwardValue =  stockOutwardInvoicesBetweenDatesSearchTextResultStockOutwardValue + (double.parse(billedProductObject['productPrice'].toString()) * double.parse(billedProductObject['productBilledQty'].toString()));
                //                         }
                //                       });
                //                     });
                //                     // print(stockOutwardInvoicesBetweenDatesSearchTextResultList.length);
                //                   }
                //                 if(showingInvoicedProducts)
                //                   {
                //                     print('Product Map Size:' + stockOutwardInvoicesBetweenDatesProductMap.length.toString());
                //
                //                     stockOutwardInvoicesBetweenDatesProductList = [];
                //
                //                     stockOutwardInvoicesBetweenDatesProductMap.forEach((key, value) {
                //                       stockOutwardInvoicesBetweenDatesProductList.add(value);
                //                     });
                //
                //                     print('Product List Size:' + stockOutwardInvoicesBetweenDatesProductList.length.toString());
                //
                //                     stockOutwardInvoicesBetweenDatesSearchTextResultProductList.clear();
                //                     stockOutwardInvoicesBetweenDatesSearchTextResultProductCount = 0;
                //                     stockOutwardInvoicesBetweenDatesSearchTextResultProductQty = 0;
                //                     stockOutwardInvoicesBetweenDatesSearchTextResultProductStockOutwardValue = 0;
                //
                //                     stockOutwardInvoicesBetweenDatesProductList.forEach((billedProductObject) {
                //                         if (billedProductObject['productName']
                //                             .toString().toLowerCase()
                //                             .contains(
                //                             stockOutwardInvoicesBetweenDatesSearchTextInput.toString()
                //                                 .toLowerCase())) {
                //                           stockOutwardInvoicesBetweenDatesSearchTextResultProductList.add(billedProductObject);
                //                           stockOutwardInvoicesBetweenDatesSearchTextResultProductCount =  stockOutwardInvoicesBetweenDatesSearchTextResultProductCount + 1;
                //                           stockOutwardInvoicesBetweenDatesSearchTextResultProductQty = stockOutwardInvoicesBetweenDatesSearchTextResultProductQty + double.parse(billedProductObject['productBilledQty'].toString());
                //                           stockOutwardInvoicesBetweenDatesSearchTextResultProductStockOutwardValue =  stockOutwardInvoicesBetweenDatesSearchTextResultProductStockOutwardValue + (double.parse(billedProductObject['productPrice'].toString()) * double.parse(billedProductObject['productBilledQty'].toString()));
                //                         }
                //                     });
                //                     print(stockOutwardInvoicesBetweenDatesSearchTextResultProductList.length);
                //                   }
                //
                //                 setState(() {
                //
                //                 });
                //               } else {
                //                 print(
                //                     'Entered Text / Info is insufficient for search. Please enter more info.');
                //                 if(showingInvoices)
                //                   {
                //                     if(value.isEmpty)
                //                     {
                //                       stockOutwardInvoicesBetweenDatesSearchTextResultList = [];
                //                       stockOutwardInvoicesBetweenDatesInvoiceList.reversed.forEach((element) {
                //                         stockOutwardInvoicesBetweenDatesSearchTextResultList.add(element);
                //                       });
                //
                //                       stockOutwardInvoicesBetweenDatesSearchTextResultStockOutwardValue = stockOutwardInvoicesBetweenDatesStockOutwardValue;
                //                       stockOutwardInvoicesBetweenDatesSearchTextResultCount = stockOutwardInvoicesBetweenDatesProductCount;
                //                       // stockOutwardSearchTextResultQty = stockOutwardProductQty;
                //
                //                       FocusScope.of(context)
                //                           .requestFocus(stockOutwardInvoicesBetweenDatesSearchTextInputFocusNode);
                //                       setState(() {});
                //                     }
                //                     else
                //                     {
                //                       stockOutwardInvoicesBetweenDatesSearchTextResultList = [];
                //                       FocusScope.of(context)
                //                           .requestFocus(stockOutwardInvoicesBetweenDatesSearchTextInputFocusNode);
                //                       setState(() {});
                //                     }
                //                   }
                //                 if(showingInvoicedProducts)
                //                   {
                //
                //                     stockOutwardInvoicesBetweenDatesSearchTextResultProductList = stockOutwardInvoicesBetweenDatesProductList;
                //                     stockOutwardInvoicesBetweenDatesSearchTextResultProductStockOutwardValue = stockOutwardInvoicesBetweenDatesProductStockOutwardValue;
                //                     stockOutwardInvoicesBetweenDatesSearchTextResultProductCount = stockOutwardInvoicesBetweenDatesProductCount;
                //                     stockOutwardInvoicesBetweenDatesSearchTextResultProductCount = stockOutwardInvoicesBetweenDatesProductCount;
                //
                //                     stockOutwardInvoicesBetweenDatesSearchTextResultSKUList = stockOutwardInvoicesBetweenDatesSKUList;
                //                     stockOutwardInvoicesBetweenDatesSearchTextResultSKUCount = stockOutwardInvoicesBetweenDatesProductMap.length;
                //
                //                     FocusScope.of(context)
                //                         .requestFocus(stockOutwardInvoicesBetweenDatesSearchTextInputFocusNode);
                //                     setState(() {});
                //
                //                   }
                //               }
                //             }))),
                // if(showingInvoices)
                // SizedBox(
                //     height: MediaQuery.of(context).size.height - (appBar.preferredSize.height * 6),
                //     child: RawKeyboardListener(
                //       focusNode: stockOutwardInvoicesBetweenDatesListFocusNode,
                //       onKey: _onEventKey,
                //       child: ScrollablePositionedList.builder(
                //           itemScrollController:
                //           stockOutwardInvoicesBetweenDatesListItemScrollController,
                //           itemPositionsListener:
                //           stockOutwardInvoicesBetweenDatesListItemPositionsListener,
                //           scrollOffsetController:
                //           stockOutwardInvoicesBetweenDatesListItemScrollOffsetController,
                //           reverse: false,
                //           initialScrollIndex: 0,
                //           scrollDirection: Axis.vertical,
                //           itemCount: stockOutwardInvoicesBetweenDatesSearchTextResultList.length,
                //           itemBuilder: (BuildContext context, int index) {
                //             return InkWell(
                //                 focusColor: Colors.blue,
                //                 hoverColor: Colors.blue,
                //                 onDoubleTap: (){
                //                   // print('StockOutwardInvoiceList:Double Tap on Index:' + index.toString());
                //                   // print(stockOutwardInvoicesBetweenDatesSearchTextResultList[index]['billedProducts']);
                //                   stockOutwardInvoicesBetweenDatesHighlightedListViewItemIndex = index;
                //                   selectedStockOutwardInvoice2 = stockOutwardInvoicesBetweenDatesSearchTextResultList[stockOutwardInvoicesBetweenDatesHighlightedListViewItemIndex];
                //                   // print(selectedStockOutwardInvoice2);
                //                   Navigator.of(context).push<dynamic>(MaterialPageRoute<dynamic>(
                //                       builder:(BuildContext context){
                //                         return ShowBilledProducts();
                //                       }
                //                   ));
                //                 },
                //                 onTap: () {
                //                   print('stockOutwardSearchTextResultList:Clicked item $index');
                //                   stockOutwardInvoicesBetweenDatesHighlightedListViewItemIndex = index;
                //                   setState(() {
                //                   });
                //                 },
                //                 child:
                //                 Container(
                //                   margin: const EdgeInsets.all(2.0),
                //                   decoration: BoxDecoration(
                //
                //                       color: (stockOutwardInvoicesBetweenDatesListFocusNode.hasFocus &&
                //                           stockOutwardInvoicesBetweenDatesHighlightedListViewItemIndex ==
                //                               index)
                //                           ? Colors.blue
                //                           : Colors.white,
                //                       borderRadius: const BorderRadius.all(
                //                           Radius.circular(5.0)),
                //                       border: Border.all(color: Colors.blueGrey)),
                //                   child: Column(
                //                     children: [
                //                       SizedBox(
                //                         height: 60,
                //
                //                         child: Row(
                //                           children: <Widget>[
                //                             Expanded(
                //                               flex: 8,
                //                               child: Column(children: <Widget>[
                //                                 Expanded(
                //                                   flex: 2,
                //                                   child: SizedBox(
                //                                     height: 60,
                //                                     child:
                //                                     Row(
                //                                       children: [
                //                                         Expanded(
                //                                           flex: 2,
                //                                           child: Padding(
                //                                             padding:
                //                                             const EdgeInsets
                //                                                 .all(2.0),
                //                                             child: Container(
                //                                               decoration: BoxDecoration(
                //                                                   shape: BoxShape
                //                                                       .rectangle,
                //                                                   borderRadius:
                //                                                   BorderRadius
                //                                                       .circular(
                //                                                       4.0),
                //                                                   border: Border.all(
                //                                                       color: Colors
                //                                                           .black),
                //                                                   color:
                //                                                   (stockOutwardInvoicesBetweenDatesListFocusNode.hasFocus &&
                //                                                       stockOutwardInvoicesBetweenDatesHighlightedListViewItemIndex ==
                //                                                           index)
                //                                                       ? Colors.green
                //                                                       : Colors.grey),
                //                                               child: Center(
                //                                                 child: FittedBox(
                //                                                   fit: BoxFit
                //                                                       .contain,
                //                                                   child: Text(
                //                                                     "${stockOutwardInvoicesBetweenDatesSearchTextResultList[index]['invoiceDate']}",
                //                                                     style:
                //                                                     const TextStyle(
                //                                                       fontFamily:
                //                                                       'Montserrat',
                //                                                       color: Colors
                //                                                           .black,
                //                                                       fontWeight:
                //                                                       FontWeight
                //                                                           .bold,
                //                                                       fontSize:
                //                                                       36.0,
                //                                                     ),
                //                                                   ),
                //                                                 ),
                //                                               ),
                //                                             ),
                //                                           ),
                //                                         ),
                //                                         Expanded(
                //                                           flex: 2,
                //                                           child: Padding(
                //                                             padding:
                //                                             const EdgeInsets
                //                                                 .all(2.0),
                //                                             child: Container(
                //                                               decoration: BoxDecoration(
                //                                                   shape: BoxShape
                //                                                       .rectangle,
                //                                                   borderRadius:
                //                                                   BorderRadius
                //                                                       .circular(
                //                                                       4.0),
                //                                                   border: Border.all(
                //                                                       color: Colors
                //                                                           .black),
                //                                                   color:
                //                                                   (stockOutwardInvoicesBetweenDatesListFocusNode.hasFocus &&
                //                                                       stockOutwardInvoicesBetweenDatesHighlightedListViewItemIndex ==
                //                                                           index)
                //                                                       ? Colors.green
                //                                                       : Colors.grey),
                //                                               child: Center(
                //                                                 child: FittedBox(
                //                                                   fit: BoxFit
                //                                                       .contain,
                //                                                   child: Text(
                //                                                     "${stockOutwardInvoicesBetweenDatesSearchTextResultList[index]['invoiceTime'].toString().substring(0,8)}",
                //                                                     style:
                //                                                     const TextStyle(
                //                                                       fontFamily:
                //                                                       'Montserrat',
                //                                                       color: Colors
                //                                                           .black,
                //                                                       fontWeight:
                //                                                       FontWeight
                //                                                           .bold,
                //                                                       fontSize:
                //                                                       36.0,
                //                                                     ),
                //                                                   ),
                //                                                 ),
                //                                               ),
                //                                             ),
                //                                           ),
                //                                         ),
                //                                         Expanded(
                //                                           flex: 3,
                //                                           child: Padding(
                //                                             padding:
                //                                             const EdgeInsets
                //                                                 .all(2.0),
                //                                             child: Container(
                //                                               decoration: BoxDecoration(
                //                                                   shape: BoxShape
                //                                                       .rectangle,
                //                                                   borderRadius:
                //                                                   BorderRadius
                //                                                       .circular(
                //                                                       4.0),
                //                                                   border: Border.all(
                //                                                       color: Colors
                //                                                           .black),
                //                                                   color:
                //                                                   (stockOutwardInvoicesBetweenDatesListFocusNode.hasFocus &&
                //                                                       stockOutwardInvoicesBetweenDatesHighlightedListViewItemIndex ==
                //                                                           index)
                //                                                       ? Colors.green
                //                                                       : Colors.grey),
                //                                               child: Center(
                //                                                 child: FittedBox(
                //                                                   fit: BoxFit
                //                                                       .contain,
                //                                                   child: Text(
                //                                                     '\u20B9' + stockOutwardInvoicesBetweenDatesSearchTextResultList[index]['stockOutwardValue'].toStringAsFixed(0) + '/-',
                //                                                     textAlign: TextAlign.right,
                //                                                     style:
                //                                                     const TextStyle(
                //                                                       fontFamily:
                //                                                       'Montserrat',
                //                                                       color: Colors
                //                                                           .black,
                //                                                       fontWeight:
                //                                                       FontWeight
                //                                                           .bold,
                //                                                       fontSize:
                //                                                       36.0,
                //                                                     ),
                //                                                   ),
                //                                                 ),
                //                                               ),
                //                                             ),
                //                                           ),
                //                                         ),
                //                                         Expanded(
                //                                           flex: 1,
                //                                           child: Padding(
                //                                             padding:
                //                                             const EdgeInsets
                //                                                 .all(2.0),
                //                                             child: Container(
                //                                               decoration: BoxDecoration(
                //                                                   shape: BoxShape
                //                                                       .rectangle,
                //                                                   borderRadius:
                //                                                   BorderRadius
                //                                                       .circular(
                //                                                       4.0),
                //                                                   border: Border.all(
                //                                                       color: Colors.black),
                //                                                   color:
                //                                                   (stockOutwardInvoicesBetweenDatesListFocusNode.hasFocus &&
                //                                                       stockOutwardInvoicesBetweenDatesHighlightedListViewItemIndex ==
                //                                                           index)
                //                                                       ? Colors.green
                //                                                       : Colors.grey),
                //                                               child: Center(
                //                                                 child: FittedBox(
                //                                                   fit: BoxFit
                //                                                       .contain,
                //                                                   child: Text(
                //                                                     "${stockOutwardInvoicesBetweenDatesSearchTextResultList[index]['productCount']}",
                //                                                     style:
                //                                                     const TextStyle(
                //                                                       fontFamily:
                //                                                       'Montserrat',
                //                                                       color: Colors
                //                                                           .black,
                //                                                       fontWeight:
                //                                                       FontWeight
                //                                                           .bold,
                //                                                       fontSize:
                //                                                       36.0,
                //                                                     ),
                //                                                   ),
                //                                                 ),
                //                                               ),
                //                                             ),
                //                                           ),
                //                                         ),
                //                                         Expanded(
                //                                           flex: 2,
                //                                           child: Padding(
                //                                             padding:
                //                                             const EdgeInsets
                //                                                 .all(2.0),
                //                                             child: Container(
                //                                               decoration: BoxDecoration(
                //                                                   shape: BoxShape
                //                                                       .rectangle,
                //                                                   borderRadius:
                //                                                   BorderRadius
                //                                                       .circular(
                //                                                       4.0),
                //                                                   border: Border.all(
                //                                                       color: Colors
                //                                                           .black),
                //                                                   color:
                //                                                   (stockOutwardInvoicesBetweenDatesListFocusNode.hasFocus &&
                //                                                       stockOutwardInvoicesBetweenDatesHighlightedListViewItemIndex ==
                //                                                           index)
                //                                                       ? Colors.green
                //                                                       : Colors.grey),
                //                                               child: Center(
                //                                                 child: FittedBox(
                //                                                   fit: BoxFit
                //                                                       .contain,
                //                                                   child: Text(
                //                                                     "${stockOutwardInvoicesBetweenDatesSearchTextResultList[index]['productBilledQty'].toStringAsFixed(2)}",
                //                                                     style:
                //                                                     const TextStyle(
                //                                                       fontFamily:
                //                                                       'Montserrat',
                //                                                       color: Colors
                //                                                           .black,
                //                                                       fontWeight:
                //                                                       FontWeight
                //                                                           .bold,
                //                                                       fontSize:
                //                                                       36.0,
                //                                                     ),
                //                                                   ),
                //                                                 ),
                //                                               ),
                //                                             ),
                //                                           ),
                //                                         ),
                //                                         // Expanded(
                //                                         //   flex: 2,
                //                                         //   child: Padding(
                //                                         //     padding:
                //                                         //     const EdgeInsets
                //                                         //         .all(2.0),
                //                                         //     child: Container(
                //                                         //       decoration: BoxDecoration(
                //                                         //           shape: BoxShape
                //                                         //               .rectangle,
                //                                         //           borderRadius:
                //                                         //           BorderRadius
                //                                         //               .circular(
                //                                         //               4.0),
                //                                         //           border: Border.all(
                //                                         //               color: Colors
                //                                         //                   .black),
                //                                         //           color:
                //                                         //           (stockOutwardInvoicesBetweenDatesListFocusNode.hasFocus &&
                //                                         //               stockOutwardInvoicesBetweenDatesHighlightedListViewItemIndex ==
                //                                         //                   index)
                //                                         //               ? Colors.green
                //                                         //               : Colors.grey),
                //                                         //       child: Center(
                //                                         //         child: FittedBox(
                //                                         //           fit: BoxFit
                //                                         //               .contain,
                //                                         //           child: Text(
                //                                         //             "${stockOutwardInvoicesBetweenDatesSearchTextResultList[index]['paymentMode']}",
                //                                         //             style:
                //                                         //             const TextStyle(
                //                                         //               fontFamily:
                //                                         //               'Montserrat',
                //                                         //               color: Colors
                //                                         //                   .black,
                //                                         //               fontWeight:
                //                                         //               FontWeight
                //                                         //                   .bold,
                //                                         //               fontSize:
                //                                         //               36.0,
                //                                         //             ),
                //                                         //           ),
                //                                         //         ),
                //                                         //       ),
                //                                         //     ),
                //                                         //   ),
                //                                         // ),
                //                                       ],
                //                                     ),
                //                                   ),
                //                                 ),
                //                               ]),
                //                             ),
                //                           ],
                //                         ),
                //                       ),
                //                     ],
                //                   ),
                //                 ));
                //           }),
                //     )
                // ),
              // if(showingInvoicedProducts)
              //             SizedBox(
              //                 height: MediaQuery.of(context).size.height - (appBar.preferredSize.height * 4),
              //             child: RawKeyboardListener(
              //             focusNode: stockOutwardInvoicesBetweenDatesProductListFocusNode,
              //             onKey: _onEventKey,
              //             child: ScrollablePositionedList.builder(
              //             itemScrollController:
              //             stockOutwardInvoicesBetweenDatesProductListItemScrollController,
              //             itemPositionsListener:
              //             stockOutwardInvoicesBetweenDatesProductListItemPositionsListener,
              //             scrollOffsetController:
              //             stockOutwardInvoicesBetweenDatesProductListItemScrollOffsetController,
              //             reverse: false,
              //             initialScrollIndex: 0,
              //             scrollDirection: Axis.vertical,
              //             itemCount: stockOutwardInvoicesBetweenDatesSearchTextResultProductList.length,
              //             itemBuilder: (BuildContext context, int index) {
              //               // print(index);
              //               // print(stockOutwardInvoicesBetweenDatesSearchTextResultProductList[index]);
              //               return Container(
              //                 // key: stockOutwardInvoiceListItemKeys[index],
              //                 margin: const EdgeInsets.all(2.0),
              //                 decoration: BoxDecoration(
              //                   // color: (highlightedListViewItemIndex == index)
              //                   //     ? listViewItemHighlightedColor
              //                   //     : Colors.grey,
              //                     color: (stockOutwardInvoicesBetweenDatesHighlightedProductListViewItemIndex ==                                         index)
              //                         ? Colors.blue
              //                         : Colors.white,
              //                     borderRadius: const BorderRadius.all(
              //                         Radius.circular(5.0)),
              //                     border: Border.all(color: Colors.blueGrey)),
              //                 child:
              //                 Column(
              //                   children: [
              //                     SizedBox(
              //                       height: 120,
              //                       child: Row(
              //                         children: <Widget>[
              //                           Expanded(
              //                             flex: 4,
              //                             child: Padding(
              //                               padding: const EdgeInsets.all(8.0),
              //                               child: Container(
              //                                 //margin: new EdgeInsets.only(left: 46.0),
              //                                 decoration: BoxDecoration(
              //                                   shape: BoxShape.rectangle,
              //                                   borderRadius:
              //                                   BorderRadius.circular(8.0),
              //                                   image: DecorationImage(
              //                                     image: NetworkImage(
              //                                         stockOutwardInvoicesBetweenDatesSearchTextResultProductList[index]
              //                                         ['productImageURL']),
              //                                     fit: BoxFit.contain,
              //                                   ),
              //                                 ),
              //                               ),
              //                             ),
              //                           ),
              //                           Expanded(
              //                             flex: 8,
              //                             child: Column(children: <Widget>[
              //                               Expanded(
              //                                 flex: 2,
              //                                 child: Center(
              //                                   child: Text(
              //                                     stockOutwardInvoicesBetweenDatesSearchTextResultProductList[index]
              //                                     ['productName']
              //                                         .toUpperCase(),
              //                                     maxLines: 3,
              //                                     style: const TextStyle(
              //                                         color: Colors.black,
              //                                         fontSize: 16.0,
              //                                         fontWeight:
              //                                         FontWeight.bold,
              //                                         fontFamily: "Montserrat"),
              //                                   ),
              //                                 ),
              //                               ),
              //                               Expanded(
              //                                 flex: 2,
              //                                 child: SizedBox(
              //                                   height: 60,
              //                                   child: Row(
              //                                     children: [
              //                                       Expanded(
              //                                         flex: 2,
              //                                         child: Padding(
              //                                           padding:
              //                                           const EdgeInsets
              //                                               .all(2.0),
              //                                           child: Container(
              //                                             decoration: BoxDecoration(
              //                                                 shape: BoxShape
              //                                                     .rectangle,
              //                                                 borderRadius:
              //                                                 BorderRadius
              //                                                     .circular(
              //                                                     4.0),
              //                                                 border: Border.all(
              //                                                     color: Colors
              //                                                         .black),
              //                                                 color:
              //                                                 Colors.grey),
              //                                             child: Center(
              //                                               child: FittedBox(
              //                                                 fit: BoxFit
              //                                                     .contain,
              //                                                 child: Text(
              //                                                   "\u20B9${stockOutwardInvoicesBetweenDatesSearchTextResultProductList[index]['productPrice'].toString()}/-",
              //                                                   style:
              //                                                   const TextStyle(
              //                                                     fontFamily:
              //                                                     'Montserrat',
              //                                                     color: Colors
              //                                                         .black,
              //                                                     fontWeight:
              //                                                     FontWeight
              //                                                         .bold,
              //                                                     fontSize:
              //                                                     36.0,
              //                                                   ),
              //                                                 ),
              //                                               ),
              //                                             ),
              //                                           ),
              //                                         ),
              //                                       ),
              //                                       Expanded(
              //                                         flex: 2,
              //                                         child: Padding(
              //                                           padding:
              //                                           const EdgeInsets
              //                                               .all(2.0),
              //                                           child: Container(
              //                                             decoration: BoxDecoration(
              //                                                 shape: BoxShape
              //                                                     .rectangle,
              //                                                 borderRadius:
              //                                                 BorderRadius
              //                                                     .circular(
              //                                                     4.0),
              //                                                 border: Border.all(
              //                                                     color: Colors
              //                                                         .black),
              //                                                 color:
              //                                                 Colors.grey),
              //                                             child: Center(
              //                                               child: FittedBox(
              //                                                 fit: BoxFit
              //                                                     .contain,
              //                                                 child: Text(
              //                                                   stockOutwardInvoicesBetweenDatesSearchTextResultProductList[
              //                                                   index]
              //                                                   [
              //                                                   'productBilledQty']
              //                                                       .toString(),
              //                                                   style:
              //                                                   const TextStyle(
              //                                                     fontFamily:
              //                                                     'Montserrat',
              //                                                     color: Colors
              //                                                         .black,
              //                                                     fontWeight:
              //                                                     FontWeight
              //                                                         .bold,
              //                                                     fontSize:
              //                                                     36.0,
              //                                                   ),
              //                                                 ),
              //                                               ),
              //                                             ),
              //                                           ),
              //                                         ),
              //                                       ),
              //                                       Expanded(
              //                                         flex: 2,
              //                                         child: Padding(
              //                                           padding:
              //                                           const EdgeInsets
              //                                               .all(2.0),
              //                                           child: Container(
              //                                             decoration: BoxDecoration(
              //                                                 shape: BoxShape
              //                                                     .rectangle,
              //                                                 borderRadius:
              //                                                 BorderRadius
              //                                                     .circular(
              //                                                     4.0),
              //                                                 border: Border.all(
              //                                                     color: Colors
              //                                                         .black),
              //                                                 color:
              //                                                 Colors.grey),
              //                                             child: Center(
              //                                               child: FittedBox(
              //                                                 fit: BoxFit
              //                                                     .contain,
              //                                                 child: Text(
              //                                                   "\u20B9" + (double.parse(stockOutwardInvoicesBetweenDatesSearchTextResultProductList[index]['productPrice'].toString()) * double.parse(stockOutwardInvoicesBetweenDatesSearchTextResultProductList[index]['productBilledQty'].toString())).toStringAsFixed(2) + "/-",
              //                                                   style:
              //                                                   const TextStyle(
              //                                                     fontFamily:
              //                                                     'Montserrat',
              //                                                     color: Colors
              //                                                         .black,
              //                                                     fontWeight:
              //                                                     FontWeight
              //                                                         .bold,
              //                                                     fontSize:
              //                                                     36.0,
              //                                                   ),
              //                                                 ),
              //                                               ),
              //                                             ),
              //                                           ),
              //                                         ),
              //                                       ),
              //                                     ],
              //                                   ),
              //                                 ),
              //                               ),
              //                             ]),
              //                           ),
              //                         ],
              //                       ),
              //                     ),
              //                   ],
              //                 ),
              //               );
              //             }),
              //       )
              //   ),
              if(showingStockOutwardValueByDate)
                  SizedBox(
                      height: MediaQuery.of(context).size.height - (appBar.preferredSize.height * 4),
                      child: RawKeyboardListener(
                        focusNode: stockOutwardInvoicesBetweenDatesStockOutwardValueByDateListFocusNode,
                        onKey: _onEventKey,
                        child: ScrollablePositionedList.builder(
                            itemScrollController:
                            stockOutwardInvoicesBetweenDatesStockOutwardValueByDateListItemScrollController,
                            itemPositionsListener:
                            stockOutwardInvoicesBetweenDatesStockOutwardValueByDateListItemPositionsListener,
                            scrollOffsetController:
                            stockOutwardInvoicesBetweenDatesStockOutwardValueByDateListItemScrollOffsetController,
                            reverse: false,
                            initialScrollIndex: 0,
                            scrollDirection: Axis.vertical,
                            itemCount: stockOutwardInvoicesBetweenDatesStockOutwardValueByDateList.length,
                            itemBuilder: (BuildContext context, int index) {
                              // print(index);
                              // print(stockOutwardInvoicesBetweenDatesStockOutwardValueByDateList[index]);
                              return Container(
                                // key: stockOutwardInvoiceListItemKeys[index],
                                margin: const EdgeInsets.all(2.0),
                                decoration: BoxDecoration(
                                  // color: (highlightedListViewItemIndex == index)
                                  //     ? listViewItemHighlightedColor
                                  //     : Colors.grey,
                                    color: (stockOutwardInvoicesBetweenDatesHighlightedProductListViewItemIndex == index)
                                        ? Colors.blue
                                        : Colors.white,
                                    borderRadius: const BorderRadius.all(
                                        Radius.circular(5.0)),
                                    border: Border.all(color: Colors.blueGrey)),
                                child:
                                Column(
                                  children: [
                                    SizedBox(
                                      height: 40,
                                      child: Row(
                                        children: <Widget>[
                                          Expanded(
                                            child: Center(
                                              child: Text(
                                                stockOutwardInvoicesBetweenDatesStockOutwardValueByDateList[index]['stockOutwardDate'],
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
                                            child: Center(
                                              child: Text(
                                                stockOutwardInvoicesBetweenDatesStockOutwardValueByDateList[index]['stockOutwardValue'].toStringAsFixed(0),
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
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            }),
                      )
                  ),
              ]),
            ),
          ),
        ));
    else
      return Scaffold(
        body: Container(
          margin: const EdgeInsets.all(2.0),
          child: Center(
            child: Text('LOADING DATA. PLEASE WAIT.',
              style: const TextStyle(
                fontFamily: 'Montserrat',
                color: Colors.black,
                fontWeight: FontWeight.bold,
                fontSize: 12.0,
              ),
            ),
          ),
        ),
      );
  }
}

