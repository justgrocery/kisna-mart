import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:ansimart/confirm-product-stock-reset.dart';
import 'package:ansimart/reset-product-stock-position.dart';
import 'package:ansimart/retrieve-and-show-product-stock-inward-history.dart';
import 'package:ansimart/show-product-options.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';

Map<String, dynamic> skuToReset = {};
bool resetProductStockPositionEnabled = false;
Map<int, dynamic> stockPositionMap = {};
Map<int, dynamic> filteredStockPositionMap = {};
List<dynamic> stockPositionList = [];
List<dynamic> filteredStockPositionList = [];
bool retrievingStockPosition = false;
bool productStockPositionResetInProgress = false;

class StockPositionAdmin extends StatefulWidget {
  const StockPositionAdmin({super.key});

  @override
  _StockPositionAdminState createState() => _StockPositionAdminState();
}

class _StockPositionAdminState extends State<StockPositionAdmin> {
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


  retrieveStockPosition() {
    retrievingStockPosition = true;
    setState(() {

    });

    print('StockPosition -> InitState -> stockInwardForDate:Retrieving Stock Position');

    FirebaseDatabase.instance.ref().child('stores/KIRANAWALA_STORE_11/stockPosition/').get().then((DataSnapshot dataSnapshot){
      if (dataSnapshot != null && dataSnapshot.value != null) {
        stockPositionList = [];
        filteredStockPositionList = [];

        Map<dynamic, dynamic> stockPositionSnapshotMap = dataSnapshot.value as Map;

        print(
            'StockPosition -> InitState -> Stock Position Snapshot Map Size:' + stockPositionSnapshotMap.length.toString());

        stockPositionSnapshotMap.forEach((key, value) {
          if (value['milliSecondsSinceEpoch'] != null &&
              value['productName'] != null) {
            stockPositionMap[int.parse(value['productSKU'].toString())] = value;
            filteredStockPositionMap[int.parse(value['productSKU'].toString())] = value;
            stockPositionList.add(value);
            filteredStockPositionList.add(value);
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
        //       b['milliSecondsSinceEpoch']
        //           .compareTo(
        //           a['milliSecondsSinceEpoch'])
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
    retrieveStockPosition();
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
      centerTitle: true,
      title: Container(
        margin: const EdgeInsets.all(2.0),
        // decoration: BoxDecoration(
        // borderRadius: const BorderRadius.all(Radius.circular(10.0)),
        // border: Border.all(color: Colors.red)),
        child:
        Text(
          'STOCK POSITION - ADMIN',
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
              if(stockPositionSearchTextInputFocusNode.hasFocus)
              {
                print('stockOutwardSearchTextInputFocusNode.hasFocus' + stockPositionSearchTextInputFocusNode.hasFocus.toString());
                FocusScope.of(context).requestFocus(stockPositionStartDateButtonFocusNode);
                setState(() {
                });
              }

              return KeyEventResult.handled;
            }
            if (event.isKeyPressed(LogicalKeyboardKey.escape)) {
              print('FocusScope -> Focus ->Escape:Handled');
              if (stockPositionListFocusNode.hasFocus) {
                if(highlightedStockPositionListViewItemIndex > 0)
                {
                  highlightedStockPositionListViewItemIndex = 0;
                  jumpToStockPositionListItem(highlightedStockPositionListViewItemIndex);
                }
                else
                {
                  filteredStockPositionList = stockPositionList;
                  filteredStockPositionValue = stockPositionValue;
                  filteredStockPositionCount = stockPositionCount;

                  filteredStockPositionList.sort((dynamic a, dynamic b) {
                    return (
                        b['milliSecondsSinceEpoch']
                            .compareTo(
                            a['milliSecondsSinceEpoch'])
                    );
                  });

                  FocusScope.of(context)
                      .requestFocus(stockPositionSearchTextInputFocusNode);
                  setState(() {});
                }
                // scrollToStockOutwardListItem(0);

              }
              if (stockPositionSearchTextInputFocusNode.hasFocus) {

                if(stockPositionSearchTextInput.isNotEmpty) {
                  stockPositionSearchTextInput = '';
                  stockPositionSearchTextEditingController.text = stockPositionSearchTextInput;
                }

                filteredStockPositionList = stockPositionList;
                filteredStockPositionValue = stockPositionValue;
                filteredStockPositionCount = stockPositionCount;

                filteredStockPositionList.sort((dynamic a, dynamic b) {
                  return (
                      b['milliSecondsSinceEpoch']
                          .compareTo(
                          a['milliSecondsSinceEpoch'])
                  );
                });

                FocusScope.of(context)
                    .requestFocus(stockPositionSearchTextInputFocusNode);
                setState(() {});
              }
              return KeyEventResult.handled;
            }
            if (event.isKeyPressed(LogicalKeyboardKey.enter) ||
                event.isKeyPressed(LogicalKeyboardKey.numpadEnter)) {
              print('FocusScope -> Focus ->Enter -> Captured');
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
                print('Product Stock Position Reset Modal Bottom Sheet Returned:resetProductStocPositionEnabled' +  resetProductStockPositionEnabled.toString());
                print('Product Stock Position Reset Modal Bottom Sheet Returned:value' +  value.toString());
                if (resetProductStockPositionEnabled) {
                  print('Product Stock Position being reset to Defaults(0:0)');
                  Navigator.of(context).push<dynamic>(
                      MaterialPageRoute(builder:(BuildContext context){
                        return ResetProductStockPosition();
                      }
                      ));

                }
                setState(() {
                  productStockPositionResetInProgress = true;
                });
              });
              return KeyEventResult.handled;
            }
            return KeyEventResult.ignored;
          },
          child: Scaffold(
          appBar: appBar,
          body:
          Column(children: [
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
            //             width: MediaQuery.of(context).size.width,
            //             height: appBar.preferredSize.height,
            //             child:
            //             RawKeyboardListener(
            //                 onKey:(key){
            //                   // print(key);
            //                   // print(key.data);
            //                   // print(key.runtimeType.toString());
            //                   // print(key.logicalKey.keyId);
            //                   // print(key.logicalKey.keyLabel);
            //                   // if(key.runtimeType.toString() == 'RawKeyDownEvent'){
            //                   //   if(key.logicalKey.keyLabel == 'Arrow Down')
            //                   //   {
            //                   //     print('Arrow Down Pressed');
            //                   //   }
            //                   //   if(key.logicalKey.keyLabel == 'Arrow Up')
            //                   //   {
            //                   //     print('Arrow Up Pressed');
            //                   //   }
            //                   // }
            //                   //
            //
            //                 },
            //                 focusNode: stockOutwardStartDateButtonContainerFocusNode,
            //                 child: TextButton(
            //                   focusNode: stockOutwardStartDateButtonFocusNode,
            //                   onPressed: (){
            //                     print('Date Confirmed');
            //                     // print('day:' + day);
            //                     // print('month:' + month);
            //                     // print('year:' + year);
            //                   } ,
            //                   style: ButtonStyle(
            //                       backgroundColor:(stockOutwardStartDateButtonFocusNode.hasFocus?MaterialStateProperty.all(Colors.blue):MaterialStateProperty.all(Colors.white)),
            //                       shape: MaterialStateProperty.all(RoundedRectangleBorder(side: BorderSide(color: Colors.green),borderRadius: BorderRadius.circular(2))),
            //                   ),
            //                   child: Text(stockOutwardStartDateAsDDMMMYYYY),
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
            //                   // print(key);
            //                   // print(key.data);
            //                   // print(key.runtimeType.toString());
            //                   // print(key.logicalKey.keyId);
            //                   // print(key.logicalKey.keyLabel);
            //                   // if(key.runtimeType.toString() == 'RawKeyDownEvent'){
            //                   //   if(key.logicalKey.keyLabel == 'Arrow Down')
            //                   //   {
            //                   //     print('Arrow Down Pressed');
            //                   //   }
            //                   //   if(key.logicalKey.keyLabel == 'Arrow Up')
            //                   //   {
            //                   //     print('Arrow Up Pressed');
            //                   //   }
            //                   // }
            //                   //
            //
            //                 },
            //                 focusNode: stockOutwardEndDateButtonContainerFocusNode,
            //                 child: TextButton(
            //                   focusNode: stockOutwardEndDateButtonFocusNode,
            //                   onPressed: (){
            //                     print('Date Confirmed');
            //                     // print('day:' + day);
            //                     // print('month:' + month);
            //                     // print('year:' + year);
            //                   }      ,
            //                   style: ButtonStyle(
            //                     backgroundColor:(stockOutwardEndDateButtonFocusNode.hasFocus?MaterialStateProperty.all(Colors.blue):MaterialStateProperty.all(Colors.white)),
            //                     shape: MaterialStateProperty.all(RoundedRectangleBorder(side: BorderSide(color: Colors.green),borderRadius: BorderRadius.circular(2))),
            //                   ),
            //                   child: Text(stockOutwardEndDateAsDDMMMYYYY),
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
            //                   // print(key);
            //                   // print(key.data);
            //                   // print(key.runtimeType.toString());
            //                   // print(key.logicalKey.keyId);
            //                   // print(key.logicalKey.keyLabel);
            //                   // if(key.runtimeType.toString() == 'RawKeyDownEvent'){
            //                   //   if(key.logicalKey.keyLabel == 'Arrow Down')
            //                   //   {
            //                   //     print('Arrow Down Pressed');
            //                   //   }
            //                   //   if(key.logicalKey.keyLabel == 'Arrow Up')
            //                   //   {
            //                   //     print('Arrow Up Pressed');
            //                   //   }
            //                   // }
            //                   //
            //
            //                 },
            //                 focusNode: stockOutwardRefreshButtonContainerFocusNode,
            //                 child: TextButton(
            //                   focusNode: stockOutwardRefreshButtonFocusNode,
            //                   onPressed: (){
            //                     print('Date Confirmed');
            //                     // print('day:' + day);
            //                     // print('month:' + month);
            //                     // print('year:' + year);
            //                   }      ,
            //                   style: ButtonStyle(
            //                     backgroundColor:(stockOutwardRefreshButtonFocusNode.hasFocus?MaterialStateProperty.all(Colors.blue):MaterialStateProperty.all(Colors.white)),
            //                     shape: MaterialStateProperty.all(RoundedRectangleBorder(side: BorderSide(color: Colors.green),borderRadius: BorderRadius.circular(2))),
            //                   ),
            //                   child: Text('REFRESH'),
            //                 )
            //             ),
            //           ),
            //         ),
            //         // Expanded(
            //         //   child: Container(
            //         //     child:
            //         //     RawKeyboardListener(
            //         //       onKey: (key) {},
            //         //       focusNode: salePositionEndDateButtonFocusNode,
            //         //       child:ElevatedButton(
            //         //         onPressed: () async {
            //         //         DateTime? pickedDate = await showDatePicker(
            //         //             context: context,
            //         //             initialDate: DateTime.now(),
            //         //             firstDate: DateTime(2023),
            //         //             lastDate: DateTime(2100));
            //         //         if (pickedDate != null) {
            //         //           salePositionEndDateShortFormat =
            //         //               DateFormat('ddMMyyyy').format(pickedDate);
            //         //           salePositionEndDateLongFormat =
            //         //               DateFormat('ddMMMyyyy').format(pickedDate);
            //         //           setState(() {});
            //         //         }
            //         //       },
            //         //       child: Text(
            //         //         salePositionEndDateLongFormat.toUpperCase(),
            //         //         style: const TextStyle(
            //         //             color: Colors.black,
            //         //             fontFamily: 'Montserrat',
            //         //             fontWeight: FontWeight.bold),
            //         //       ),
            //         //     ),
            //         //     )
            //         //   ),
            //         // ),
            //         // Expanded(
            //         //   child: Container(
            //         //     child: IconButton(
            //         //       icon: Icon(Icons.refresh),
            //         //       // color:Colors.grey,
            //         //       onPressed: () async {},
            //         //     ),
            //         //   ),
            //         // )
            //       ])),
            // ),

            // SizedBox(
            //   width: MediaQuery.of(context).size.width,
            //   height: appBar.preferredSize.height * 1,
            //   child: FittedBox(
            //     fit: BoxFit.contain,
            //     child: Text(
            //       stockOutwardSearchTextResultCount.toStringAsFixed(0) +
            //           ' / ' +
            //           stockOutwardSearchTextResultQty.toStringAsFixed(2) +
            //           ' @ ' +
            //           '\u20B9${stockOutwardSearchTextResultValue.toStringAsFixed(2)}/-',
            //       style: const TextStyle(
            //         fontFamily: 'Montserrat',
            //         color: Colors.red,
            //         fontWeight: FontWeight.bold,
            //         fontSize: 48.0,
            //         backgroundColor: Colors.white,
            //       ),
            //     ),
            //   ),
            // ),
            SizedBox(
              width: MediaQuery.of(context).size.width,
              height: appBar.preferredSize.height * 1,
              child: FittedBox(
                fit: BoxFit.contain,
                child: Text(
                  filteredStockPositionCount.toStringAsFixed(0) +
                      ' / ' +
                      filteredStockPositionQty.toStringAsFixed(2) +
                      ' @ ' +
                      '\u20B9' + filteredStockPositionValue.toStringAsFixed(2) + '/-',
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
                          if (value != null && value.toString().length > 3) {
                            // print(value);

                            stockPositionSearchTextInput = value.toString();
                            print('stockOutwardSearchTextInput:' +
                                stockPositionSearchTextInput);

                            print(stockPositionList.length.toString());
                            print(filteredStockPositionList.length.toString());

                            filteredStockPositionList.clear();
                            filteredStockPositionMap.clear();
                            filteredStockPositionCount = 0;
                            filteredStockPositionQty = 0;
                            filteredStockPositionValue = 0;
                            print(stockPositionList.length.toString());
                            print(filteredStockPositionList.length.toString());
                            stockPositionList.forEach((element) {
                              if (element['productName'] != null &&
                                  element['productName']
                                      .toString()
                                      .toLowerCase()
                                      .contains(stockPositionSearchTextInput
                                      .toLowerCase())) {
                                filteredStockPositionMap[int.parse(element['productSKU'].toString())] = value;
                                filteredStockPositionList.add(element);
                                filteredStockPositionCount = filteredStockPositionCount + 1;
                                // filteredStockPositionQty = filteredStockPositionQty + element['productBilledQty'];
                                // stockPositionSearchResultValue = stockPositionSearchResultValue + (element['productPrice'] * element['productBilledQty']);
                              }
                            });
                            print('Search Results Count:' + filteredStockPositionList.length.toString());
                            highlightedStockPositionListViewItemIndex = 0;
                            scrollToStockPositionListItem(highlightedStockPositionListViewItemIndex);

                            setState(() {});
                          } else {
                            print(
                                'Entered Text / Info is insufficient for search. Please enter more info.');
                            if(value.isEmpty)
                            {
                              filteredStockPositionList = stockPositionList;
                              filteredStockPositionValue = stockPositionValue;
                              filteredStockPositionCount = stockPositionCount;

                              FocusScope.of(context)
                                  .requestFocus(stockPositionSearchTextInputFocusNode);
                              setState(() {});
                            }
                            else
                            {
                              filteredStockPositionList = [];
                              filteredStockPositionValue = 0.00;
                              filteredStockPositionCount   = 0;
                              // filteredStockPositionQty = 0.0;

                              FocusScope.of(context)
                                  .requestFocus(stockPositionSearchTextInputFocusNode);
                              setState(() {});
                            }

                          }
                        }))),
            // if(showingProducts)
            SizedBox(
              height: (MediaQuery.of(context).size.height -   appBar.preferredSize.height * 3),
              child: RawKeyboardListener(
                focusNode: stockPositionListFocusNode,
                onKey: _onEventKey,
                child: ScrollablePositionedList.builder(
                    itemScrollController:stockPositionListItemScrollController,
                    itemPositionsListener:
                    stockPositionListItemPositionsListener,
                    scrollOffsetController:
                    stockPositionListItemScrollOffsetController,
                    reverse: false,
                    initialScrollIndex: 0,
                    scrollDirection: Axis.vertical,
                    itemCount: filteredStockPositionList.length,
                    itemBuilder: (BuildContext context, int index) {
                      if(kDebugMode) {
                        print(filteredStockPositionList[index]);
                      }
                      return InkWell(
                          focusColor: Colors.blue,
                          hoverColor: Colors.blue,
                          onDoubleTap: (){
                            print('clicked item $index');
                            highlightedStockPositionListViewItemIndex = index;
                            setState(() {});
                            skuToReset = filteredStockPositionList[index];
                            print('Selected SKU:');
                            print(skuToReset);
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
                                print('Product Stock Position Reset Modal Bottom Sheet Returned:resetProductStocPositionEnabled' +  resetProductStockPositionEnabled.toString());
                                print('Product Stock Position Reset Modal Bottom Sheet Returned:value' +  value.toString());

                                if (resetProductStockPositionEnabled) {
                                  setState(() {
                                    productStockPositionResetInProgress = true;
                                  });
                                  print('Product Stock Position being reset to Defaults(0:0)');
                                  Navigator.of(context).push<dynamic>(
                                  MaterialPageRoute(builder:(BuildContext context){
                                  return ResetProductStockPosition();
                                  }
                                  )).then((value){
                                    setState(() {
                                      // productStockPositionResetInProgress = false;
                                    });
                                    // retrieveStockPosition();
                                  });
                                }
                                if(showProductStockInwardHistoryEnabled)
                                  {
                                    print('Showing Product Stock Inward History');
                                    Navigator.of(context).push<dynamic>(
                                      MaterialPageRoute(builder:(BuildContext context)
                                        {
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
                            highlightedStockPositionListViewItemIndex = index;
                            FocusScope.of(context).requestFocus(stockPositionListFocusNode);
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
                                border: Border.all(color: Colors.blueGrey)),
                            child: Column(
                              children: [
                                SizedBox(
                                  height: 120,
                                  child:
                                  Row(
                                    children: <Widget>[
                                      // Expanded(
                                      //   flex: 4,
                                      //   child: Padding(
                                      //     padding: const EdgeInsets.all(8.0),
                                      //     child: Container(
                                      //       //margin: new EdgeInsets.only(left: 46.0),
                                      //       decoration: BoxDecoration(
                                      //         shape: BoxShape.rectangle,
                                      //         borderRadius:
                                      //         BorderRadius.circular(8.0),
                                      //         image: DecorationImage(
                                      //           image: NetworkImage(
                                      //               filteredStockPositionList[index]
                                      //               ['productImageURL']),
                                      //           fit: BoxFit.contain,
                                      //         ),
                                      //       ),
                                      //     ),
                                      //   ),
                                      // ),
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
                                                  Expanded(
                                                    flex: 6,
                                                    child: SizedBox(
                                                      height: 60,
                                                      child: Row(
                                                        children: [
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
                                                                      filteredStockPositionList[index]['stockInwardTillDate'].toString(),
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
                                                                  ],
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
                                                                                filteredStockPositionList[index]['stockOutwardTillDate'].toString(),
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
                                                                    // Expanded(
                                                                    //   flex: 2,
                                                                    //   child: Padding(
                                                                    //     padding:
                                                                    //     const EdgeInsets
                                                                    //         .all(2.0),
                                                                    //     child: Container(
                                                                    //       decoration: BoxDecoration(
                                                                    //           shape: BoxShape
                                                                    //               .rectangle,
                                                                    //           borderRadius:
                                                                    //           BorderRadius
                                                                    //               .circular(
                                                                    //               4.0),
                                                                    //           border: Border.all(
                                                                    //               color: Colors
                                                                    //                   .black),
                                                                    //           color:
                                                                    //           Colors.grey),
                                                                    //       child: Center(
                                                                    //         child: FittedBox(
                                                                    //           fit: BoxFit
                                                                    //               .contain,
                                                                    //           child: Text(
                                                                    //             "${filteredStockPositionList[index]['stockInwardTillDate']}",
                                                                    //             style:
                                                                    //             const TextStyle(
                                                                    //               fontFamily:
                                                                    //               'Montserrat',
                                                                    //               color: Colors
                                                                    //                   .black,
                                                                    //               fontWeight:
                                                                    //               FontWeight
                                                                    //                   .bold,
                                                                    //               fontSize:
                                                                    //               36.0,
                                                                    //             ),
                                                                    //           ),
                                                                    //         ),
                                                                    //       ),
                                                                    //     ),
                                                                    //   ),
                                                                    // ),
                                                                  ],
                                                                ),
                                                              ),
                                                            ),
                                                        ],
                                                      ),
                                                    ),
                                                  ),

                                                ]
                                                ),
                                      ),

                      ),
                                          if(filteredStockPositionList[index]
                                          ['recentStockOutwardDate'] != null)
                                          Expanded(
                                            flex: 2,
                                            child: Center(
                                              child: Text(
                                                filteredStockPositionList[index]
                                                ['recentStockOutwardDate']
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

                                          if(filteredStockPositionList[index]
                                          ['recentStockOutwardDate'] == null)
                                            Expanded(
                                              flex: 2,
                                              child: Center(
                                                child: Text(
                                                  'N/A',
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
                                          if(filteredStockPositionList[index]
                                          ['recentStockInwardDate'] != null)
                                            Expanded(
                                              flex: 2,
                                              child: Center(
                                                child: Text(
                                                  filteredStockPositionList[index]
                                                  ['recentStockInwardDate']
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

                                          if(filteredStockPositionList[index]
                                          ['recentStockInwardDate'] == null)
                                            Expanded(
                                              flex: 2,
                                              child: Center(
                                                child: Text(
                                                  'N/A',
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
                                  ]
                                )
                                )
                                ]
                            )));}
                      ))),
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
          ]),
        ),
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
        ));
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
}
