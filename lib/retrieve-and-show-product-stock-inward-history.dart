import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:ansimart/stock-position-admin.dart';
import 'package:ansimart/stock-inward-search-options.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';
import 'home-page-list-view-search.dart';
import 'main.dart';
import 'package:intl/intl.dart';


bool stockInwardSearchByNameEnabled = false;
List<dynamic> stockInwardForDate = [];
List<dynamic> stockInwardFilteredResults = [];
int stockInwardFilteredProductCount = 0;
double stockInwardFilteredProductItemCount = 0;
int stockInwardForDateProductCount = 0;
double stockInwardForDateProductItemCount = 0;
double stockInwardForDateMRPValue = 0;
double stockInwardFilteredProductMRPValue = 0;
String stockInwardForDateAsDDMMYYYY = '12042023';

List<dynamic> productStockInwardInvoiceList = [];

class RetrieveAndShowProductStockInwardHistory extends StatefulWidget {
  const RetrieveAndShowProductStockInwardHistory({super.key});

  @override
  _RetrieveAndShowProductStockInwardHistoryState createState() =>
      _RetrieveAndShowProductStockInwardHistoryState();
}

class _RetrieveAndShowProductStockInwardHistoryState extends State<RetrieveAndShowProductStockInwardHistory> {

  final GlobalKey<ScaffoldState> _key = GlobalKey();

  late AppBar appBar;


  // int stockOutwardProductCount = 0;
  // double stockOutwardProductQty = 0;
  double stockOutwardValue = 0;
  int stockOutwardInvoiceCount = 0;
  int stockOutwardProductCount = 0;
  double stockOutwardProductQty = 0;

  final ItemScrollController productStockInwardHistoryListItemScrollController =
  ItemScrollController();
  final ScrollOffsetController productStockInwardHistoryListItemScrollOffsetController =
  ScrollOffsetController();
  final ItemPositionsListener productStockInwardHistoryListItemPositionsListener =
  ItemPositionsListener.create();

  FocusNode stockOutwardInvoiceDateFocusNode = FocusNode();

  FocusNode productStockInwardHistoryListFocusNode = FocusNode();
  int highlightedproductStockInwardHistoryListViewItemIndex = 0;
  List<GlobalKey> stockOutwardInvoiceListItemKeys = [];

  Map<String, dynamic> stockOutwardMap = {};
  Map<String, dynamic> stockOutwardInvoiceMap = {};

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


  retrieveProductStockInwardHistory()
  {
    print('RetrieveAndShowProductStockInwardHistory -> retrieveProductStockInwardHistory -> selectedSKUForStockInwardHistory');
    productStockInwardInvoiceList  = [];
    // selectedSKUForStockInwardHistory = int.parse(imSKUToReset['productSKU'].toString());
    if(kDebugMode)
    {
      print('RetrieveAndShowProductStockInwardHistory:Retrieving Stock Inward History For SKU:' + selectedSKUForStockInwardHistory.toString());
    }




    FirebaseDatabase
        .instance
        .ref()
        .child('stores')
        .child('KIRANAWALA_STORE_11')
        .child('singleProductStockInwardInvoices')
        .orderByChild('productCode')
        .equalTo(selectedSKUForStockInwardHistory)
        .once()
        .then((stockInwardInvoicesForProductDatabaseEvent) {
      if (stockInwardInvoicesForProductDatabaseEvent.snapshot.value != null) {
        if(kDebugMode)
        {
          print(stockInwardInvoicesForProductDatabaseEvent.snapshot.value);
        }
        Map<dynamic, dynamic> stockInwardInvoicesForProductSnapshotMap = stockInwardInvoicesForProductDatabaseEvent.snapshot.value as Map;
        if(kDebugMode)
          {
            print(stockInwardInvoicesForProductSnapshotMap);
          }

      stockInwardInvoicesForProductSnapshotMap.forEach((key, value) {
          if(value['stockInwardDate'] != null && value['stockInwardQty'] != null && value['supplier'] != null) {
            productStockInwardInvoiceList.add(value);
          }
        });

        productStockInwardInvoiceList.sort((dynamic a, dynamic b) {
          return b['stockInwardInvoiceId'].compareTo(a['stockInwardInvoiceId']);
        });

        // print(productStockInwardInvoiceList);
        }
        setState(() {

        });
      });
    }

