import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:ansimart/request-date.dart';
import 'package:ansimart/show-stock-outward-sale-between-dates.dart';
import 'package:ansimart/stock-inward-dashboard.dart';
import 'package:ansimart/stock-outward-dashboard.dart';
import 'package:ansimart/store-admin.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:intl/intl.dart';

import 'inventory-manager.dart';
import 'online-store-home.dart';


List<Map<String,dynamic>> stockOutwardAggregatesByDateList = [];

class ShowStockOutwardProductsBetweenDates extends StatefulWidget {
  final String title = "KIRANAWALA";

  const ShowStockOutwardProductsBetweenDates({super.key});

  @override
  _ShowStockOutwardProductsBetweenDatesState createState() =>
      _ShowStockOutwardProductsBetweenDatesState();
}

class _ShowStockOutwardProductsBetweenDatesState extends State<ShowStockOutwardProductsBetweenDates> {
  _ShowStockOutwardProductsBetweenDatesState() : super();

  final GlobalKey<ScaffoldState> _key = GlobalKey();
  List<GlobalKey> salePositionListItemKeys = [];

  late AppBar appBar;
  Color stockOutwardListViewItemHighlightedColor = Colors.green;
  int highlightedStockOutwardListViewItemIndex = 0;
  String stockOutwardSearchTextInput = '';
  TextEditingController stockOutwardSearchTextEditingController =
      new TextEditingController();

  // playSound() async {
  //   final player = AudioPlayer();
  //   final duration = await player.setAsset('beep-02.mp3');
  //   player.play();
  // }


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
  Map<String, Map<String,dynamic>> stockOutwardMapByDate = new Map<String, Map<String, dynamic>>();
  Map<String, Map<String,dynamic>> stockOutwardAggregatesByDate = new Map<String, Map<String, dynamic>>();
  Map<String, dynamic> stockOutwardInvoiceMap = {};


  // String stockOutwardStartDateShortFormat =
  //     DateFormat('yyyyMMdd').format(DateTime.now());
  // String salePositionStartDateLongFormat =
  //     DateFormat('ddMMMyyyy').format(DateTime.now()).toUpperCase();
  // String stockOutwardEndDateShortFormat =
  //     DateFormat('yyyyMMdd').format(DateTime.now());
  // String stockOutwardEndDateLongFormat =
  //     DateFormat('ddMMMyyyy').format(DateTime.now()).toUpperCase();

  getStockOutwardProductsBetweenSelectedDates()
  {
    print('Stock Outward Start Date:' + stockOutwardStartDateAsDDMMMYYYY);
    print('Stock Outward End Date:' + stockOutwardEndDateAsDDMMMYYYY);

    dayCount = stockOutwardEndDateAsDateTime.difference(stockOutwardStartDateAsDateTime).inDays + 1;
    daysProcessed = 0;
    stockOutwardMapByDate = {};
    stockOutwardProductCount = 0;
    stockOutwardProductQty = 0;
    stockOutwardAggregatesByDate = {};
    stockOutwardAggregatesByDateList = [];
    print('Days to be Processed:' + dayCount.toString());
    // setState(() {
    // });

    for(int i = 0; i < stockOutwardEndDateAsDateTime.difference(stockOutwardStartDateAsDateTime).inDays + 1; ++i)
    {
      var dateAsYYYYMMDD = DateFormat('yyyyMMdd').format(stockOutwardStartDateAsDateTime.add(Duration(days:i)));
      print('Requesting StockOutward Details For Date:' + dateAsYYYYMMDD);
      getStockOutwardProductsForDate(dateAsYYYYMMDD);
    }
  }

