import 'package:flutter/cupertino.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:ansimart/show-stock-outward-products-between-dates.dart';
import 'package:ansimart/store-admin.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';
import 'package:intl/intl.dart';

import 'inventory-manager.dart';
import 'online-store-home.dart';


class ShowStockOutwardSaleBetweenDates extends StatefulWidget {
  final String title = "KIRANAWALA";

  const ShowStockOutwardSaleBetweenDates({super.key});

  @override
  _ShowStockOutwardSaleBetweenDatesState createState() =>
      _ShowStockOutwardSaleBetweenDatesState();
}

class _ShowStockOutwardSaleBetweenDatesState extends State<ShowStockOutwardSaleBetweenDates> {
  _ShowStockOutwardSaleBetweenDatesState() : super();

  final GlobalKey<ScaffoldState> _key = GlobalKey();
  List<GlobalKey> salePositionListItemKeys = [];

  late AppBar appBar;
  Color stockOutwardListViewItemHighlightedColor = Colors.green;
  int highlightedStockOutwardAggregatesByDateListViewItemIndex = 0;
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

  final ItemScrollController stockOutwardAggregatesListItemScrollController =
      ItemScrollController();
  final ScrollOffsetController stockOutwardAggregatesListItemScrollOffsetController =
      ScrollOffsetController();
  final ItemPositionsListener stockOutwardAggregatesListItemPositionsListener =
      ItemPositionsListener.create();

  FocusNode stockOutwardAggregatesListFocusNode = FocusNode();
  FocusNode stockOutwardSearchTextFormFieldFocusNode = FocusNode();
  FocusNode stockOutwardSearchTextInputFocusNode = FocusNode();
  FocusNode stockOutwardAggregatesByDateEndDateButtonFocusNode = FocusNode();
  FocusNode stockOutwardAggregatesByDateEndDateButtonContainerFocusNode = FocusNode();

  FocusNode stockOutwardAggregatesByDateStartDateButtonFocusNode = FocusNode();
  FocusNode stockOutwardAggregatesByDateStartDateButtonContainerFocusNode = FocusNode();

  FocusNode stockOutwardAggregatesByDateRefreshButtonFocusNode = FocusNode();
  FocusNode stockOutwardAggregatesByDateRefreshButtonContainerFocusNode = FocusNode();


  List<dynamic> stockOutwardProductList = [];
  List<dynamic> stockOutwardSearchTextResultList = [];

  Map<String, dynamic> stockOutwardProductMap = {};
  Map<String, Map<String,dynamic>> stockOutwardMapByDate = new Map<String, Map<String, dynamic>>();
  Map<String, Map<String,dynamic>> stockOutwardAggregatesByDate = new Map<String, Map<String, dynamic>>();

  Map<String, dynamic> stockOutwardInvoiceMap = {};

  int dayCount = 0;
  int daysProcessed = 0;
  DateTime stockOutwardAggregatesStartDateAsDateTime = DateTime.now();
  DateTime stockOutwardAggregatesEndDateAsDateTime = DateTime.now();
  String stockOutwardAggregatesStartDateAsDDMMMYYYY = DateFormat('ddMMMyyyy').format(DateTime.now()).toUpperCase();
  String stockOutwardAggregatesEndDateAsDDMMMYYYY = DateFormat('ddMMMyyyy').format(DateTime.now()).toUpperCase();
  String stockOutwardAggregatesStartDateAsYYYYMMDD = DateFormat('yyyyMMdd').format(DateTime.now()).toUpperCase();
  String stockOutwardAggregatesEndDateAsYYYYMMDD = DateFormat('yyyyMMdd').format(DateTime.now()).toUpperCase();

  @override
  void initState() {
    WidgetsFlutterBinding.ensureInitialized();
    super.initState();

    print('Stock Outward Aggregates By Date:');
    print(stockOutwardAggregatesByDateList);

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
    stockOutwardAggregatesListItemScrollController.scrollTo(
        index: index, duration: Duration(seconds: 1));
  }

  Future jumpToStockOutwardListItem(int index) async {
    stockOutwardAggregatesListItemScrollController.jumpTo(
        index: index,alignment: 0);
  }

