import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:ansimart/confirm-product-stock-reset.dart';
import 'package:ansimart/reset-product-stock-position.dart';
import 'package:ansimart/retrieve-and-show-product-stock-inward-history.dart';
import 'package:ansimart/show-product-options.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';

import 'inventory-manager-show-product-stock-position.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
import 'main.dart';

Map<String, dynamic> skuToReset = {};
late int stockPositionSKUToReset;
bool resetProductStockPositionEnabled = false;
Map<int, stockPositionProductDetails> stockPositionMap = {};
Map<int, stockPositionProductDetails> filteredStockPositionMap = {};
List<stockPositionProductDetails> stockPositionList = [];
List<stockPositionProductDetails> filteredStockPositionList = [];
bool retrievingStockPosition = false;
bool productStockPositionResetInProgress = false;

class StockPositionLive extends StatefulWidget {
  const StockPositionLive({super.key});

  @override
  _StockPositionLiveState createState() => _StockPositionLiveState();
}

class _StockPositionLiveState extends State<StockPositionLive> {
  String stockPositionSearchTextInput = '';
  TextEditingController stockPositionSearchTextEditingController =  new TextEditingController();

  final ItemPositionsListener inwardItemsPositionsListener =
  ItemPositionsListener.create();
  int highlightedStockPositionListViewItemIndex = 0;

  final ItemScrollController stockPositionListItemScrollController =
  ItemScrollController();
  final ScrollOffsetController stockPositionListItemScrollOffsetController =
  ScrollOffsetController();
  final ItemPositionsListener stockPositionListItemPositionsListener =
  ItemPositionsListener.create();


  // int stockPositionProductCount = 0;
  // double stockPositionProductQty = 0;
  // double stockPositionValue = 0;

  int stockPositionCount = 0;
  double stockPositionQty = 0.0;
  double stockPositionValue = 0;


  int filteredStockPositionCount = 0;
  double filteredStockPositionQty = 0.0;
  double filteredStockPositionValue = 0;

  FocusNode stockPositionListFocusNode = FocusNode();
  FocusNode stockPositionSearchTextFormFieldFocusNode = FocusNode();
  FocusNode stockPositionSearchTextInputFocusNode = FocusNode();
  FocusNode stockPositionEndDateButtonFocusNode = FocusNode();
  FocusNode stockPositionEndDateButtonContainerFocusNode = FocusNode();

  FocusNode stockPositionStartDateButtonFocusNode = FocusNode();
  FocusNode stockPositionStartDateButtonContainerFocusNode = FocusNode();

  FocusNode stockPositionRefreshButtonFocusNode = FocusNode();
  FocusNode stockPositionRefreshButtonContainerFocusNode = FocusNode();

  Future<void> _onEventKey(RawKeyEvent event) async {
    return;
  }

  // getStockPosition()
  // {
  //   print('getStockPosition:Retrieving StockPosition');
  //   DatabaseReference ref = FirebaseDatabase.instance
  //       .ref('stores/KIRANAWALA_STORE_11/stockPosition/');
  //
  //   // Get the Stream
  //   Stream<DatabaseEvent> stream = ref.onValue;
  //
  //   // Subscribe to the stream!
  //   stream.listen((DatabaseEvent databaseEvent) {
  //     print('getStockOutwardProductsForDate:Event Type: ${databaseEvent.type}'); // DatabaseEventType.value;
  //     print('getStockOutwardProductsForDate:Snapshot: ${databaseEvent.snapshot}'); // DataSnapshot
  //     // print(databaseEvent);
  //     if (databaseEvent != null && databaseEvent.snapshot.value != null) {
  //
  //       // productSnapshotMap = databaseEvent.snapshot.value as Map;
  //       // print(databaseEvent.snapshot.value);
  //       Map<dynamic, dynamic> singleProductStockOutwardMap = databaseEvent.snapshot.value as Map;
  //       Map<String, dynamic> stockPositionMap = {};
  //       if(stockOutwardMapByDate.containsKey(dateAsYYYYMMDD)){
  //         if(daysProcessed > 0) {
  //           daysProcessed = daysProcessed - 1;
  //         }
  //         else
  //         {
  //           daysProcessed = 0;
  //         }
  //         stockOutwardMapByDate.remove(dateAsYYYYMMDD);
  //         stockOutwardMap = {};
  //       }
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
  //           double stockOutwardQty = stockOutwardEntry['productBilledQty'] + value['productBilledQty'];
  //           stockOutwardEntry['productBilledQty'] = stockOutwardQty;
  //           stockOutwardMap.remove(value['productCode']);
  //           stockOutwardMap[value['productCode']] = stockOutwardEntry;
  //
  //           l_stockOutwardProductQty = l_stockOutwardProductQty + value['productBilledQty'];
  //           l_stockOutwardValue = l_stockOutwardValue +
  //               (stockOutwardEntry['productPrice'] * value['productBilledQty']);
  //         } else {
  //
  //           stockOutwardMap[value['productCode']] = value;
  //
  //           dynamic l_stockOutwardEntry = stockOutwardMap[value['productCode']];
  //           l_stockOutwardProductCount = l_stockOutwardProductCount + 1;
  //           l_stockOutwardProductQty = l_stockOutwardProductQty + value['productBilledQty'];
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
  //       {
  //         stockOutwardProductMap = {};
  //         stockOutwardProductCount = 0;
  //         stockOutwardProductQty = 0;
  //         stockOutwardValue = 0;
  //
  //         print('Stock Outward Retrieved Successfully For All Dates');
  //         print(stockOutwardMapByDate.length);
  //
  //         print('Started: Aggregating Stock Outward For Selected Period');
  //         stockOutwardMapByDate.forEach((key, value) {
  //           print('Processing Now -> Date: ' + key.toString() + '-> Stock Outward Product Count:' + value.length.toString());
  //           Map<String, dynamic> stockOutwardProductMapForDate = value;
  //           // print(value);
  //           stockOutwardProductMapForDate.forEach((key, value) {
  //             // print(value);
  //             if (stockOutwardProductMap.containsKey(value['productCode'])) {
  //               dynamic stockOutwardEntry = stockOutwardProductMap[value['productCode']];
  //               double stockOutwardQty = stockOutwardEntry['productBilledQty'] +
  //                   value['productBilledQty'];
  //               stockOutwardEntry['productBilledQty'] = stockOutwardQty;
  //               stockOutwardMap[value['productCode']] = stockOutwardEntry;
  //
  //               stockOutwardProductQty =
  //                   stockOutwardProductQty + value['productBilledQty'];
  //               stockOutwardValue = stockOutwardValue +
  //                   (stockOutwardEntry['productPrice'] * value['productBilledQty']);
  //             }
  //             else
  //             {
  //               stockOutwardProductMap[value['productCode']] = value;
  //
  //               dynamic stockOutwardEntry = stockOutwardProductMap[value['productCode']];
  //               stockOutwardProductCount = stockOutwardProductCount + 1;
  //               stockOutwardProductQty =
  //                   stockOutwardProductQty + value['productBilledQty'];
  //               stockOutwardValue = stockOutwardValue +
  //                   stockOutwardEntry['productPrice'] * value['productBilledQty'];
  //             }
  //           });
  //         });
  //
  //         print('Finished: Aggregating Stock Outward For Selected Period');
  //
  //         stockOutwardProductList = [];
  //         stockOutwardProductMap.forEach((key, value) {
  //           stockOutwardProductList.add(value);
  //         });
  //
  //         stockOutwardSearchTextResultList = [];
  //         stockOutwardProductList.reversed.forEach((element) {
  //           stockOutwardSearchTextResultList.add(element);
  //         });
  //
  //         print('Total Stock Outward Product Count For the Selected Period: ' + stockOutwardProductCount.toString());
  //         print('Total Stock Outward Product Qty For the Selected Period: ' + stockOutwardProductQty.toString());
  //         print('Total Stock Outward Value For the Selected Period: ' + stockOutwardValue.toString());
  //
  //         stockOutwardSearchTextResultValue = stockOutwardValue;
  //         stockOutwardSearchTextResultCount = stockOutwardProductCount;
  //         stockOutwardSearchTextResultQty = stockOutwardProductQty;
  //
  //         setState(() {
  //
  //         });
  //
  //         // setState(() {
  //         // scrollToStockOutwardListItem(0);
  //         // });
  //
  //         // if (stockOutwardProductList.length > 0) {
  //         //   FocusScope.of(context).requestFocus(
  //         //       stockOutwardListFocusNode);
  //         //
  //         //   highlightedStockOutwardListViewItemIndex = 0;
  //         //   setState(() {
  //         //     scrollToStockOutwardListItem(highlightedStockOutwardListViewItemIndex);
  //         //   });
  //         // }
  //       }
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

  retrieveStockPositionSnapshot() {
    retrievingStockPosition = true;
    setState(() {

    });

    print('StockPosition -> InitState -> stockInwardForDate:Retrieving Stock Position');

    FirebaseDatabase.instance
        .ref('stockPosition/').get().then((DataSnapshot dataSnapshot){
          if(dataSnapshot != null && dataSnapshot.value !=null) {
            stockPositionList = [];
            filteredStockPositionList = [];

            Map<dynamic, dynamic> stockPositionSnapshotMap = dataSnapshot.value as Map;

            print(
                'StockPosition -> InitState -> Stock Position Snapshot Map Size:' + stockPositionSnapshotMap.length.toString());

            stockPositionSnapshotMap.forEach((key, value) {

              String recentStockOutwardDate = 'N/A';
              String recentStockOutwardTime = 'N/A';
              String recentStockOutwardTimeStamp = 'N/A';
              int recentStockOutwardTimeAsMilliSecondsSinceEpoch = 0;

              num stockInwardTillDate = 0;
              num stockOutwardTillDate = 0;
              String recentStockInwardDate = 'N/A';
              String recentStockInwardTime = 'N/A';
              String recentStockPositionResetDate = 'N/A';
              String recentStockPositionResetTime  = 'N/A';
              num recentStockInwardQty = 0;

              if(value['stockInwardTillDate'] != null)
              {
                stockInwardTillDate = num.parse(value['stockInwardTillDate'].toString());
              }

              if(value['stockOutwardTillDate'] != null)
              {
                stockOutwardTillDate = num.parse(value['stockOutwardTillDate'].toString());
              }

              if(value['recentStockInwardDate'] != null)
              {
                recentStockInwardDate = value['recentStockInwardDate'].toString().toUpperCase();
              }
              if(value['recentStockInwardTime'] != null)
              {
                recentStockInwardTime = value['recentStockInwardTime'].toString().toUpperCase();
              }
              if(value['recentStockPositionResetDate'] != null)
              {
                recentStockPositionResetDate = value['recentStockPositionResetDate'].toString().toUpperCase();
              }
              if(value['recentStockPositionResetTime'] != null)
              {
                recentStockPositionResetTime = value['recentStockPositionResetTime'].toString().toUpperCase();
              }


              if(value['recentStockOutwardDate'] != null)
                {
                  recentStockOutwardDate = value['recentStockOutwardDate'].toString().toUpperCase();
                }

              if(value['recentStockOutwardTime'] != null)
              {
                recentStockOutwardTime = value['recentStockOutwardTime'].toString().toUpperCase();
              }

              if(value['recentStockOutwardTimeStamp'] != null)
              {
                recentStockOutwardTimeStamp = value['recentStockOutwardTimeStamp'].toString().toUpperCase();
              }

              if(value['recentStockOutwardTimeAsMilliSecondsSinceEpoch'] != null && value['recentStockOutwardTimeAsMilliSecondsSinceEpoch'] != 'N/A')
              {
                recentStockOutwardTimeAsMilliSecondsSinceEpoch = int.parse(value['recentStockOutwardTimeAsMilliSecondsSinceEpoch'].toString());
              }

              if(value['recentStockInwardQty'] != null && value['recentStockInwardQty'] != 'N/A')
              {
                recentStockInwardQty = num.parse(value['recentStockInwardQty'].toString());
              }


              if (value['productName'] != null) {
                // print(value);
                stockPositionProductDetails l_stockPositionProductDetails = stockPositionProductDetails
                  (
                  value['productName'],
                  value['productPrice'],
                  int.parse(value['productSKU'].toString()),
                  value['productBarCode'],
                  value['productImageURL'],
                  value['productCategory'],
                  value['productBrand'],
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
                  // value['productRecentStockOutwardDate'],
                  //     value['productRecentStockOutwardTime'],
                  // value['productRecentStockOutwardTimeStamp'],
                  // value['productRecentStockOutwardTimeAsMilliSecondsSinceEpoch'],
                  //     value['productStockInwardTillDate'],
                  // value['productStockOutwardTillDate'],
                  //   value['productStockInwardDate'],
                  //   value['productStockInwardTime'],
                  //   value['productRecentStockPositionDate'],
                  //   value['productRecentStockPositionTime'],
                  'ACTIVE',
                      'INACTIVE'
                );
                stockPositionMap[int.parse(value['productSKU'].toString())] = l_stockPositionProductDetails;
                filteredStockPositionMap[int.parse(value['productSKU'].toString())] = l_stockPositionProductDetails;
                stockPositionList.add(l_stockPositionProductDetails);
                filteredStockPositionList.add(l_stockPositionProductDetails);
              }
            });

            print('StockPosition -> InitState -> SKU to Stock Position Map Length:' +
                stockPositionMap.length.toString());
            // filteredStockPositionList = stockPositionList;
            print('StockPosition -> InitState -> SKU Stock Position List Length:' +
                stockPositionList.length.toString());
            print('StockPosition -> InitState -> Filtered SKU Stock Position List Length:' +
                filteredStockPositionList.length.toString());
            // print(filteredStockPositionList);

            // filteredStockPositionList.sort((dynamic a, dynamic b) {
            //   // print(a);
            //   // print(a['milliSecondsSinceEpoch']);
            //   // print(b);
            //   // print(b['milliSecondsSinceEpoch']);
            //   return (
            //       b['recentStockOutwardTimeAsMilliSecondsSinceEpoch']
            //           .compareTo(
            //           a['recentStockOutwardTimeAsMilliSecondsSinceEpoch'])
            //   );
            // });

            stockPositionCount = stockPositionList.length;
            filteredStockPositionCount = filteredStockPositionList.length;
            // filteredStockPositionList.forEach((element) {
            //   print(element['productName']);
            // });
            setState(() {

            });
          }
    });
  }


  retrieveStockPosition() {
    retrievingStockPosition = true;
    setState(() {

    });

    print('StockPosition -> InitState -> stockInwardForDate:Retrieving Stock Position');

   DatabaseReference ref = FirebaseDatabase.instance
          .ref('stockPosition/');

      // Get the Stream
      Stream<DatabaseEvent> stream = ref.onValue;

      // Subscribe to the stream!
      stream.listen((DatabaseEvent databaseEvent) {
        print('getStockOutwardProductsForDate:Event Type: ${databaseEvent.type}'); // DatabaseEventType.value;
        print('getStockOutwardProductsForDate:Snapshot: ${databaseEvent.snapshot}'); // DataSnapshot
        // print(databaseEvent);
      if (databaseEvent != null && databaseEvent.snapshot.value != null) {
        stockPositionList = [];
        filteredStockPositionList = [];

        Map<dynamic, dynamic> stockPositionSnapshotMap = databaseEvent.snapshot.value as Map;

        print(
            'StockPosition -> InitState -> Stock Position Snapshot Map Size:' + stockPositionSnapshotMap.length.toString());

        stockPositionSnapshotMap.forEach((key, value) {
          if (value['recentStockOutwardTimeAsMilliSecondsSinceEpoch'] != null &&
              value['productName'] != null) {
            // print(value);
            stockPositionProductDetails l_stockPositionProductDetails = stockPositionProductDetails
              (
                value['productName'],
                value['productPrice'],
                int.parse(value['productSKU'].toString()),
                value['productBarCode'],
                value['productImageURL'],
                value['productCategory'],
                value['productBrand'],
                'N/A',
                'N/A',
                'N/A',
                0,
                0,
                0,
                'N/A',
                'N/A',
                'N/A',
                'N/A',
            0,
                0,
                'N/A',
                'N/A',
            'INACTIVE'
            // value['productRecentStockOutwardDate'],
            //     value['productRecentStockOutwardTime'],
            // value['productRecentStockOutwardTimeStamp'],
            // value['productRecentStockOutwardTimeAsMilliSecondsSinceEpoch'],
            //     value['productStockInwardTillDate'],
            // value['productStockOutwardTillDate'],
            //   value['productStockInwardDate'],
            //   value['productStockInwardTime'],
            //   value['productRecentStockPositionDate'],
            //   value['productRecentStockPositionTime'],
              'ACTIVE',
              'INACTIVE'
            );
            stockPositionMap[int.parse(value['productSKU'].toString())] = l_stockPositionProductDetails;
            filteredStockPositionMap[int.parse(value['productSKU'].toString())] = l_stockPositionProductDetails;
            stockPositionList.add(l_stockPositionProductDetails);
            filteredStockPositionList.add(l_stockPositionProductDetails);
          }
        });

        print('StockPosition -> InitState -> SKU to Stock Position Map Length:' +
            stockPositionMap.length.toString());
        // filteredStockPositionList = stockPositionList;
        print('StockPosition -> InitState -> SKU Stock Position List Length:' +
            stockPositionList.length.toString());
        print('StockPosition -> InitState -> Filtered SKU Stock Position List Length:' +
            filteredStockPositionList.length.toString());
        // print(filteredStockPositionList);

        // filteredStockPositionList.sort((dynamic a, dynamic b) {
        //   // print(a);
        //   // print(a['milliSecondsSinceEpoch']);
        //   // print(b);
        //   // print(b['milliSecondsSinceEpoch']);
        //   return (
        //       b['recentStockOutwardTimeAsMilliSecondsSinceEpoch']
        //           .compareTo(
        //           a['recentStockOutwardTimeAsMilliSecondsSinceEpoch'])
        //   );
        // });

        stockPositionCount = stockPositionList.length;
        filteredStockPositionCount = filteredStockPositionList.length;
        // filteredStockPositionList.forEach((element) {
        //   print(element['productName']);
        // });
        setState(() {

        });
      }

    });

  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    retrieveStockPositionSnapshot();
  }

  Future<void> onEventKey(RawKeyEvent event) async {
    return;
  }

  final GlobalKey<AnimatedListState> listKey = GlobalKey<AnimatedListState>();
  final GlobalKey<RefreshIndicatorState> _refreshIndicatorKey =
  new GlobalKey<RefreshIndicatorState>();

  Future scrollToStockPositionListItem(int index) async {
    stockPositionListItemScrollController.scrollTo(
        index: index, duration: Duration(seconds: 1));
  }

  Future jumpToStockPositionListItem(int index) async {
    stockPositionListItemScrollController.jumpTo(index: index,alignment: 0);
  }