  getStockOutwardProductsForDate(dateAsYYYYMMDD)
  {
    print('getStockOutwardProductsForDate:Retrieving StockOutward For Date(YYYYMMDD):' + dateAsYYYYMMDD);
    print('InitState:Retrieving Sale Position for Date(YYYYMMDD):' + dateAsYYYYMMDD);
    stockOutwardMapByDate[dateAsYYYYMMDD] = {};

    FirebaseDatabase.instance.ref().
        child('singleProductStockOutwardByDateAsYYYYMMDD')
        .child(dateAsYYYYMMDD)
        // child('stores/KIRANAWALA_STORE_11/singleProductStockOutwardByDateAsYYYYMMDD/' + dateAsYYYYMMDD)
        .once().then((DatabaseEvent databaseEvent)
    {
        if (databaseEvent != null && databaseEvent.snapshot.value != null) {

          // productSnapshotMap = databaseEvent.snapshot.value as Map;
                  // print(databaseEvent.snapshot.value);
          Map<dynamic, dynamic> singleProductStockOutwardMap = databaseEvent.snapshot.value as Map;
          Map<String, dynamic> stockOutwardMap = {};

          double l_stockOutwardValue = 0;
          double l_stockOutwardProductQty = 0;
          double l_stockOutwardProductCount = 0;

          singleProductStockOutwardMap.forEach((key, value) {
          if (stockOutwardMap.containsKey(value['productCode'])) {
          Map<String, dynamic> stockOutwardEntry = stockOutwardMap[value['productCode']];
          double stockOutwardQty = stockOutwardEntry['productBilledQty'] + value['productBilledQty'];
          stockOutwardEntry['productBilledQty'] = stockOutwardQty;
          stockOutwardMap.remove(value['productCode']);

          stockOutwardMap[value['productCode']] = stockOutwardEntry;
          stockOutwardMapByDate[dateAsYYYYMMDD]?[value['productCode']] = stockOutwardEntry;


          l_stockOutwardProductQty = l_stockOutwardProductQty + value['productBilledQty'];
          l_stockOutwardValue = l_stockOutwardValue +
          (stockOutwardEntry['productPrice'] * value['productBilledQty']);

          } else {
          stockOutwardMap[value['productCode']] = value;
          if(stockOutwardMapByDate != null && stockOutwardMapByDate[dateAsYYYYMMDD] != null )
          {
            stockOutwardMapByDate[dateAsYYYYMMDD]?[value['productCode']] = value;
          }

          Map<String, dynamic> l_stockOutwardEntry = stockOutwardMap[value['productCode']];
          l_stockOutwardProductCount = l_stockOutwardProductCount + 1;
          l_stockOutwardProductQty = l_stockOutwardProductQty + value['productBilledQty'];
          l_stockOutwardValue = l_stockOutwardValue +
          l_stockOutwardEntry['productPrice'] * value['productBilledQty'];
          }

          stockOutwardAggregatesByDate[dateAsYYYYMMDD] = new Map<String, dynamic>();
          stockOutwardAggregatesByDate[dateAsYYYYMMDD]?['stockOutwardProductQty'] = l_stockOutwardProductQty;
          stockOutwardAggregatesByDate[dateAsYYYYMMDD]?['stockOutwardProductCount'] = l_stockOutwardProductCount;
          stockOutwardAggregatesByDate[dateAsYYYYMMDD]?['stockOutwardValue'] = l_stockOutwardValue;
          stockOutwardAggregatesByDate[dateAsYYYYMMDD]?['stockOutwardDate'] = dateAsYYYYMMDD;

          // stockOutwardList.add(value);
          });

          print('Stock Outward Product Count For Date:' + dateAsYYYYMMDD + ': ' + l_stockOutwardProductCount.toString());
          print('Stock Outward Product Qty For Date:' + dateAsYYYYMMDD + ': ' + l_stockOutwardProductQty.toString());
          print('Stock Outward ValueFor Date:' + dateAsYYYYMMDD + ': ' + l_stockOutwardValue.toString());



    print('Stock Outward (stockOutwardMap) Product Count For Date:' + dateAsYYYYMMDD + ': ' + stockOutwardMap.length.toString());
    setState(() {
      // stockOutwardMapByDate[dateAsYYYYMMDD] = stockOutwardMap;
    });

    daysProcessed = daysProcessed + 1;
    print('Days Processed: ' + daysProcessed.toString());
    print('Day Count: ' + dayCount.toString());
    if(daysProcessed == dayCount)
    {

      // print(stockOutwardAggregatesByDate);
      stockOutwardAggregatesByDate.forEach((key, value) {
        stockOutwardAggregatesByDateList.add(value);
        // print(key);
        // print(value);
      });

      // stockOutwardAggregatesByDateList.forEach((element) {
      //   print(element['stockOutwardDate']);
      // });
      // stockOutwardAggregatesByDateList = List.from(stockOutwardAggregatesByDate.values);
      // print(stockOutwardAggregatesByDateList);
      stockOutwardAggregatesByDateList.sort((dynamic a, dynamic b) {
        return int.parse(b['stockOutwardDate'].toString()).compareTo(int.parse(a['stockOutwardDate'].toString()));
      });

      stockOutwardAggregatesByDateList.forEach((element) {
        print(element['stockOutwardDate']);
      });
        stockOutwardProductMap = {};
        stockOutwardProductCount = 0;
        stockOutwardProductQty = 0;
        stockOutwardValue = 0;

        print('Stock Outward Retrieved Successfully For All Dates');
        print(stockOutwardMapByDate.length);

        print('Started: Aggregating Stock Outward For Selected Period');
        stockOutwardMapByDate.forEach((key, value) {
          print('Processing Now -> Date: ' + key.toString() + '-> Stock Outward Product Count:' + value.length.toString());
          Map<String, dynamic> stockOutwardProductMapForDate = value;
          // print(value);
          stockOutwardProductMapForDate.forEach((key, value) {
            // print('stockOutwardProductMapForDate:value');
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
              (value['productPrice'] * value['productBilledQty']);
            }
            else
            {
              stockOutwardProductMap[value['productCode']] = value;

              dynamic stockOutwardEntry = stockOutwardProductMap[value['productCode']];
              stockOutwardProductCount = stockOutwardProductCount + 1;
              stockOutwardProductQty =
              stockOutwardProductQty + value['productBilledQty'];
              stockOutwardValue = stockOutwardValue +
              value['productPrice'] * value['productBilledQty'];
            }
        });
      });

      print('Finished: Aggregating Stock Outward For Selected Period');

      stockOutwardProductList = [];
      stockOutwardProductMap.forEach((key, value) {
      stockOutwardProductList.add(value);
      });

      stockOutwardSearchTextResultList = [];
      stockOutwardProductList.reversed.forEach((element) {
      stockOutwardSearchTextResultList.add(element);
      });

      print('Total Stock Outward Product Count For the Selected Period: ' + stockOutwardProductCount.toString());
      print('Total Stock Outward Product Qty For the Selected Period: ' + stockOutwardProductQty.toString());
      print('Total Stock Outward Value For the Selected Period: ' + stockOutwardValue.toString());

      stockOutwardSearchTextResultValue = stockOutwardValue;
      stockOutwardSearchTextResultCount = stockOutwardProductCount;
      stockOutwardSearchTextResultQty = stockOutwardProductQty;

      setState(() {

      });

      // setState(() {
        // scrollToStockOutwardListItem(0);
      // });

        // if (stockOutwardProductList.length > 0) {
        //   FocusScope.of(context).requestFocus(
        //       stockOutwardListFocusNode);
        //
        //   highlightedStockOutwardListViewItemIndex = 0;
        //   setState(() {
        //     scrollToStockOutwardListItem(highlightedStockOutwardListViewItemIndex);
        //   });
        // }
      }
    }
    else {
      print('No Stock Outward for Selected Period:');
      daysProcessed = daysProcessed + 1;
      print('Days Processed: ' + daysProcessed.toString());
      print('Day Count: ' + dayCount.toString());
      }
    print('Done Retrieving StockOutward Details For Date:' + dateAsYYYYMMDD);
  });
  }

  // getStockOutwardProductsForDate(dateAsYYYYMMDD)
  // {
  //   Map<String, dynamic> stockOutwardMap = {};
  //
  //   print('getStockOutwardProductsForDate:Retrieving StockOutward For Date(YYYYMMDD):' + dateAsYYYYMMDD);
  //   FirebaseDatabase.instance
  //       .ref()
  //       .child('stores')
  //       .child('KIRANAWALA_STORE_11')
  //       .child('singleProductStockOutward')
  //       .orderByChild('stockOutwardDate')
  //       .equalTo(dateAsYYYYMMDD)
  //       .once()
  //       .then((databaseEvent) {
  //     if (databaseEvent.snapshot.value != null)
  //     {
  //       Map<dynamic, dynamic> singleProductStockOutwardMap = databaseEvent.snapshot.value as Map;
  //
  //       // stockOutwardValue = 0;
  //       // stockOutwardProductQty = 0;
  //       // stockOutwardProductCount = 0;
  //       double l_stockOutwardValue = 0;
  //       double l_stockOutwardProductQty = 0;
  //       double l_stockOutwardProductCount = 0;
  //
  //       singleProductStockOutwardMap.forEach((key, value) {
  //         if (stockOutwardMap.containsKey(value['productCode'])) {
  //           dynamic stockOutwardEntry = stockOutwardMap[value['productCode']];
  //           double stockOutwardQty = stockOutwardEntry['productBilledQty'] +
  //               value['productBilledQty'];
  //           stockOutwardEntry['productBilledQty'] = stockOutwardQty;
  //           stockOutwardMap[value['productCode']] = stockOutwardEntry;
  //
  //           l_stockOutwardProductQty =
  //               l_stockOutwardProductQty + value['productBilledQty'];
  //           l_stockOutwardValue = l_stockOutwardValue +
  //               (stockOutwardEntry['productPrice'] * value['productBilledQty']);
  //         } else {
  //           stockOutwardMap[value['productCode']] = value;
  //
  //           dynamic l_stockOutwardEntry = stockOutwardMap[value['productCode']];
  //           l_stockOutwardProductCount = l_stockOutwardProductCount + 1;
  //           l_stockOutwardProductQty =
  //               stockOutwardProductQty + value['productBilledQty'];
  //           l_stockOutwardValue = l_stockOutwardValue +
  //               l_stockOutwardEntry['productPrice'] * value['productBilledQty'];
  //         }
  //         // stockOutwardList.add(value);
  //       });
  //
  //       print('Stock Outward Product Count For Date:' + dateAsYYYYMMDD + ': ' + l_stockOutwardProductCount.toString());
  //       print('Stock Outward Product Qty For Date:' + dateAsYYYYMMDD + ': ' + l_stockOutwardProductQty.toString());
  //       print('Stock Outward ValueFor Date:' + dateAsYYYYMMDD + ': ' + l_stockOutwardValue.toString());
  //
  //
  //       // print(stockOutwardMap);
  //       print('Stock Outward (stockOutwardMap) Product Count For Date:' + dateAsYYYYMMDD + ': ' + stockOutwardMap.length.toString());
  //       stockOutwardMapByDate[dateAsYYYYMMDD] = stockOutwardMap;
  //       daysProcessed = daysProcessed + 1;
  //       print('Days Processed: ' + daysProcessed.toString());
  //       print('Day Count: ' + dayCount.toString());
  //       if(daysProcessed == dayCount)
  //         {
  //           stockOutwardProductMap = {};
  //           stockOutwardProductCount = 0;
  //           stockOutwardProductQty = 0;
  //           stockOutwardValue = 0;
  //
  //           print('Stock Outward Retrieved Successfully For All Dates');
  //           print(stockOutwardMapByDate.length);
  //
  //           print('Started: Aggregating Stock Outward For Selected Period');
  //           stockOutwardMapByDate.forEach((key, value) {
  //             print('Processing Now -> Date: ' + key.toString() + '-> Stock Outward Product Count:' + value.length.toString());
  //             Map<String, dynamic> stockOutwardProductMapForDate = value;
  //             stockOutwardProductMapForDate.forEach((key, value) {
  //               if (stockOutwardProductMap.containsKey(value['productCode'])) {
  //                 dynamic stockOutwardEntry = stockOutwardProductMap[value['productCode']];
  //                 double stockOutwardQty = stockOutwardEntry['productBilledQty'] +
  //                     value['productBilledQty'];
  //                 stockOutwardEntry['productBilledQty'] = stockOutwardQty;
  //                 stockOutwardMap[value['productCode']] = stockOutwardEntry;
  //
  //                 stockOutwardProductQty =
  //                     stockOutwardProductQty + value['productBilledQty'];
  //                 stockOutwardValue = stockOutwardValue +
  //                     (stockOutwardEntry['productPrice'] * value['productBilledQty']);
  //               } else {
  //                 stockOutwardProductMap[value['productCode']] = value;
  //
  //                 dynamic stockOutwardEntry = stockOutwardProductMap[value['productCode']];
  //                 stockOutwardProductCount = stockOutwardProductCount + 1;
  //                 stockOutwardProductQty =
  //                     stockOutwardProductQty + value['productBilledQty'];
  //                 stockOutwardValue = stockOutwardValue +
  //                     stockOutwardEntry['productPrice'] * value['productBilledQty'];
  //               }
  //             });
  //
  //           });
  //
  //           print('Finished: Aggregating Stock Outward For Selected Period');
  //
  //           stockOutwardProductList = [];
  //           stockOutwardProductMap.forEach((key, value) {
  //             stockOutwardProductList.add(value);
  //           });
  //
  //           stockOutwardSearchTextResultList = [];
  //           stockOutwardProductList.reversed.forEach((element) {
  //             stockOutwardSearchTextResultList.add(element);
  //           });
  //
  //           print('Total Stock Outward Product Count For the Selected Period: ' + stockOutwardProductCount.toString());
  //           print('Total Stock Outward Product Qty For the Selected Period: ' + stockOutwardProductQty.toString());
  //           print('Total Stock Outward Value For the Selected Period: ' + stockOutwardValue.toString());
  //         }
  //
  //       stockOutwardSearchTextResultValue = stockOutwardValue;
  //       stockOutwardSearchTextResultCount = stockOutwardProductCount;
  //       stockOutwardSearchTextResultQty = stockOutwardProductQty;
  //
  //       // print(stockOutwardList);
  //       // print(stockOutwardList.length);
  //       if (stockOutwardProductList.length > 0) {
  //         highlightedStockOutwardListViewItemIndex = 0;
  //       }
  //
  //       FocusScope.of(context).requestFocus(stockOutwardSearchTextInputFocusNode);
  //       setState(() {
  //
  //       });
  //     }
  //     else {
  //       print('No Stock Outward for Selected Period:');
  //       daysProcessed = daysProcessed + 1;
  //       print('Days Processed: ' + daysProcessed.toString());
  //       print('Day Count: ' + dayCount.toString());
  //     }
  //     print('Done Retrieving StockOutward Details For Date:' + dateAsYYYYMMDD);
  //   });
  // }

  int dayCount = 0;
  int daysProcessed = 0;
  DateTime stockOutwardStartDateAsDateTime = DateTime.now();
  DateTime stockOutwardEndDateAsDateTime = DateTime.now();
  String stockOutwardStartDateAsDDMMMYYYY = DateFormat('ddMMMyyyy').format(DateTime.now()).toUpperCase();
  String stockOutwardEndDateAsDDMMMYYYY = DateFormat('ddMMMyyyy').format(DateTime.now()).toUpperCase();
  String stockOutwardStartDateAsYYYYMMDD = DateFormat('yyyyMMdd').format(DateTime.now()).toUpperCase();
  String stockOutwardEndDateAsYYYYMMDD = DateFormat('yyyyMMdd').format(DateTime.now()).toUpperCase();

  @override
  void initState() {
    WidgetsFlutterBinding.ensureInitialized();
    super.initState();

    print('Stock Outward Start Date:' + stockOutwardStartDateAsDDMMMYYYY);
    print('Stock Outward End Date:' + stockOutwardEndDateAsDDMMMYYYY);

    dayCount = stockOutwardEndDateAsDateTime.difference(stockOutwardStartDateAsDateTime).inDays + 1;
    daysProcessed = 0;
    stockOutwardMapByDate = {};
    stockOutwardProductCount = 0;
    stockOutwardProductQty = 0;

    print('Days to be Processed:' + dayCount.toString());
    // setState(() {
    // });

    for(int i = 0; i < stockOutwardEndDateAsDateTime.difference(stockOutwardStartDateAsDateTime).inDays + 1; ++i)
    {
      var dateAsYYYYMMDD = DateFormat('yyyyMMdd').format(stockOutwardStartDateAsDateTime.add(Duration(days:i)));
      print('Requesting StockOutward Details For Date:' + dateAsYYYYMMDD);
      getStockOutwardProductsForDate(dateAsYYYYMMDD);
    }

    WidgetsBinding.instance?.addPostFrameCallback((_) {
      // do something
      print("Build Completed");
      FocusScope.of(context).requestFocus(stockOutwardSearchTextInputFocusNode);
    });
  }

  @override
  void dispose() {
    super.dispose();
  }

  // Future scrollToDuplicateItem(int index) async {
  //   duplicateBarCodeItemScrollController.scrollTo(index: index, duration: Duration(seconds: 1));
  // }

  // final itemkey = GlobalKey();

  Future<void> _onEventKey(RawKeyEvent event) async {
    // print(event);
    // print('scrollablePositionedList:' + event.logicalKey.keyLabel);
    // print('scrollablePositionedList:' + _scrollablePositionedListFocusNode.hasFocus.toString());
    // print('scrollablePositionedList: ScrollablePositionedList has Focus');
    //
    // if (event.runtimeType.toString() == 'RawKeyDownEvent') {
    //   if (event.isKeyPressed(LogicalKeyboardKey.arrowDown)) {
    //     print('Arrow Left Key Pressed:');
    //     return;
    //   }
    // }
    return;
  }

  final GlobalKey<AnimatedListState> listKey = GlobalKey<AnimatedListState>();
  final GlobalKey<RefreshIndicatorState> _refreshIndicatorKey =
      new GlobalKey<RefreshIndicatorState>();

  Future scrollToStockOutwardListItem(int index) async {
    stockOutwardListItemScrollController.scrollTo(
        index: index, duration: Duration(seconds: 1));
  }

  Future jumpToStockOutwardListItem(int index) async {
    stockOutwardListItemScrollController.jumpTo(
        index: index,alignment: 0);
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

              if (stockOutwardListFocusNode.hasFocus) {
                print(
                    'FocusScope:_scrollablePositionedListFocusNode.hasFocus:' +
                        stockOutwardListFocusNode.hasFocus.toString());
                if (stockOutwardSearchTextResultList.length > 0) {
                  highlightedStockOutwardListViewItemIndex =
                      highlightedStockOutwardListViewItemIndex + 1;
                  if (highlightedStockOutwardListViewItemIndex ==
                      stockOutwardSearchTextResultList.length) {
                    highlightedStockOutwardListViewItemIndex = 0;
                  }

                  setState(() {
                    jumpToStockOutwardListItem(
                        highlightedStockOutwardListViewItemIndex);
                    // scrollToStockOutwardListItem(
                    //     highlightedStockOutwardListViewItemIndex);
                  });
                }
              }
              else {
                // _scrollablePositionedListFocusNode.requestFocus();
                if (stockOutwardProductList.length > 0) {
                  FocusScope.of(context)
                      .requestFocus(stockOutwardListFocusNode);

                  setState(() {
                    highlightedStockOutwardListViewItemIndex = 0;
                    jumpToStockOutwardListItem(
                        highlightedStockOutwardListViewItemIndex);
                  });
                }
              }

              print('FocusScope -> Focus ->arrowDown:Handled');
              return KeyEventResult.handled;
            }
            if (event.isKeyPressed(LogicalKeyboardKey.arrowUp)) {
              print('FocusScope:Arrow Key Up Pressed.');
              if (stockOutwardListFocusNode.hasFocus) {
                print(
                    'FocusScope:_scrollablePositionedListFocusNode.hasFocus:' +
                        stockOutwardListFocusNode.hasFocus.toString());
                if (stockOutwardSearchTextResultList.length > 0) {
                  highlightedStockOutwardListViewItemIndex =
                      highlightedStockOutwardListViewItemIndex - 1;
                  if (highlightedStockOutwardListViewItemIndex < 0) {
                    highlightedStockOutwardListViewItemIndex =
                        stockOutwardSearchTextResultList.length - 1;
                  }
                  setState(() {
                    jumpToStockOutwardListItem(
                        highlightedStockOutwardListViewItemIndex);
                    // scrollToStockOutwardListItem(
                    //     highlightedStockOutwardListViewItemIndex);
                  });
                }
              }
              else {
                if (stockOutwardSearchTextInputFocusNode.hasFocus) {
                  if (stockOutwardSearchTextResultList.length > 0) {
                    FocusScope.of(context)
                        .requestFocus(stockOutwardListFocusNode);

                    highlightedStockOutwardListViewItemIndex =
                        stockOutwardSearchTextResultList.length - 1;
                    setState(() {
                      jumpToStockOutwardListItem(
                          highlightedStockOutwardListViewItemIndex);
                    });
                  }
                }
              }
              print('FocusScope -> Focus ->arrowUp:Handled');
              return KeyEventResult.handled;
            }
            if (event.isKeyPressed(LogicalKeyboardKey.tab)) {
              print('FocusScope -> Focus ->Tab -> Captured');
              if(stockOutwardSearchTextInputFocusNode.hasFocus)
                {
                  print('stockOutwardSearchTextInputFocusNode.hasFocus' + stockOutwardSearchTextInputFocusNode.hasFocus.toString());
                  FocusScope.of(context).requestFocus(stockOutwardStartDateButtonFocusNode);
                }

              if(stockOutwardStartDateButtonFocusNode.hasFocus)
              {
                print('stockOutwardStartDateButtonFocusNode.hasFocus:' + stockOutwardStartDateButtonFocusNode.hasFocus.toString());
                FocusScope.of(context).requestFocus(stockOutwardEndDateButtonFocusNode);
                setState(() {
                });
              }

              if(stockOutwardEndDateButtonFocusNode.hasFocus)
              {
                print('salePositionEndDateButtonFocusNode.hasFocus:' + stockOutwardEndDateButtonFocusNode.hasFocus.toString());
                FocusScope.of(context).requestFocus(stockOutwardRefreshButtonFocusNode);
                setState(() {
                });
              }

              if(stockOutwardRefreshButtonFocusNode.hasFocus)
              {
                print('stockOutwardRefreshButtonFocusNode.hasFocus:' + stockOutwardRefreshButtonFocusNode.hasFocus.toString());
                FocusScope.of(context).requestFocus(stockOutwardSearchTextInputFocusNode);
                setState(() {
                });
              }

              return KeyEventResult.handled;
            }
            if (event.isKeyPressed(LogicalKeyboardKey.escape)) {
              print('FocusScope -> Focus ->Escape:Handled');
              if (stockOutwardListFocusNode.hasFocus) {
                if(highlightedStockOutwardListViewItemIndex > 0)
                  {
                    highlightedStockOutwardListViewItemIndex = 0;
                    jumpToStockOutwardListItem(highlightedStockOutwardListViewItemIndex);
                  }
                else
                  {
                    stockOutwardSearchTextResultList = [];
                    stockOutwardProductList.reversed.forEach((element) {
                      stockOutwardSearchTextResultList.add(element);
                    });

                    stockOutwardSearchTextResultValue = stockOutwardValue;
                    stockOutwardSearchTextResultCount = stockOutwardProductCount;
                    stockOutwardSearchTextResultQty = stockOutwardProductQty;

                    FocusScope.of(context)
                        .requestFocus(stockOutwardSearchTextInputFocusNode);
                    setState(() {});
                  }
                // scrollToStockOutwardListItem(0);

              }
              if (stockOutwardSearchTextInputFocusNode.hasFocus) {
                  stockOutwardSearchTextInput = '';
                  stockOutwardSearchTextEditingController.clear();
                  stockOutwardSearchTextResultList = [];
                  stockOutwardProductList.reversed.forEach((element) {
                    stockOutwardSearchTextResultList.add(element);
                  });

                  stockOutwardSearchTextResultValue = stockOutwardValue;
                  stockOutwardSearchTextResultCount = stockOutwardProductCount;
                  stockOutwardSearchTextResultQty = stockOutwardProductQty;

                  FocusScope.of(context)
                      .requestFocus(stockOutwardSearchTextInputFocusNode);
                  setState(() {});
              }
              return KeyEventResult.handled;
            }
            if (event.isKeyPressed(LogicalKeyboardKey.enter) ||
                event.isKeyPressed(LogicalKeyboardKey.numpadEnter)) {
              print('FocusScope -> Focus ->Enter -> Captured');
              if(stockOutwardEndDateButtonFocusNode.hasFocus){
                print('End Date Button has Focus');
                Navigator.of(context).push<dynamic>(
                  MaterialPageRoute(builder: (BuildContext context){
                    return RequestDate();
                  })
                ).then((value) {
                  print('Returned End Date:' + value.toString());
                  stockOutwardEndDateAsYYYYMMDD = value.toString();
                  String dateString = value.toString().substring(0,4) + '-' + value.toString().substring(4,6) + '-' + value.toString().substring(6,8) + ' ' + '00:00:00';
                  stockOutwardEndDateAsDDMMMYYYY = DateFormat('ddMMMyyyy').format(DateTime.parse(dateString)).toUpperCase();
                  stockOutwardEndDateAsDateTime = DateTime.parse(dateString);
                  print('End Date -> Short Format' + stockOutwardEndDateAsYYYYMMDD);
                  print('End Date -> Long Format' + stockOutwardEndDateAsDDMMMYYYY);
                });
              }
              if(stockOutwardStartDateButtonFocusNode.hasFocus){
                print('Start Date Button has Focus');
                Navigator.of(context).push<dynamic>(
                    MaterialPageRoute(builder: (BuildContext context){
                      return RequestDate();
                    })
                ).then((value) {
                  print('Returned Start Date:' + value.toString());
                  stockOutwardStartDateAsYYYYMMDD = value.toString();
                  String dateString = value.toString().substring(0,4) + '-' + value.toString().substring(4,6) + '-' + value.toString().substring(6,8) + ' ' + '00:00:00';
                  stockOutwardStartDateAsDDMMMYYYY = DateFormat('ddMMMyyyy').format(DateTime.parse(dateString)).toUpperCase();
                  stockOutwardStartDateAsDateTime = DateTime.parse(dateString);
                  print('Start Date -> Short Format' + stockOutwardStartDateAsYYYYMMDD);
                  print('Start Date -> Long Format' + stockOutwardStartDateAsDDMMMYYYY);
                });
              }
              if(stockOutwardRefreshButtonFocusNode.hasFocus){
                print('Refresh Button has Focus');
                getStockOutwardProductsBetweenSelectedDates();
                // print('Stock Outward Start Date:' + stockOutwardStartDateAsDDMMMYYYY);
                // print('Stock Outward End Date:' + stockOutwardEndDateAsDDMMMYYYY);
                //
                // dayCount = stockOutwardEndDateAsDateTime.difference(stockOutwardStartDateAsDateTime).inDays + 1;
                // daysProcessed = 0;
                // stockOutwardMapByDate = {};
                // stockOutwardProductCount = 0;
                // stockOutwardProductQty = 0;
                //
                // print('Days to be Processed:' + dayCount.toString());
                //   // setState(() {
                //   // });
                //
                //   for(int i = 0; i < stockOutwardEndDateAsDateTime.difference(stockOutwardStartDateAsDateTime).inDays + 1; ++i)
                //   {
                //
                //     var dateAsYYYYMMDD = DateFormat('yyyyMMdd').format(stockOutwardStartDateAsDateTime.add(Duration(days:i)));
                //     print('Requesting StockOutward Details For Date:' + dateAsYYYYMMDD);
                //     getStockOutwardProductsForDate(dateAsYYYYMMDD);
                //   }
                }
              return KeyEventResult.handled;
            }
            return KeyEventResult.ignored;
          },
          child: Scaffold(
            appBar: AppBar(
              centerTitle: true,
              title: Container(
                margin: const EdgeInsets.all(2.0),
                child: Text(
                  'STOCK OUTWARD - HISTORY',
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
            Column(children: [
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
                        child:  SizedBox(
                          width: MediaQuery.of(context).size.width ,
                          height: appBar.preferredSize.height,
                          child:
                          RawKeyboardListener(
                              onKey:(key){
                                // print(key);
                                // print(key.data);
                                // print(key.runtimeType.toString());
                                // print(key.logicalKey.keyId);
                                // print(key.logicalKey.keyLabel);
                                // if(key.runtimeType.toString() == 'RawKeyDownEvent'){
                                //   if(key.logicalKey.keyLabel == 'Arrow Down')
                                //   {
                                //     print('Arrow Down Pressed');
                                //   }
                                //   if(key.logicalKey.keyLabel == 'Arrow Up')
                                //   {
                                //     print('Arrow Up Pressed');
                                //   }
                                // }
                                //

                              },
                              focusNode: stockOutwardStartDateButtonContainerFocusNode,
                              child: TextButton(
                                focusNode: stockOutwardStartDateButtonFocusNode,
                                onPressed: (){
                                  print('Start Date Button Pressed');
                                  Navigator.of(context).push<dynamic>(
                                      MaterialPageRoute(builder: (BuildContext context){
                                        return RequestDate();
                                      })
                                  ).then((value) {
                                    print('Returned Start Date:' + value.toString());
                                    stockOutwardStartDateAsYYYYMMDD = value.toString();
                                    String dateString = value.toString().substring(0,4) + '-' + value.toString().substring(4,6) + '-' + value.toString().substring(6,8) + ' ' + '00:00:00';
                                    stockOutwardStartDateAsDDMMMYYYY = DateFormat('ddMMMyyyy').format(DateTime.parse(dateString)).toUpperCase();
                                    stockOutwardStartDateAsDateTime = DateTime.parse(dateString);
                                    print('Start Date -> Short Format' + stockOutwardStartDateAsYYYYMMDD);
                                    print('Start Date -> Long Format' + stockOutwardStartDateAsDDMMMYYYY);
                                  });
                                } ,
                                style: ButtonStyle(
                                    backgroundColor:(stockOutwardStartDateButtonFocusNode.hasFocus?MaterialStateProperty.all(Colors.blue):MaterialStateProperty.all(Colors.white)),
                                    shape: MaterialStateProperty.all(RoundedRectangleBorder(side: BorderSide(color: Colors.green),borderRadius: BorderRadius.circular(2))),
                                ),
                                child: Text(stockOutwardStartDateAsDDMMMYYYY),
                              )
                          ),
                        ),
                      ),
                      Expanded(
                        child:  SizedBox(
                          width: MediaQuery.of(context).size.width,
                          height: appBar.preferredSize.height,
                          child:
                          RawKeyboardListener(
                              onKey:(key){
                                // print(key);
                                // print(key.data);
                                // print(key.runtimeType.toString());
                                // print(key.logicalKey.keyId);
                                // print(key.logicalKey.keyLabel);
                                // if(key.runtimeType.toString() == 'RawKeyDownEvent'){
                                //   if(key.logicalKey.keyLabel == 'Arrow Down')
                                //   {
                                //     print('Arrow Down Pressed');
                                //   }
                                //   if(key.logicalKey.keyLabel == 'Arrow Up')
                                //   {
                                //     print('Arrow Up Pressed');
                                //   }
                                // }
                                //

                              },
                              focusNode: stockOutwardEndDateButtonContainerFocusNode,
                              child: TextButton(
                                focusNode: stockOutwardEndDateButtonFocusNode,
                                onPressed: (){
                                  print('End Date Button Pressed');
                                  Navigator.of(context).push<dynamic>(
                                      MaterialPageRoute(builder: (BuildContext context){
                                        return RequestDate();
                                      })
                                  ).then((value) {
                                    print('Returned End Date:' + value.toString());
                                    stockOutwardEndDateAsYYYYMMDD = value.toString();
                                    String dateString = value.toString().substring(0,4) + '-' + value.toString().substring(4,6) + '-' + value.toString().substring(6,8) + ' ' + '00:00:00';
                                    stockOutwardEndDateAsDDMMMYYYY = DateFormat('ddMMMyyyy').format(DateTime.parse(dateString)).toUpperCase();
                                    stockOutwardEndDateAsDateTime = DateTime.parse(dateString);
                                    print('End Date -> Short Format' + stockOutwardEndDateAsYYYYMMDD);
                                    print('End Date -> Long Format' + stockOutwardEndDateAsDDMMMYYYY);
                                  });
                                }      ,
                                style: ButtonStyle(
                                  backgroundColor:(stockOutwardEndDateButtonFocusNode.hasFocus?MaterialStateProperty.all(Colors.blue):MaterialStateProperty.all(Colors.white)),
                                  shape: MaterialStateProperty.all(RoundedRectangleBorder(side: BorderSide(color: Colors.green),borderRadius: BorderRadius.circular(2))),
                                ),
                                child: Text(stockOutwardEndDateAsDDMMMYYYY),
                              )
                          ),
                        ),
                      ),
                      Expanded(
                        child:  SizedBox(
                          width: MediaQuery.of(context).size.width,
                          height: appBar.preferredSize.height,
                          child:
                          RawKeyboardListener(
                              onKey:(key){
                                // print(key);
                                // print(key.data);
                                // print(key.runtimeType.toString());
                                // print(key.logicalKey.keyId);
                                // print(key.logicalKey.keyLabel);
                                // if(key.runtimeType.toString() == 'RawKeyDownEvent'){
                                //   if(key.logicalKey.keyLabel == 'Arrow Down')
                                //   {
                                //     print('Arrow Down Pressed');
                                //   }
                                //   if(key.logicalKey.keyLabel == 'Arrow Up')
                                //   {
                                //     print('Arrow Up Pressed');
                                //   }
                                // }
                                //

                              },
                              focusNode: stockOutwardRefreshButtonContainerFocusNode,
                              child: TextButton(
                                focusNode: stockOutwardRefreshButtonFocusNode,
                                onPressed: (){
                                  print('Refresh Button Pressed');
                                  getStockOutwardProductsBetweenSelectedDates();
                                }      ,
                                style: ButtonStyle(
                                  backgroundColor:(stockOutwardRefreshButtonFocusNode.hasFocus?MaterialStateProperty.all(Colors.blue):MaterialStateProperty.all(Colors.white)),
                                  shape: MaterialStateProperty.all(RoundedRectangleBorder(side: BorderSide(color: Colors.green),borderRadius: BorderRadius.circular(2))),
                                ),
                                child: Text('REFRESH'),
                              )
                          ),
                        ),
                      ),
                      // Expanded(
                      //   child: Container(
                      //     child:
                      //     RawKeyboardListener(
                      //       onKey: (key) {},
                      //       focusNode: salePositionEndDateButtonFocusNode,
                      //       child:ElevatedButton(
                      //         onPressed: () async {
                      //         DateTime? pickedDate = await showDatePicker(
                      //             context: context,
                      //             initialDate: DateTime.now(),
                      //             firstDate: DateTime(2023),
                      //             lastDate: DateTime(2100));
                      //         if (pickedDate != null) {
                      //           salePositionEndDateShortFormat =
                      //               DateFormat('ddMMyyyy').format(pickedDate);
                      //           salePositionEndDateLongFormat =
                      //               DateFormat('ddMMMyyyy').format(pickedDate);
                      //           setState(() {});
                      //         }
                      //       },
                      //       child: Text(
                      //         salePositionEndDateLongFormat.toUpperCase(),
                      //         style: const TextStyle(
                      //             color: Colors.black,
                      //             fontFamily: 'Montserrat',
                      //             fontWeight: FontWeight.bold),
                      //       ),
                      //     ),
                      //     )
                      //   ),
                      // ),
                      // Expanded(
                      //   child: Container(
                      //     child: IconButton(
                      //       icon: Icon(Icons.refresh),
                      //       // color:Colors.grey,
                      //       onPressed: () async {},
                      //     ),
                      //   ),
                      // )
                    ])),
              ),
              SizedBox(
                width: MediaQuery.of(context).size.width,
                height: appBar.preferredSize.height * 1,
                child: FittedBox(
                  fit: BoxFit.contain,
                  child: InkWell(
                    onDoubleTap: (){
                      if(kDebugMode)
                        {
                          print('Double Tap On Aggregates');
                          Navigator.of(context).push<dynamic>(MaterialPageRoute(builder: (BuildContext context){
                            return ShowStockOutwardSaleBetweenDates();
                          }));
                        }
                    },
                    child: Text(
                      stockOutwardSearchTextResultCount.toStringAsFixed(0) +
                          ' / ' +
                          stockOutwardSearchTextResultQty.toStringAsFixed(2) +
                          ' @ ' +
                          '\u20B9${stockOutwardSearchTextResultValue.toStringAsFixed(2)}/-',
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
              ),
              SizedBox(
                  width: MediaQuery.of(context).size.width,
                  height: appBar.preferredSize.height,
                  child: RawKeyboardListener(
                      onKey: (key) {
                        // print(key);
                        // print(key.data);
                        // print(key.runtimeType.toString());
                        // print(key.logicalKey.keyId);
                        // print(key.logicalKey.keyLabel);
                        // if(key.runtimeType.toString() == 'RawKeyDownEvent'){
                        //   if(key.logicalKey.keyLabel == 'Arrow Down')
                        //   {
                        //     print('Arrow Down Pressed');
                        //   }
                        //   if(key.logicalKey.keyLabel == 'Arrow Up')
                        //   {
                        //     print('Arrow Up Pressed');
                        //   }
                        // }
                        //
                      },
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
                            if (value != null && value.toString().length > 3) {
                              // print(value);

                              stockOutwardSearchTextInput = value.toString();
                              print('stockOutwardSearchTextInput:' +
                                  stockOutwardSearchTextInput);
                              stockOutwardSearchTextResultList.clear();
                              stockOutwardSearchTextResultCount = 0;
                              stockOutwardSearchTextResultQty = 0;
                              stockOutwardSearchTextResultValue = 0;
                              stockOutwardProductList.forEach((element) {
                                if (element['productName'] != null &&
                                    element['productName']
                                        .toString()
                                        .toLowerCase()
                                        .contains(stockOutwardSearchTextInput
                                            .toLowerCase())) {
                                  stockOutwardSearchTextResultList.add(element);
                                  stockOutwardSearchTextResultCount = stockOutwardSearchTextResultCount + 1;
                                  stockOutwardSearchTextResultQty = stockOutwardSearchTextResultQty + element['productBilledQty'];
                                  stockOutwardSearchTextResultValue = stockOutwardSearchTextResultValue + (element['productPrice'] * element['productBilledQty']);
                                }
                              });
                              print(stockOutwardSearchTextResultList.length);
                              setState(() {});
                            } else {
                              print(
                                  'Entered Text / Info is insufficient for search. Please enter more info.');
                                    if(value.isEmpty)
                                      {
                                        stockOutwardSearchTextResultList = [];
                                        stockOutwardProductList.reversed.forEach((element) {
                                          stockOutwardSearchTextResultList.add(element);
                                        });

                                        stockOutwardSearchTextResultValue = stockOutwardValue;
                                        stockOutwardSearchTextResultCount = stockOutwardProductCount;
                                        stockOutwardSearchTextResultQty = stockOutwardProductQty;

                                        FocusScope.of(context)
                                            .requestFocus(stockOutwardSearchTextInputFocusNode);
                                        setState(() {});
                                      }
                                    else
                                      {
                                        stockOutwardSearchTextResultList = [];
                                        stockOutwardSearchTextResultValue = 0.00;
                                        stockOutwardSearchTextResultCount = 0;
                                        stockOutwardSearchTextResultQty = 0.00;

                                        FocusScope.of(context)
                                            .requestFocus(stockOutwardSearchTextInputFocusNode);
                                        setState(() {});
                                      }

                            }
                          }))),
              // if(showingProducts)
              SizedBox(
        height: (MediaQuery.of(context).size.height -   appBar.preferredSize.height * 4),
          child: RawKeyboardListener(
            focusNode: stockOutwardListFocusNode,
            onKey: _onEventKey,
            child: ScrollablePositionedList.builder(
                itemScrollController:
                stockOutwardListItemScrollController,
                itemPositionsListener:
                stockOutwardListItemPositionsListener,
                scrollOffsetController:
                stockOutwardListItemScrollOffsetController,
                reverse: false,
                initialScrollIndex: 0,
                scrollDirection: Axis.vertical,
                itemCount: stockOutwardSearchTextResultList.length,
                itemBuilder: (BuildContext context, int index) {
                  return InkWell(
                      focusColor: Colors.blue,
                      hoverColor: Colors.blue,
                      onTap: () {
                        // print('clicked item $index');
                        // highlightedStockOutwardListViewItemIndex = index;
                        // setState(() {});
                      },
                      child: Container(
                        margin: const EdgeInsets.all(2.0),
                        decoration: BoxDecoration(
                          // color: (highlightedListViewItemIndex == index)
                          //     ? listViewItemHighlightedColor
                          //     : Colors.grey,
                            color: (stockOutwardListFocusNode.hasFocus &&
                                highlightedStockOutwardListViewItemIndex ==
                                    index)
                                ? Colors.blue
                                : Colors.white,
                            borderRadius: const BorderRadius.all(
                                Radius.circular(5.0)),
                            border: Border.all(color: Colors.blueGrey)),
                        child:
                        Column(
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
                                                stockOutwardSearchTextResultList[index]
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
                                            stockOutwardSearchTextResultList[index]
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
                                                          "\u20B9${stockOutwardSearchTextResultList[index]['productPrice'].toStringAsFixed(2)}/-",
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
                                                          stockOutwardSearchTextResultList[
                                                          index]
                                                          [
                                                          'productBilledQty']
                                                              .toStringAsFixed(2),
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
                                                          "\u20B9" + (stockOutwardSearchTextResultList[index]['productPrice'] * stockOutwardSearchTextResultList[index]['productBilledQty']).toStringAsFixed(2) + "/-",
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
                                    ]),
                                  ),
                                ],
                              ),
                            ),
                            // SizedBox(
                            //   height:60,
                            //   child: Row(
                            //     children: [
                            //       Expanded(
                            //         flex:2,
                            //       child: Padding(
                            //         padding: const EdgeInsets.all(2.0),
                            //         child: Container(
                            //           decoration: BoxDecoration(
                            //             shape: BoxShape.rectangle,
                            //             borderRadius:
                            //             BorderRadius.circular(4.0),
                            //             border: Border.all(color: Colors.black),
                            //               color:Colors.grey
                            //           ),
                            //         child:Center(
                            //         child:
                            //         FittedBox(
                            //           fit: BoxFit.contain,
                            //           child: Text("\u20B9${cartProducts[cartProducts.length -  index - 1].productPrice}/-",
                            //             style: const TextStyle(
                            //               fontFamily: 'Montserrat',
                            //               color: Colors.white,
                            //               fontWeight: FontWeight.bold,
                            //               fontSize: 36.0,
                            //             ),
                            //           ),
                            //         ),
                            //
                            //         ),
                            //         ),
                            //       ),
                            //       ),
                            //       Expanded(
                            //         flex:4,
                            //         child:  Padding(
                            //           padding: const EdgeInsets.all(2.0),
                            //           child: Container(
                            //             //margin: new EdgeInsets.only(left: 46.0),
                            //             decoration: BoxDecoration(
                            //               shape: BoxShape.rectangle,
                            //               borderRadius:
                            //               BorderRadius.circular(4.0),
                            //               border: Border.all(color: Colors.black),
                            //               color:Colors.grey
                            //             ),
                            //             child: Center(
                            //               child:
                            //               FittedBox(
                            //                 fit: BoxFit.contain,
                            //                 child: Text('${cartProducts[cartProducts
                            //                     .length -
                            //                     index - 1]
                            //                     .qtyInCart}',
                            //                   style: const TextStyle(
                            //                     fontFamily: 'Montserrat',
                            //                     color: Colors.white,
                            //                     fontWeight: FontWeight.bold,
                            //                     fontSize: 36.0,
                            //                   ),
                            //                 ),
                            //               ),
                            //             ),
                            //           ),
                            //         ),
                            //       ),
                            //       Expanded(
                            //         flex:6,
                            //         child:
                            //         Padding(
                            //           padding: const EdgeInsets.all(2.0),
                            //           child: Container(
                            //           //margin: new EdgeInsets.only(left: 46.0),
                            //           decoration: BoxDecoration(
                            //             shape: BoxShape.rectangle,
                            //             borderRadius:
                            //             BorderRadius.circular(8.0),
                            //             border: Border.all(color: Colors.black),
                            //             color:Colors.grey
                            //           ),
                            //           child:Center(
                            //             child:
                            //
                            //             FittedBox(
                            //               fit: BoxFit.contain,
                            //               child:
                            //                 Text("\u20B9${cartProducts[cartProducts
                            //                     .length -
                            //                     index - 1]
                            //                     .productPrice *
                            //                     cartProducts[cartProducts
                            //                         .length -
                            //                         index - 1]
                            //                         .qtyInCart}/-",
                            //                 style: const TextStyle(
                            //                   fontFamily: 'Montserrat',
                            //                   color: Colors.white,
                            //                   fontWeight: FontWeight.bold,
                            //                   fontSize: 36.0,
                            //                   // backgroundColor: Colors.white,
                            //                 ),
                            //               ),
                            //             ),
                            //
                            //             // Text(
                            //             //   "\u20B9${cartProducts[cartProducts
                            //             //       .length -
                            //             //       index - 1]
                            //             //       .productPrice *
                            //             //       cartProducts[cartProducts
                            //             //           .length -
                            //             //           index - 1]
                            //             //           .qtyInCart}/-",
                            //             //   style: const TextStyle(
                            //             //       color: Colors
                            //             //           .black,
                            //             //       fontSize: 24.0,
                            //             //       fontWeight: FontWeight
                            //             //           .bold,
                            //             //       fontFamily: "Montserrat"),),
                            //           ),
                            //           ),
                            //         )
                            //       ),
                            //     ],
                            //   ),
                            // ),
                          ],
                        ),
                      ));
                }),
          ),
        )
      // else
      //     SizedBox(
      //           height: appBar.preferredSize.height * 11,
      //           child: RawKeyboardListener(
      //             focusNode: stockOutwardInvoiceListFocusNode,
      //             onKey: _onEventKey,
      //             child: Listener(
      //                 onPointerSignal: (pointerSignal){
      //                   if(pointerSignal is PointerScrollEvent){
      //                     // do something when scrolled
      //                     print('Scrolled');
      //                   }
      //                 },
      //               child: ScrollablePositionedList.builder(
      //                   itemScrollController:
      //                       stockOutwardInvoiceListItemScrollController,
      //                   itemPositionsListener:
      //                       stockOutwardInvoiceListItemPositionsListener,
      //                   scrollOffsetController:
      //                       stockOutwardInvoiceListItemScrollOffsetController,
      //                   reverse: false,
      //                   initialScrollIndex: 0,
      //                   scrollDirection: Axis.vertical,
      //                   itemCount: stockOutwardInvoiceList.length,
      //                   itemBuilder: (BuildContext context, int index) {
      //                     return InkWell(
      //                         focusColor: Colors.blue,
      //                         hoverColor: Colors.blue,
      //                         onDoubleTap: (){
      //                           print('StockOutwardInvoiceList:Double Tap on Index:' + index.toString());
      //                           print(stockOutwardInvoiceList[index]['billedProducts']);
      //                         },
      //                         onTap: () {
      //                           print('StockOutwardInvoiceList:Clicked item $index');
      //                           // highlightedStockOutwardInvoiceListViewItemIndex = index;
      //                           // setState(() {
      //                           //
      //                           // });
      //
      //                         },
      //                         child:
      //                         Container(
      //                           key: stockOutwardInvoiceListItemKeys[index],
      //                           margin: const EdgeInsets.all(2.0),
      //                           decoration: BoxDecoration(
      //                               // color: (highlightedListViewItemIndex == index)
      //                               //     ? listViewItemHighlightedColor
      //                               //     : Colors.grey,
      //                               color: (stockOutwardInvoiceListFocusNode.hasFocus &&
      //                                   highlightedStockOutwardInvoiceListViewItemIndex ==
      //                                           index)
      //                                   ? Colors.blue
      //                                   : Colors.white,
      //                               borderRadius: const BorderRadius.all(
      //                                   Radius.circular(5.0)),
      //                               border: Border.all(color: Colors.blueGrey)),
      //                           child: Column(
      //                             children: [
      //                               SizedBox(
      //                                 height: 60,
      //                                 child: Row(
      //                                   children: <Widget>[
      //                                     Expanded(
      //                                       flex: 8,
      //                                       child: Column(children: <Widget>[
      //                                         // Expanded(
      //                                         //   flex: 2,
      //                                         //   child: Center(
      //                                         //     child: Text(
      //                                         //       stockOutwardInvoiceList[index]
      //                                         //               ['invoiceId']
      //                                         //           .toUpperCase(),
      //                                         //       maxLines: 3,
      //                                         //       style: const TextStyle(
      //                                         //           color: Colors.black,
      //                                         //           fontSize: 16.0,
      //                                         //           fontWeight:
      //                                         //               FontWeight.bold,
      //                                         //           fontFamily: "Montserrat"),
      //                                         //     ),
      //                                         //   ),
      //                                         // ),
      //                                         Expanded(
      //                                           flex: 2,
      //                                           child: SizedBox(
      //                                             height: 60,
      //                                             child: Row(
      //                                               children: [
      //                                                 Expanded(
      //                                                   flex: 2,
      //                                                   child: Padding(
      //                                                     padding:
      //                                                     const EdgeInsets
      //                                                         .all(2.0),
      //                                                     child: Container(
      //                                                       decoration: BoxDecoration(
      //                                                           shape: BoxShape
      //                                                               .rectangle,
      //                                                           borderRadius:
      //                                                           BorderRadius
      //                                                               .circular(
      //                                                               4.0),
      //                                                           border: Border.all(
      //                                                               color: Colors
      //                                                                   .black),
      //                                                           color:
      //                                                           (stockOutwardInvoiceListFocusNode.hasFocus &&
      //                                                               highlightedStockOutwardInvoiceListViewItemIndex ==
      //                                                                   index)
      //                                                               ? Colors.green
      //                                                               : Colors.grey),
      //                                                       child: Center(
      //                                                         child: FittedBox(
      //                                                           fit: BoxFit
      //                                                               .contain,
      //                                                           child: Text(
      //                                                             "${stockOutwardInvoiceList[index]['invoiceTime']}",
      //                                                             style:
      //                                                             const TextStyle(
      //                                                               fontFamily:
      //                                                               'Montserrat',
      //                                                               color: Colors
      //                                                                   .black,
      //                                                               fontWeight:
      //                                                               FontWeight
      //                                                                   .bold,
      //                                                               fontSize:
      //                                                               36.0,
      //                                                             ),
      //                                                           ),
      //                                                         ),
      //                                                       ),
      //                                                     ),
      //                                                   ),
      //                                                 ),
      //                                                 Expanded(
      //                                                   flex: 2,
      //                                                   child: Padding(
      //                                                     padding:
      //                                                     const EdgeInsets
      //                                                         .all(2.0),
      //                                                     child: Container(
      //                                                       decoration: BoxDecoration(
      //                                                           shape: BoxShape
      //                                                               .rectangle,
      //                                                           borderRadius:
      //                                                           BorderRadius
      //                                                               .circular(
      //                                                               4.0),
      //                                                           border: Border.all(
      //                                                               color: Colors
      //                                                                   .black),
      //                                                           color:
      //                                                           (stockOutwardInvoiceListFocusNode.hasFocus &&
      //                                                               highlightedStockOutwardInvoiceListViewItemIndex ==
      //                                                                   index)
      //                                                               ? Colors.green
      //                                                               : Colors.grey),
      //                                                       child: Center(
      //                                                         child: FittedBox(
      //                                                           fit: BoxFit
      //                                                               .contain,
      //                                                           child: Text(
      //                                                             "${stockOutwardInvoiceList[index]['stockOutwardValue'].toStringAsFixed(2)}",
      //                                                             style:
      //                                                             const TextStyle(
      //                                                               fontFamily:
      //                                                               'Montserrat',
      //                                                               color: Colors
      //                                                                   .black,
      //                                                               fontWeight:
      //                                                               FontWeight
      //                                                                   .bold,
      //                                                               fontSize:
      //                                                               36.0,
      //                                                             ),
      //                                                           ),
      //                                                         ),
      //                                                       ),
      //                                                     ),
      //                                                   ),
      //                                                 ),
      //                                                 Expanded(
      //                                                   flex: 2,
      //                                                   child: Padding(
      //                                                     padding:
      //                                                     const EdgeInsets
      //                                                         .all(2.0),
      //                                                     child: Container(
      //                                                       decoration: BoxDecoration(
      //                                                           shape: BoxShape
      //                                                               .rectangle,
      //                                                           borderRadius:
      //                                                           BorderRadius
      //                                                               .circular(
      //                                                               4.0),
      //                                                           border: Border.all(
      //                                                               color: Colors.black),
      //                                                           color:
      //                                                           (stockOutwardInvoiceListFocusNode.hasFocus &&
      //                                                               highlightedStockOutwardInvoiceListViewItemIndex ==
      //                                                                   index)
      //                                                               ? Colors.green
      //                                                               : Colors.grey),
      //                                                       child: Center(
      //                                                         child: FittedBox(
      //                                                           fit: BoxFit
      //                                                               .contain,
      //                                                           child: Text(
      //                                                             "${stockOutwardInvoiceList[index]['productCount']}",
      //                                                             style:
      //                                                             const TextStyle(
      //                                                               fontFamily:
      //                                                               'Montserrat',
      //                                                               color: Colors
      //                                                                   .black,
      //                                                               fontWeight:
      //                                                               FontWeight
      //                                                                   .bold,
      //                                                               fontSize:
      //                                                               36.0,
      //                                                             ),
      //                                                           ),
      //                                                         ),
      //                                                       ),
      //                                                     ),
      //                                                   ),
      //                                                 ),
      //                                                 Expanded(
      //                                                   flex: 2,
      //                                                   child: Padding(
      //                                                     padding:
      //                                                     const EdgeInsets
      //                                                         .all(2.0),
      //                                                     child: Container(
      //                                                       decoration: BoxDecoration(
      //                                                           shape: BoxShape
      //                                                               .rectangle,
      //                                                           borderRadius:
      //                                                           BorderRadius
      //                                                               .circular(
      //                                                               4.0),
      //                                                           border: Border.all(
      //                                                               color: Colors
      //                                                                   .black),
      //                                                           color:
      //                                                           (stockOutwardInvoiceListFocusNode.hasFocus &&
      //                                                               highlightedStockOutwardInvoiceListViewItemIndex ==
      //                                                                   index)
      //                                                               ? Colors.green
      //                                                               : Colors.grey),
      //                                                       child: Center(
      //                                                         child: FittedBox(
      //                                                           fit: BoxFit
      //                                                               .contain,
      //                                                           child: Text(
      //                                                             "${stockOutwardInvoiceList[index]['productBilledQty'].toStringAsFixed(2)}",
      //                                                             style:
      //                                                             const TextStyle(
      //                                                               fontFamily:
      //                                                               'Montserrat',
      //                                                               color: Colors
      //                                                                   .black,
      //                                                               fontWeight:
      //                                                               FontWeight
      //                                                                   .bold,
      //                                                               fontSize:
      //                                                               36.0,
      //                                                             ),
      //                                                           ),
      //                                                         ),
      //                                                       ),
      //                                                     ),
      //                                                   ),
      //                                                 ),
      //                                                 Expanded(
      //                                                   flex: 2,
      //                                                   child: Padding(
      //                                                     padding:
      //                                                     const EdgeInsets
      //                                                         .all(2.0),
      //                                                     child: Container(
      //                                                       decoration: BoxDecoration(
      //                                                           shape: BoxShape
      //                                                               .rectangle,
      //                                                           borderRadius:
      //                                                           BorderRadius
      //                                                               .circular(
      //                                                               4.0),
      //                                                           border: Border.all(
      //                                                               color: Colors
      //                                                                   .black),
      //                                                           color:
      //                                                           (stockOutwardInvoiceListFocusNode.hasFocus &&
      //                                                               highlightedStockOutwardInvoiceListViewItemIndex ==
      //                                                                   index)
      //                                                               ? Colors.green
      //                                                               : Colors.grey),
      //                                                       child: Center(
      //                                                         child: FittedBox(
      //                                                           fit: BoxFit
      //                                                               .contain,
      //                                                           child: Text(
      //                                                             "${stockOutwardInvoiceList[index]['paymentMode']}",
      //                                                             style:
      //                                                             const TextStyle(
      //                                                               fontFamily:
      //                                                               'Montserrat',
      //                                                               color: Colors
      //                                                                   .black,
      //                                                               fontWeight:
      //                                                               FontWeight
      //                                                                   .bold,
      //                                                               fontSize:
      //                                                               36.0,
      //                                                             ),
      //                                                           ),
      //                                                         ),
      //                                                       ),
      //                                                     ),
      //                                                   ),
      //                                                 ),
      //                                               ],
      //                                             ),
      //                                           ),
      //                                         ),
      //                                       ]),
      //                                     ),
      //                                   ],
      //                                 ),
      //                               ),
      //                               // SizedBox(
      //                               //   height:60,
      //                               //   child: Row(
      //                               //     children: [
      //                               //       Expanded(
      //                               //         flex:2,
      //                               //       child: Padding(
      //                               //         padding: const EdgeInsets.all(2.0),
      //                               //         child: Container(
      //                               //           decoration: BoxDecoration(
      //                               //             shape: BoxShape.rectangle,
      //                               //             borderRadius:
      //                               //             BorderRadius.circular(4.0),
      //                               //             border: Border.all(color: Colors.black),
      //                               //               color:Colors.grey
      //                               //           ),
      //                               //         child:Center(
      //                               //         child:
      //                               //         FittedBox(
      //                               //           fit: BoxFit.contain,
      //                               //           child: Text("\u20B9${cartProducts[cartProducts.length -  index - 1].productPrice}/-",
      //                               //             style: const TextStyle(
      //                               //               fontFamily: 'Montserrat',
      //                               //               color: Colors.white,
      //                               //               fontWeight: FontWeight.bold,
      //                               //               fontSize: 36.0,
      //                               //             ),
      //                               //           ),
      //                               //         ),
      //                               //
      //                               //         ),
      //                               //         ),
      //                               //       ),
      //                               //       ),
      //                               //       Expanded(
      //                               //         flex:4,
      //                               //         child:  Padding(
      //                               //           padding: const EdgeInsets.all(2.0),
      //                               //           child: Container(
      //                               //             //margin: new EdgeInsets.only(left: 46.0),
      //                               //             decoration: BoxDecoration(
      //                               //               shape: BoxShape.rectangle,
      //                               //               borderRadius:
      //                               //               BorderRadius.circular(4.0),
      //                               //               border: Border.all(color: Colors.black),
      //                               //               color:Colors.grey
      //                               //             ),
      //                               //             child: Center(
      //                               //               child:
      //                               //               FittedBox(
      //                               //                 fit: BoxFit.contain,
      //                               //                 child: Text('${cartProducts[cartProducts
      //                               //                     .length -
      //                               //                     index - 1]
      //                               //                     .qtyInCart}',
      //                               //                   style: const TextStyle(
      //                               //                     fontFamily: 'Montserrat',
      //                               //                     color: Colors.white,
      //                               //                     fontWeight: FontWeight.bold,
      //                               //                     fontSize: 36.0,
      //                               //                   ),
      //                               //                 ),
      //                               //               ),
      //                               //             ),
      //                               //           ),
      //                               //         ),
      //                               //       ),
      //                               //       Expanded(
      //                               //         flex:6,
      //                               //         child:
      //                               //         Padding(
      //                               //           padding: const EdgeInsets.all(2.0),
      //                               //           child: Container(
      //                               //           //margin: new EdgeInsets.only(left: 46.0),
      //                               //           decoration: BoxDecoration(
      //                               //             shape: BoxShape.rectangle,
      //                               //             borderRadius:
      //                               //             BorderRadius.circular(8.0),
      //                               //             border: Border.all(color: Colors.black),
      //                               //             color:Colors.grey
      //                               //           ),
      //                               //           child:Center(
      //                               //             child:
      //                               //
      //                               //             FittedBox(
      //                               //               fit: BoxFit.contain,
      //                               //               child:
      //                               //                 Text("\u20B9${cartProducts[cartProducts
      //                               //                     .length -
      //                               //                     index - 1]
      //                               //                     .productPrice *
      //                               //                     cartProducts[cartProducts
      //                               //                         .length -
      //                               //                         index - 1]
      //                               //                         .qtyInCart}/-",
      //                               //                 style: const TextStyle(
      //                               //                   fontFamily: 'Montserrat',
      //                               //                   color: Colors.white,
      //                               //                   fontWeight: FontWeight.bold,
      //                               //                   fontSize: 36.0,
      //                               //                   // backgroundColor: Colors.white,
      //                               //                 ),
      //                               //               ),
      //                               //             ),
      //                               //
      //                               //             // Text(
      //                               //             //   "\u20B9${cartProducts[cartProducts
      //                               //             //       .length -
      //                               //             //       index - 1]
      //                               //             //       .productPrice *
      //                               //             //       cartProducts[cartProducts
      //                               //             //           .length -
      //                               //             //           index - 1]
      //                               //             //           .qtyInCart}/-",
      //                               //             //   style: const TextStyle(
      //                               //             //       color: Colors
      //                               //             //           .black,
      //                               //             //       fontSize: 24.0,
      //                               //             //       fontWeight: FontWeight
      //                               //             //           .bold,
      //                               //             //       fontFamily: "Montserrat"),),
      //                               //           ),
      //                               //           ),
      //                               //         )
      //                               //       ),
      //                               //     ],
      //                               //   ),
      //                               // ),
      //                             ],
      //                           ),
      //                         ));
      //                   }),
      //             ),
      //           ),
      //         ),
            ]),
          ),
        ));
  }
}