  @override
   Widget build(BuildContext context) {

    appBar = AppBar(
      automaticallyImplyLeading: false,
      centerTitle: true,

      leading:
        IconButton(
            onPressed: (){
          Navigator.of(context).pop();
        },
        icon: Icon(Icons.keyboard_backspace)),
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
            'KIRANAWALA',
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
            height: MediaQuery.of(context).size.height - (appBar.preferredSize.height * 4),
            child: RawKeyboardListener(
              focusNode: stockOutwardAggregatesListFocusNode,
              onKey: _onEventKey,
              child: Listener(
                onPointerSignal: (pointerSignal){
                  if(pointerSignal is PointerScrollEvent){
                    // do something when scrolled
                    // print('Scrolled');
                  }
                },
                child: ScrollablePositionedList.builder(
                    itemScrollController:
                    stockOutwardAggregatesListItemScrollController,
                    itemPositionsListener:
                    stockOutwardAggregatesListItemPositionsListener,
                    scrollOffsetController:
                    stockOutwardAggregatesListItemScrollOffsetController,
                    reverse: false,
                    initialScrollIndex: 0,
                    scrollDirection: Axis.vertical,
                    itemCount: stockOutwardAggregatesByDateList.length,
                    itemBuilder: (BuildContext context, int index) {
                      return Container(
                        // key: stockOutwardInvoiceListItemKeys[index],
                        margin: const EdgeInsets.all(2.0),
                        decoration: BoxDecoration(
                          // color: (highlightedListViewItemIndex == index)
                          //     ? listViewItemHighlightedColor
                          //     : Colors.grey,
                          //   color: (stockOutwardAggregatesListFocusNode.hasFocus &&
                          //       highlightedStockOutwardInvoiceListViewItemIndex ==
                          //           index)
                          //       ? Colors.blue
                          //       : Colors.white,
                            borderRadius: const BorderRadius.all(
                                Radius.circular(5.0)),
                            border: Border.all(color: Colors.blueGrey)),
                        child: Column(
                          children: [
                            SizedBox(
                              height: 60,
                              child: Row(
                                children: <Widget>[
                                  Expanded(
                                    flex: 8,
                                    child: Column(children: <Widget>[
                                      // Expanded(
                                      //   flex: 2,
                                      //   child: Center(
                                      //     child: Text(
                                      //       stockOutwardInvoiceList[index]
                                      //               ['invoiceId']
                                      //           .toUpperCase(),
                                      //       maxLines: 3,
                                      //       style: const TextStyle(
                                      //           color: Colors.black,
                                      //           fontSize: 16.0,
                                      //           fontWeight:
                                      //               FontWeight.bold,
                                      //           fontFamily: "Montserrat"),
                                      //     ),
                                      //   ),
                                      // ),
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
                                                        (stockOutwardAggregatesListFocusNode.hasFocus &&
                                                            highlightedStockOutwardAggregatesByDateListViewItemIndex ==
                                                                index)
                                                            ? Colors.green
                                                            : Colors.grey),
                                                    child: Center(
                                                      child: FittedBox(
                                                        fit: BoxFit
                                                            .contain,
                                                        child: Text(
                                                          "${stockOutwardAggregatesByDateList[index]['stockOutwardDate']}",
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
                                                        (stockOutwardAggregatesListFocusNode.hasFocus &&
                                                            highlightedStockOutwardAggregatesByDateListViewItemIndex ==
                                                                index)
                                                            ? Colors.green
                                                            : Colors.grey),
                                                    child: Center(
                                                      child: FittedBox(
                                                        fit: BoxFit
                                                            .contain,
                                                        child: Text(
                                                          "${stockOutwardAggregatesByDateList[index]['stockOutwardProductCount'].toStringAsFixed(2)}",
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
                                                            color: Colors.black),
                                                        color:
                                                        (stockOutwardAggregatesListFocusNode.hasFocus &&
                                                            highlightedStockOutwardAggregatesByDateListViewItemIndex ==
                                                                index)
                                                            ? Colors.green
                                                            : Colors.grey),
                                                    child: Center(
                                                      child: FittedBox(
                                                        fit: BoxFit
                                                            .contain,
                                                        child: Text(
                                                          "${stockOutwardAggregatesByDateList[index]['stockOutwardProductQty'].toStringAsFixed(2)}",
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
                                                        (stockOutwardAggregatesListFocusNode.hasFocus &&
                                                            highlightedStockOutwardAggregatesByDateListViewItemIndex ==
                                                                index)
                                                            ? Colors.green
                                                            : Colors.grey),
                                                    child: Center(
                                                      child: FittedBox(
                                                        fit: BoxFit
                                                            .contain,
                                                        child: Text(
                                                          "${stockOutwardAggregatesByDateList[index]['stockOutwardValue'].toStringAsFixed(0)}",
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
                          ],
                        ),
                      );
                    }),
              ),
            )
          // else
          //     SizedBox(
          //           height: appBar.preferredSize.height * 11,
          //           child: RawKeyboardListener(
          //             focusNode: stockOutwardInvoiceListFocusNode,
          //             onKey: _onEventKey,
          //             child: Listener(8901207006241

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
          //
          //         )),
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
    );
  }
}