  @override
  Widget build(BuildContext context) {
    AppBar appBar = AppBar(
      automaticallyImplyLeading: false,
      backgroundColor: Colors.blueAccent,
      // leading: IconButton(
      //   icon: Icon(Icons.arrow_back,color: Colors.white,),
      //   onPressed: () {
      //     Navigator.of(context).pop();
      //   },
      // ),
      actions: [
        IconButton(
          icon:Icon(Icons.refresh_outlined,),
          color:Colors.white,
          onPressed: (){
            retrieveStockPositionSnapshot();
          },
        )
      ],
      centerTitle: true,
      title: Container(
        margin: const EdgeInsets.all(2.0),
        // decoration: BoxDecoration(
        // borderRadius: const BorderRadius.all(Radius.circular(10.0)),
        // border: Border.all(color: Colors.red)),

        child:
        Text(
          'STOCK POSITION',
          style: const TextStyle(
            fontFamily: 'Montserrat',
            color: Colors.white,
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

              if (stockPositionListFocusNode.hasFocus) {
                print(
                    'FocusScope:_scrollablePositionedListFocusNode.hasFocus:' +
                        stockPositionListFocusNode.hasFocus.toString());
                if (filteredStockPositionList.length > 0) {
                  highlightedStockPositionListViewItemIndex =
                      highlightedStockPositionListViewItemIndex + 1;
                  if (highlightedStockPositionListViewItemIndex ==
                      filteredStockPositionList.length) {
                    highlightedStockPositionListViewItemIndex = 0;
                  }

                  setState(() {
                    jumpToStockPositionListItem(
                        highlightedStockPositionListViewItemIndex);
                    // scrollToStockOutwardListItem(
                    //     highlightedStockOutwardListViewItemIndex);
                  });
                }
              }
              else {
                // _scrollablePositionedListFocusNode.requestFocus();
                if (stockPositionList.length > 0) {
                  FocusScope.of(context)
                      .requestFocus(stockPositionListFocusNode);

                  setState(() {
                    highlightedStockPositionListViewItemIndex = 0;
                    jumpToStockPositionListItem(
                        highlightedStockPositionListViewItemIndex);
                  });
                }
              }

              print('FocusScope -> Focus ->arrowDown:Handled');
              return KeyEventResult.handled;
            }
            if (event.isKeyPressed(LogicalKeyboardKey.arrowUp)) {
              print('FocusScope:Arrow Key Up Pressed.');
              if (stockPositionListFocusNode.hasFocus) {
                print(
                    'FocusScope:_scrollablePositionedListFocusNode.hasFocus:' +
                        stockPositionListFocusNode.hasFocus.toString());
                if (filteredStockPositionList.length > 0) {
                  highlightedStockPositionListViewItemIndex =
                      highlightedStockPositionListViewItemIndex - 1;
                  if (highlightedStockPositionListViewItemIndex < 0) {
                    highlightedStockPositionListViewItemIndex =
                        filteredStockPositionList.length - 1;
                  }
                  setState(() {
                    jumpToStockPositionListItem(
                        highlightedStockPositionListViewItemIndex);
                    // scrollToStockOutwardListItem(
                    //     highlightedStockOutwardListViewItemIndex);
                  });
                }
              }
              else {
                if (stockPositionSearchTextInputFocusNode.hasFocus) {
                  if (filteredStockPositionList.length > 0) {
                    FocusScope.of(context)
                        .requestFocus(stockPositionListFocusNode);

                    highlightedStockPositionListViewItemIndex =
                        filteredStockPositionList.length - 1;
                    setState(() {
                      jumpToStockPositionListItem(
                          highlightedStockPositionListViewItemIndex);
                    });
                  }
                }
              }
              print('FocusScope -> Focus ->arrowUp:Handled');
              return KeyEventResult.handled;
            }
            if (event.isKeyPressed(LogicalKeyboardKey.tab)) {
              print('FocusScope -> Focus ->Tab -> Captured');
              if (stockPositionSearchTextInputFocusNode.hasFocus) {
                print('stockOutwardSearchTextInputFocusNode.hasFocus' +
                    stockPositionSearchTextInputFocusNode.hasFocus.toString());
                FocusScope.of(context).requestFocus(
                    stockPositionStartDateButtonFocusNode);
                setState(() {});
              }

              return KeyEventResult.handled;
            }
            if (event.isKeyPressed(LogicalKeyboardKey.escape)) {
              print('FocusScope -> Focus ->Escape:Handled');
              if(stockPositionListFocusNode.hasFocus) {
                print('FocusScope:stockPositionListFocusNode.hasFocus.hasFocus' + stockPositionListFocusNode.hasFocus.toString());
                // searchTextInput = '';
                // searchTextInputTextEditingController.text = '';

                FocusScope.of(context).requestFocus(stockPositionSearchTextInputFocusNode);

                if(filteredStockPositionList.length > 0) {
                  highlightedStockPositionListViewItemIndex = 0;

                  setState(() {
                    scrollToStockPositionListItem(highlightedStockPositionListViewItemIndex);
                  });
                }
              }
              else if(stockPositionSearchTextInputFocusNode.hasFocus)
              {
                if(stockPositionSearchTextInput.length > 0 )
                {
                  print('InventoryManagerTextBasedProductLookup -> Escape -> searchTextInputFocusNode -> textBasedSearchResultList' + filteredStockPositionList.length.toString() );
                  print('InventoryManagerTextBasedProductLookup -> Escape -> searchTextInputFocusNode -> imProductBasicDetailsList' + stockPositionList.length.toString() );
                  stockPositionSearchTextInput = '';
                  stockPositionSearchTextEditingController.text = '';
                  // textBasedSearchResultList = imProductBasicDetailsList;

                  stockPositionList.clear();
                  filteredStockPositionList.clear();
                  stockPositionMap.forEach((key, value) {
                    stockPositionList.add(value);
                    filteredStockPositionList.add(value);
                  });
                  // textBasedSearchResultList =
                  //     imProductBasicDetailsList;
                  setState(() {

                  });

                  FocusScope.of(context).requestFocus(stockPositionSearchTextInputFocusNode);
                  setState(() {

                  });
                }
                else
                {
                  print('InventoryManagerTextBasedProductLookup -> Escape -> searchTextInputFocusNode -> textBasedSearchResultList' + filteredStockPositionList.length.toString() );
                  print('InventoryManagerTextBasedProductLookup -> Escape -> searchTextInputFocusNode -> imProductBasicDetailsList' + stockPositionList.length.toString() );

                  stockPositionMap.forEach((kev, element) {
                    filteredStockPositionList.add(element);
                  });

                  filteredStockPositionValue =
                      stockPositionValue;
                  filteredStockPositionCount =
                      stockPositionCount;

                  FocusScope.of(context)
                      .requestFocus(
                      stockPositionSearchTextInputFocusNode);
                  setState(() {});
                }

              }

              // if (stockPositionListFocusNode.hasFocus) {
              //   print('Stock Position List Focus Node Has Focus -> ' + stockPositionListFocusNode.hasFocus.toString());
              //   if (highlightedStockPositionListViewItemIndex > 0) {
              //     highlightedStockPositionListViewItemIndex = 0;
              //     jumpToStockPositionListItem(
              //         highlightedStockPositionListViewItemIndex);
              //   }
              //   else {
              //     stockPositionSearchTextInput = '';
              //     filteredStockPositionList = stockPositionList;
              //     filteredStockPositionValue = stockPositionValue;
              //     filteredStockPositionCount = stockPositionCount;
              //
              //     filteredStockPositionList.sort((a, b) {
              //       return (
              //           b.productRecentStockOutwardTimeAsMilliSecondsSinceEpoch
              //               .compareTo(
              //               a.productRecentStockOutwardTimeAsMilliSecondsSinceEpoch)
              //       );
              //     });
              //
              //     FocusScope.of(context)
              //         .requestFocus(stockPositionSearchTextInputFocusNode);
              //     setState(() {});
              //   }
              //   // scrollToStockOutwardListItem(0);
              //
              // }
              // if (stockPositionSearchTextInputFocusNode.hasFocus) {
              //   print('Stock Position Search Text Input Focus Node Has Focus -> ' + stockPositionSearchTextInputFocusNode.hasFocus.toString());
              //   if (stockPositionSearchTextInput.isNotEmpty) {
              //     stockPositionSearchTextInput = '';
              //     stockPositionSearchTextEditingController.text =
              //         stockPositionSearchTextInput;
              //
              //     filteredStockPositionList = [];
              //     filteredStockPositionValue = 0.00;
              //     filteredStockPositionCount = 0;
              //   }
              //
              //   if (stockPositionSearchTextInput.isEmpty) {
              //     stockPositionMap.forEach((kev, element) {
              //       filteredStockPositionList.add(element);
              //     });
              //
              //     filteredStockPositionValue =
              //         stockPositionValue;
              //     filteredStockPositionCount =
              //         stockPositionCount;
              //   }
              //
              //   FocusScope.of(context)
              //       .requestFocus(stockPositionSearchTextInputFocusNode);
              //   setState(() {});
              // }
              return KeyEventResult.handled;
            }
            if (event.isKeyPressed(LogicalKeyboardKey.enter) ||
                event.isKeyPressed(LogicalKeyboardKey.numpadEnter)) {
              print('FocusScope -> Focus ->Enter -> Captured');
              print('clicked item $highlightedStockPositionListViewItemIndex');

              setState(() {});
              stockPositionSKUToReset = filteredStockPositionList[highlightedStockPositionListViewItemIndex].productSKU;
              print('Selected SKU:');
              print(stockPositionSKUToReset);
              // Navigator.of(context).push<dynamic>(
              //     MaterialPageRoute(builder: (BuildContext context){
              //       return RetrieveAndShowProductStockInwardHistory();
              //     })
              // );

              Future<void> future = showModalBottomSheet(
                  context: context,
                  builder: (BuildContext context) {
                    return BottomSheet(
                        onClosing: () {

                        },
                        builder: (BuildContext context) {
                          return ProductOptionsModalBottomSheet();
                        });
                  });
              future.then((dynamic value) {
                print(
                    'Product Stock Position Reset Modal Bottom Sheet Returned:resetProductStocPositionEnabled' +
                        resetProductStockPositionEnabled
                            .toString());
                print(
                    'Product Stock Position Reset Modal Bottom Sheet Returned:value' +
                        value.toString());

                if (resetProductStockPositionEnabled) {
                  setState(() {
                    productStockPositionResetInProgress =
                    true;
                  });
                  print(
                      'Product Stock Position being reset to Defaults(0:0)');
                  Navigator.of(context).push<dynamic>(
                      MaterialPageRoute(builder: (
                          BuildContext context) {
                        return ResetProductStockPosition();
                      }
                      )).then((value) {
                    setState(() {
                      // productStockPositionResetInProgress = false;
                    });
                    // retrieveStockPosition();
                  });
                }
                if (showProductStockInwardHistoryEnabled) {
                  print(
                      'Showing Product Stock Inward History');
                  Navigator.of(context).push<dynamic>(
                      MaterialPageRoute(builder: (
                          BuildContext context) {
                        return RetrieveAndShowProductStockInwardHistory();
                      }
                      )
                  );
                }
                setState(() {
                  // processingCartUpdate = false;
                });
              });
              return KeyEventResult.handled;
            }
            return KeyEventResult.ignored;
          },
          child: Scaffold(
              appBar: appBar,
              body:
              // Container(
              //   margin: const EdgeInsets.all(2.0),
              //   decoration: BoxDecoration(
              //     // color: (highlightedListViewItemIndex == index)
              //     //     ? listViewItemHighlightedColor
              //     //     : Colors.grey,
              //       color:(highlightedCategoryProductsListItemIndex == index && categoryProductListFocusNode.hasFocus) ? Colors.lightGreen:
              //       ((highlightedCategoryProductsListItemIndex == index && categoryProductSearchTextInputFocusNode.hasFocus) ? Colors.blue:Colors.white),
              //       borderRadius:
              //       const BorderRadius.all(Radius.circular(5.0)),
              //       border: Border.all(color: Colors.blueGrey)),
              //   child: Column(
              //     children: [
              //       SizedBox(
              //         height: appBar.preferredSize.height * 2,
              //         child:
              //         Row(
              //             children: <Widget>[
              //               Expanded(
              //                 flex: 4,
              //                 child: Padding(
              //                   padding: const EdgeInsets.all(8.0),
              //                   child: Container(
              //                     //margin: new EdgeInsets.only(left: 46.0),
              //                     decoration: BoxDecoration(
              //                       shape: BoxShape.rectangle,
              //                       borderRadius:
              //                       BorderRadius.circular(8.0),
              //                       image: DecorationImage(
              //                         image: NetworkImage(categoryProducts[index]
              //                             .productImageURL),
              //                         fit: BoxFit.contain,
              //                       ),
              //                     ),
              //                   ),
              //                 ),
              //               ),
              //               Expanded(
              //                 flex: 8,
              //                 child: Column(
              //                   children: <Widget>[
              //                     Expanded(
              //                       flex: 2,
              //                       child: Row(
              //                         children: [
              //                           Expanded(
              //                             flex:8,
              //                             child:
              //                             Center(
              //                               child: Text(
              //                                 categoryProducts[index].productName.toUpperCase(),
              //                                 maxLines: 3,
              //                                 style: const TextStyle(
              //                                     color: Colors.black,
              //                                     fontSize: 16.0,
              //                                     fontWeight: FontWeight.bold,
              //                                     fontFamily: "Montserrat"),
              //                               ),
              //                             ),
              //                           ),
              //                           Expanded(
              //                             flex:2,
              //                             child:
              //                             Center(
              //                               child: IconButton(
              //                                 icon:Icon(Icons.delete_outline),
              //                                 onPressed: (){
              //                                   setState(() {
              //                                     highlightedCategoryProductsListItemIndex = index;
              //                                   });
              //
              //                                   print('InventoryManagerTextBasedProductLookup:Product List -> Delete Icon Pressed');
              //                                   print('InventoryManagerTextBasedProductLookup:Product List -> Retrieving Stock Position');
              //                                   imSKUToUpdate = categoryProducts[index].productID;
              //                                   imProductSearchResult = categoryProducts[index];
              //                                   String _productName = categoryProducts[index].productName.toString();
              //
              //                                   imRecentStockOutwardDate = 'N/A';
              //                                   imProductCreationTimeStamp = categoryProducts[index].productCreationTimeStamp.toString();
              //
              //                                   FirebaseDatabase.instance
              //                                       .ref()
              //                                       .child('stores')
              //                                       .child('KIRANAWALA_STORE_11')
              //                                       .child('stockPosition')
              //                                       .child(imSKUToUpdate.toString())
              //                                       .child('recentStockOutwardDate')
              //                                       .get()
              //                                       .then((DataSnapshot dataSnapshot)
              //                                   {
              //                                     print(_productName + '->  Recent Stock Outward Date -> ' + dataSnapshot.value.toString());
              //                                     print(_productName + '->  Product Creation Date -> ' + imProductCreationTimeStamp);
              //                                     if(dataSnapshot != null && dataSnapshot.value != null)
              //                                     {
              //                                       imRecentStockOutwardDate = dataSnapshot.value.toString();
              //                                     }
              //
              //                                     confirmIMProductDeletion = false;
              //                                     Future<void> future =  showModalBottomSheet(
              //                                         context: context,
              //                                         builder: (BuildContext context) {
              //                                           return BottomSheet(
              //                                               onClosing: () {
              //
              //                                               },
              //                                               builder: (BuildContext context) {
              //                                                 return InventoryManagerShowProductStockPosition();
              //                                               });
              //                                         });
              //                                     future.then((void value){
              //                                       print('PRODUCT DELETE CONFIRMATION:' + confirmIMProductDeletion.toString());
              //                                       if(confirmIMProductDeletion)
              //                                       {
              //                                         FirebaseDatabase.instance
              //                                             .ref()
              //                                             .child('stores')
              //                                             .child('KIRANAWALA_STORE_11')
              //                                             .child('products')
              //                                             .child(imSKUToUpdate.toString())
              //                                             .remove()
              //                                             .then((value) {
              //                                           if (kDebugMode) {
              //                                             print('Product Removed Successfully!!');
              //                                           }
              //                                           FirebaseFirestore.instance.collection('stores/KIRANAWALA_STORE_11/PRODUCTS').doc(imSKUToUpdate.toString()).delete().then((value)
              //                                           {
              //                                             if (kDebugMode) {
              //                                               print('Product Removed Successfully');
              //                                             }
              //
              //                                             productMapForCategory.remove(imSKUToUpdate);
              //                                             categoryProducts.clear();
              //                                             productMapForCategory.forEach((key, value) {
              //                                               categoryProducts.add(value);
              //                                             });
              //
              //                                             setState(() {
              //                                               FocusScope.of(context).requestFocus(categoryProductListFocusNode);
              //                                               scrollToItem(highlightedCategoryProductsListItemIndex);
              //                                             });
              //                                           }).catchError((value) {
              //                                             if (kDebugMode) {
              //                                               print('Product Could Not Be Removed. Please try again later!!');
              //                                             }
              //                                             setState(() {
              //                                             });
              //                                           });
              //                                         }).catchError((value){
              //                                           if (kDebugMode) {
              //                                             print('Product Could not be removed.');
              //                                           }
              //                                         });
              //                                       }
              //                                     });
              //                                   });
              //
              //
              //                                 },
              //                               ),
              //                             ),
              //                           )
              //                         ],
              //                       ),
              //                     ),
              //                     Expanded(
              //                         flex: 2,
              //                         child: SizedBox(
              //                           height: 60,
              //                           child: Padding(
              //                             padding:
              //                             const EdgeInsets.all(2.0),
              //                             child: Container(
              //                               decoration: BoxDecoration(
              //                                   shape: BoxShape.rectangle,
              //                                   borderRadius:
              //                                   BorderRadius.circular(
              //                                       4.0),
              //                                   border: Border.all(
              //                                       color: Colors.black),
              //                                   color: Colors.grey),
              //                               child: Row(
              //                                 children: [
              //                                   Expanded(
              //                                     flex:2,
              //                                     child:
              //                                     Center(
              //                                       child: FittedBox(
              //                                         fit: BoxFit.contain,
              //                                         child: Text(
              //                                           "\u20B9${categoryProducts[index].productPrice}/-",
              //                                           style: const TextStyle(
              //                                             fontFamily:
              //                                             'Montserrat',
              //                                             color: Colors.black,
              //                                             fontWeight:
              //                                             FontWeight.bold,
              //                                             fontSize: 36.0,
              //                                           ),
              //                                         ),
              //                                       ),
              //                                     ),
              //                                   ),
              //                                   // if(textBasedSearchResultList[index].productRecentStockOutwardDate != null)
              //                                   //   Expanded(
              //                                   //     flex:2,
              //                                   //   child:
              //                                   // Center(
              //                                   //   child: FittedBox(
              //                                   //     fit: BoxFit.contain,
              //                                   //     child: Text(
              //                                   //       textBasedSearchResultList[index].productRecentStockOutwardDate,
              //                                   //       style: const TextStyle(
              //                                   //         fontFamily:
              //                                   //         'Montserrat',
              //                                   //         color: Colors.black,
              //                                   //         fontWeight:
              //                                   //         FontWeight.bold,
              //                                   //         fontSize: 36.0,
              //                                   //       ),
              //                                   //     ),
              //                                   //   ),
              //                                   // ),
              //                                   //   )
              //                                 ],
              //                               ),
              //                             ),
              //                           ),
              //                         )),
              //                     Expanded(
              //                         flex: 2,
              //                         child:
              //                         Row(
              //                           children: [
              //                             Expanded(
              //                                 flex: 2,
              //                                 child: SizedBox(
              //                                   height: 60,
              //                                   child: Padding(
              //                                     padding:
              //                                     const EdgeInsets.all(2.0),
              //                                     child: Container(
              //                                       decoration: BoxDecoration(
              //                                           shape: BoxShape.rectangle,
              //                                           borderRadius:
              //                                           BorderRadius.circular(
              //                                               4.0),
              //                                           border: Border.all(
              //                                               color: Colors.black),
              //                                           color: Colors.grey),
              //                                       child: Center(
              //                                         child: FittedBox(
              //                                           fit: BoxFit.contain,
              //                                           child: Text(
              //                                             "${categoryProducts[index].productID}",
              //                                             style: const TextStyle(
              //                                               fontFamily:
              //                                               'Montserrat',
              //                                               color: Colors.black,
              //                                               fontWeight:
              //                                               FontWeight.bold,
              //                                               fontSize: 36.0,
              //                                             ),
              //                                           ),
              //                                         ),
              //                                       ),
              //                                     ),
              //                                   ),
              //                                 )),
              //                             Expanded(
              //                                 flex: 2,
              //                                 child: SizedBox(
              //                                   height: 60,
              //                                   child: Padding(
              //                                     padding:
              //                                     const EdgeInsets.all(2.0),
              //                                     child: Container(
              //                                       decoration: BoxDecoration(
              //                                           shape: BoxShape.rectangle,
              //                                           borderRadius:
              //                                           BorderRadius.circular(
              //                                               4.0),
              //                                           border: Border.all(
              //                                               color: Colors.black),
              //                                           color: Colors.grey),
              //                                       child: Center(
              //                                         child: FittedBox(
              //                                           fit: BoxFit.contain,
              //                                           child: Text(
              //                                             "${categoryProducts[index].productBarCode}",
              //                                             style: const TextStyle(
              //                                               fontFamily:
              //                                               'Montserrat',
              //                                               color: Colors.black,
              //                                               fontWeight:
              //                                               FontWeight.bold,
              //                                               fontSize: 36.0,
              //                                             ),
              //                                           ),
              //                                         ),
              //                                       ),
              //                                     ),
              //                                   ),
              //                                 )),
              //                           ],
              //                         )
              //                     ),
              //                     Expanded(
              //                         flex: 2,
              //                         child:
              //                         Row(
              //                           children: [
              //                             Expanded(
              //                                 flex: 2,
              //                                 child: SizedBox(
              //                                   height: 60,
              //                                   child: Padding(
              //                                     padding:
              //                                     const EdgeInsets.all(2.0),
              //                                     child: Container(
              //                                       decoration: BoxDecoration(
              //                                           shape: BoxShape.rectangle,
              //                                           borderRadius:
              //                                           BorderRadius.circular(
              //                                               4.0),
              //                                           border: Border.all(
              //                                               color: Colors.black),
              //                                           color: Colors.grey),
              //                                       child: Center(
              //                                         child: FittedBox(
              //                                           fit: BoxFit.contain,
              //                                           child: Text(
              //                                             "${categoryProducts[index].productCategory}",
              //                                             style: const TextStyle(
              //                                               fontFamily:
              //                                               'Montserrat',
              //                                               color: Colors.black,
              //                                               fontWeight:
              //                                               FontWeight.bold,
              //                                               fontSize: 36.0,
              //                                             ),
              //                                           ),
              //                                         ),
              //                                       ),
              //                                     ),
              //                                   ),
              //                                 )),
              //                             Expanded(
              //                                 flex: 2,
              //                                 child: SizedBox(
              //                                   height: 60,
              //                                   child: Padding(
              //                                     padding:
              //                                     const EdgeInsets.all(2.0),
              //                                     child: Container(
              //                                       decoration: BoxDecoration(
              //                                           shape: BoxShape.rectangle,
              //                                           borderRadius:
              //                                           BorderRadius.circular(
              //                                               4.0),
              //                                           border: Border.all(
              //                                               color: Colors.black),
              //                                           color: Colors.grey),
              //                                       child: Center(
              //                                         child: FittedBox(
              //                                           fit: BoxFit.contain,
              //                                           child: Text(
              //                                             "${categoryProducts[index].productBrand}",
              //                                             style: const TextStyle(
              //                                               fontFamily:
              //                                               'Montserrat',
              //                                               color: Colors.black,
              //                                               fontWeight:
              //                                               FontWeight.bold,
              //                                               fontSize: 36.0,
              //                                             ),
              //                                           ),
              //                                         ),
              //                                       ),
              //                                     ),
              //                                   ),
              //                                 )),
              //                           ],
              //                         )
              //                     ),
              //                     Expanded(
              //                         flex: 2,
              //                         child: SizedBox(
              //                           height: 60,
              //                           child: Padding(
              //                             padding:
              //                             const EdgeInsets.all(2.0),
              //                             child: Container(
              //                               decoration: BoxDecoration(
              //                                   shape: BoxShape.rectangle,
              //                                   borderRadius:
              //                                   BorderRadius.circular(
              //                                       4.0),
              //                                   border: Border.all(
              //                                       color: Colors.black),
              //                                   color: Colors.grey),
              //                               child: Row(
              //                                 children: [
              //                                   Expanded(
              //                                     flex:2,
              //                                     child:
              //                                     Center(
              //                                       child: FittedBox(
              //                                         fit: BoxFit.contain,
              //                                         child: Text(
              //                                           "\u20B9${categoryProducts[index].productRecentStockOutwardTimeStamp}/-",
              //                                           style: const TextStyle(
              //                                             fontFamily:
              //                                             'Montserrat',
              //                                             color: Colors.black,
              //                                             fontWeight:
              //                                             FontWeight.bold,
              //                                             fontSize: 36.0,
              //                                           ),
              //                                         ),
              //                                       ),
              //                                     ),
              //                                   ),
              //                                   // if(textBasedSearchResultList[index].productRecentStockOutwardDate != null)
              //                                   //   Expanded(
              //                                   //     flex:2,
              //                                   //   child:
              //                                   // Center(
              //                                   //   child: FittedBox(
              //                                   //     fit: BoxFit.contain,
              //                                   //     child: Text(
              //                                   //       textBasedSearchResultList[index].productRecentStockOutwardDate,
              //                                   //       style: const TextStyle(
              //                                   //         fontFamily:
              //                                   //         'Montserrat',
              //                                   //         color: Colors.black,
              //                                   //         fontWeight:
              //                                   //         FontWeight.bold,
              //                                   //         fontSize: 36.0,
              //                                   //       ),
              //                                   //     ),
              //                                   //   ),
              //                                   // ),
              //                                   //   )
              //                                 ],
              //                               ),
              //                             ),
              //                           ),
              //                         )),
              //                   ],
              //                 ),
              //               ),
              //             ]
              //         ),
              //       ),
              //     ],
              //   ),
              // ));
              Column(children: [
                SizedBox(
                  width: MediaQuery
                      .of(context)
                      .size
                      .width,
                  height: appBar.preferredSize.height * 1,
                  child: FittedBox(
                    fit: BoxFit.contain,
                    child: Text(
                      filteredStockPositionCount.toStringAsFixed(0) +
                          ' / ' +
                          filteredStockPositionQty.toStringAsFixed(2) +
                          ' @ ' +
                          '\u20B9' +
                          filteredStockPositionValue.toStringAsFixed(2) + '/-',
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
                    width: MediaQuery
                        .of(context)
                        .size
                        .width,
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
                              if (value != null && value
                                  .toString()
                                  .length > 3) {
                                // print(value);

                                stockPositionSearchTextInput = value.toString();
                                print('stockPositionSearchTextInput:' +
                                    stockPositionSearchTextInput);

                                print(stockPositionList.length.toString());
                                print(filteredStockPositionList.length
                                    .toString());

                                filteredStockPositionList.clear();
                                filteredStockPositionMap.clear();
                                filteredStockPositionCount = 0;
                                filteredStockPositionQty = 0;
                                filteredStockPositionValue = 0;
                                print(stockPositionList.length.toString());
                                print(filteredStockPositionList.length
                                    .toString());
                                // setState(() {
                                //
                                // });

                                List<stockPositionProductDetails> tempStockPositionSearchResultList = [];

                                stockPositionList.forEach((stockPositionListItem) {
                                  if (
                                      stockPositionListItem.productName.toString()
                                          .toLowerCase()
                                          .contains(
                                          stockPositionSearchTextInput.toLowerCase()) || stockPositionListItem.productBarCode ==  stockPositionSearchTextInput) {
                                    tempStockPositionSearchResultList.add(stockPositionListItem);
                                  }
                                });


                                filteredStockPositionList.clear();
                                filteredStockPositionMap.clear();

                                tempStockPositionSearchResultList.reversed.forEach((
                                    element) {
                                  filteredStockPositionList.add(element);
                                  filteredStockPositionMap[element.productSKU] =
                                      element;

                                });

                                // stockPositionMap.forEach((key, element) {
                                //   if (element.productName != null &&
                                //       (element.productName
                                //           .toString()
                                //           .toLowerCase()
                                //           .contains(stockPositionSearchTextInput
                                //           .toLowerCase()) || element.productBarCode.toString().toLowerCase() == stockPositionSearchTextInput.toString().toLowerCase())) {
                                //     filteredStockPositionMap[key] =
                                //         element;
                                //     filteredStockPositionList.add(element);
                                //     filteredStockPositionCount =
                                //         filteredStockPositionCount + 1;
                                //     // filteredStockPositionQty = filteredStockPositionQty + element['productBilledQty'];
                                //     // stockPositionSearchResultValue = stockPositionSearchResultValue + (element['productPrice'] * element['productBilledQty']);
                                //   }
                                // });
                                print('Search Results Count:' +
                                    filteredStockPositionList.length
                                        .toString());
                                // highlightedStockPositionListViewItemIndex = 0;
                                // scrollToStockPositionListItem(
                                //     highlightedStockPositionListViewItemIndex);

                                setState(() {});
                              } else {
                                print(
                                    'Entered Text / Info is insufficient for search. Please enter more info.');
                                if (value.isEmpty) {
                                    stockPositionMap.forEach((kev, element) {
                                      filteredStockPositionList.add(element);
                                    });

                                  filteredStockPositionValue =
                                      stockPositionValue;
                                  filteredStockPositionCount =
                                      stockPositionCount;

                                  FocusScope.of(context)
                                      .requestFocus(
                                      stockPositionSearchTextInputFocusNode);
                                  setState(() {});
                                }
                                else {
                                  filteredStockPositionList = [];
                                  filteredStockPositionValue = 0.00;
                                  filteredStockPositionCount = 0;
                                  // filteredStockPositionQty = 0.0;

                                  FocusScope.of(context)
                                      .requestFocus(
                                      stockPositionSearchTextInputFocusNode);
                                  setState(() {});
                                }
                              }
                            }))),
                SizedBox(
                    height: MediaQuery
                        .of(context)
                        .size
                        .height - (appBar.preferredSize.height * 3),
                    child: RawKeyboardListener(
                        focusNode: stockPositionListFocusNode,
                        onKey: _onEventKey,
                        child: ScrollablePositionedList.builder(
                            itemScrollController: stockPositionListItemScrollController,
                            itemPositionsListener:
                            stockPositionListItemPositionsListener,
                            scrollOffsetController:
                            stockPositionListItemScrollOffsetController,
                            reverse: false,
                            initialScrollIndex: 0,
                            scrollDirection: Axis.vertical,
                            itemCount: filteredStockPositionList.length,
                            itemBuilder: (BuildContext context, int index) {
                              print(
                                  filteredStockPositionList.length.toString());
                              print(index);
                              if (kDebugMode) {
                                print(filteredStockPositionList[index]);
                              }
                              return InkWell(
                                  focusColor: Colors.blue,
                                  hoverColor: Colors.blue,
                                  onDoubleTap: () {
                                    print('clicked item $index');
                                    highlightedStockPositionListViewItemIndex =
                                        index;
                                    setState(() {});
                                    stockPositionSKUToReset = filteredStockPositionList[index].productSKU;
                                    print('Selected SKU:');
                                    print(stockPositionSKUToReset);
                                    // Navigator.of(context).push<dynamic>(
                                    //     MaterialPageRoute(builder: (BuildContext context){
                                    //       return RetrieveAndShowProductStockInwardHistory();
                                    //     })
                                    // );

                                    Future<void> future = showModalBottomSheet(
                                        context: context,
                                        builder: (BuildContext context) {
                                          return BottomSheet(
                                              onClosing: () {

                                              },
                                              builder: (BuildContext context) {
                                                return ProductOptionsModalBottomSheet();
                                              });
                                        });
                                    future.then((dynamic value) {
                                      print(
                                          'Product Stock Position Reset Modal Bottom Sheet Returned:resetProductStocPositionEnabled' +
                                              resetProductStockPositionEnabled
                                                  .toString());
                                      print(
                                          'Product Stock Position Reset Modal Bottom Sheet Returned:value' +
                                              value.toString());

                                      if (resetProductStockPositionEnabled) {
                                        setState(() {
                                          productStockPositionResetInProgress =
                                          true;
                                        });
                                        print(
                                            'Product Stock Position being reset to Defaults(0:0)');
                                        Navigator.of(context).push<dynamic>(
                                            MaterialPageRoute(builder: (
                                                BuildContext context) {
                                              return ResetProductStockPosition();
                                            }
                                            )).then((value) {
                                          setState(() {
                                            // productStockPositionResetInProgress = false;
                                          });
                                          // retrieveStockPosition();
                                        });
                                      }
                                      if (showProductStockInwardHistoryEnabled) {
                                        print(
                                            'Showing Product Stock Inward History');
                                        Navigator.of(context).push<dynamic>(
                                            MaterialPageRoute(builder: (
                                                BuildContext context) {
                                              return RetrieveAndShowProductStockInwardHistory();
                                            }
                                            )
                                        );
                                      }
                                      setState(() {
                                        // processingCartUpdate = false;
                                      });
                                    });
                                  },
                                  onTap: () {
                                    print('clicked item $index');
                                    highlightedStockPositionListViewItemIndex =
                                        index;
                                    FocusScope.of(context).requestFocus(
                                        stockPositionListFocusNode);
                                    setState(() {});
                                  },
                                  child: Container(
                                      margin: const EdgeInsets.all(2.0),
                                      decoration: BoxDecoration(
                                        // color: (highlightedListViewItemIndex == index)
                                        //     ? listViewItemHighlightedColor
                                        //     : Colors.grey,
                                          color: (highlightedStockPositionListViewItemIndex ==
                                              index)
                                              ? Colors.blue
                                              : Colors.white,
                                          borderRadius: const BorderRadius.all(
                                              Radius.circular(5.0)),
                                          border: Border.all(
                                              color: Colors.blueGrey)),
                                      child: Column(
                                        children:[

                                          SizedBox(
                                              height:appBar.preferredSize.height,
                                              child:Row(
                                                    children: [
                                                      Expanded(
                                                        flex:2,
                                                        child:
                                                        Container(
                                                          margin: const EdgeInsets.all(2.0),
                                                          decoration: BoxDecoration(
                                                            // color: (highlightedListViewItemIndex == index)
                                                            //     ? listViewItemHighlightedColor
                                                            //     : Colors.grey,
                                                              color: Colors.white,
                                                              borderRadius: const BorderRadius.all(
                                                                  Radius.circular(5.0)),
                                                              border: Border.all(
                                                                  color: Colors.blueGrey)),
                                                          child:  Center(
                                                            child: FittedBox(
                                                              fit: BoxFit.contain,
                                                              child: Text(
                                                                "${filteredStockPositionList[index].productName.toUpperCase()}",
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
                                            ]
                                              )
                                          ),
                                          SizedBox(
                                              height:appBar.preferredSize.height * 5,
                                              child:Row(
                                                children: [
                                                  Expanded(
                                                    child:Container(
                                                      margin: const EdgeInsets.all(2.0),
                                                      decoration: BoxDecoration(
                                                        // color: (highlightedListViewItemIndex == index)
                                                        //     ? listViewItemHighlightedColor
                                                        //     : Colors.grey,
                                                          color: (highlightedStockPositionListViewItemIndex ==
                                                              index)
                                                              ? Colors.blue
                                                              : Colors.white,
                                                          borderRadius: const BorderRadius.all(
                                                              Radius.circular(5.0)),
                                                          border: Border.all(
                                                              color: Colors.blueGrey)),
                                                      child:  Padding(
                                                        padding: const EdgeInsets.all(8.0),
                                                        child: Container(
                                                          //margin: new EdgeInsets.only(left: 46.0),
                                                          decoration: BoxDecoration(
                                                            shape: BoxShape.rectangle,
                                                            borderRadius:
                                                            BorderRadius.circular(8.0),
                                                            image: DecorationImage(
                                                              image: NetworkImage(filteredStockPositionList[index]
                                                                  .productImageURL),
                                                              fit: BoxFit.contain,
                                                            ),
                                                          ),
                                                        ),),
                                                    ),),
                                                  Expanded(
                                                      child:
                                                  Column(
                                                    children: [
                                                      SizedBox(
                                                          height:appBar.preferredSize.height,
                                                          child:Row(
                                                              children: [
                                                                Expanded(
                                                                  flex:2,
                                                                  child:
                                                                  Container(
                                                                    margin: const EdgeInsets.all(2.0),
                                                                    decoration: BoxDecoration(
                                                                      // color: (highlightedListViewItemIndex == index)
                                                                      //     ? listViewItemHighlightedColor
                                                                      //     : Colors.grey,
                                                                        color: Colors.white,
                                                                        borderRadius: const BorderRadius.all(
                                                                            Radius.circular(5.0)),
                                                                        border: Border.all(
                                                                            color: Colors.blueGrey)),
                                                                    child:  Center(
                                                                      child: FittedBox(
                                                                        fit: BoxFit.contain,
                                                                        child: Text(
                                                                          "\u20B9${filteredStockPositionList[index].productPrice.toString()}/-",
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
                                                              ]
                                                          )
                                                      ),
                                                      SizedBox(
                                                          height:appBar.preferredSize.height,
                                                          child:Row(
                                                              children: [
                                                                Expanded(
                                                                  flex:2,
                                                                  child:
                                                                  Container(
                                                                    margin: const EdgeInsets.all(2.0),
                                                                    decoration: BoxDecoration(
                                                                      // color: (highlightedListViewItemIndex == index)
                                                                      //     ? listViewItemHighlightedColor
                                                                      //     : Colors.grey,
                                                                        color: Colors.white,
                                                                        borderRadius: const BorderRadius.all(
                                                                            Radius.circular(5.0)),
                                                                        border: Border.all(
                                                                            color: Colors.blueGrey)),
                                                                    child:  Center(
                                                                      child: FittedBox(
                                                                        fit: BoxFit.contain,
                                                                        child: Text(
                                                                          "${filteredStockPositionList[index].productBarCode.toString().toUpperCase()}",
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
                                                              ]
                                                          )
                                                      ),
                                                      SizedBox(
                                                          height:appBar.preferredSize.height,
                                                          child:Row(
                                                              children: [
                                                                Expanded(
                                                                  flex:2,
                                                                  child:
                                                                  Container(
                                                                    margin: const EdgeInsets.all(2.0),
                                                                    decoration: BoxDecoration(
                                                                      // color: (highlightedListViewItemIndex == index)
                                                                      //     ? listViewItemHighlightedColor
                                                                      //     : Colors.grey,
                                                                        color: Colors.white,
                                                                        borderRadius: const BorderRadius.all(
                                                                            Radius.circular(5.0)),
                                                                        border: Border.all(
                                                                            color: Colors.blueGrey)),
                                                                    child:  Center(
                                                                      child: FittedBox(
                                                                        fit: BoxFit.contain,
                                                                        child: Text(
                                                                          "${filteredStockPositionList[index].productSKU.toString().toUpperCase()}",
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
                                                              ]
                                                          )
                                                      ),
                                                      SizedBox(
                                                          height:appBar.preferredSize.height,
                                                          width:appBar.preferredSize.width,
                                                          child:Row(
                                                              children: [
                                                                Expanded(
                                                                  flex:2,
                                                                  child:
                                                                  Container(
                                                                    margin: const EdgeInsets.all(2.0),
                                                                    decoration: BoxDecoration(
                                                                      // color: (highlightedListViewItemIndex == index)
                                                                      //     ? listViewItemHighlightedColor
                                                                      //     : Colors.grey,
                                                                        color: Colors.white,
                                                                        borderRadius: const BorderRadius.all(
                                                                            Radius.circular(5.0)),
                                                                        border: Border.all(
                                                                            color: Colors.blueGrey)),
                                                                    child:  Center(
                                                                      child: FittedBox(
                                                                        fit: BoxFit.contain,
                                                                        child: Text(
                                                                          "${filteredStockPositionList[index].productCategory.toString().toUpperCase()}",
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
                                                              ]
                                                          )
                                                      ),
                                                      SizedBox(
                                                          height:appBar.preferredSize.height,
                                                          width:appBar.preferredSize.width,
                                                          child:Row(
                                                              children: [
                                                                Expanded(
                                                                  flex:2,
                                                                  child:
                                                                  Container(
                                                                    margin: const EdgeInsets.all(2.0),
                                                                    decoration: BoxDecoration(
                                                                      // color: (highlightedListViewItemIndex == index)
                                                                      //     ? listViewItemHighlightedColor
                                                                      //     : Colors.grey,
                                                                        color: Colors.white,
                                                                        borderRadius: const BorderRadius.all(
                                                                            Radius.circular(5.0)),
                                                                        border: Border.all(
                                                                            color: Colors.blueGrey)),
                                                                    child:  Center(
                                                                      child: FittedBox(
                                                                        fit: BoxFit.contain,
                                                                        child: Text(
                                                                          "${filteredStockPositionList[index].productBrand.toString().toUpperCase()}",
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
                                                              ]
                                                          )
                                                      ),
                                                      Expanded(
                                                          child:Row(
                                                              children:[
                                                                Expanded(
                                                                    child:  SizedBox(
                                                                      height:appBar.preferredSize.height,
                                                                      child: FittedBox(
                                                                        fit:BoxFit.contain,
                                                                        child: Container(
                                                                          margin: const EdgeInsets.all(2.0),
                                                                          decoration: BoxDecoration(
                                                                            // color: (highlightedListViewItemIndex == index)
                                                                            //     ? listViewItemHighlightedColor
                                                                            //     : Colors.grey,
                                                                              color: (highlightedStockPositionListViewItemIndex ==
                                                                                  index)
                                                                                  ? Colors.blue
                                                                                  : Colors.white,
                                                                              borderRadius: const BorderRadius.all(
                                                                                  Radius.circular(5.0)),
                                                                              border: Border.all(
                                                                                  color: Colors.blueGrey)),
                                                                          child: Center(
                                                                            child: Text(
                                                                              "${filteredStockPositionList[index].productSKU}",
                                                                              style: const TextStyle(
                                                                                fontFamily:
                                                                                'Montserrat',
                                                                                color: Colors.black,
                                                                                fontWeight:
                                                                                FontWeight.bold,
                                                                                fontSize: 30.0,
                                                                              ),
                                                                            ),
                                                                          ),
                                                                        ),
                                                                      ),
                                                                    )
                                                                ),
                                                                Expanded(
                                                                    child:
                                                                    SizedBox(
                                                                      height:appBar.preferredSize.height,
                                                                      child: Container(
                                                                        margin: const EdgeInsets.all(2.0),
                                                                        decoration: BoxDecoration(
                                                                          // color: (highlightedListViewItemIndex == index)
                                                                          //     ? listViewItemHighlightedColor
                                                                          //     : Colors.grey,
                                                                            color: Colors.white,
                                                                            borderRadius: const BorderRadius.all(
                                                                                Radius.circular(5.0)),
                                                                            border: Border.all(
                                                                                color: Colors.blueGrey)),
                                                                        child:  FittedBox(
                                                                          fit:BoxFit.contain,
                                                                          child: Center(
                                                                            child: Text(
                                                                              "\u20B9${filteredStockPositionList[index].productBarCode}/-",
                                                                              style: const TextStyle(
                                                                                fontFamily:
                                                                                'Montserrat',
                                                                                color: Colors.black,
                                                                                fontWeight:
                                                                                FontWeight.bold,
                                                                                fontSize: 30.0,
                                                                              ),
                                                                            ),
                                                                          ),
                                                                        ),
                                                                      ),
                                                                    ))
                                                              ]
                                                          )),
                                                      Expanded(
                                                          child:Row(
                                                              children:[
                                                                Expanded(
                                                                    child:  SizedBox(
                                                                      height:appBar.preferredSize.height,
                                                                      child: Container(
                                                                        margin: const EdgeInsets.all(2.0),
                                                                        decoration: BoxDecoration(
                                                                          // color: (highlightedListViewItemIndex == index)
                                                                          //     ? listViewItemHighlightedColor
                                                                          //     : Colors.grey,
                                                                            color: Colors.white,
                                                                            borderRadius: const BorderRadius.all(
                                                                                Radius.circular(5.0)),
                                                                            border: Border.all(
                                                                                color: Colors.blueGrey)),
                                                                        child:  FittedBox(
                                                                          fit:BoxFit.contain,
                                                                          child: Center(
                                                                            child: Text(
                                                                              "${filteredStockPositionList[index].productCategory}",
                                                                              style: const TextStyle(
                                                                                fontFamily:
                                                                                'Montserrat',
                                                                                color: Colors.black,
                                                                                fontWeight:
                                                                                FontWeight.bold,
                                                                                fontSize: 30.0,
                                                                              ),
                                                                            ),
                                                                          ),
                                                                        ),
                                                                      ),
                                                                    )
                                                                ),
                                                                Expanded(
                                                                    child:
                                                                    SizedBox(
                                                                      height:appBar.preferredSize.height,
                                                                      child: Container(
                                                                        margin: const EdgeInsets.all(2.0),
                                                                        decoration: BoxDecoration(
                                                                          // color: (highlightedListViewItemIndex == index)
                                                                          //     ? listViewItemHighlightedColor
                                                                          //     : Colors.grey,
                                                                            color: Colors.white,
                                                                            borderRadius: const BorderRadius.all(
                                                                                Radius.circular(5.0)),
                                                                            border: Border.all(
                                                                                color: Colors.blueGrey)),
                                                                        child:  FittedBox(
                                                                          fit:BoxFit.contain,
                                                                          child: Center(
                                                                            child: Text(
                                                                              "${filteredStockPositionList[index].productBrand}",
                                                                              style: const TextStyle(
                                                                                fontFamily:
                                                                                'Montserrat',
                                                                                color: Colors.black,
                                                                                fontWeight:
                                                                                FontWeight.bold,
                                                                                fontSize: 30.0,
                                                                              ),
                                                                            ),
                                                                          ),
                                                                        ),
                                                                      ),
                                                                    )
                                                                )
                                                              ]
                                                          )),
                                                    ],

                                                  )),
                                                ],
                                              )
                                          ),
                                          // SizedBox(
                                          //     height:appBar.preferredSize.height,
                                          //     child:Row(
                                          //         children: [
                                          //           Expanded(
                                          //             flex:2,
                                          //             child:
                                          //             Container(
                                          //               margin: const EdgeInsets.all(2.0),
                                          //               decoration: BoxDecoration(
                                          //                 // color: (highlightedListViewItemIndex == index)
                                          //                 //     ? listViewItemHighlightedColor
                                          //                 //     : Colors.grey,
                                          //                   color: Colors.white,
                                          //                   borderRadius: const BorderRadius.all(
                                          //                       Radius.circular(5.0)),
                                          //                   border: Border.all(
                                          //                       color: Colors.blueGrey)),
                                          //               child:
                                          //                 Center(
                                          //                   child: FittedBox(
                                          //                     fit: BoxFit.contain,
                                          //                     child: Text(
                                          //                       filteredStockPositionList[index].productRecentStockOutwardDate,
                                          //                       style: const TextStyle(
                                          //                         fontFamily:
                                          //                         'Montserrat',
                                          //                         color: Colors.black,
                                          //                         fontWeight:
                                          //                         FontWeight.bold,
                                          //                         fontSize: 36.0,
                                          //                       ),
                                          //                     ),
                                          //                   ),
                                          //               ),
                                          //           ),)
                                          //         ]
                                          //     )
                                          // ),
                                          // SizedBox(
                                          //     height:appBar.preferredSize.height,
                                          //     child:Row(
                                          //         children: [
                                          //           Expanded(
                                          //             flex:2,
                                          //             child:
                                          //             Container(
                                          //               margin: const EdgeInsets.all(2.0),
                                          //               decoration: BoxDecoration(
                                          //                 // color: (highlightedListViewItemIndex == index)
                                          //                 //     ? listViewItemHighlightedColor
                                          //                 //     : Colors.grey,
                                          //                   color: Colors.white,
                                          //                   borderRadius: const BorderRadius.all(
                                          //                       Radius.circular(5.0)),
                                          //                   border: Border.all(
                                          //                       color: Colors.blueGrey)),
                                          //               child:  Center(
                                          //                 child: FittedBox(
                                          //                   fit: BoxFit.contain,
                                          //                   child: Text(
                                          //                     "${filteredStockPositionList[index].productRecentStockOutwardTimeStamp}",
                                          //                     style: const TextStyle(
                                          //                       fontFamily:
                                          //                       'Montserrat',
                                          //                       color: Colors.black,
                                          //                       fontWeight:
                                          //                       FontWeight.bold,
                                          //                       fontSize: 36.0,
                                          //                     ),
                                          //                   ),
                                          //                 ),
                                          //               ),
                                          //             ),
                                          //           ),
                                          //         ]
                                          //     )
                                          // ),
                                          // SizedBox(
                                          //     height:appBar.preferredSize.height,
                                          //     child:Column(
                                          //         children: [
                                          //           Expanded(
                                          //             flex:2,
                                          //             child:
                                          //             Container(
                                          //               margin: const EdgeInsets.all(2.0),
                                          //               decoration: BoxDecoration(
                                          //                 // color: (highlightedListViewItemIndex == index)
                                          //                 //     ? listViewItemHighlightedColor
                                          //                 //     : Colors.grey,
                                          //                   color: Colors.white,
                                          //                   borderRadius: const BorderRadius.all(
                                          //                       Radius.circular(5.0)),
                                          //                   border: Border.all(
                                          //                       color: Colors.blueGrey)),
                                          //               child:
                                          //               Center(
                                          //                 child: FittedBox(
                                          //                   fit: BoxFit.contain,
                                          //                   child: Text(
                                          //                     filteredStockPositionList[index].productRecentStockOutwardTime,
                                          //                     style: const TextStyle(
                                          //                       fontFamily:
                                          //                       'Montserrat',
                                          //                       color: Colors.black,
                                          //                       fontWeight:
                                          //                       FontWeight.bold,
                                          //                       fontSize: 36.0,
                                          //                     ),
                                          //                   ),
                                          //                 ),
                                          //               ),
                                          //             ),)
                                          //         ]
                                          //     )
                                          // ),
                                          // SizedBox(
                                          //     height:appBar.preferredSize.height,
                                          //     child:Column(
                                          //         children: [
                                          //           Expanded(
                                          //             flex:2,
                                          //             child:
                                          //             Container(
                                          //               margin: const EdgeInsets.all(2.0),
                                          //               decoration: BoxDecoration(
                                          //                 // color: (highlightedListViewItemIndex == index)
                                          //                 //     ? listViewItemHighlightedColor
                                          //                 //     : Colors.grey,
                                          //                   color: Colors.white,
                                          //                   borderRadius: const BorderRadius.all(
                                          //                       Radius.circular(5.0)),
                                          //                   border: Border.all(
                                          //                       color: Colors.blueGrey)),
                                          //               child:
                                          //               Center(
                                          //                 child: FittedBox(
                                          //                   fit: BoxFit.contain,
                                          //                   child: Text(
                                          //                     filteredStockPositionList[index].productStockInwardTillDate.toString(),
                                          //                     style: const TextStyle(
                                          //                       fontFamily:
                                          //                       'Montserrat',
                                          //                       color: Colors.black,
                                          //                       fontWeight:
                                          //                       FontWeight.bold,
                                          //                       fontSize: 36.0,
                                          //                     ),
                                          //                   ),
                                          //                 ),
                                          //               ),
                                          //             ),)
                                          //         ]
                                          //     )
                                          // ),
                                          // SizedBox(
                                          //     height:appBar.preferredSize.height,
                                          //     child:Column(
                                          //         children: [
                                          //           Expanded(
                                          //             flex:2,
                                          //             child:
                                          //             Container(
                                          //               margin: const EdgeInsets.all(2.0),
                                          //               decoration: BoxDecoration(
                                          //                 // color: (highlightedListViewItemIndex == index)
                                          //                 //     ? listViewItemHighlightedColor
                                          //                 //     : Colors.grey,
                                          //                   color: Colors.white,
                                          //                   borderRadius: const BorderRadius.all(
                                          //                       Radius.circular(5.0)),
                                          //                   border: Border.all(
                                          //                       color: Colors.blueGrey)),
                                          //               child:
                                          //               Center(
                                          //                 child: FittedBox(
                                          //                   fit: BoxFit.contain,
                                          //                   child: Text(
                                          //                     filteredStockPositionList[index].productStockOutwardTillDate.toString(),
                                          //                     style: const TextStyle(
                                          //                       fontFamily:
                                          //                       'Montserrat',
                                          //                       color: Colors.black,
                                          //                       fontWeight:
                                          //                       FontWeight.bold,
                                          //                       fontSize: 36.0,
                                          //                     ),
                                          //                   ),
                                          //                 ),
                                          //               ),
                                          //             ),)
                                          //         ]
                                          //     )
                                          // ),
                                          //
                                          SizedBox(
                                              height:appBar.preferredSize.height,
                                              width:appBar.preferredSize.width,
                                              child:Container(
                                                margin: const EdgeInsets.all(2.0),
                                                decoration: BoxDecoration(
                                                  // color: (highlightedListViewItemIndex == index)
                                                  //     ? listViewItemHighlightedColor
                                                  //     : Colors.grey,
                                                    color: Colors.white,
                                                    borderRadius: const BorderRadius.all(
                                                        Radius.circular(5.0)),
                                                    border: Border.all(
                                                        color: Colors.blueGrey)),
                                                child:
                                                Row(
                                                  children: [
                                                    Expanded(
                                                      child:FittedBox(
                                                        fit: BoxFit.contain,
                                                        child: Text(
                                                          'Stock Position:',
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
                                                    Expanded(
                                                      child:FittedBox(
                                                        fit: BoxFit.contain,
                                                        child: Text(
                                                          (filteredStockPositionList[index].productStockInwardTillDate - filteredStockPositionList[index].productStockOutwardTillDate).toStringAsFixed(2),
                                                          style: const TextStyle(
                                                            fontFamily:
                                                            'Montserrat',
                                                            color: Colors.black,
                                                            fontWeight:
                                                            FontWeight.bold,
                                                            fontSize: 72.0,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              )
                                          ),
                                          SizedBox(
                                              height:appBar.preferredSize.height,
                                              width:appBar.preferredSize.width,
                                              child:Container(
                                                margin: const EdgeInsets.all(2.0),
                                                decoration: BoxDecoration(
                                                  // color: (highlightedListViewItemIndex == index)
                                                  //     ? listViewItemHighlightedColor
                                                  //     : Colors.grey,
                                                    color: Colors.white,
                                                    borderRadius: const BorderRadius.all(
                                                        Radius.circular(5.0)),
                                                    border: Border.all(
                                                        color: Colors.blueGrey)),
                                                child:
                                                Row(
                                                  children: [
                                                    Expanded(
                                                      child:FittedBox(
                                                        fit: BoxFit.contain,
                                                        child: Text(
                                                          'Outward Till Date:',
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
                                                    Expanded(
                                                      child:FittedBox(
                                                        fit: BoxFit.contain,
                                                        child: Text(
                                                          filteredStockPositionList[index].productStockOutwardTillDate.toString(),
                                                          style: const TextStyle(
                                                            fontFamily:
                                                            'Montserrat',
                                                            color: Colors.black,
                                                            fontWeight:
                                                            FontWeight.bold,
                                                            fontSize: 72.0,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              )
                                          ),
                                          SizedBox(
                                              height:appBar.preferredSize.height,
                                              width:appBar.preferredSize.width,
                                              child:Container(
                                                margin: const EdgeInsets.all(2.0),
                                                decoration: BoxDecoration(
                                                  // color: (highlightedListViewItemIndex == index)
                                                  //     ? listViewItemHighlightedColor
                                                  //     : Colors.grey,
                                                    color: Colors.white,
                                                    borderRadius: const BorderRadius.all(
                                                        Radius.circular(5.0)),
                                                    border: Border.all(
                                                        color: Colors.blueGrey)),
                                                child:
                                                Row(
                                                  children: [
                                                    Expanded(
                                                      child:FittedBox(
                                                        fit: BoxFit.contain,
                                                        child: Text(
                                                          'Inward Till Date:',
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
                                                    Expanded(
                                                      child:FittedBox(
                                                        fit: BoxFit.contain,
                                                        child: Text(
                                                          filteredStockPositionList[index].productStockInwardTillDate.toString(),
                                                          style: const TextStyle(
                                                            fontFamily:
                                                            'Montserrat',
                                                            color: Colors.black,
                                                            fontWeight:
                                                            FontWeight.bold,
                                                            fontSize: 72.0,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              )
                                          ),
                                          SizedBox(
                                              height:appBar.preferredSize.height,
                                              width:appBar.preferredSize.width,
                                              child:Container(
                                                margin: const EdgeInsets.all(2.0),
                                                decoration: BoxDecoration(
                                                  // color: (highlightedListViewItemIndex == index)
                                                  //     ? listViewItemHighlightedColor
                                                  //     : Colors.grey,
                                                    color: Colors.white,
                                                    borderRadius: const BorderRadius.all(
                                                        Radius.circular(5.0)),
                                                    border: Border.all(
                                                        color: Colors.blueGrey)),
                                                child:
                                                Row(
                                                  children: [
                                                    Expanded(
                                                      child:FittedBox(
                                                        fit: BoxFit.contain,
                                                        child: Text(
                                                          'Recent Inward Date:',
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
                                                    Expanded(
                                                      child:FittedBox(
                                                        fit: BoxFit.contain,
                                                        child: Text(
                                                          filteredStockPositionList[index].productRecentStockInwardDate.toString(),
                                                          style: const TextStyle(
                                                            fontFamily:
                                                            'Montserrat',
                                                            color: Colors.black,
                                                            fontWeight:
                                                            FontWeight.bold,
                                                            fontSize: 72.0,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              )
                                          ),
                                          SizedBox(
                                              height:appBar.preferredSize.height,
                                              width:appBar.preferredSize.width,
                                              child:Container(
                                                margin: const EdgeInsets.all(2.0),
                                                decoration: BoxDecoration(
                                                  // color: (highlightedListViewItemIndex == index)
                                                  //     ? listViewItemHighlightedColor
                                                  //     : Colors.grey,
                                                    color: Colors.white,
                                                    borderRadius: const BorderRadius.all(
                                                        Radius.circular(5.0)),
                                                    border: Border.all(
                                                        color: Colors.blueGrey)),
                                                child:
                                                Row(
                                                  children: [
                                                    Expanded(
                                                      child:FittedBox(
                                                        fit: BoxFit.contain,
                                                        child: Text(
                                                          'Recent Inward Time:',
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
                                                    Expanded(
                                                      child:FittedBox(
                                                        fit: BoxFit.contain,
                                                        child: Text(
                                                          filteredStockPositionList[index].productRecentStockInwardTime.toString(),
                                                          style: const TextStyle(
                                                            fontFamily:
                                                            'Montserrat',
                                                            color: Colors.black,
                                                            fontWeight:
                                                            FontWeight.bold,
                                                            fontSize: 72.0,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              )
                                          ),
                                          SizedBox(
                                              height:appBar.preferredSize.height,
                                              width:appBar.preferredSize.width,
                                              child:Container(
                                                margin: const EdgeInsets.all(2.0),
                                                decoration: BoxDecoration(
                                                  // color: (highlightedListViewItemIndex == index)
                                                  //     ? listViewItemHighlightedColor
                                                  //     : Colors.grey,
                                                    color: Colors.white,
                                                    borderRadius: const BorderRadius.all(
                                                        Radius.circular(5.0)),
                                                    border: Border.all(
                                                        color: Colors.blueGrey)),
                                                child:
                                                Row(
                                                  children: [
                                                    Expanded(
                                                      child:FittedBox(
                                                        fit: BoxFit.contain,
                                                        child: Text(
                                                          'Recent Outward Date:',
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
                                                    Expanded(
                                                      child:FittedBox(
                                                        fit: BoxFit.contain,
                                                        child: Text(
                                                          filteredStockPositionList[index].productRecentStockOutwardDate.toString(),
                                                          style: const TextStyle(
                                                            fontFamily:
                                                            'Montserrat',
                                                            color: Colors.black,
                                                            fontWeight:
                                                              FontWeight.bold,
                                                            fontSize: 72.0,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              )
                                          ),
                                          SizedBox(
                                              height:appBar.preferredSize.height,
                                              width:appBar.preferredSize.width,
                                              child:Container(
                                                margin: const EdgeInsets.all(2.0),
                                                decoration: BoxDecoration(
                                                  // color: (highlightedListViewItemIndex == index)
                                                  //     ? listViewItemHighlightedColor
                                                  //     : Colors.grey,
                                                    color: Colors.white,
                                                    borderRadius: const BorderRadius.all(
                                                        Radius.circular(5.0)),
                                                    border: Border.all(
                                                        color: Colors.blueGrey)),
                                                child:
                                                Row(
                                                  children: [
                                                    Expanded(
                                                      child:FittedBox(
                                                        fit: BoxFit.contain,
                                                        child: Text(
                                                          'Recent Outward Time:',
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
                                                    Expanded(
                                                      child:FittedBox(
                                                        fit: BoxFit.contain,
                                                        child: Text(
                                                          filteredStockPositionList[index].productRecentStockOutwardTime.toString(),
                                                          style: const TextStyle(
                                                            fontFamily:
                                                            'Montserrat',
                                                            color: Colors.black,
                                                            fontWeight:
                                                            FontWeight.bold,
                                                            fontSize: 72.0,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              )
                                          ),
                                          SizedBox(
                                              height:appBar.preferredSize.height,
                                              width:appBar.preferredSize.width,
                                              child:Container(
                                                margin: const EdgeInsets.all(2.0),
                                                decoration: BoxDecoration(
                                                  // color: (highlightedListViewItemIndex == index)
                                                  //     ? listViewItemHighlightedColor
                                                  //     : Colors.grey,
                                                    color: Colors.white,
                                                    borderRadius: const BorderRadius.all(
                                                        Radius.circular(5.0)),
                                                    border: Border.all(
                                                        color: Colors.blueGrey)),
                                                child:
                                                Row(
                                                  children: [
                                                    Expanded(
                                                      child:FittedBox(
                                                        fit: BoxFit.contain,
                                                        child: Text(
                                                          'Recent Outward TimeStamp:',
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
                                                    Expanded(
                                                      child:FittedBox(
                                                        fit: BoxFit.contain,
                                                        child: Text(
                                                          filteredStockPositionList[index].productRecentStockOutwardTimeStamp.toString(),
                                                          style: const TextStyle(
                                                            fontFamily:
                                                            'Montserrat',
                                                            color: Colors.black,
                                                            fontWeight:
                                                            FontWeight.bold,
                                                            fontSize: 72.0,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              )
                                          ),
                                          SizedBox(
                                              height:appBar.preferredSize.height,
                                              width:appBar.preferredSize.width,
                                              child:Container(
                                                margin: const EdgeInsets.all(2.0),
                                                decoration: BoxDecoration(
                                                  // color: (highlightedListViewItemIndex == index)
                                                  //     ? listViewItemHighlightedColor
                                                  //     : Colors.grey,
                                                    color: Colors.white,
                                                    borderRadius: const BorderRadius.all(
                                                        Radius.circular(5.0)),
                                                    border: Border.all(
                                                        color: Colors.blueGrey)),
                                                child:
                                                Row(
                                                  children: [
                                                    Expanded(
                                                      child:FittedBox(
                                                        fit: BoxFit.contain,
                                                        child: Text(
                                                          'Recent Outward Time As MilliSecondsSinceEpoch:',
                                                          style: const TextStyle(
                                                            fontFamily:
                                                            'Montserrat',
                                                            color: Colors.black,
                                                            fontWeight:
                                                            FontWeight.bold,
                                                            fontSize: 72.0,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                    Expanded(
                                                      child:FittedBox(
                                                        fit: BoxFit.contain,
                                                        child: Text(
                                                          filteredStockPositionList[index].productRecentStockOutwardTimeAsMilliSecondsSinceEpoch.toString(),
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
                                                  ],
                                                ),
                                              )
                                          ),
                                          SizedBox(
                                              height:appBar.preferredSize.height,
                                              width:appBar.preferredSize.width,
                                              child:Container(
                                                margin: const EdgeInsets.all(2.0),
                                                decoration: BoxDecoration(
                                                  // color: (highlightedListViewItemIndex == index)
                                                  //     ? listViewItemHighlightedColor
                                                  //     : Colors.grey,
                                                    color: Colors.white,
                                                    borderRadius: const BorderRadius.all(
                                                        Radius.circular(5.0)),
                                                    border: Border.all(
                                                        color: Colors.blueGrey)),
                                                child:
                                                Row(
                                                  children: [
                                                    Expanded(
                                                      child:FittedBox(
                                                        fit: BoxFit.contain,
                                                        child: Text(
                                                          'Recent Reset Date:',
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
                                                    Expanded(
                                                      child:FittedBox(
                                                        fit: BoxFit.contain,
                                                        child: Text(
                                                          filteredStockPositionList[index].productRecentStockPositionResetDate.toString(),
                                                          style: const TextStyle(
                                                            fontFamily:
                                                            'Montserrat',
                                                            color: Colors.black,
                                                            fontWeight:
                                                            FontWeight.bold,
                                                            fontSize: 72.0,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              )
                                          ),
                                          SizedBox(
                                              height:appBar.preferredSize.height,
                                              width:appBar.preferredSize.width,
                                              child:Container(
                                                margin: const EdgeInsets.all(2.0),
                                                decoration: BoxDecoration(
                                                  // color: (highlightedListViewItemIndex == index)
                                                  //     ? listViewItemHighlightedColor
                                                  //     : Colors.grey,
                                                    color: Colors.white,
                                                    borderRadius: const BorderRadius.all(
                                                        Radius.circular(5.0)),
                                                    border: Border.all(
                                                        color: Colors.blueGrey)),
                                                child:
                                                Row(
                                                  children: [
                                                    Expanded(
                                                      child:FittedBox(
                                                        fit: BoxFit.contain,
                                                        child: Text(
                                                          'Recent Reset Time:',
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
                                                    Expanded(
                                                      child:FittedBox(
                                                        fit: BoxFit.contain,
                                                        child: Text(
                                                          filteredStockPositionList[index].productRecentStockPositionResetTime.toString(),
                                                          style: const TextStyle(
                                                            fontFamily:
                                                            'Montserrat',
                                                            color: Colors.black,
                                                            fontWeight:
                                                            FontWeight.bold,
                                                            fontSize: 72.0,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              )
                                          ),
                                        ]
                                      )
                                  )
                              );
                            }
                        )
                    )
                )

                // if(showingProducts)
                // SizedBox(
                //   height: (MediaQuery.of(context).size.height -   appBar.preferredSize.height * 3),
                //   child: RawKeyboardListener(
                //     focusNode: stockPositionListFocusNode,
                //     onKey: _onEventKey,
                //     child: ScrollablePositionedList.builder(
                //         itemScrollController:stockPositionListItemScrollController,
                //         itemPositionsListener:
                //         stockPositionListItemPositionsListener,
                //         scrollOffsetController:
                //         stockPositionListItemScrollOffsetController,
                //         reverse: false,
                //         initialScrollIndex: 0,
                //         scrollDirection: Axis.vertical,
                //         itemCount: filteredStockPositionList.length,
                //         itemBuilder: (BuildContext context, int index) {
                //           print(filteredStockPositionList.length.toString());
                //           print(index);
                //           if(kDebugMode) {
                //             print(filteredStockPositionList[index]);
                //           }
                //           return InkWell(
                //               focusColor: Colors.blue,
                //               hoverColor: Colors.blue,
                //               onDoubleTap: (){
                //                 print('clicked item $index');
                //                 highlightedStockPositionListViewItemIndex = index;
                //                 setState(() {});
                //                 // skuToReset = filteredStockPositionList[index];
                //                 print('Selected SKU:');
                //                 print(skuToReset);
                //                 // Navigator.of(context).push<dynamic>(
                //                 //     MaterialPageRoute(builder: (BuildContext context){
                //                 //       return RetrieveAndShowProductStockInwardHistory();
                //                 //     })
                //                 // );
                //
                //                   Future<void> future = showModalBottomSheet(
                //                   context: context,
                //                   builder: (BuildContext context) {
                //                   return BottomSheet(
                //                     onClosing: () {
                //
                //                     },
                //                     builder: (BuildContext context) {
                //                       return ProductOptionsModalBottomSheet();
                //                     });
                //                   });
                //                   future.then((dynamic value) {
                //                     print('Product Stock Position Reset Modal Bottom Sheet Returned:resetProductStocPositionEnabled' +  resetProductStockPositionEnabled.toString());
                //                     print('Product Stock Position Reset Modal Bottom Sheet Returned:value' +  value.toString());
                //
                //                     if (resetProductStockPositionEnabled) {
                //                       setState(() {
                //                         productStockPositionResetInProgress = true;
                //                       });
                //                       print('Product Stock Position being reset to Defaults(0:0)');
                //                       Navigator.of(context).push<dynamic>(
                //                       MaterialPageRoute(builder:(BuildContext context){
                //                       return ResetProductStockPosition();
                //                       }
                //                       )).then((value){
                //                         setState(() {
                //                           // productStockPositionResetInProgress = false;
                //                         });
                //                         // retrieveStockPosition();
                //                       });
                //                     }
                //                     if(showProductStockInwardHistoryEnabled)
                //                       {
                //                         print('Showing Product Stock Inward History');
                //                         Navigator.of(context).push<dynamic>(
                //                           MaterialPageRoute(builder:(BuildContext context)
                //                             {
                //                             return RetrieveAndShowProductStockInwardHistory();
                //                             }
                //                           )
                //                         );
                //                       }
                //                     setState(() {
                //                     // processingCartUpdate = false;
                //                     });
                //                   });
                //                   },
                //               onTap: () {
                //                 print('clicked item $index');
                //                 highlightedStockPositionListViewItemIndex = index;
                //                 FocusScope.of(context).requestFocus(stockPositionListFocusNode);
                //                 setState(() {});
                //               },
                //               child: Container(
                //                 margin: const EdgeInsets.all(2.0),
                //                 decoration: BoxDecoration(
                //                   // color: (highlightedListViewItemIndex == index)
                //                   //     ? listViewItemHighlightedColor
                //                   //     : Colors.grey,
                //                     color: (highlightedStockPositionListViewItemIndex ==
                //                             index)
                //                         ? Colors.blue
                //                         : Colors.white,
                //                     borderRadius: const BorderRadius.all(
                //                         Radius.circular(5.0)),
                //                     border: Border.all(color: Colors.blueGrey)),
                //                 child: Column(
                //                   children: <Widget>[
                //                   Expanded(
                //                     flex: 2,
                //                     child:
                //                             Row(
                //                                 children: <Widget>[
                //                                   Expanded(
                //                                     flex: 4,
                //                                     child: Padding(
                //                                       padding: const EdgeInsets.all(8.0),
                //                                       child: Container(
                //                                         //margin: new EdgeInsets.only(left: 46.0),
                //                                         decoration: BoxDecoration(
                //                                           shape: BoxShape.rectangle,
                //                                           borderRadius:
                //                                           BorderRadius.circular(8.0),
                //                                           image: DecorationImage(
                //                                             image: NetworkImage(filteredStockPositionList[index]
                //                                                 .productImageURL),
                //                                             fit: BoxFit.contain,
                //                                           ),
                //                                         ),
                //                                       ),
                //                                     ),
                //                                   ),
                //                                   Expanded(
                //                                     flex: 8,
                //                                     child: Column(
                //                                       children: <Widget>[
                //                                         Expanded(
                //                                           flex: 2,
                //                                           child: Row(
                //                                             children: [
                //                                               Expanded(
                //                                                 flex:8,
                //                                                 child:
                //                                                 Center(
                //                                                   child: Text(
                //                                                     filteredStockPositionList[index].productName.toUpperCase(),
                //                                                     maxLines: 3,
                //                                                     style: const TextStyle(
                //                                                         color: Colors.black,
                //                                                         fontSize: 16.0,
                //                                                         fontWeight: FontWeight.bold,
                //                                                         fontFamily: "Montserrat"),
                //                                                   ),
                //                                                 ),
                //                                               ),
                //                                               Expanded(
                //                                                 flex:2,
                //                                                 child:
                //                                                 Center(
                //                                                   child: IconButton(
                //                                                     icon:Icon(Icons.delete_outline),
                //                                                     onPressed: (){
                //                                                       setState(() {
                //                                                         highlightedStockPositionListViewItemIndex = index;
                //                                                       });
                //
                //                                                       print('InventoryManagerTextBasedProductLookup:Product List -> Delete Icon Pressed');
                //                                                       print('InventoryManagerTextBasedProductLookup:Product List -> Retrieving Stock Position');
                //                                                       // imSKUToUpdate = filteredStockPositionList[index].productID;
                //                                                       // imProductSearchResult = filteredStockPositionList[index];
                //                                                       String _productName = filteredStockPositionList[index].productName.toString();
                //
                //                                                       imRecentStockOutwardDate = 'N/A';
                //                                                       // imProductCreationTimeStamp = filteredStockPositionList[index].productCreationTimeStamp.toString();
                //
                //                                                       FirebaseDatabase.instance
                //                                                           .ref()
                //                                                           .child('stores')
                //                                                           .child('KIRANAWALA_STORE_11')
                //                                                           .child('stockPosition')
                //                                                           .child(imSKUToUpdate.toString())
                //                                                           .child('recentStockOutwardDate')
                //                                                           .get()
                //                                                           .then((DataSnapshot dataSnapshot)
                //                                                       {
                //                                                         print(_productName + '->  Recent Stock Outward Date -> ' + dataSnapshot.value.toString());
                //                                                         print(_productName + '->  Product Creation Date -> ' + imProductCreationTimeStamp);
                //                                                         if(dataSnapshot != null && dataSnapshot.value != null)
                //                                                         {
                //                                                           imRecentStockOutwardDate = dataSnapshot.value.toString();
                //                                                         }
                //
                //                                                         confirmIMProductDeletion = false;
                //                                                         Future<void> future =  showModalBottomSheet(
                //                                                             context: context,
                //                                                             builder: (BuildContext context) {
                //                                                               return BottomSheet(
                //                                                                   onClosing: () {
                //
                //                                                                   },
                //                                                                   builder: (BuildContext context) {
                //                                                                     return InventoryManagerShowProductStockPosition();
                //                                                                   });
                //                                                             });
                //                                                         future.then((void value){
                //                                                           print('PRODUCT DELETE CONFIRMATION:' + confirmIMProductDeletion.toString());
                //                                                           if(confirmIMProductDeletion)
                //                                                           {
                //                                                             FirebaseDatabase.instance
                //                                                                 .ref()
                //                                                                 .child('stores')
                //                                                                 .child('KIRANAWALA_STORE_11')
                //                                                                 .child('products')
                //                                                                 .child(imSKUToUpdate.toString())
                //                                                                 .remove()
                //                                                                 .then((value) {
                //                                                               if (kDebugMode) {
                //                                                                 print('Product Removed Successfully!!');
                //                                                               }
                //                                                               FirebaseFirestore.instance.collection('stores/KIRANAWALA_STORE_11/PRODUCTS').doc(imSKUToUpdate.toString()).delete().then((value)
                //                                                               {
                //                                                                 if (kDebugMode) {
                //                                                                   print('Product Removed Successfully');
                //                                                                 }
                //
                //                                                                 productMapForCategory.remove(imSKUToUpdate);
                //                                                                 categoryProducts.clear();
                //                                                                 productMapForCategory.forEach((key, value) {
                //                                                                   categoryProducts.add(value);
                //                                                                 });
                //
                //                                                                 setState(() {
                //                                                                   FocusScope.of(context).requestFocus(stockPositionListFocusNode);
                //                                                                   scrollToStockPositionListItem(highlightedStockPositionListViewItemIndex);
                //                                                                 });
                //                                                               }).catchError((value) {
                //                                                                 if (kDebugMode) {
                //                                                                   print('Product Could Not Be Removed. Please try again later!!');
                //                                                                 }
                //                                                                 setState(() {
                //                                                                 });
                //                                                               });
                //                                                             }).catchError((value){
                //                                                               if (kDebugMode) {
                //                                                                 print('Product Could not be removed.');
                //                                                               }
                //                                                             });
                //                                                           }
                //                                                         });
                //                                                       });
                //
                //
                //                                                     },
                //                                                   ),
                //                                                 ),
                //                                               )
                //                                             ],
                //                                           ),
                //                                         ),
                //                                         Expanded(
                //                                             flex: 2,
                //                                             child: SizedBox(
                //                                               height: 60,
                //                                               child: Padding(
                //                                                 padding:
                //                                                 const EdgeInsets.all(2.0),
                //                                                 child: Container(
                //                                                   decoration: BoxDecoration(
                //                                                       shape: BoxShape.rectangle,
                //                                                       borderRadius:
                //                                                       BorderRadius.circular(
                //                                                           4.0),
                //                                                       border: Border.all(
                //                                                           color: Colors.black),
                //                                                       color: Colors.grey),
                //                                                   child: Row(
                //                                                     children: [
                //                                                       Expanded(
                //                                                         flex:2,
                //                                                         child:
                //                                                         Center(
                //                                                           child: FittedBox(
                //                                                             fit: BoxFit.contain,
                //                                                             child: Text(
                //                                                               "\u20B9${filteredStockPositionList[index].productPrice}/-",
                //                                                               style: const TextStyle(
                //                                                                 fontFamily:
                //                                                                 'Montserrat',
                //                                                                 color: Colors.black,
                //                                                                 fontWeight:
                //                                                                 FontWeight.bold,
                //                                                                 fontSize: 36.0,
                //                                                               ),
                //                                                             ),
                //                                                           ),
                //                                                         ),
                //                                                       ),
                //                                                       // if(textBasedSearchResultList[index].productRecentStockOutwardDate != null)
                //                                                       //   Expanded(
                //                                                       //     flex:2,
                //                                                       //   child:
                //                                                       // Center(
                //                                                       //   child: FittedBox(
                //                                                       //     fit: BoxFit.contain,
                //                                                       //     child: Text(
                //                                                       //       textBasedSearchResultList[index].productRecentStockOutwardDate,
                //                                                       //       style: const TextStyle(
                //                                                       //         fontFamily:
                //                                                       //         'Montserrat',
                //                                                       //         color: Colors.black,
                //                                                       //         fontWeight:
                //                                                       //         FontWeight.bold,
                //                                                       //         fontSize: 36.0,
                //                                                       //       ),
                //                                                       //     ),
                //                                                       //   ),
                //                                                       // ),
                //                                                       //   )
                //                                                     ],
                //                                                   ),
                //                                                 ),
                //                                               ),
                //                                             )),
                //                                         Expanded(
                //                                             flex: 2,
                //                                             child:
                //                                             Row(
                //                                               children: [
                //                                                 Expanded(
                //                                                     flex: 2,
                //                                                     child: SizedBox(
                //                                                       height: 60,
                //                                                       child: Padding(
                //                                                         padding:
                //                                                         const EdgeInsets.all(2.0),
                //                                                         child: Container(
                //                                                           decoration: BoxDecoration(
                //                                                               shape: BoxShape.rectangle,
                //                                                               borderRadius:
                //                                                               BorderRadius.circular(
                //                                                                   4.0),
                //                                                               border: Border.all(
                //                                                                   color: Colors.black),
                //                                                               color: Colors.grey),
                //                                                           child: Center(
                //                                                             child: FittedBox(
                //                                                               fit: BoxFit.contain,
                //                                                               child: Text(
                //                                                                 "${filteredStockPositionList[index].productSKU}",
                //                                                                 style: const TextStyle(
                //                                                                   fontFamily:
                //                                                                   'Montserrat',
                //                                                                   color: Colors.black,
                //                                                                   fontWeight:
                //                                                                   FontWeight.bold,
                //                                                                   fontSize: 36.0,
                //                                                                 ),
                //                                                               ),
                //                                                             ),
                //                                                           ),
                //                                                         ),
                //                                                       ),
                //                                                     )),
                //                                                 Expanded(
                //                                                     flex: 2,
                //                                                     child: SizedBox(
                //                                                       height: 60,
                //                                                       child: Padding(
                //                                                         padding:
                //                                                         const EdgeInsets.all(2.0),
                //                                                         child: Container(
                //                                                           decoration: BoxDecoration(
                //                                                               shape: BoxShape.rectangle,
                //                                                               borderRadius:
                //                                                               BorderRadius.circular(
                //                                                                   4.0),
                //                                                               border: Border.all(
                //                                                                   color: Colors.black),
                //                                                               color: Colors.grey),
                //                                                           child:
                //                                                           ),
                //                                                         ),
                //                                                       ),
                //                                                     )),
                //                                               ],
                //                                             )
                //                                         ),
                //                                         Expanded(
                //                                             flex: 2,
                //                                             child:
                //                                             Row(
                //                                               children: [
                //                                                 Expanded(
                //                                                     flex: 2,
                //                                                     child: SizedBox(
                //                                                       height: 60,
                //                                                       child: Padding(
                //                                                         padding:
                //                                                         const EdgeInsets.all(2.0),
                //                                                         child: Container(
                //                                                           decoration: BoxDecoration(
                //                                                               shape: BoxShape.rectangle,
                //                                                               borderRadius:
                //                                                               BorderRadius.circular(
                //                                                                   4.0),
                //                                                               border: Border.all(
                //                                                                   color: Colors.black),
                //                                                               color: Colors.grey),
                //                                                           child: Center(
                //                                                             child: FittedBox(
                //                                                               fit: BoxFit.contain,
                //                                                               child: Text(
                //                                                                 "${filteredStockPositionList[index].productCategory}",
                //                                                                 style: const TextStyle(
                //                                                                   fontFamily:
                //                                                                   'Montserrat',
                //                                                                   color: Colors.black,
                //                                                                   fontWeight:
                //                                                                   FontWeight.bold,
                //                                                                   fontSize: 36.0,
                //                                                                 ),
                //                                                               ),
                //                                                             ),
                //                                                           ),
                //                                                         ),
                //                                                       ),
                //                                                     )),
                //                                                 Expanded(
                //                                                     flex: 2,
                //                                                     child: SizedBox(
                //                                                       height: 60,
                //                                                       child: Padding(
                //                                                         padding:
                //                                                         const EdgeInsets.all(2.0),
                //                                                         child: Container(
                //                                                           decoration: BoxDecoration(
                //                                                               shape: BoxShape.rectangle,
                //                                                               borderRadius:
                //                                                               BorderRadius.circular(
                //                                                                   4.0),
                //                                                               border: Border.all(
                //                                                                   color: Colors.black),
                //                                                               color: Colors.grey),
                //                                                           child: Center(
                //                                                             child: FittedBox(
                //                                                               fit: BoxFit.contain,
                //                                                               child: Text(
                //                                                                 "${filteredStockPositionList[index].productBrand}",
                //                                                                 style: const TextStyle(
                //                                                                   fontFamily:
                //                                                                   'Montserrat',
                //                                                                   color: Colors.black,
                //                                                                   fontWeight:
                //                                                                   FontWeight.bold,
                //                                                                   fontSize: 36.0,
                //                                                                 ),
                //                                                               ),
                //                                                             ),
                //                                                           ),
                //                                                         ),
                //                                                       ),
                //                                                     )),
                //                                               ],
                //                                             )
                //                                         ),
                //                                         Expanded(
                //                                             flex: 2,
                //                                             child: SizedBox(
                //                                               height: 60,
                //                                               child: Padding(
                //                                                 padding:
                //                                                 const EdgeInsets.all(2.0),
                //                                                 child: Container(
                //                                                   decoration: BoxDecoration(
                //                                                       shape: BoxShape.rectangle,
                //                                                       borderRadius:
                //                                                       BorderRadius.circular(
                //                                                           4.0),
                //                                                       border: Border.all(
                //                                                           color: Colors.black),
                //                                                       color: Colors.grey),
                //                                                   child: Row(
                //                                                     children: [
                //                                                       Expanded(
                //                                                         flex:2,
                //                                                         child:
                //                                                         Center(
                //                                                           child: FittedBox(
                //                                                             fit: BoxFit.contain,
                //                                                             child: Text(
                //                                                               "\u20B9${filteredStockPositionList[index].productRecentStockOutwardTimeStamp}/-",
                //                                                               style: const TextStyle(
                //                                                                 fontFamily:
                //                                                                 'Montserrat',
                //                                                                 color: Colors.black,
                //                                                                 fontWeight:
                //                                                                 FontWeight.bold,
                //                                                                 fontSize: 36.0,
                //                                                               ),
                //                                                             ),
                //                                                           ),
                //                                                         ),
                //                                                       ),
                //                                                       // if(textBasedSearchResultList[index].productRecentStockOutwardDate != null)
                //                                                       //   Expanded(
                //                                                       //     flex:2,
                //                                                       //   child:
                //                                                       // Center(
                //                                                       //   child: FittedBox(
                //                                                       //     fit: BoxFit.contain,
                //                                                       //     child: Text(
                //                                                       //       textBasedSearchResultList[index].productRecentStockOutwardDate,
                //                                                       //       style: const TextStyle(
                //                                                       //         fontFamily:
                //                                                       //         'Montserrat',
                //                                                       //         color: Colors.black,
                //                                                       //         fontWeight:
                //                                                       //         FontWeight.bold,
                //                                                       //         fontSize: 36.0,
                //                                                       //       ),
                //                                                       //     ),
                //                                                       //   ),
                //                                                       // ),
                //                                                       //   )
                //                                                     ],
                //                                                   ),
                //                                                 ),
                //                                               ),
                //                                             )),
                //                                       ],
                //                                     ),
                //                                   ),
                //                                 ]
                //                             ),
                //                           ),
                //                         // ],
                //                       // ),
                //                     // Row(
                //                     //   children: [
                //                     //     Expanded(
                //                     //       flex:2,
                //                     //       child: Center(
                //                     //         child: Text(
                //                     //           filteredStockPositionList[index]
                //                     //           ['productName']
                //                     //               .toUpperCase(),
                //                     //           maxLines: 3,
                //                     //           style: const TextStyle(
                //                     //               color: Colors.black,
                //                     //               fontSize: 16.0,
                //                     //               fontWeight:
                //                     //               FontWeight.bold,
                //                     //               fontFamily: "Montserrat"),
                //                     //         ),
                //                     //       ),
                //                     //     ),
                //                     //     Expanded(
                //                     //       flex:2,
                //                     //       child: Center(
                //                     //         child: Text(
                //                     //           filteredStockPositionList[index]
                //                     //           ['productName']
                //                     //               .toUpperCase(),
                //                     //           maxLines: 3,
                //                     //           style: const TextStyle(
                //                     //               color: Colors.black,
                //                     //               fontSize: 16.0,
                //                     //               fontWeight:
                //                     //               FontWeight.bold,
                //                     //               fontFamily: "Montserrat"),
                //                     //         ),
                //                     //       ),
                //                     //     ),
                //                     //   ],
                //                     // ),
                //                   // ),
                //                   Expanded(
                //                     flex: 2,
                //                     child: SizedBox(
                //                       height: 60,
                //                       child: Row(
                //                         children: [
                //                           Expanded(
                //                             flex: 2,
                //                             child: Padding(
                //                               padding:
                //                               const EdgeInsets
                //                                   .all(2.0),
                //                               child: Container(
                //                                 decoration: BoxDecoration(
                //                                     shape: BoxShape
                //                                         .rectangle,
                //                                     borderRadius:
                //                                     BorderRadius
                //                                         .circular(
                //                                         4.0),
                //                                     border: Border.all(
                //                                         color: Colors
                //                                             .black),
                //                                     color:
                //                                     Colors.grey),
                //                                 child: Center(
                //                                   child: FittedBox(
                //                                     fit: BoxFit
                //                                         .contain,
                //                                     child: Text(
                //                                       "\u20B9${filteredStockPositionList[index].productPrice.toStringAsFixed(2)}/-",
                //                                       style:
                //                                       const TextStyle(
                //                                         fontFamily:
                //                                         'Montserrat',
                //                                         color: Colors
                //                                             .black,
                //                                         fontWeight:
                //                                         FontWeight
                //                                             .bold,
                //                                         fontSize:
                //                                         36.0,
                //                                       ),
                //                                     ),
                //                                   ),
                //                                 ),
                //                               ),
                //                             ),
                //                           ),
                //                           Expanded(
                //                             flex: 6,
                //                             child: SizedBox(
                //                               height: 60,
                //                               child: Row(
                //                                 children: [
                //                                   if(filteredStockPositionList[index].productStockInwardTillDate != null)
                //                                   Expanded(
                //                                     flex: 2,
                //                                     child: Padding(
                //                                       padding:
                //                                       const EdgeInsets
                //                                           .all(2.0),
                //                                       child: Container(
                //                                         decoration: BoxDecoration(
                //                                             shape: BoxShape
                //                                                 .rectangle,
                //                                             borderRadius:
                //                                             BorderRadius
                //                                                 .circular(
                //                                                 4.0),
                //                                             border: Border.all(
                //                                                 color: Colors
                //                                                     .black),
                //                                             color:
                //                                             Colors.grey),
                //                                         child:
                //                                         Center(
                //                                           child: FittedBox(
                //                                             fit: BoxFit
                //                                                 .contain,
                //                                             child: Text(
                //                                               filteredStockPositionList[index].productStockInwardTillDate.toString(),
                //                                               style:
                //                                               const TextStyle(
                //                                                 fontFamily:
                //                                                 'Montserrat',
                //                                                 color: Colors
                //                                                     .black,
                //                                                 fontWeight:
                //                                                 FontWeight
                //                                                     .bold,
                //                                                 fontSize:
                //                                                 36.0,
                //                                               ),
                //                                             ),
                //                                           ),
                //                                         ),
                //                                       ),
                //                                     ),
                //                                   ),
                //                                   if(filteredStockPositionList[index].productStockInwardTillDate == null)
                //                                     Expanded(
                //                                       flex: 2,
                //                                       child: SizedBox(
                //                                         height: 60,
                //                                         child: Row(
                //                                           children: [
                //                                             Expanded(
                //                                               flex: 2,
                //                                               child: Padding(
                //                                                 padding:
                //                                                 const EdgeInsets
                //                                                     .all(2.0),
                //                                                 child: Container(
                //                                                   decoration: BoxDecoration(
                //                                                       shape: BoxShape
                //                                                           .rectangle,
                //                                                       borderRadius:
                //                                                       BorderRadius
                //                                                           .circular(
                //                                                           4.0),
                //                                                       border: Border.all(
                //                                                           color: Colors
                //                                                               .black),
                //                                                       color:
                //                                                       Colors.grey),
                //                                                   child: Center(
                //                                                     child: FittedBox(
                //                                                       fit: BoxFit
                //                                                           .contain,
                //                                                       child: Text(
                //                                                         "0.00",
                //                                                         style:
                //                                                         const TextStyle(
                //                                                           fontFamily:
                //                                                           'Montserrat',
                //                                                           color: Colors
                //                                                               .black,
                //                                                           fontWeight:
                //                                                           FontWeight
                //                                                               .bold,
                //                                                           fontSize:
                //                                                           36.0,
                //                                                         ),
                //                                                       ),
                //                                                     ),
                //                                                   ),
                //                                                 ),
                //                                               ),
                //                                             ),
                //                                           ],
                //                                         ),
                //                                       ),
                //                                     ),
                //                                   if(filteredStockPositionList[index].productStockOutwardTillDate != null)
                //                                     Expanded(
                //                                       flex: 2,
                //                                       child: SizedBox(
                //                                         height: 60,
                //                                         child: Row(
                //                                           children: [
                //                                             Expanded(
                //                                               flex: 2,
                //                                               child: Padding(
                //                                                 padding:
                //                                                 const EdgeInsets
                //                                                     .all(2.0),
                //                                                 child: Container(
                //                                                   decoration: BoxDecoration(
                //                                                       shape: BoxShape
                //                                                           .rectangle,
                //                                                       borderRadius:
                //                                                       BorderRadius
                //                                                           .circular(
                //                                                           4.0),
                //                                                       border: Border.all(
                //                                                           color: Colors
                //                                                               .black),
                //                                                       color:
                //                                                       Colors.grey),
                //                                                   child: Center(
                //                                                     child: FittedBox(
                //                                                       fit: BoxFit
                //                                                           .contain,
                //                                                       child: Text(
                //                                                         filteredStockPositionList[index].productStockOutwardTillDate.toString(),
                //                                                         style:
                //                                                         const TextStyle(
                //                                                           fontFamily:
                //                                                           'Montserrat',
                //                                                           color: Colors
                //                                                               .black,
                //                                                           fontWeight:
                //                                                           FontWeight
                //                                                               .bold,
                //                                                           fontSize:
                //                                                           36.0,
                //                                                         ),
                //                                                       ),
                //                                                     ),
                //                                                   ),
                //                                                 ),
                //                                               ),
                //                                             ),
                //                                             // Expanded(
                //                                             //   flex: 2,
                //                                             //   child: Padding(
                //                                             //     padding:
                //                                             //     const EdgeInsets
                //                                             //         .all(2.0),
                //                                             //     child: Container(
                //                                             //       decoration: BoxDecoration(
                //                                             //           shape: BoxShape
                //                                             //               .rectangle,
                //                                             //           borderRadius:
                //                                             //           BorderRadius
                //                                             //               .circular(
                //                                             //               4.0),
                //                                             //           border: Border.all(
                //                                             //               color: Colors
                //                                             //                   .black),
                //                                             //           color:
                //                                             //           Colors.grey),
                //                                             //       child: Center(
                //                                             //         child: FittedBox(
                //                                             //           fit: BoxFit
                //                                             //               .contain,
                //                                             //           child: Text(
                //                                             //             "${filteredStockPositionList[index]['stockInwardTillDate']}",
                //                                             //             style:
                //                                             //             const TextStyle(
                //                                             //               fontFamily:
                //                                             //               'Montserrat',
                //                                             //               color: Colors
                //                                             //                   .black,
                //                                             //               fontWeight:
                //                                             //               FontWeight
                //                                             //                   .bold,
                //                                             //               fontSize:
                //                                             //               36.0,
                //                                             //             ),
                //                                             //           ),
                //                                             //         ),
                //                                             //       ),
                //                                             //     ),
                //                                             //   ),
                //                                             // ),
                //                                           ],
                //                                         ),
                //                                       ),
                //                                     ),
                //                                 ],
                //                               ),
                //                             ),
                //                           ),
                //
                //                         ]
                //                         ),
                //                 ),
                //
                //           ),
                //
                //
                //                   // if(filteredStockPositionList[index].productRecentStockOutwardDate != null)
                //                   //   Expanded(
                //                   //     flex: 2,
                //                   //     child:Row(
                //                   //         children:[
                //                   //           Expanded(
                //                   //             flex:6,
                //                   //             child: Center(
                //                   //               child: Text(
                //                   //                 'RECENT STOCK OUTWARD DATE:',
                //                   //                 maxLines: 3,
                //                   //                 style: const TextStyle(
                //                   //                     color: Colors.black,
                //                   //                     fontSize: 16.0,
                //                   //                     fontWeight:
                //                   //                     FontWeight.bold,
                //                   //                     fontFamily: "Montserrat"),
                //                   //               ),
                //                   //             ),
                //                   //           ),
                //                   //           Expanded(
                //                   //             flex:2,
                //                   //             child: Center(
                //                   //               child: Text(
                //                   //                 filteredStockPositionList[index].productRecentStockOutwardDate
                //                   //                     .toUpperCase(),
                //                   //                 maxLines: 3,
                //                   //                 style: const TextStyle(
                //                   //                     color: Colors.black,
                //                   //                     fontSize: 16.0,
                //                   //                     fontWeight:
                //                   //                     FontWeight.bold,
                //                   //                     fontFamily: "Montserrat"),
                //                   //               ),
                //                   //             ),
                //                   //           ),
                //                   //         ]
                //                   //     ),
                //                   //   ),
                //                   // if(filteredStockPositionList[index]
                //                   // .productRecentStockOutwardDate == null)
                //                   //   Expanded(
                //                   //     flex: 2,
                //                   //     child:Row(
                //                   //         children:[
                //                   //           Expanded(
                //                   //             flex:6,
                //                   //             child: Center(
                //                   //               child: Text(
                //                   //                 'RECENT STOCK OUTWARD DATE:',
                //                   //                 maxLines: 3,
                //                   //                 style: const TextStyle(
                //                   //                     color: Colors.black,
                //                   //                     fontSize: 16.0,
                //                   //                     fontWeight:
                //                   //                     FontWeight.bold,
                //                   //                     fontFamily: "Montserrat"),
                //                   //               ),
                //                   //             ),
                //                   //           ),
                //                   //           Expanded(
                //                   //             flex:2,
                //                   //             child: Center(
                //                   //               child: Text(
                //                   //                 'N/A',
                //                   //                 maxLines: 3,
                //                   //                 style: const TextStyle(
                //                   //                     color: Colors.black,
                //                   //                     fontSize: 16.0,
                //                   //                     fontWeight:
                //                   //                     FontWeight.bold,
                //                   //                     fontFamily: "Montserrat"),
                //                   //               ),
                //                   //             ),
                //                   //           ),
                //                   //         ]
                //                   //     ),
                //                   //   ),
                //                   //
                //                   // if(filteredStockPositionList[index].
                //                   // productRecentStockOutwardTime != null)
                //                   //   Expanded(
                //                   //     flex: 2,
                //                   //     child:Row(
                //                   //         children:[
                //                   //           Expanded(
                //                   //             flex:6,
                //                   //             child: Center(
                //                   //               child: Text(
                //                   //                 'RECENT STOCK OUTWARD TIME:',
                //                   //                 maxLines: 3,
                //                   //                 style: const TextStyle(
                //                   //                     color: Colors.black,
                //                   //                     fontSize: 16.0,
                //                   //                     fontWeight:
                //                   //                     FontWeight.bold,
                //                   //                     fontFamily: "Montserrat"),
                //                   //               ),
                //                   //             ),
                //                   //           ),
                //                   //           Expanded(
                //                   //             flex:2,
                //                   //             child: Center(
                //                   //               child: Text(
                //                   //                 filteredStockPositionList[index].productRecentStockOutwardTime
                //                   //                     .toUpperCase(),
                //                   //                 maxLines: 3,
                //                   //                 style: const TextStyle(
                //                   //                     color: Colors.black,
                //                   //                     fontSize: 16.0,
                //                   //                     fontWeight:
                //                   //                     FontWeight.bold,
                //                   //                     fontFamily: "Montserrat"),
                //                   //               ),
                //                   //             ),
                //                   //           ),
                //                   //         ]
                //                   //     ),
                //                   //   ),
                //                   // if(filteredStockPositionList[index]
                //                   // .productRecentStockOutwardTime == null)
                //                   //   Expanded(
                //                   //     flex: 2,
                //                   //     child:Row(
                //                   //         children:[
                //                   //           Expanded(
                //                   //             flex:6,
                //                   //             child: Center(
                //                   //               child: Text(
                //                   //                 'RECENT STOCK OUTWARD TIME:',
                //                   //                 maxLines: 3,
                //                   //                 style: const TextStyle(
                //                   //                     color: Colors.black,
                //                   //                     fontSize: 16.0,
                //                   //                     fontWeight:
                //                   //                     FontWeight.bold,
                //                   //                     fontFamily: "Montserrat"),
                //                   //               ),
                //                   //             ),
                //                   //           ),
                //                   //           Expanded(
                //                   //             flex:2,
                //                   //             child: Center(
                //                   //               child: Text(
                //                   //                 'N/A',
                //                   //                 maxLines: 3,
                //                   //                 style: const TextStyle(
                //                   //                     color: Colors.black,
                //                   //                     fontSize: 16.0,
                //                   //                     fontWeight:
                //                   //                     FontWeight.bold,
                //                   //                     fontFamily: "Montserrat"),
                //                   //               ),
                //                   //             ),
                //                   //           ),
                //                   //         ]
                //                   //     ),
                //                   //   ),
                //                   //
                //                   // if(filteredStockPositionList[index].productRecentStockInwardDate != null)
                //                   //   Expanded(
                //                   //     flex: 2,
                //                   //     child:Row(
                //                   //         children:[
                //                   //           Expanded(
                //                   //             flex:6,
                //                   //             child: Center(
                //                   //               child: Text(
                //                   //                 'RECENT STOCK INWARD DATE:',
                //                   //                 maxLines: 3,
                //                   //                 style: const TextStyle(
                //                   //                     color: Colors.black,
                //                   //                     fontSize: 16.0,
                //                   //                     fontWeight:
                //                   //                     FontWeight.bold,
                //                   //                     fontFamily: "Montserrat"),
                //                   //               ),
                //                   //             ),
                //                   //           ),
                //                   //           Expanded(
                //                   //             flex:2,
                //                   //             child: Center(
                //                   //               child: Text(
                //                   //                 filteredStockPositionList[index].productRecentStockInwardDate
                //                   //                     .toUpperCase(),
                //                   //                 maxLines: 3,
                //                   //                 style: const TextStyle(
                //                   //                     color: Colors.black,
                //                   //                     fontSize: 16.0,
                //                   //                     fontWeight:
                //                   //                     FontWeight.bold,
                //                   //                     fontFamily: "Montserrat"),
                //                   //               ),
                //                   //             ),
                //                   //           ),
                //                   //         ]
                //                   //     ),
                //                   //   ),
                //                   // if(filteredStockPositionList[index].productRecentStockInwardDate == null)
                //                   //   Expanded(
                //                   //     flex: 2,
                //                   //     child:Row(
                //                   //         children:[
                //                   //           Expanded(
                //                   //             flex:6,
                //                   //             child: Center(
                //                   //               child: Text(
                //                   //                 'RECENT STOCK INWARD DATE:',
                //                   //                 maxLines: 3,
                //                   //                 style: const TextStyle(
                //                   //                     color: Colors.black,
                //                   //                     fontSize: 16.0,
                //                   //                     fontWeight:
                //                   //                     FontWeight.bold,
                //                   //                     fontFamily: "Montserrat"),
                //                   //               ),
                //                   //             ),
                //                   //           ),
                //                   //           Expanded(
                //                   //             flex:2,
                //                   //             child: Center(
                //                   //               child: Text(
                //                   //                 'N/A',
                //                   //                 maxLines: 3,
                //                   //                 style: const TextStyle(
                //                   //                     color: Colors.black,
                //                   //                     fontSize: 16.0,
                //                   //                     fontWeight:
                //                   //                     FontWeight.bold,
                //                   //                     fontFamily: "Montserrat"),
                //                   //               ),
                //                   //             ),
                //                   //           ),
                //                   //         ]
                //                   //     ),
                //                   //   ),
                //                   //
                //                   // if(filteredStockPositionList[index].productRecentStockInwardTime != null)
                //                   //   Expanded(
                //                   //     flex: 2,
                //                   //     child:Row(
                //                   //         children:[
                //                   //           Expanded(
                //                   //             flex:6,
                //                   //             child: Center(
                //                   //               child: Text(
                //                   //                 'RECENT STOCK INWARD TIME:',
                //                   //                 maxLines: 3,
                //                   //                 style: const TextStyle(
                //                   //                     color: Colors.black,
                //                   //                     fontSize: 16.0,
                //                   //                     fontWeight:
                //                   //                     FontWeight.bold,
                //                   //                     fontFamily: "Montserrat"),
                //                   //               ),
                //                   //             ),
                //                   //           ),
                //                   //           Expanded(
                //                   //             flex:2,
                //                   //             child: Center(
                //                   //               child: Text(
                //                   //                 filteredStockPositionList[index].productRecentStockInwardTime
                //                   //                     .toUpperCase(),
                //                   //                 maxLines: 3,
                //                   //                 style: const TextStyle(
                //                   //                     color: Colors.black,
                //                   //                     fontSize: 16.0,
                //                   //                     fontWeight:
                //                   //                     FontWeight.bold,
                //                   //                     fontFamily: "Montserrat"),
                //                   //               ),
                //                   //             ),
                //                   //           ),
                //                   //         ]
                //                   //     ),
                //                   //   ),
                //                   // if(filteredStockPositionList[index].productRecentStockInwardTime == null)
                //                   //   Expanded(
                //                   //     flex: 2,
                //                   //     child:Row(
                //                   //         children:[
                //                   //           Expanded(
                //                   //             flex:6,
                //                   //             child: Center(
                //                   //               child: Text(
                //                   //                 'RECENT STOCK INWARD TIME:',
                //                   //                 maxLines: 3,
                //                   //                 style: const TextStyle(
                //                   //                     color: Colors.black,
                //                   //                     fontSize: 16.0,
                //                   //                     fontWeight:
                //                   //                     FontWeight.bold,
                //                   //                     fontFamily: "Montserrat"),
                //                   //               ),
                //                   //             ),
                //                   //           ),
                //                   //           Expanded(
                //                   //             flex:2,
                //                   //             child: Center(
                //                   //               child: Text(
                //                   //                 'N/A',
                //                   //                 maxLines: 3,
                //                   //                 style: const TextStyle(
                //                   //                     color: Colors.black,
                //                   //                     fontSize: 16.0,
                //                   //                     fontWeight:
                //                   //                     FontWeight.bold,
                //                   //                     fontFamily: "Montserrat"),
                //                   //               ),
                //                   //             ),
                //                   //           ),
                //                   //         ]
                //                   //     ),
                //                   //   ),
                //                   //
                //                   // if(filteredStockPositionList[index].productRecentStockPositionResetDate != null)
                //                   //   Expanded(
                //                   //     flex: 2,
                //                   //     child:Row(
                //                   //         children:[
                //                   //           Expanded(
                //                   //             flex:6,
                //                   //             child: Center(
                //                   //               child: Text(
                //                   //                 'RECENT STOCK POSITION RESET DATE:',
                //                   //                 maxLines: 3,
                //                   //                 style: const TextStyle(
                //                   //                     color: Colors.black,
                //                   //                     fontSize: 16.0,
                //                   //                     fontWeight:
                //                   //                     FontWeight.bold,
                //                   //                     fontFamily: "Montserrat"),
                //                   //               ),
                //                   //             ),
                //                   //           ),
                //                   //           Expanded(
                //                   //             flex:2,
                //                   //             child: Center(
                //                   //               child: Text(
                //                   //                 filteredStockPositionList[index].productRecentStockPositionResetDate
                //                   //                     .toUpperCase(),
                //                   //                 maxLines: 3,
                //                   //                 style: const TextStyle(
                //                   //                     color: Colors.black,
                //                   //                     fontSize: 16.0,
                //                   //                     fontWeight:
                //                   //                     FontWeight.bold,
                //                   //                     fontFamily: "Montserrat"),
                //                   //               ),
                //                   //             ),
                //                   //           ),
                //                   //         ]
                //                   //     ),
                //                   //   ),
                //                   // if(filteredStockPositionList[index].productRecentStockPositionResetDate == null)
                //                   //   Expanded(
                //                   //     flex: 2,
                //                   //     child:Row(
                //                   //         children:[
                //                   //           Expanded(
                //                   //             flex:6,
                //                   //             child: Center(
                //                   //               child: Text(
                //                   //                 'RECENT STOCK POSITION RESET DATE:',
                //                   //                 maxLines: 3,
                //                   //                 style: const TextStyle(
                //                   //                     color: Colors.black,
                //                   //                     fontSize: 16.0,
                //                   //                     fontWeight:
                //                   //                     FontWeight.bold,
                //                   //                     fontFamily: "Montserrat"),
                //                   //               ),
                //                   //             ),
                //                   //           ),
                //                   //           Expanded(
                //                   //             flex:2,
                //                   //             child: Center(
                //                   //               child: Text(
                //                   //                 'N/A',
                //                   //                 maxLines: 3,
                //                   //                 style: const TextStyle(
                //                   //                     color: Colors.black,
                //                   //                     fontSize: 16.0,
                //                   //                     fontWeight:
                //                   //                     FontWeight.bold,
                //                   //                     fontFamily: "Montserrat"),
                //                   //               ),
                //                   //             ),
                //                   //           ),
                //                   //         ]
                //                   //     ),
                //                   //   ),
                //                   //
                //                   // if(filteredStockPositionList[index].productRecentStockPositionResetTime != null)
                //                   //   Expanded(
                //                   //     flex: 2,
                //                   //     child:Row(
                //                   //         children:[
                //                   //           Expanded(
                //                   //             flex:6,
                //                   //             child: Center(
                //                   //               child: Text(
                //                   //                 'RECENT STOCK POSITION RESET TIME:',
                //                   //                 maxLines: 3,
                //                   //                 style: const TextStyle(
                //                   //                     color: Colors.black,
                //                   //                     fontSize: 16.0,
                //                   //                     fontWeight:
                //                   //                     FontWeight.bold,
                //                   //                     fontFamily: "Montserrat"),
                //                   //               ),
                //                   //             ),
                //                   //           ),
                //                   //           Expanded(
                //                   //             flex:2,
                //                   //             child: Center(
                //                   //               child: Text(
                //                   //                 filteredStockPositionList[index].productRecentStockPositionResetTime
                //                   //                     .toUpperCase(),
                //                   //                 maxLines: 3,
                //                   //                 style: const TextStyle(
                //                   //                     color: Colors.black,
                //                   //                     fontSize: 16.0,
                //                   //                     fontWeight:
                //                   //                     FontWeight.bold,
                //                   //                     fontFamily: "Montserrat"),
                //                   //               ),
                //                   //             ),
                //                   //           ),
                //                   //         ]
                //                   //     ),
                //                   //   ),
                //                   // if(filteredStockPositionList[index].productRecentStockPositionResetTime == null)
                //                   //   Expanded(
                //                   //     flex: 2,
                //                   //     child:Row(
                //                   //         children:[
                //                   //           Expanded(
                //                   //             flex:6,
                //                   //             child: Center(
                //                   //               child: Text(
                //                   //                 'RECENT STOCK POSITION RESET TIME:',
                //                   //                 maxLines: 3,
                //                   //                 style: const TextStyle(
                //                   //                     color: Colors.black,
                //                   //                     fontSize: 16.0,
                //                   //                     fontWeight:
                //                   //                     FontWeight.bold,
                //                   //                     fontFamily: "Montserrat"),
                //                   //               ),
                //                   //             ),
                //                   //           ),
                //                   //           Expanded(
                //                   //             flex:2,
                //                   //             child: Center(
                //                   //               child: Text(
                //                   //                 'N/A',
                //                   //                 maxLines: 3,
                //                   //                 style: const TextStyle(
                //                   //                     color: Colors.black,
                //                   //                     fontSize: 16.0,
                //                   //                     fontWeight:
                //                   //                     FontWeight.bold,
                //                   //                     fontFamily: "Montserrat"),
                //                   //               ),
                //                   //             ),
                //                   //           ),
                //                   //         ]
                //                   //     ),
                //                   //   ),
                //                   ],
                //                 )));}
                //           ))),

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
              ]))),
    );
  }

          // Scaffold(
          //   body:
          //   Column(children: [
          //     SizedBox(
          //       width: MediaQuery.of(context).size.width,
          //       height: appBar.preferredSize.height * 1,
          //       child: FittedBox(
          //         fit: BoxFit.contain,
          //         child: Text(
          //           stockPositionSearchTextResultCount.toStringAsFixed(0)
          //               // +
          //               // ' / ' +
          //               // stockPositionSearchTextResultQty.toStringAsFixed(2) +
          //               // ' @ ' +
          //               // '\u20B9${stockPositionSearchTextResultValue.toStringAsFixed(2)}/-'
          //           ,
          //           style: const TextStyle(
          //             fontFamily: 'Montserrat',
          //             color: Colors.red,
          //             fontWeight: FontWeight.bold,
          //             fontSize: 48.0,
          //             backgroundColor: Colors.white,
          //           ),
          //         ),
          //       ),
          //     ),
          //     SizedBox(
          //         width: MediaQuery.of(context).size.width,
          //         height: appBar.preferredSize.height,
          //         child: RawKeyboardListener(
          //             onKey: (key) {
          //               // print(key);
          //               // print(key.data);
          //               // print(key.runtimeType.toString());
          //               // print(key.logicalKey.keyId);
          //               // print(key.logicalKey.keyLabel);
          //               // if(key.runtimeType.toString() == 'RawKeyDownEvent'){
          //               //   if(key.logicalKey.keyLabel == 'Arrow Down')
          //               //   {
          //               //     print('Arrow Down Pressed');
          //               //   }
          //               //   if(key.logicalKey.keyLabel == 'Arrow Up')
          //               //   {
          //               //     print('Arrow Up Pressed');
          //               //   }
          //               // }
          //               //
          //             },
          //             focusNode: stockPositionSearchTextFormFieldFocusNode,
          //             child: TextFormField(
          //                 focusNode: stockPositionSearchTextInputFocusNode,
          //                 controller: stockPositionSearchTextEditingController,
          //                 textCapitalization: TextCapitalization.characters,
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
          //                 onChanged: (value) {
          //                   print(value);
          //
          //                   filteredStockPositionList = [];
          //                   if (value != null && value.toString().length > 3) {                              // print(value);
          //                     // print(stockPositionList.length);
          //                     // print(filteredStockPositionList.length);
          //                     stockPositionSearchTextInput = value.toString();
          //                     print('stockOutwardSearchTextInput:' + stockPositionSearchTextInput);
          //
          //                     stockPositionSearchTextResultCount = 0;
          //                     stockPositionSearchTextResultQty = 0;
          //                     stockPositionSearchTextResultValue = 0;
          //                     stockPositionList.forEach((element) {
          //                       // print(element['productName']);
          //                       if (element['productName'] != null &&
          //                           element['productName']
          //                               .toString()
          //                               .toLowerCase()
          //                               .contains(stockPositionSearchTextInput
          //                               .toLowerCase())) {
          //                         print('Product Found');
          //                         print(element);
          //                         filteredStockPositionList.add(element);
          //                         // stockPositionSearchTextResultCount = stockPositionSearchTextResultCount + 1;
          //                         // stockPositionSearchTextResultQty = stockPositionSearchTextResultQty + element['productBilledQty'];
          //                         // stockPositionSearchTextResultValue = stockPositionSearchTextResultValue + (element['productPrice'] * element['productBilledQty']);
          //                       }
          //                     });
          //
          //                     stockPositionSearchTextResultCount = filteredStockPositionList.length;
          //
          //                     // print(textBasedSearchResultList);
          //
          //                     // productBarCodeInput = value.toString();
          //                     // print('BarCode Input:' + productBarCodeInput);
          //                     // productBarCodeTextEditingController.text = '';
          //                     // getProductDetails();
          //                     print(filteredStockPositionList.length);
          //                     setState(() {});
          //                   } else {
          //                     print(
          //                         'Entered Text / Info is insufficient for search. Please enter more info.');
          //                     filteredStockPositionList = stockPositionList;
          //                     stockPositionSearchTextResultCount = filteredStockPositionList.length;
          //                     setState(() {});
          //                   }
          //                 }))),
          //     // if(showingProducts)
          //     SizedBox(
          //       height: appBar.preferredSize.height * 11,
          //       child: RawKeyboardListener(
          //         focusNode: stockPositionListFocusNode,
          //         onKey: _onEventKey,
          //         child: ScrollablePositionedList.builder(
          //             itemScrollController:
          //             stockOutwardListItemScrollController,
          //             itemPositionsListener:
          //             stockOutwardListItemPositionsListener,
          //             scrollOffsetController:
          //             stockOutwardListItemScrollOffsetController,
          //             reverse: false,
          //             initialScrollIndex: 0,
          //             scrollDirection: Axis.vertical,
          //             itemCount: filteredStockPositionList.length,
          //             itemBuilder: (BuildContext context, int index) {
          //               return InkWell(
          //                   focusColor: Colors.blue,
          //                   hoverColor: Colors.blue,
          //                   onTap: () {
          //                     // print('clicked item $index');
          //                     // highlightedStockOutwardListViewItemIndex = index;
          //                     // setState(() {});
          //                   },
          //                   child: Container(
          //                     margin: const EdgeInsets.all(2.0),
          //                     decoration: BoxDecoration(
          //                       // color: (highlightedListViewItemIndex == index)
          //                       //     ? listViewItemHighlightedColor
          //                       //     : Colors.grey,
          //                         color: (stockPositionListFocusNode.hasFocus &&
          //                             highlightedStockPositionListViewItemIndex ==
          //                                 index)
          //                             ? Colors.blue
          //                             : Colors.white,
          //                         borderRadius: const BorderRadius.all(
          //                             Radius.circular(5.0)),
          //                         border: Border.all(color: Colors.blueGrey)),
          //                     child: Column(
          //                       children: [
          //                         SizedBox(
          //                           height: 120,
          //                           child: Row(
          //                             children: <Widget>[
          //                               Expanded(
          //                                 flex: 4,
          //                                 child: Padding(
          //                                   padding: const EdgeInsets.all(8.0),
          //                                   child: Container(
          //                                     //margin: new EdgeInsets.only(left: 46.0),
          //                                     decoration: BoxDecoration(
          //                                       shape: BoxShape.rectangle,
          //                                       borderRadius:
          //                                       BorderRadius.circular(8.0),
          //                                       image: DecorationImage(
          //                                         image: NetworkImage(
          //                                             filteredStockPositionList[index]
          //                                             ['productImageURL']),
          //                                         fit: BoxFit.contain,
          //                                       ),
          //                                     ),
          //                                   ),
          //                                 ),
          //                               ),
          //                               Expanded(
          //                                 flex: 8,
          //                                 child: Column(children: <Widget>[
          //                                   Expanded(
          //                                     flex: 2,
          //                                     child: Center(
          //                                       child: Text(
          //                                         filteredStockPositionList[index]
          //                                         ['productName']
          //                                             .toUpperCase(),
          //                                         maxLines: 3,
          //                                         style: const TextStyle(
          //                                             color: Colors.black,
          //                                             fontSize: 16.0,
          //                                             fontWeight:
          //                                             FontWeight.bold,
          //                                             fontFamily: "Montserrat"),
          //                                       ),
          //                                     ),
          //                                   ),
          //                                   Expanded(
          //                                     flex: 2,
          //                                     child: SizedBox(
          //                                       height: 60,
          //                                       child: Row(
          //                                         children: [
          //                                           Expanded(
          //                                             flex: 2,
          //                                             child: Padding(
          //                                               padding:
          //                                               const EdgeInsets
          //                                                   .all(2.0),
          //                                               child: Container(
          //                                                 decoration: BoxDecoration(
          //                                                     shape: BoxShape
          //                                                         .rectangle,
          //                                                     borderRadius:
          //                                                     BorderRadius
          //                                                         .circular(
          //                                                         4.0),
          //                                                     border: Border.all(
          //                                                         color: Colors
          //                                                             .black),
          //                                                     color:
          //                                                     Colors.grey),
          //                                                 child: Center(
          //                                                   child: FittedBox(
          //                                                     fit: BoxFit
          //                                                         .contain,
          //                                                     child: Text(
          //                                                       "\u20B9${filteredStockPositionList[index]['productPrice'].toStringAsFixed(2)}/-",
          //                                                       style:
          //                                                       const TextStyle(
          //                                                         fontFamily:
          //                                                         'Montserrat',
          //                                                         color: Colors
          //                                                             .black,
          //                                                         fontWeight:
          //                                                         FontWeight
          //                                                             .bold,
          //                                                         fontSize:
          //                                                         36.0,
          //                                                       ),
          //                                                     ),
          //                                                   ),
          //                                                 ),
          //                                               ),
          //                                             ),
          //                                           ),
          //                                         ],
          //                                       ),
          //                                     ),
          //                                   ),
          //                                   Expanded(
          //                                     flex: 2,
          //                                     child: SizedBox(
          //                                       height: 60,
          //                                       child: Row(
          //                                         children: [
          //                                           if(filteredStockPositionList[index]['stockInwardTillDate'] != null)
          //                                           Expanded(
          //                                             flex: 2,
          //                                             child: Padding(
          //                                               padding:
          //                                               const EdgeInsets
          //                                                   .all(2.0),
          //                                               child: Container(
          //                                                 decoration: BoxDecoration(
          //                                                     shape: BoxShape
          //                                                         .rectangle,
          //                                                     borderRadius:
          //                                                     BorderRadius
          //                                                         .circular(
          //                                                         4.0),
          //                                                     border: Border.all(
          //                                                         color: Colors
          //                                                             .black),
          //                                                     color:
          //                                                     Colors.grey),
          //                                                 child:
          //                                                 Center(
          //                                                   child: FittedBox(
          //                                                     fit: BoxFit
          //                                                         .contain,
          //                                                     child: Text(
          //                                                       "${filteredStockPositionList[index]['stockInwardTillDate']}",
          //                                                       style:
          //                                                       const TextStyle(
          //                                                         fontFamily:
          //                                                         'Montserrat',
          //                                                         color: Colors
          //                                                             .black,
          //                                                         fontWeight:
          //                                                         FontWeight
          //                                                             .bold,
          //                                                         fontSize:
          //                                                         36.0,
          //                                                       ),
          //                                                     ),
          //                                                   ),
          //                                                 ),
          //                                               ),
          //                                             ),
          //                                           ),
          //                                           if(filteredStockPositionList[index]['stockInwardTillDate'] == null)
          //                                             Expanded(
          //                                               flex: 2,
          //                                               child: SizedBox(
          //                                                 height: 60,
          //                                                 child: Row(
          //                                                   children: [
          //                                                     Expanded(
          //                                                       flex: 2,
          //                                                       child: Padding(
          //                                                         padding:
          //                                                         const EdgeInsets
          //                                                             .all(2.0),
          //                                                         child: Container(
          //                                                           decoration: BoxDecoration(
          //                                                               shape: BoxShape
          //                                                                   .rectangle,
          //                                                               borderRadius:
          //                                                               BorderRadius
          //                                                                   .circular(
          //                                                                   4.0),
          //                                                               border: Border.all(
          //                                                                   color: Colors
          //                                                                       .black),
          //                                                               color:
          //                                                               Colors.grey),
          //                                                           child: Center(
          //                                                             child: FittedBox(
          //                                                               fit: BoxFit
          //                                                                   .contain,
          //                                                               child: Text(
          //                                                                 "0.00",
          //                                                                 style:
          //                                                                 const TextStyle(
          //                                                                   fontFamily:
          //                                                                   'Montserrat',
          //                                                                   color: Colors
          //                                                                       .black,
          //                                                                   fontWeight:
          //                                                                   FontWeight
          //                                                                       .bold,
          //                                                                   fontSize:
          //                                                                   36.0,
          //                                                                 ),
          //                                                               ),
          //                                                             ),
          //                                                           ),
          //                                                         ),
          //                                                       ),
          //                                                     ),
          //                                                   ],
          //                                                 ),
          //                                               ),
          //                                             ),
          //                                           if(filteredStockPositionList[index]['stockOutwardTillDate'] != null)
          //                                             Expanded(
          //                                               flex: 2,
          //                                               child: SizedBox(
          //                                                 height: 60,
          //                                                 child: Row(
          //                                                   children: [
          //                                                     Expanded(
          //                                                       flex: 2,
          //                                                       child: Padding(
          //                                                         padding:
          //                                                         const EdgeInsets
          //                                                             .all(2.0),
          //                                                         child: Container(
          //                                                           decoration: BoxDecoration(
          //                                                               shape: BoxShape
          //                                                                   .rectangle,
          //                                                               borderRadius:
          //                                                               BorderRadius
          //                                                                   .circular(
          //                                                                   4.0),
          //                                                               border: Border.all(
          //                                                                   color: Colors
          //                                                                       .black),
          //                                                               color:
          //                                                               Colors.grey),
          //                                                           child: Center(
          //                                                             child: FittedBox(
          //                                                               fit: BoxFit
          //                                                                   .contain,
          //                                                               child: Text(
          //                                                                 "${filteredStockPositionList[index]['stockOutwardTillDate']}",
          //                                                                 style:
          //                                                                 const TextStyle(
          //                                                                   fontFamily:
          //                                                                   'Montserrat',
          //                                                                   color: Colors
          //                                                                       .black,
          //                                                                   fontWeight:
          //                                                                   FontWeight
          //                                                                       .bold,
          //                                                                   fontSize:
          //                                                                   36.0,
          //                                                                 ),
          //                                                               ),
          //                                                             ),
          //                                                           ),
          //                                                         ),
          //                                                       ),
          //                                                     ),
          //                                                     // Expanded(
          //                                                     //   flex: 2,
          //                                                     //   child: Padding(
          //                                                     //     padding:
          //                                                     //     const EdgeInsets
          //                                                     //         .all(2.0),
          //                                                     //     child: Container(
          //                                                     //       decoration: BoxDecoration(
          //                                                     //           shape: BoxShape
          //                                                     //               .rectangle,
          //                                                     //           borderRadius:
          //                                                     //           BorderRadius
          //                                                     //               .circular(
          //                                                     //               4.0),
          //                                                     //           border: Border.all(
          //                                                     //               color: Colors
          //                                                     //                   .black),
          //                                                     //           color:
          //                                                     //           Colors.grey),
          //                                                     //       child: Center(
          //                                                     //         child: FittedBox(
          //                                                     //           fit: BoxFit
          //                                                     //               .contain,
          //                                                     //           child: Text(
          //                                                     //             "${filteredStockPositionList[index]['stockInwardTillDate']}",
          //                                                     //             style:
          //                                                     //             const TextStyle(
          //                                                     //               fontFamily:
          //                                                     //               'Montserrat',
          //                                                     //               color: Colors
          //                                                     //                   .black,
          //                                                     //               fontWeight:
          //                                                     //               FontWeight
          //                                                     //                   .bold,
          //                                                     //               fontSize:
          //                                                     //               36.0,
          //                                                     //             ),
          //                                                     //           ),
          //                                                     //         ),
          //                                                     //       ),
          //                                                     //     ),
          //                                                     //   ),
          //                                                     // ),
          //                                                   ],
          //                                                 ),
          //                                               ),
          //                                             ),
          //                                           if(filteredStockPositionList[index]['stockOutwardTillDate'] == null)
          //                                             Expanded(
          //                                               flex: 2,
          //                                               child: SizedBox(
          //                                                 height: 60,
          //                                                 child: Row(
          //                                                   children: [
          //                                                     Expanded(
          //                                                       flex: 2,
          //                                                       child: Padding(
          //                                                         padding:
          //                                                         const EdgeInsets
          //                                                             .all(2.0),
          //                                                         child: Container(
          //                                                           decoration: BoxDecoration(
          //                                                               shape: BoxShape
          //                                                                   .rectangle,
          //                                                               borderRadius:
          //                                                               BorderRadius
          //                                                                   .circular(
          //                                                                   4.0),
          //                                                               border: Border.all(
          //                                                                   color: Colors
          //                                                                       .black),
          //                                                               color:
          //                                                               Colors.grey),
          //                                                           child: Center(
          //                                                             child: FittedBox(
          //                                                               fit: BoxFit
          //                                                                   .contain,
          //                                                               child: Text(
          //                                                                 "${filteredStockPositionList[index]['stockOutwardTillDate']}",
          //                                                                 style:
          //                                                                 const TextStyle(
          //                                                                   fontFamily:
          //                                                                   'Montserrat',
          //                                                                   color: Colors
          //                                                                       .black,
          //                                                                   fontWeight:
          //                                                                   FontWeight
          //                                                                       .bold,
          //                                                                   fontSize:
          //                                                                   36.0,
          //                                                                 ),
          //                                                               ),
          //                                                             ),
          //                                                           ),
          //                                                         ),
          //                                                       ),
          //                                                     ),
          //                                                     Expanded(
          //                                                       flex: 2,
          //                                                       child: Padding(
          //                                                         padding:
          //                                                         const EdgeInsets
          //                                                             .all(2.0),
          //                                                         child: Container(
          //                                                           decoration: BoxDecoration(
          //                                                               shape: BoxShape
          //                                                                   .rectangle,
          //                                                               borderRadius:
          //                                                               BorderRadius
          //                                                                   .circular(
          //                                                                   4.0),
          //                                                               border: Border.all(
          //                                                                   color: Colors
          //                                                                       .black),
          //                                                               color:
          //                                                               Colors.grey),
          //                                                           child: Center(
          //                                                             child: FittedBox(
          //                                                               fit: BoxFit
          //                                                                   .contain,
          //                                                               child: Text(
          //                                                                 "0.00",
          //                                                                 style:
          //                                                                 const TextStyle(
          //                                                                   fontFamily:
          //                                                                   'Montserrat',
          //                                                                   color: Colors
          //                                                                       .black,
          //                                                                   fontWeight:
          //                                                                   FontWeight
          //                                                                       .bold,
          //                                                                   fontSize:
          //                                                                   36.0,
          //                                                                 ),
          //                                                               ),
          //                                                             ),
          //                                                           ),
          //                                                         ),
          //                                                       ),
          //                                                     ),
          //                                                   ],
          //                                                 ),
          //                                               ),
          //                                             ),
          //                                         ],
          //                                       ),
          //                                     ),
          //                                   ),
          //                                 ]),
          //                               ),
          //                             ],
          //                           ),
          //                         ),
          //                         // SizedBox(
          //                         //   height:60,
          //                         //   child: Row(
          //                         //     children: [
          //                         //       Expanded(
          //                         //         flex:2,
          //                         //       child: Padding(
          //                         //         padding: const EdgeInsets.all(2.0),
          //                         //         child: Container(
          //                         //           decoration: BoxDecoration(
          //                         //             shape: BoxShape.rectangle,
          //                         //             borderRadius:
          //                         //             BorderRadius.circular(4.0),
          //                         //             border: Border.all(color: Colors.black),
          //                         //               color:Colors.grey
          //                         //           ),
          //                         //         child:Center(
          //                         //         child:
          //                         //         FittedBox(
          //                         //           fit: BoxFit.contain,
          //                         //           child: Text("\u20B9${cartProducts[cartProducts.length -  index - 1].productPrice}/-",
          //                         //             style: const TextStyle(
          //                         //               fontFamily: 'Montserrat',
          //                         //               color: Colors.white,
          //                         //               fontWeight: FontWeight.bold,
          //                         //               fontSize: 36.0,
          //                         //             ),
          //                         //           ),
          //                         //         ),
          //                         //
          //                         //         ),
          //                         //         ),
          //                         //       ),
          //                         //       ),
          //                         //       Expanded(
          //                         //         flex:4,
          //                         //         child:  Padding(
          //                         //           padding: const EdgeInsets.all(2.0),
          //                         //           child: Container(
          //                         //             //margin: new EdgeInsets.only(left: 46.0),
          //                         //             decoration: BoxDecoration(
          //                         //               shape: BoxShape.rectangle,
          //                         //               borderRadius:
          //                         //               BorderRadius.circular(4.0),
          //                         //               border: Border.all(color: Colors.black),
          //                         //               color:Colors.grey
          //                         //             ),
          //                         //             child: Center(
          //                         //               child:
          //                         //               FittedBox(
          //                         //                 fit: BoxFit.contain,
          //                         //                 child: Text('${cartProducts[cartProducts
          //                         //                     .length -
          //                         //                     index - 1]
          //                         //                     .qtyInCart}',
          //                         //                   style: const TextStyle(
          //                         //                     fontFamily: 'Montserrat',
          //                         //                     color: Colors.white,
          //                         //                     fontWeight: FontWeight.bold,
          //                         //                     fontSize: 36.0,
          //                         //                   ),
          //                         //                 ),
          //                         //               ),
          //                         //             ),
          //                         //           ),
          //                         //         ),
          //                         //       ),
          //                         //       Expanded(
          //                         //         flex:6,
          //                         //         child:
          //                         //         Padding(
          //                         //           padding: const EdgeInsets.all(2.0),
          //                         //           child: Container(
          //                         //           //margin: new EdgeInsets.only(left: 46.0),
          //                         //           decoration: BoxDecoration(
          //                         //             shape: BoxShape.rectangle,
          //                         //             borderRadius:
          //                         //             BorderRadius.circular(8.0),
          //                         //             border: Border.all(color: Colors.black),
          //                         //             color:Colors.grey
          //                         //           ),
          //                         //           child:Center(
          //                         //             child:
          //                         //
          //                         //             FittedBox(
          //                         //               fit: BoxFit.contain,
          //                         //               child:
          //                         //                 Text("\u20B9${cartProducts[cartProducts
          //                         //                     .length -
          //                         //                     index - 1]
          //                         //                     .productPrice *
          //                         //                     cartProducts[cartProducts
          //                         //                         .length -
          //                         //                         index - 1]
          //                         //                         .qtyInCart}/-",
          //                         //                 style: const TextStyle(
          //                         //                   fontFamily: 'Montserrat',
          //                         //                   color: Colors.white,
          //                         //                   fontWeight: FontWeight.bold,
          //                         //                   fontSize: 36.0,
          //                         //                   // backgroundColor: Colors.white,
          //                         //                 ),
          //                         //               ),
          //                         //             ),
          //                         //
          //                         //             // Text(
          //                         //             //   "\u20B9${cartProducts[cartProducts
          //                         //             //       .length -
          //                         //             //       index - 1]
          //                         //             //       .productPrice *
          //                         //             //       cartProducts[cartProducts
          //                         //             //           .length -
          //                         //             //           index - 1]
          //                         //             //           .qtyInCart}/-",
          //                         //             //   style: const TextStyle(
          //                         //             //       color: Colors
          //                         //             //           .black,
          //                         //             //       fontSize: 24.0,
          //                         //             //       fontWeight: FontWeight
          //                         //             //           .bold,
          //                         //             //       fontFamily: "Montserrat"),),
          //                         //           ),
          //                         //           ),
          //                         //         )
          //                         //       ),
          //                         //     ],
          //                         //   ),
          //                         // ),
          //                       ],
          //                     ),
          //                   ));
          //             }),
          //       ),
          //     )
          //     // else
          //     //     SizedBox(
          //     //           height: appBar.preferredSize.height * 11,
          //     //           child: RawKeyboardListener(
          //     //             focusNode: stockOutwardInvoiceListFocusNode,
          //     //             onKey: _onEventKey,
          //     //             child: Listener(
          //     //                 onPointerSignal: (pointerSignal){
          //     //                   if(pointerSignal is PointerScrollEvent){
          //     //                     // do something when scrolled
          //     //                     print('Scrolled');
          //     //                   }
          //     //                 },
          //     //               child: ScrollablePositionedList.builder(
          //     //                   itemScrollController:
          //     //                       stockOutwardInvoiceListItemScrollController,
          //     //                   itemPositionsListener:
          //     //                       stockOutwardInvoiceListItemPositionsListener,
          //     //                   scrollOffsetController:
          //     //                       stockOutwardInvoiceListItemScrollOffsetController,
          //     //                   reverse: false,
          //     //                   initialScrollIndex: 0,
          //     //                   scrollDirection: Axis.vertical,
          //     //                   itemCount: stockOutwardInvoiceList.length,
          //     //                   itemBuilder: (BuildContext context, int index) {
          //     //                     return InkWell(
          //     //                         focusColor: Colors.blue,
          //     //                         hoverColor: Colors.blue,
          //     //                         onDoubleTap: (){
          //     //                           print('StockOutwardInvoiceList:Double Tap on Index:' + index.toString());
          //     //                           print(stockOutwardInvoiceList[index]['billedProducts']);
          //     //                         },
          //     //                         onTap: () {
          //     //                           print('StockOutwardInvoiceList:Clicked item $index');
          //     //                           // highlightedStockOutwardInvoiceListViewItemIndex = index;
          //     //                           // setState(() {
          //     //                           //
          //     //                           // });
          //     //
          //     //                         },
          //     //                         child:
          //     //                         Container(
          //     //                           key: stockOutwardInvoiceListItemKeys[index],
          //     //                           margin: const EdgeInsets.all(2.0),
          //     //                           decoration: BoxDecoration(
          //     //                               // color: (highlightedListViewItemIndex == index)
          //     //                               //     ? listViewItemHighlightedColor
          //     //                               //     : Colors.grey,
          //     //                               color: (stockOutwardInvoiceListFocusNode.hasFocus &&
          //     //                                   highlightedStockOutwardInvoiceListViewItemIndex ==
          //     //                                           index)
          //     //                                   ? Colors.blue
          //     //                                   : Colors.white,
          //     //                               borderRadius: const BorderRadius.all(
          //     //                                   Radius.circular(5.0)),
          //     //                               border: Border.all(color: Colors.blueGrey)),
          //     //                           child: Column(
          //     //                             children: [
          //     //                               SizedBox(
          //     //                                 height: 60,
          //     //                                 child: Row(
          //     //                                   children: <Widget>[
          //     //                                     Expanded(
          //     //                                       flex: 8,
          //     //                                       child: Column(children: <Widget>[
          //     //                                         // Expanded(
          //     //                                         //   flex: 2,
          //     //                                         //   child: Center(
          //     //                                         //     child: Text(
          //     //                                         //       stockOutwardInvoiceList[index]
          //     //                                         //               ['invoiceId']
          //     //                                         //           .toUpperCase(),
          //     //                                         //       maxLines: 3,
          //     //                                         //       style: const TextStyle(
          //     //                                         //           color: Colors.black,
          //     //                                         //           fontSize: 16.0,
          //     //                                         //           fontWeight:
          //     //                                         //               FontWeight.bold,
          //     //                                         //           fontFamily: "Montserrat"),
          //     //                                         //     ),
          //     //                                         //   ),
          //     //                                         // ),
          //     //                                         Expanded(
          //     //                                           flex: 2,
          //     //                                           child: SizedBox(
          //     //                                             height: 60,
          //     //                                             child: Row(
          //     //                                               children: [
          //     //                                                 Expanded(
          //     //                                                   flex: 2,
          //     //                                                   child: Padding(
          //     //                                                     padding:
          //     //                                                     const EdgeInsets
          //     //                                                         .all(2.0),
          //     //                                                     child: Container(
          //     //                                                       decoration: BoxDecoration(
          //     //                                                           shape: BoxShape
          //     //                                                               .rectangle,
          //     //                                                           borderRadius:
          //     //                                                           BorderRadius
          //     //                                                               .circular(
          //     //                                                               4.0),
          //     //                                                           border: Border.all(
          //     //                                                               color: Colors
          //     //                                                                   .black),
          //     //                                                           color:
          //     //                                                           (stockOutwardInvoiceListFocusNode.hasFocus &&
          //     //                                                               highlightedStockOutwardInvoiceListViewItemIndex ==
          //     //                                                                   index)
          //     //                                                               ? Colors.green
          //     //                                                               : Colors.grey),
          //     //                                                       child: Center(
          //     //                                                         child: FittedBox(
          //     //                                                           fit: BoxFit
          //     //                                                               .contain,
          //     //                                                           child: Text(
          //     //                                                             "${stockOutwardInvoiceList[index]['invoiceTime']}",
          //     //                                                             style:
          //     //                                                             const TextStyle(
          //     //                                                               fontFamily:
          //     //                                                               'Montserrat',
          //     //                                                               color: Colors
          //     //                                                                   .black,
          //     //                                                               fontWeight:
          //     //                                                               FontWeight
          //     //                                                                   .bold,
          //     //                                                               fontSize:
          //     //                                                               36.0,
          //     //                                                             ),
          //     //                                                           ),
          //     //                                                         ),
          //     //                                                       ),
          //     //                                                     ),
          //     //                                                   ),
          //     //                                                 ),
          //     //                                                 Expanded(
          //     //                                                   flex: 2,
          //     //                                                   child: Padding(
          //     //                                                     padding:
          //     //                                                     const EdgeInsets
          //     //                                                         .all(2.0),
          //     //                                                     child: Container(
          //     //                                                       decoration: BoxDecoration(
          //     //                                                           shape: BoxShape
          //     //                                                               .rectangle,
          //     //                                                           borderRadius:
          //     //                                                           BorderRadius
          //     //                                                               .circular(
          //     //                                                               4.0),
          //     //                                                           border: Border.all(
          //     //                                                               color: Colors
          //     //                                                                   .black),
          //     //                                                           color:
          //     //                                                           (stockOutwardInvoiceListFocusNode.hasFocus &&
          //     //                                                               highlightedStockOutwardInvoiceListViewItemIndex ==
          //     //                                                                   index)
          //     //                                                               ? Colors.green
          //     //                                                               : Colors.grey),
          //     //                                                       child: Center(
          //     //                                                         child: FittedBox(
          //     //                                                           fit: BoxFit
          //     //                                                               .contain,
          //     //                                                           child: Text(
          //     //                                                             "${stockOutwardInvoiceList[index]['stockOutwardValue'].toStringAsFixed(2)}",
          //     //                                                             style:
          //     //                                                             const TextStyle(
          //     //                                                               fontFamily:
          //     //                                                               'Montserrat',
          //     //                                                               color: Colors
          //     //                                                                   .black,
          //     //                                                               fontWeight:
          //     //                                                               FontWeight
          //     //                                                                   .bold,
          //     //                                                               fontSize:
          //     //                                                               36.0,
          //     //                                                             ),
          //     //                                                           ),
          //     //                                                         ),
          //     //                                                       ),
          //     //                                                     ),
          //     //                                                   ),
          //     //                                                 ),
          //     //                                                 Expanded(
          //     //                                                   flex: 2,
          //     //                                                   child: Padding(
          //     //                                                     padding:
          //     //                                                     const EdgeInsets
          //     //                                                         .all(2.0),
          //     //                                                     child: Container(
          //     //                                                       decoration: BoxDecoration(
          //     //                                                           shape: BoxShape
          //     //                                                               .rectangle,
          //     //                                                           borderRadius:
          //     //                                                           BorderRadius
          //     //                                                               .circular(
          //     //                                                               4.0),
          //     //                                                           border: Border.all(
          //     //                                                               color: Colors.black),
          //     //                                                           color:
          //     //                                                           (stockOutwardInvoiceListFocusNode.hasFocus &&
          //     //                                                               highlightedStockOutwardInvoiceListViewItemIndex ==
          //     //                                                                   index)
          //     //                                                               ? Colors.green
          //     //                                                               : Colors.grey),
          //     //                                                       child: Center(
          //     //                                                         child: FittedBox(
          //     //                                                           fit: BoxFit
          //     //                                                               .contain,
          //     //                                                           child: Text(
          //     //                                                             "${stockOutwardInvoiceList[index]['productCount']}",
          //     //                                                             style:
          //     //                                                             const TextStyle(
          //     //                                                               fontFamily:
          //     //                                                               'Montserrat',
          //     //                                                               color: Colors
          //     //                                                                   .black,
          //     //                                                               fontWeight:
          //     //                                                               FontWeight
          //     //                                                                   .bold,
          //     //                                                               fontSize:
          //     //                                                               36.0,
          //     //                                                             ),
          //     //                                                           ),
          //     //                                                         ),
          //     //                                                       ),
          //     //                                                     ),
          //     //                                                   ),
          //     //                                                 ),
          //     //                                                 Expanded(
          //     //                                                   flex: 2,
          //     //                                                   child: Padding(
          //     //                                                     padding:
          //     //                                                     const EdgeInsets
          //     //                                                         .all(2.0),
          //     //                                                     child: Container(
          //     //                                                       decoration: BoxDecoration(
          //     //                                                           shape: BoxShape
          //     //                                                               .rectangle,
          //     //                                                           borderRadius:
          //     //                                                           BorderRadius
          //     //                                                               .circular(
          //     //                                                               4.0),
          //     //                                                           border: Border.all(
          //     //                                                               color: Colors
          //     //                                                                   .black),
          //     //                                                           color:
          //     //                                                           (stockOutwardInvoiceListFocusNode.hasFocus &&
          //     //                                                               highlightedStockOutwardInvoiceListViewItemIndex ==
          //     //                                                                   index)
          //     //                                                               ? Colors.green
          //     //                                                               : Colors.grey),
          //     //                                                       child: Center(
          //     //                                                         child: FittedBox(
          //     //                                                           fit: BoxFit
          //     //                                                               .contain,
          //     //                                                           child: Text(
          //     //                                                             "${stockOutwardInvoiceList[index]['productBilledQty'].toStringAsFixed(2)}",
          //     //                                                             style:
          //     //                                                             const TextStyle(
          //     //                                                               fontFamily:
          //     //                                                               'Montserrat',
          //     //                                                               color: Colors
          //     //                                                                   .black,
          //     //                                                               fontWeight:
          //     //                                                               FontWeight
          //     //                                                                   .bold,
          //     //                                                               fontSize:
          //     //                                                               36.0,
          //     //                                                             ),
          //     //                                                           ),
          //     //                                                         ),
          //     //                                                       ),
          //     //                                                     ),
          //     //                                                   ),
          //     //                                                 ),
          //     //                                                 Expanded(
          //     //                                                   flex: 2,
          //     //                                                   child: Padding(
          //     //                                                     padding:
          //     //                                                     const EdgeInsets
          //     //                                                         .all(2.0),
          //     //                                                     child: Container(
          //     //                                                       decoration: BoxDecoration(
          //     //                                                           shape: BoxShape
          //     //                                                               .rectangle,
          //     //                                                           borderRadius:
          //     //                                                           BorderRadius
          //     //                                                               .circular(
          //     //                                                               4.0),
          //     //                                                           border: Border.all(
          //     //                                                               color: Colors
          //     //                                                                   .black),
          //     //                                                           color:
          //     //                                                           (stockOutwardInvoiceListFocusNode.hasFocus &&
          //     //                                                               highlightedStockOutwardInvoiceListViewItemIndex ==
          //     //                                                                   index)
          //     //                                                               ? Colors.green
          //     //                                                               : Colors.grey),
          //     //                                                       child: Center(
          //     //                                                         child: FittedBox(
          //     //                                                           fit: BoxFit
          //     //                                                               .contain,
          //     //                                                           child: Text(
          //     //                                                             "${stockOutwardInvoiceList[index]['paymentMode']}",
          //     //                                                             style:
          //     //                                                             const TextStyle(
          //     //                                                               fontFamily:
          //     //                                                               'Montserrat',
          //     //                                                               color: Colors
          //     //                                                                   .black,
          //     //                                                               fontWeight:
          //     //                                                               FontWeight
          //     //                                                                   .bold,
          //     //                                                               fontSize:
          //     //                                                               36.0,
          //     //                                                             ),
          //     //                                                           ),
          //     //                                                         ),
          //     //                                                       ),
          //     //                                                     ),
          //     //                                                   ),
          //     //                                                 ),
          //     //                                               ],
          //     //                                             ),
          //     //                                           ),
          //     //                                         ),
          //     //                                       ]),
          //     //                                     ),
          //     //                                   ],
          //     //                                 ),
          //     //                               ),
          //     //                               // SizedBox(
          //     //                               //   height:60,
          //     //                               //   child: Row(
          //     //                               //     children: [
          //     //                               //       Expanded(
          //     //                               //         flex:2,
          //     //                               //       child: Padding(
          //     //                               //         padding: const EdgeInsets.all(2.0),
          //     //                               //         child: Container(
          //     //                               //           decoration: BoxDecoration(
          //     //                               //             shape: BoxShape.rectangle,
          //     //                               //             borderRadius:
          //     //                               //             BorderRadius.circular(4.0),
          //     //                               //             border: Border.all(color: Colors.black),
          //     //                               //               color:Colors.grey
          //     //                               //           ),
          //     //                               //         child:Center(
          //     //                               //         child:
          //     //                               //         FittedBox(
          //     //                               //           fit: BoxFit.contain,
          //     //                               //           child: Text("\u20B9${cartProducts[cartProducts.length -  index - 1].productPrice}/-",
          //     //                               //             style: const TextStyle(
          //     //                               //               fontFamily: 'Montserrat',
          //     //                               //               color: Colors.white,
          //     //                               //               fontWeight: FontWeight.bold,
          //     //                               //               fontSize: 36.0,
          //     //                               //             ),
          //     //                               //           ),
          //     //                               //         ),
          //     //                               //
          //     //                               //         ),
          //     //                               //         ),
          //     //                               //       ),
          //     //                               //       ),
          //     //                               //       Expanded(
          //     //                               //         flex:4,
          //     //                               //         child:  Padding(
          //     //                               //           padding: const EdgeInsets.all(2.0),
          //     //                               //           child: Container(
          //     //                               //             //margin: new EdgeInsets.only(left: 46.0),
          //     //                               //             decoration: BoxDecoration(
          //     //                               //               shape: BoxShape.rectangle,
          //     //                               //               borderRadius:
          //     //                               //               BorderRadius.circular(4.0),
          //     //                               //               border: Border.all(color: Colors.black),
          //     //                               //               color:Colors.grey
          //     //                               //             ),
          //     //                               //             child: Center(
          //     //                               //               child:
          //     //                               //               FittedBox(
          //     //                               //                 fit: BoxFit.contain,
          //     //                               //                 child: Text('${cartProducts[cartProducts
          //     //                               //                     .length -
          //     //                               //                     index - 1]
          //     //                               //                     .qtyInCart}',
          //     //                               //                   style: const TextStyle(
          //     //                               //                     fontFamily: 'Montserrat',
          //     //                               //                     color: Colors.white,
          //     //                               //                     fontWeight: FontWeight.bold,
          //     //                               //                     fontSize: 36.0,
          //     //                               //                   ),
          //     //                               //                 ),
          //     //                               //               ),
          //     //                               //             ),
          //     //                               //           ),
          //     //                               //         ),
          //     //                               //       ),
          //     //                               //       Expanded(
          //     //                               //         flex:6,
          //     //                               //         child:
          //     //                               //         Padding(
          //     //                               //           padding: const EdgeInsets.all(2.0),
          //     //                               //           child: Container(
          //     //                               //           //margin: new EdgeInsets.only(left: 46.0),
          //     //                               //           decoration: BoxDecoration(
          //     //                               //             shape: BoxShape.rectangle,
          //     //                               //             borderRadius:
          //     //                               //             BorderRadius.circular(8.0),
          //     //                               //             border: Border.all(color: Colors.black),
          //     //                               //             color:Colors.grey
          //     //                               //           ),
          //     //                               //           child:Center(
          //     //                               //             child:
          //     //                               //
          //     //                               //             FittedBox(
          //     //                               //               fit: BoxFit.contain,
          //     //                               //               child:
          //     //                               //                 Text("\u20B9${cartProducts[cartProducts
          //     //                               //                     .length -
          //     //                               //                     index - 1]
          //     //                               //                     .productPrice *
          //     //                               //                     cartProducts[cartProducts
          //     //                               //                         .length -
          //     //                               //                         index - 1]
          //     //                               //                         .qtyInCart}/-",
          //     //                               //                 style: const TextStyle(
          //     //                               //                   fontFamily: 'Montserrat',
          //     //                               //                   color: Colors.white,
          //     //                               //                   fontWeight: FontWeight.bold,
          //     //                               //                   fontSize: 36.0,
          //     //                               //                   // backgroundColor: Colors.white,
          //     //                               //                 ),
          //     //                               //               ),
          //     //                               //             ),
          //     //                               //
          //     //                               //             // Text(
          //     //                               //             //   "\u20B9${cartProducts[cartProducts
          //     //                               //             //       .length -
          //     //                               //             //       index - 1]
          //     //                               //             //       .productPrice *
          //     //                               //             //       cartProducts[cartProducts
          //     //                               //             //           .length -
          //     //                               //             //           index - 1]
          //     //                               //             //           .qtyInCart}/-",
          //     //                               //             //   style: const TextStyle(
          //     //                               //             //       color: Colors
          //     //                               //             //           .black,
          //     //                               //             //       fontSize: 24.0,
          //     //                               //             //       fontWeight: FontWeight
          //     //                               //             //           .bold,
          //     //                               //             //       fontFamily: "Montserrat"),),
          //     //                               //           ),
          //     //                               //           ),
          //     //                               //         )
          //     //                               //       ),
          //     //                               //     ],
          //     //                               //   ),
          //     //                               // ),
          //     //                             ],
          //     //                           ),
          //     //                         ));
          //     //                   }),
          //     //             ),
          //     //           ),
          //     //         ),
          //   ]),
          // ),
        // ));
  }

  // @override
  // Widget build(BuildContext context) {
  //   AppBar appBar = AppBar(
  //     centerTitle: true,
  //     title: const Text(
  //       'STOCK INWARD',
  //       style: TextStyle(
  //         fontFamily: 'Montserrat',
  //         fontSize: 18.0,
  //         fontWeight: FontWeight.bold,
  //         color: Colors.white,
  //       ),
  //     ),
  //     automaticallyImplyLeading: false,
  //   );
  //
  //   return Scaffold(
  //     appBar: appBar,
  //     body: SingleChildScrollView(
  //       child: Column(children: <Widget>[
  //         SizedBox(
  //           height: appBar.preferredSize.height,
  //           child: Center(
  //             child: TextField(
  //               autofocus: false,
  //               decoration: const InputDecoration(
  //                   hintText: 'Search Here...',
  //                   hintStyle: TextStyle(
  //                       fontFamily: 'Montserrat',
  //                       fontSize: 24.0,
  //                       fontWeight: FontWeight.bold,
  //                       color: Colors.black)),
  //               onChanged: (value) {
  //                 if (kDebugMode) {
  //                   print(value);
  //                 }
  //                 if (value.isNotEmpty) {
  //                   filteredStockPositionList = [];
  //                   for (var x in stockPositionList) {
  //                     if (x['productName']
  //                         .toLowerCase()
  //                         .contains(value.toLowerCase())) {
  //                       filteredStockPositionList.add(x);
  //                     }
  //                   }
  //                 } else {
  //                   filteredStockPositionList = [];
  //                 }
  //                 setState(() {});
  //               },
  //             ),
  //           ),
  //         ),
  //         SizedBox(
  //             height: appBar.preferredSize.height * 11,
  //             child: RawKeyboardListener(
  //               focusNode: scrollablePositionedListFocusNode,
  //               onKey: onEventKey,
  //               child: ScrollablePositionedList.builder(
  //                   itemScrollController: inwardItemsScrollController,
  //                   itemPositionsListener: inwardItemsPositionsListener,
  //                   scrollOffsetController: inwardItemsScrollOffsetController,
  //                   reverse: false,
  //                   initialScrollIndex: 0,
  //                   scrollDirection: Axis.vertical,
  //                   itemCount: filteredStockPositionList.length,
  //                   itemBuilder: (BuildContext context, int index) {
  //                     return InkWell(
  //                       focusColor: Colors.blue,
  //                       hoverColor: Colors.blue,
  //                       onTap: () {
  //                         print('clicked item $index');
  //                         highlightedStockInwardListViewItemIndex = index;
  //                         setState(() {});
  //                       },
  //                       child: Container(
  //                         margin: const EdgeInsets.all(2.0),
  //                         decoration: BoxDecoration(
  //                             color: (highlightedStockInwardListViewItemIndex ==
  //                                         index &&
  //                                     scrollablePositionedListFocusNode
  //                                         .hasFocus)
  //                                 ? Colors.lightGreen
  //                                 : ((highlightedStockInwardListViewItemIndex ==
  //                                         index)
  //                                     ? Colors.blue
  //                                     : Colors.white),
  //                             // color:(_scrollablePositionedListFocusNode.hasFocus && highlightedListViewItemIndex == index) ? Colors.blue:Colors.white,
  //                             borderRadius:
  //                                 const BorderRadius.all(Radius.circular(5.0)),
  //                             border: Border.all(color: Colors.blueGrey)),
  //                         child: Column(
  //                           children: [
  //                             SizedBox(
  //                               height: 120,
  //                               child: Row(children: <Widget>[
  //                                 Expanded(
  //                                   flex: 4,
  //                                   child: Padding(
  //                                     padding: const EdgeInsets.all(8.0),
  //                                     child: Container(
  //                                       //margin: new EdgeInsets.only(left: 46.0),
  //                                       decoration: BoxDecoration(
  //                                         shape: BoxShape.rectangle,
  //                                         borderRadius:
  //                                             BorderRadius.circular(8.0),
  //                                         image: DecorationImage(
  //                                           image: NetworkImage(
  //                                               filteredStockPositionList[
  //                                                   filteredStockPositionList
  //                                                           .length -
  //                                                       index -
  //                                                       1]['productImageURL']),
  //                                           fit: BoxFit.contain,
  //                                         ),
  //                                       ),
  //                                     ),
  //                                   ),
  //                                 ),
  //                                 Expanded(
  //                                   flex: 8,
  //                                   child: Column(children: <Widget>[
  //                                     Expanded(
  //                                       flex: 2,
  //                                       child: Center(
  //                                         child: Text(
  //                                           filteredStockPositionList[
  //                                                   filteredStockPositionList
  //                                                           .length -
  //                                                       index -
  //                                                       1]['productName']
  //                                               .toUpperCase(),
  //                                           maxLines: 3,
  //                                           style: const TextStyle(
  //                                               color: Colors.black,
  //                                               fontSize: 16.0,
  //                                               fontWeight: FontWeight.bold,
  //                                               fontFamily: "Montserrat"),
  //                                         ),
  //                                       ),
  //                                     ),
  //                                     Expanded(
  //                                       flex: 2,
  //                                       child: Row(
  //                                         children: [
  //                                           if(filteredStockPositionList[filteredStockPositionList.length - index -1]['stockOutwardTillDate'] != null)
  //                                           Expanded(
  //                                             flex: 2,
  //                                             child: Text(
  //                                               'OUTWARD:' + filteredStockPositionList[
  //                                                           filteredStockPositionList
  //                                                                   .length -
  //                                                               index -
  //                                                               1]
  //                                                       ['stockOutwardTillDate']
  //                                                   .toUpperCase(),
  //                                               maxLines: 3,
  //                                               style: const TextStyle(
  //                                                   color: Colors.black,
  //                                                   fontSize: 16.0,
  //                                                   fontWeight: FontWeight.bold,
  //                                                   fontFamily: "Montserrat"),
  //                                             ),
  //                                           ),
  //                                           if(filteredStockPositionList[filteredStockPositionList.length - index -1]['stockOutwardTillDate'] == null)
  //                                             Expanded(
  //                                               flex: 2,
  //                                               child: Text(
  //                                                 'OUTWARD:' + 'N/A',
  //                                                 maxLines: 3,
  //                                                 style: const TextStyle(
  //                                                     color: Colors.black,
  //                                                     fontSize: 16.0,
  //                                                     fontWeight: FontWeight.bold,
  //                                                     fontFamily: "Montserrat"),
  //                                               ),
  //                                             ),
  //                                         if(filteredStockPositionList[filteredStockPositionList.length - index -1]['stockInwardTillDate'] != null)
  //                                           Expanded(
  //                                             flex: 2,
  //                                             child: Center(
  //                                               child:
  //                                               Text(
  //                                                 'INWARD:' + filteredStockPositionList[
  //                                                             filteredStockPositionList
  //                                                                     .length -
  //                                                                 index -
  //                                                                 1][
  //                                                         'stockInwardTillDate']
  //                                                     .toUpperCase(),
  //                                                 maxLines: 1,
  //                                                 style: const TextStyle(
  //                                                     color: Colors.black,
  //                                                     fontSize: 16.0,
  //                                                     fontWeight:
  //                                                         FontWeight.bold,
  //                                                     fontFamily: "Montserrat"),
  //                                               ),
  //                                             ),
  //                                           ),
  //                                           if(filteredStockPositionList[filteredStockPositionList.length - index -1]['stockInwardTillDate'] == null)
  //                                             Expanded(
  //                                               flex: 2,
  //                                               child: Center(
  //                                                 child:
  //                                                 Text(
  //                                                   'INWARD:' + 'N/A',
  //                                                   maxLines: 1,
  //                                                   style: const TextStyle(
  //                                                       color: Colors.black,
  //                                                       fontSize: 16.0,
  //                                                       fontWeight:
  //                                                       FontWeight.bold,
  //                                                       fontFamily: "Montserrat"),
  //                                                 ),
  //                                               ),
  //                                             ),
  //                                         ],
  //                                       ),
  //                                     ),
  //                                   ]),
  //                                 ),
  //                               ]),
  //                             ),
  //                           ],
  //                         ),
  //                       ),
  //                     );
  //                   }),
  //             ))
  //       ]),
  //     ),
  //   );
  // }
// }