 @override
  void initState() {
    WidgetsFlutterBinding.ensureInitialized();
    super.initState();


    retrieveProductStockInwardHistory();

    WidgetsBinding.instance?.addPostFrameCallback((_) {
      // do something
      print("Build Completed");
      FocusScope.of(context).requestFocus(productStockInwardHistoryListFocusNode);
    });
  }

  @override
  void dispose() {
    super.dispose();
  }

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

  Future scrollToStockOutwardInvoiceListItem(int index) async {
    productStockInwardHistoryListItemScrollController.scrollTo(
        index: index, duration: Duration(seconds: 1));
  }

  Future jumpToStockOutwardInvoiceListItem(int index) async {
    productStockInwardHistoryListItemScrollController.jumpTo(index: index,alignment: 0);
  }

  @override
  Widget build(BuildContext context) {
    stockOutwardInvoiceListItemKeys = List.generate(stockOutwardInvoiceList.length,(index) => GlobalKey());

    appBar = AppBar(
      automaticallyImplyLeading: false,
      backgroundColor: Colors.blueAccent,
      leading: IconButton(
        icon: Icon(Icons.arrow_back,color: Colors.white,),
        onPressed: () {
          Navigator.of(context).pop();
        },
      ),
      centerTitle: true,
      title: Container(
        margin: const EdgeInsets.all(2.0),
        // decoration: BoxDecoration(
        // borderRadius: const BorderRadius.all(Radius.circular(10.0)),
        // border: Border.all(color: Colors.red)),
        child:
        Text(
          'PRODUCT INWARD HISTORY',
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
    return FocusScope(
        autofocus: true,
        child: Focus(
          autofocus: true,
          canRequestFocus: true,
          onKey: (data, event) {
            print(data);
            print(event);
            if (event.isKeyPressed(LogicalKeyboardKey.f1)) {
              print('FocusScope -> Focus ->F1:Handled');
              return KeyEventResult.handled;
            }
            if (event.isKeyPressed(LogicalKeyboardKey.f2)) {
              print('FocusScope -> Focus ->F2:Handled');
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
              print('FocusScope -> Focus -> F5 -> Captured');
              print('FocusScope -> Focus -> F5 -> Handled');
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
              print('FocusScope -> Focus ->arrowDown:Handled');
              return KeyEventResult.handled;
            }
            if (event.isKeyPressed(LogicalKeyboardKey.arrowUp)) {
              print('FocusScope:Arrow Key Up Pressed.');
              print('FocusScope -> Focus ->arrowUp:Handled');
              return KeyEventResult.handled;
            }
            if (event.isKeyPressed(LogicalKeyboardKey.tab)) {
              print('FocusScope -> Focus ->Tab:Handled');

              return KeyEventResult.handled;
            }
            if (event.isKeyPressed(LogicalKeyboardKey.escape)) {
              print('FocusScope -> Focus ->Escape:Handled');
              return KeyEventResult.handled;
            }
            if (event.isKeyPressed(LogicalKeyboardKey.enter) ||
                event.isKeyPressed(LogicalKeyboardKey.numpadEnter)) {
              print('FocusScope -> Focus ->Enter:Handled');

              return KeyEventResult.handled;
            }
            return KeyEventResult.ignored;
          },
          child: Scaffold(
            appBar:appBar,
            body:
            Column(children: [
              RawKeyboardListener(
                onKey:(key){
                },
                focusNode: stockOutwardInvoiceDateFocusNode,
                child:
                SizedBox(
                  width: MediaQuery.of(context).size.width,
                  height: appBar.preferredSize.height * 1,
                  child: FittedBox(
                    fit: BoxFit.contain,
                    child: Text(
                      stockOutwardInvoiceCount.toString() + '/' + stockOutwardProductQty.toStringAsFixed(2) + '@' + '\u20B9' + stockOutwardValue.toStringAsFixed(2)  + '/-',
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
                height:appBar.preferredSize.height * 2,
                child: Container(
                  margin: const EdgeInsets.all(2.0),
                  decoration: BoxDecoration(
                      color: (Colors.white),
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
                                  image: NetworkImage(imProductSearchResult.productImageURL.toString()),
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
                                  imProductSearchResult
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
                                              color: Colors.grey),
                                          child: Center(
                                            child: FittedBox(
                                              fit: BoxFit.contain,
                                              child: Text(
                                                "\u20B9${imProductSearchResult.productPrice}/-",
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
              SizedBox(
                  height: MediaQuery.of(context).size.height - (appBar.preferredSize.height * 4),
                  child: RawKeyboardListener(
                    focusNode: productStockInwardHistoryListFocusNode,
                    onKey: _onEventKey,
                    child: Listener(
                      onPointerSignal: (pointerSignal){
                        if(pointerSignal is PointerScrollEvent){
                          // do something when scrolled
                          print('Scrolled');
                        }
                      },
                      child: ScrollablePositionedList.builder(
                          itemScrollController:
                          productStockInwardHistoryListItemScrollController,
                          itemPositionsListener:
                          productStockInwardHistoryListItemPositionsListener,
                          scrollOffsetController:
                          productStockInwardHistoryListItemScrollOffsetController,
                          reverse: false,
                          initialScrollIndex: 0,
                          scrollDirection: Axis.vertical,
                          itemCount: productStockInwardInvoiceList.length,
                          itemBuilder: (BuildContext context, int index) {
                            return InkWell(
                                focusColor: Colors.blue,
                                hoverColor: Colors.blue,
                                onDoubleTap: (){
                                },
                                onTap: () {
                                },
                                child:
                                Container(
                                  // key: stockOutwardInvoiceListItemKeys[index],
                                  margin: const EdgeInsets.all(2.0),
                                  decoration: BoxDecoration(
                                    // color: (highlightedListViewItemIndex == index)
                                    //     ? listViewItemHighlightedColor
                                    //     : Colors.grey,
                                      color: (productStockInwardHistoryListFocusNode.hasFocus &&
                                          highlightedproductStockInwardHistoryListViewItemIndex ==
                                              index)
                                          ? Colors.blue
                                          : Colors.white,
                                      borderRadius: const BorderRadius.all(
                                          Radius.circular(5.0)),
                                      border: Border.all(color: Colors.blueGrey)),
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
                                                              (productStockInwardHistoryListFocusNode.hasFocus &&
                                                                  highlightedproductStockInwardHistoryListViewItemIndex ==
                                                                      index)
                                                                  ? Colors.green
                                                                  : Colors.grey),
                                                          child: FittedBox(
                                                            fit: BoxFit
                                                                .contain,
                                                            child: Text(
                                                              "${productStockInwardInvoiceList[index]['stockInwardDate']}",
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
                                                              (productStockInwardHistoryListFocusNode.hasFocus &&
                                                                  highlightedproductStockInwardHistoryListViewItemIndex ==
                                                                      index)
                                                                  ? Colors.green
                                                                  : Colors.grey),
                                                          child: Text(
                                                            "${productStockInwardInvoiceList[index]['stockInwardQty'].toStringAsFixed(2)}",
                                                            textAlign: TextAlign.right,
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
                                                              (productStockInwardHistoryListFocusNode.hasFocus &&
                                                                  highlightedproductStockInwardHistoryListViewItemIndex ==
                                                                      index)
                                                                  ? Colors.green
                                                                  : Colors.grey),
                                                          child: Center(
                                                            child: FittedBox(
                                                              fit: BoxFit
                                                                  .contain,
                                                              child: Text(
                                                                "${productStockInwardInvoiceList[index]['stockInwardInvoiceId']}",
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
                                              )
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
            ]
            ),
          ),
        ));
  }
}
