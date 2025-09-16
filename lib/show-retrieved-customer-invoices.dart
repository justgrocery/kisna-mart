import 'package:flutter/cupertino.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:ansimart/request-date.dart';
import 'package:ansimart/request-number.dart';
import 'package:ansimart/show-billed-products.dart';
import 'package:ansimart/show-customer-invoice-summary.dart';
import 'package:ansimart/show-retrieved-customer-invoice-products.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';
import 'main.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:intl/intl.dart';




class ShowRetrievedCustomerInvoices extends StatefulWidget {
  final String title = "KIRANAWALA";

  const ShowRetrievedCustomerInvoices({super.key});

  @override
  _ShowRetrievedCustomerInvoicesState createState() =>
      _ShowRetrievedCustomerInvoicesState();
}

class _ShowRetrievedCustomerInvoicesState extends State<ShowRetrievedCustomerInvoices> {
  _ShowRetrievedCustomerInvoicesState() : super();

  final GlobalKey<ScaffoldState> _key = GlobalKey();

  late AppBar appBar;

  bool retrievingCustomerInvoices = false;

  int stockOutwardProductCount = 0;
  double stockOutwardProductQty = 0;
  double stockOutwardValue = 0;
  int stockOutwardInvoiceCount = 0;
  double creditStockOutwardValue = 0;
  double totalOutstandingAmount = 0;
  double amountPaidTillDate = 0;
  int creditStockOutwardInvoiceCount = 0;

  final ItemScrollController outwardInvoiceListItemScrollController =
  ItemScrollController();
  final ScrollOffsetController outwardInvoiceListItemScrollOffsetController =
  ScrollOffsetController();
  final ItemPositionsListener outwardInvoiceListItemPositionsListener =
  ItemPositionsListener.create();

  FocusNode stockOutwardInvoiceDateFocusNode = FocusNode();
  FocusNode customerWalletHistoryFocusNode = FocusNode();

  FocusNode customerInvoiceListFocusNode = FocusNode();
  List<GlobalKey> customerInvoiceListItemKeys = [];

  // List<dynamic> customerInvoiceList = [];
  List<dynamic> creditStockOutwardInvoiceList = [];

  String stockOutwardInvoiceStartDateShortFormat =
      DateFormat('yyyyMMdd').format(DateTime.now());
  String stockOutwardInvoiceStartDateLongFormat =
      DateFormat('dd/MM/yyyy').format(DateTime.now());
  String stockOutwardInvoiceEndDateShortFormat =
      DateFormat('yyyyMMdd').format(DateTime.now());
  String stockOutwardInvoiceEndDateLongFormat =
      DateFormat('dd/MM/yyyy').format(DateTime.now());

  // getStockOutwardInvoicesForDate()
  // {
  //   print('InitState:Customer Mobile Number:' +
  //       customerMobileNumber);
  //   stockOutwardInvoiceList = [];
  //   stockOutwardInvoiceMap = {};
  //   retrievingCustomerInvoices = true;
  //   FirebaseDatabase.instance
  //       .ref()
  //       .child('stores')
  //       .child('KIRANAWALA_STORE_11')
  //       .child('stockOutwardInvoices')
  //       .orderByChild('customerId')
  //       .equalTo(customerMobileNumber)
  //       .get()
  //       .then((databaseSnapshot) {
  //     if (databaseSnapshot.value != null)
  //     {
  //
  //       stockOutwardProductCount = 0;
  //       stockOutwardProductQty = 0;
  //       stockOutwardValue = 0;
  //       stockOutwardInvoiceCount = 0;
  //
  //       // print(databaseEvent.snapshot.value);
  //       Map<dynamic, dynamic> stockOutwardInvoiceMap = databaseSnapshot.value as Map;
  //       // print(singleProductStockOutwardMap.values.length);
  //
  //       stockOutwardInvoiceMap.forEach((key, value) {
  //         print(key);
  //         print(value);
  //         stockOutwardValue = stockOutwardValue + value['stockOutwardValue'];
  //         print(value['stockOutwardValue']);
  //       });
  //
  //       print('No. Of Invoices:' + stockOutwardInvoiceMap.length.toString());
  //       print('Total Stock Outward Value:' + stockOutwardValue.toString());
  //
  //       stockOutwardInvoiceList = [];
  //       List<dynamic> tempStockOutwardInvoiceList = [];
  //       tempStockOutwardInvoiceList = List.from(stockOutwardInvoiceMap.values);
  //
  //       stockOutwardInvoiceList = List.from(tempStockOutwardInvoiceList.reversed);
  //
  //       stockOutwardInvoiceCount = stockOutwardInvoiceList.length;
  //
  //       FocusScope.of(context).requestFocus(stockOutwardInvoiceListFocusNode);
  //       highlightedStockOutwardInvoiceListViewItemIndex = 0;
  //
  //       setState(() {
  //         retrievingCustomerInvoices = false;
  //       });
  //     }
  //     else {
  //       print('No Stock Outward for Selected Period:');
  //       retrievingCustomerInvoices = false;
  //     }
  //   });
  // }

  @override
  void initState() {
    WidgetsFlutterBinding.ensureInitialized();
    super.initState();
    // showingProducts = false;

    stockOutwardInvoiceCount = 0;
    stockOutwardValue = 0;
    creditStockOutwardValue  = 0;
    totalOutstandingAmount = 0;
    creditStockOutwardInvoiceCount = 0;

    print('ShowRetrievedCustomerInvoices: InitState');
    print('ShowRetrievedCustomerInvoices: InitState : No. Of. Invoices:' + customerInvoiceList.length.toString());
    // print(customerInvoiceMap);
    // print(selectedCustomerDetails);
    // // getStockOutwardInvoicesForDate();
    // customerInvoiceMap.forEach((key, value) {
    //   customerInvoiceList.add(value);
    //   stockOutwardInvoiceCount = stockOutwardInvoiceCount + 1;
    //   stockOutwardValue = stockOutwardValue + double.parse(value['stockOutwardValue'].toString());
    //   if(value['paymentMode'] == 'CREDIT')
    //     {
    //       creditStockOutwardValue = creditStockOutwardValue + double.parse(value['stockOutwardValue'].toString());
    //       creditStockOutwardInvoiceCount = creditStockOutwardInvoiceCount + 1;
    //       creditStockOutwardInvoiceList.add(value);
    //     }
    // });
    //
    // customerInvoiceList = [];
    // List<dynamic> tempOutwardInvoiceList = [];
    // tempOutwardInvoiceList = List.from(customerInvoiceMap.values);
    // customerInvoiceList = List.from(tempOutwardInvoiceList.reversed);
    //
    // customerInvoiceList.sort((dynamic a, dynamic b) {
    //   return (b['invoiceDate'] + b['invoiceTime'].substring(0, 2) +
    //       b['invoiceTime'].substring(3, 5) +
    //       b['invoiceTime'].substring(6, 8) +
    //       b['invoiceTime'].substring(9, 12))
    //       .compareTo(a['invoiceDate'] + a['invoiceTime'].substring(0, 2) +
    //       a['invoiceTime'].substring(3, 5) +
    //       a['invoiceTime'].substring(6, 8) +
    //       a['invoiceTime'].substring(9, 12));
    // });
    //
    // totalOutstandingAmount = creditStockOutwardValue;
    // amountPaidTillDate = 0;
    // if(selectedCustomerDetails['amountPaidTillDate'] != null)
    // {
    //   amountPaidTillDate = double.parse(selectedCustomerDetails['amountPaidTillDate'].toString());
    //   // totalOutstandingAmount = (double.parse(selectedCustomerDetails['walletBalance'].toString()) - stockOutwardCreditValue);
    // }
    //
    // totalOutstandingAmount = creditStockOutwardValue - amountPaidTillDate;

    print('Credit Invoice Count:' + creditStockOutwardInvoiceCount.toString());
    print('Invoice Value:' + stockOutwardValue.toString());
    print('Credit Invoice Value:' + creditStockOutwardValue.toString());
    print('Total Outstanding Amount:' + totalOutstandingAmount.toString());
    print('Amount Paid Till Date:' + amountPaidTillDate.toString());

    WidgetsBinding.instance?.addPostFrameCallback((_) {
      // do something
      print("Build Completed");
      FocusScope.of(context).requestFocus(customerInvoiceListFocusNode);
      // scrollToOutwardInvoiceListItem(highlightedRetrievedCustomerInvoiceListViewItemIndex);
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

  Future scrollToOutwardInvoiceListItem(int index) async {
    outwardInvoiceListItemScrollController.scrollTo(
        index: index, duration: Duration(seconds: 1));
  }


  @override
  Widget build(BuildContext context) {
    customerInvoiceListItemKeys = List.generate(customerInvoiceList.length,(index) => GlobalKey());

    appBar = AppBar(
      automaticallyImplyLeading: true,
      centerTitle: true,
      title: Container(
        margin: const EdgeInsets.all(2.0),
        // decorati503on: BoxDecoration(
        //     color: Colors.white,
        //     borderRadius: const BorderRadius.all(Radius.circular(10.0)),
        //     border: Border.all(color: Colors.red)),
        child: Text(
          'PURCHASE SUMMARY',
          style: const TextStyle(
            fontFamily: 'Montserrat',
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 16.0,
          ),
        ),
      ),
      leading: IconButton(
        icon:Icon(Icons.keyboard_backspace_rounded),
        onPressed: (){
          Navigator.of(context).pop(null);
          Navigator.of(context).push<dynamic>(
            MaterialPageRoute(builder: (BuildContext context){
              return ShowCustomerInvoiceSummary();
            })
          );
        },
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
              print('Selected Bill on the List:' + highlightedRetrievedCustomerInvoiceListViewItemIndex.toString());
              print('Selected Bill Details');
              print(customerInvoiceList[highlightedRetrievedCustomerInvoiceListViewItemIndex]);
              print('Requesting Mobile Number for this Invoice.');
              Navigator.of(context).push<dynamic>(MaterialPageRoute(builder:(BuildContext context){
                return RequestNumber();
              })).then((value){
                print('Mobile Number for this invoice:' + value.toString());
                dynamic invoiceDetails = customerInvoiceList[highlightedRetrievedCustomerInvoiceListViewItemIndex];
                print(invoiceDetails);
                invoiceDetails['customerId'] = value.toString();
                customerInvoiceMap[invoiceDetails['invoiceId']] = invoiceDetails;
                print(customerInvoiceMap[invoiceDetails['invoiceId']]);
                FirebaseDatabase
                    .instance
                    .ref()
                    .child('stores')
                    .child('KIRANAWALA_STORE_11')
                    .child('stockOutwardInvoices')
                    .child(invoiceDetails['invoiceId'])
                    .set(invoiceDetails)
                    .then((result) {
                  print('Stock Outward Invoice updated with Mobile Number Successfully. Invoice Id: ' +
                      invoiceDetails['invoiceId']);
                });
              });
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
              Navigator.of(context).push<dynamic>(MaterialPageRoute(builder: (BuildContext context){
                return RequestDate();
              })).then((value){
                print('ShowStockOutwardInvoices:F8:RequestDate:Selected Date:'+ value);
                stockOutwardInvoiceStartDateShortFormat = value;
                stockOutwardInvoiceStartDateLongFormat = value.toString().substring(6,8) + '/' +  value.toString().substring(4,6) + '/' + value.toString().substring(0,4);
                // getStockOutwardInvoicesForDate();
              });
              // DatePicker.showDatePicker(context,
              //     showTitleActions: true,
              //     minTime: DateTime(2019, 11, 01),
              //     maxTime: DateTime.now().add(const Duration(days: 0)),
              //     onChanged: (date) {
              //       if (kDebugMode) {
              //         print('change $date');
              //       }
              //     },
              //     onConfirm: (date) {
              //       DateTime stockOutwardInvoiceStartDateAsDateTime = date;
              //       stockOutwardInvoiceStartDateLongFormat = DateFormat('ddMMMyyyy').format(stockOutwardInvoiceStartDateAsDateTime);
              //       stockOutwardInvoiceStartDateShortFormat = DateFormat('yyyyMMdd').format(stockOutwardInvoiceStartDateAsDateTime);
              //       if (kDebugMode) {
              //         print(stockOutwardInvoiceStartDateLongFormat);
              //         print(stockOutwardInvoiceStartDateShortFormat);
              //        }
              //       setState(() {
              //         getStockOutwardInvoicesForDate();
              //       });
              //     },
              //     currentTime: DateTime.now().add(const Duration(days: 0)), locale: LocaleType.en);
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
               if(customerInvoiceListFocusNode.hasFocus)
                {
                 print('FocusScope:stockOutwardInvoiceListFocusNode.hasFocus:' + customerInvoiceListFocusNode.hasFocus.toString());

                 if (customerInvoiceList.length > 0) {
                   highlightedRetrievedCustomerInvoiceListViewItemIndex = highlightedRetrievedCustomerInvoiceListViewItemIndex + 1;
                   if (highlightedRetrievedCustomerInvoiceListViewItemIndex == customerInvoiceList.length) {
                     highlightedRetrievedCustomerInvoiceListViewItemIndex = 0;
                   }
                   setState(() {
                     // jumpToStockOutwardInvoiceListItem(highlightedStockOutwardInvoiceListViewItemIndex);
                     scrollToOutwardInvoiceListItem(highlightedRetrievedCustomerInvoiceListViewItemIndex);
                   });
                 }
                }
               else {
                 if (customerInvoiceList.length > 0) {
                   FocusScope.of(context).requestFocus(
                       customerInvoiceListFocusNode);

                   highlightedRetrievedCustomerInvoiceListViewItemIndex = 0;
                   setState(() {
                     // jumpToStockOutwardInvoiceListItem(highlightedStockOutwardInvoiceListViewItemIndex);
                     scrollToOutwardInvoiceListItem(highlightedRetrievedCustomerInvoiceListViewItemIndex);
                   });
                 }
               }

              print('FocusScope -> Focus ->arrowDown:Handled');
              return KeyEventResult.handled;
            }
            if (event.isKeyPressed(LogicalKeyboardKey.arrowUp)) {
              print('FocusScope:Arrow Key Up Pressed.');
              if(customerInvoiceListFocusNode.hasFocus) {
                print(
                    'FocusScope:stockOutwardInvoiceListFocusNode.hasFocus:' +
                        customerInvoiceListFocusNode.hasFocus.toString());

                if (customerInvoiceList.length > 0) {
                  highlightedRetrievedCustomerInvoiceListViewItemIndex =
                      highlightedRetrievedCustomerInvoiceListViewItemIndex - 1;
                  if (highlightedRetrievedCustomerInvoiceListViewItemIndex < 0) {
                    highlightedRetrievedCustomerInvoiceListViewItemIndex =
                        customerInvoiceList.length - 1;
                  }
                  setState(() {
                    scrollToOutwardInvoiceListItem(highlightedRetrievedCustomerInvoiceListViewItemIndex);
                  });
                }
              }
              else {
                if (customerInvoiceList.length > 0) {
                  FocusScope.of(context).requestFocus(
                      customerInvoiceListFocusNode);
                  highlightedRetrievedCustomerInvoiceListViewItemIndex = 0;

                  setState(() {
                    scrollToOutwardInvoiceListItem(highlightedRetrievedCustomerInvoiceListViewItemIndex);
                  });
                }
              }

              print('FocusScope -> Focus ->arrowUp:Handled');
              return KeyEventResult.handled;
            }
            if (event.isKeyPressed(LogicalKeyboardKey.tab)) {
              print('FocusScope -> Focus ->Tab:Handled');

              return KeyEventResult.handled;
            }
            if (event.isKeyPressed(LogicalKeyboardKey.escape)) {
              print('FocusScope -> Focus ->Escape:Handled');
              Navigator.of(context).pop(null);
              Navigator.of(context).push<dynamic>(
                  MaterialPageRoute(builder: (BuildContext context){
                    return ShowCustomerInvoiceSummary();
                  })
              );

              return KeyEventResult.handled;
            }
            if (event.isKeyPressed(LogicalKeyboardKey.enter) ||
                event.isKeyPressed(LogicalKeyboardKey.numpadEnter)) {
              if(customerInvoiceListFocusNode.hasFocus)
                {
                  print('Stock Outward Invoice List Index:' + highlightedRetrievedCustomerInvoiceListViewItemIndex.toString());
                  // print(stockOutwardInvoiceList[highlightedStockOutwardInvoiceListViewItemIndex]);
                  retrievedCustomerInvoiceDetails = customerInvoiceList[highlightedRetrievedCustomerInvoiceListViewItemIndex];
                  print(retrievedCustomerInvoiceDetails);
                  Navigator.of(context).push<dynamic>(MaterialPageRoute<dynamic>(
                    builder:(BuildContext context){
                      return ShowRetrievedCustomerInvoiceProducts();
                    }
                  ));
                }
              print('FocusScope -> Focus ->Enter:Handled');

              return KeyEventResult.handled;
            }
            return KeyEventResult.ignored;
          },
          child:

          WillPopScope(
            onWillPop: () async {
              Navigator.of(context).pop(null);
              Navigator.of(context).push<dynamic>(
                  MaterialPageRoute(builder: (BuildContext context){
                    return ShowCustomerInvoiceSummary();
                  })
              );
              return true;
            },
                child: Scaffold(
                  appBar: appBar,
                  body:
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SizedBox(
                                          height: (MediaQuery.of(context).size.height - (appBar.preferredSize.height * 1)),
                                          child:
                                          RawKeyboardListener(
                                            focusNode: customerInvoiceListFocusNode,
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
                                                      outwardInvoiceListItemScrollController,
                                                  itemPositionsListener:
                                                      outwardInvoiceListItemPositionsListener,
                                                  scrollOffsetController:
                                                      outwardInvoiceListItemScrollOffsetController,
                                                  reverse: false,
                                                  initialScrollIndex: 0,
                                                  scrollDirection: Axis.vertical,
                                                  itemCount: customerInvoiceList.length,
                                                  itemBuilder: (BuildContext context, int index) {
                                                    return InkWell(
                                                        focusColor: Colors.blue,
                                                        hoverColor: Colors.blue,
                                                        onDoubleTap: () {
                                                          highlightedRetrievedCustomerInvoiceListViewItemIndex = index;
                                                          setState(() {
                                                          });

                                                          print(
                                                              'StockOutwardInvoiceList:Double Tap on Index:' +
                                                                  index
                                                                      .toString());
                                                          print(
                                                              customerInvoiceList[customerInvoiceList
                                                                  .length - 1 -
                                                                  index]['billedProducts']);
                                                          if (customerInvoiceListFocusNode
                                                              .hasFocus) {
                                                            print(
                                                                'Stock Outward Invoice List Index:' +
                                                                    highlightedRetrievedCustomerInvoiceListViewItemIndex
                                                                        .toString());
                                                            // print(stockOutwardInvoiceList[highlightedStockOutwardInvoiceListViewItemIndex]);
                                                            retrievedCustomerInvoiceDetails =
                                                            customerInvoiceList[index];
                                                            print(
                                                                retrievedCustomerInvoiceDetails);
                                                            Navigator.of(context)
                                                                .push<dynamic>(
                                                                MaterialPageRoute<
                                                                    dynamic>(
                                                                    builder: (
                                                                        BuildContext context) {
                                                                      return ShowRetrievedCustomerInvoiceProducts();
                                                                    }
                                                                ));
                                                          }
                                                        },
                                                        onTap: () {
                                                          print('StockOutwardInvoiceList:Clicked item $index');
                                                          highlightedRetrievedCustomerInvoiceListViewItemIndex = index;
                                                          setState(() {
                                                          });
                                                        },
                                                        child:
                                                        Container(
                                                          // key: stockOutwardInvoiceListItemKeys[index],
                                                          margin: const EdgeInsets.all(2.0),
                                                          decoration: BoxDecoration(
                                                              // color: (highlightedListViewItemIndex == index)
                                                              //     ? listViewItemHighlightedColor
                                                              //     : Colors.grey,
                                                              color: (customerInvoiceListFocusNode.hasFocus &&
                                                                  highlightedRetrievedCustomerInvoiceListViewItemIndex ==
                                                                      index)
                                                                  ? Colors.blue
                                                                  : Colors.white,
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
                                                                                          (customerInvoiceListFocusNode.hasFocus &&
                                                                                              highlightedRetrievedCustomerInvoiceListViewItemIndex ==
                                                                                                  index)
                                                                                              ? Colors.green
                                                                                              : Colors.grey),
                                                                                      child: Center(
                                                                                        child: FittedBox(
                                                                                          fit: BoxFit
                                                                                              .contain,
                                                                                          child: Text(
                                                                                            customerInvoiceList[index]['invoiceDate'].toString().substring(6,8) + '-' +
                                                                                                monthNumtoString[customerInvoiceList[index]['invoiceDate'].toString().substring(4,6)]! + '-' +
                                                                                                customerInvoiceList[index]['invoiceDate'].toString().substring(0,4)
                                                                                           ,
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
                                                                                          (customerInvoiceListFocusNode.hasFocus &&
                                                                                              highlightedRetrievedCustomerInvoiceListViewItemIndex ==
                                                                                                  index)
                                                                                              ? Colors.green
                                                                                              : Colors.grey),
                                                                                      child: Center(
                                                                                        child: FittedBox(
                                                                                          fit: BoxFit
                                                                                              .contain,
                                                                                          child: Text(
                                                                                            "${customerInvoiceList[index]['invoiceTime'].toString().substring(0,8)}",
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
                                                                                  flex: 4,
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
                                                                                          (customerInvoiceListFocusNode.hasFocus &&
                                                                                              highlightedRetrievedCustomerInvoiceListViewItemIndex ==
                                                                                                  index)
                                                                                              ? Colors.green
                                                                                              : Colors.grey),
                                                                                      child: Center(
                                                                                        child: FittedBox(
                                                                                          fit: BoxFit
                                                                                              .contain,
                                                                                          child: Text(
                                                                                            '\u20B9' + customerInvoiceList[index]['stockOutwardValue'].toStringAsFixed(2) + '/-',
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
                                                                                //               color: Colors.black),
                                                                                //           color:
                                                                                //           (customerInvoiceListFocusNode.hasFocus &&
                                                                                //               highlightedRetrievedCustomerInvoiceListViewItemIndex ==
                                                                                //                   index)
                                                                                //               ? Colors.green
                                                                                //               : Colors.grey),
                                                                                //       child: Center(
                                                                                //         child: FittedBox(
                                                                                //           fit: BoxFit
                                                                                //               .contain,
                                                                                //           child: Text(
                                                                                //             "${customerInvoiceList[index]['productCount']}",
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
                                                                                //           (customerInvoiceListFocusNode.hasFocus &&
                                                                                //               highlightedRetrievedCustomerInvoiceListViewItemIndex ==
                                                                                //                   index)
                                                                                //               ? Colors.green
                                                                                //               : Colors.grey),
                                                                                //       child: Center(
                                                                                //         child: FittedBox(
                                                                                //           fit: BoxFit
                                                                                //               .contain,
                                                                                //           child: Text(
                                                                                //             "${customerInvoiceList[index]['productBilledQty'].toStringAsFixed(2)}",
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
                                                                                //           (customerInvoiceListFocusNode.hasFocus &&
                                                                                //               highlightedStockOutwardInvoiceListViewItemIndex ==
                                                                                //                   index)
                                                                                //               ? Colors.green
                                                                                //               : Colors.grey),
                                                                                //       child: Center(
                                                                                //         child: FittedBox(
                                                                                //           fit: BoxFit
                                                                                //               .contain,
                                                                                //           child: Text(
                                                                                //             "${customerInvoiceList[index]['paymentMode']}",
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
                                                                                //           (customerInvoiceListFocusNode.hasFocus &&
                                                                                //               highlightedStockOutwardInvoiceListViewItemIndex ==
                                                                                //                   index)
                                                                                //               ? Colors.green
                                                                                //               : Colors.grey),
                                                                                //       child: Center(
                                                                                //         child: FittedBox(
                                                                                //           fit: BoxFit
                                                                                //               .contain,
                                                                                //           child: Text(
                                                                                //             "${customerInvoiceList[index]['paymentStatus']}",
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
                      ),
          //   )
          // // else
          // //     SizedBox(
          // //           height: appBar.preferredSize.height * 11,
          // //           child: RawKeyboardListener(
          // //             focusNode: stockOutwardInvoiceListFocusNode,
          // //             onKey: _onEventKey,
          // //             child: Listener(8901207006241
          //
          // //                 onPointerSignal: (pointerSignal){
          // //                   if(pointerSignal is PointerScrollEvent){
          // //                     // do something when scrolled
          // //                     print('Scrolled');
          // //                   }
          // //                 },
          // //               child: ScrollablePositionedList.builder(
          // //                   itemScrollController:
          // //                       stockOutwardInvoiceListItemScrollController,
          // //                   itemPositionsListener:
          // //                       stockOutwardInvoiceListItemPositionsListener,
          // //                   scrollOffsetController:
          // //                       stockOutwardInvoiceListItemScrollOffsetController,
          // //                   reverse: false,
          // //                   initialScrollIndex: 0,
          // //                   scrollDirection: Axis.vertical,
          // //                   itemCount: stockOutwardInvoiceList.length,
          // //                   itemBuilder: (BuildContext context, int index) {
          // //                     return InkWell(
          // //                         focusColor: Colors.blue,
          // //                         hoverColor: Colors.blue,
          // //                         onDoubleTap: (){
          // //                           print('StockOutwardInvoiceList:Double Tap on Index:' + index.toString());
          // //                           print(stockOutwardInvoiceList[index]['billedProducts']);
          // //                         },
          // //                         onTap: () {
          // //                           print('StockOutwardInvoiceList:Clicked item $index');
          // //                           // highlightedStockOutwardInvoiceListViewItemIndex = index;
          // //                           // setState(() {
          // //                           //
          // //                           // });
          // //
          // //                         },
          // //                         child:
          // //                         Container(
          // //                           key: stockOutwardInvoiceListItemKeys[index],
          // //                           margin: const EdgeInsets.all(2.0),
          // //                           decoration: BoxDecoration(
          // //                               // color: (highlightedListViewItemIndex == index)
          // //                               //     ? listViewItemHighlightedColor
          // //                               //     : Colors.grey,
          // //                               color: (stockOutwardInvoiceListFocusNode.hasFocus &&
          // //                                   highlightedStockOutwardInvoiceListViewItemIndex ==
          // //                                           index)
          // //                                   ? Colors.blue
          // //                                   : Colors.white,
          // //                               borderRadius: const BorderRadius.all(
          // //                                   Radius.circular(5.0)),
          // //                               border: Border.all(color: Colors.blueGrey)),
          // //                           child: Column(
          // //                             children: [
          // //                               SizedBox(
          // //                                 height: 60,
          // //                                 child: Row(
          // //                                   children: <Widget>[
          // //                                     Expanded(
          // //                                       flex: 8,
          // //                                       child: Column(children: <Widget>[
          // //                                         // Expanded(
          // //                                         //   flex: 2,
          // //                                         //   child: Center(
          // //                                         //     child: Text(
          // //                                         //       stockOutwardInvoiceList[index]
          // //                                         //               ['invoiceId']
          // //                                         //           .toUpperCase(),
          // //                                         //       maxLines: 3,
          // //                                         //       style: const TextStyle(
          // //                                         //           color: Colors.black,
          // //                                         //           fontSize: 16.0,
          // //                                         //           fontWeight:
          // //                                         //               FontWeight.bold,
          // //                                         //           fontFamily: "Montserrat"),
          // //                                         //     ),
          // //                                         //   ),
          // //                                         // ),
          // //                                         Expanded(
          // //                                           flex: 2,
          // //                                           child: SizedBox(
          // //                                             height: 60,
          // //                                             child: Row(
          // //                                               children: [
          // //                                                 Expanded(
          // //                                                   flex: 2,
          // //                                                   child: Padding(
          // //                                                     padding:
          // //                                                     const EdgeInsets
          // //                                                         .all(2.0),
          // //                                                     child: Container(
          // //                                                       decoration: BoxDecoration(
          // //                                                           shape: BoxShape
          // //                                                               .rectangle,
          // //                                                           borderRadius:
          // //                                                           BorderRadius
          // //                                                               .circular(
          // //                                                               4.0),
          // //                                                           border: Border.all(
          // //                                                               color: Colors
          // //                                                                   .black),
          // //                                                           color:
          // //                                                           (stockOutwardInvoiceListFocusNode.hasFocus &&
          // //                                                               highlightedStockOutwardInvoiceListViewItemIndex ==
          // //                                                                   index)
          // //                                                               ? Colors.green
          // //                                                               : Colors.grey),
          // //                                                       child: Center(
          // //                                                         child: FittedBox(
          // //                                                           fit: BoxFit
          // //                                                               .contain,
          // //                                                           child: Text(
          // //                                                             "${stockOutwardInvoiceList[index]['invoiceTime']}",
          // //                                                             style:
          // //                                                             const TextStyle(
          // //                                                               fontFamily:
          // //                                                               'Montserrat',
          // //                                                               color: Colors
          // //                                                                   .black,
          // //                                                               fontWeight:
          // //                                                               FontWeight
          // //                                                                   .bold,
          // //                                                               fontSize:
          // //                                                               36.0,
          // //                                                             ),
          // //                                                           ),
          // //                                                         ),
          // //                                                       ),
          // //                                                     ),
          // //                                                   ),
          // //                                                 ),
          // //                                                 Expanded(
          // //                                                   flex: 2,
          // //                                                   child: Padding(
          // //                                                     padding:
          // //                                                     const EdgeInsets
          // //                                                         .all(2.0),
          // //                                                     child: Container(
          // //                                                       decoration: BoxDecoration(
          // //                                                           shape: BoxShape
          // //                                                               .rectangle,
          // //                                                           borderRadius:
          // //                                                           BorderRadius
          // //                                                               .circular(
          // //                                                               4.0),
          // //                                                           border: Border.all(
          // //                                                               color: Colors
          // //                                                                   .black),
          // //                                                           color:
          // //                                                           (stockOutwardInvoiceListFocusNode.hasFocus &&
          // //                                                               highlightedStockOutwardInvoiceListViewItemIndex ==
          // //                                                                   index)
          // //                                                               ? Colors.green
          // //                                                               : Colors.grey),
          // //                                                       child: Center(
          // //                                                         child: FittedBox(
          // //                                                           fit: BoxFit
          // //                                                               .contain,
          // //                                                           child: Text(
          // //                                                             "${stockOutwardInvoiceList[index]['stockOutwardValue'].toStringAsFixed(2)}",
          // //                                                             style:
          // //                                                             const TextStyle(
          // //                                                               fontFamily:
          // //                                                               'Montserrat',
          // //                                                               color: Colors
          // //                                                                   .black,
          // //                                                               fontWeight:
          // //                                                               FontWeight
          // //                                                                   .bold,
          // //                                                               fontSize:
          // //                                                               36.0,
          // //                                                             ),
          // //                                                           ),
          // //                                                         ),
          // //                                                       ),
          // //                                                     ),
          // //                                                   ),
          // //                                                 ),
          // //                                                 Expanded(
          // //                                                   flex: 2,
          // //                                                   child: Padding(
          // //                                                     padding:
          // //                                                     const EdgeInsets
          // //                                                         .all(2.0),
          // //                                                     child: Container(
          // //                                                       decoration: BoxDecoration(
          // //                                                           shape: BoxShape
          // //                                                               .rectangle,
          // //                                                           borderRadius:
          // //                                                           BorderRadius
          // //                                                               .circular(
          // //                                                               4.0),
          // //                                                           border: Border.all(
          // //                                                               color: Colors.black),
          // //                                                           color:
          // //                                                           (stockOutwardInvoiceListFocusNode.hasFocus &&
          // //                                                               highlightedStockOutwardInvoiceListViewItemIndex ==
          // //                                                                   index)
          // //                                                               ? Colors.green
          // //                                                               : Colors.grey),
          // //                                                       child: Center(
          // //                                                         child: FittedBox(
          // //                                                           fit: BoxFit
          // //                                                               .contain,
          // //                                                           child: Text(
          // //                                                             "${stockOutwardInvoiceList[index]['productCount']}",
          // //                                                             style:
          // //                                                             const TextStyle(
          // //                                                               fontFamily:
          // //                                                               'Montserrat',
          // //                                                               color: Colors
          // //                                                                   .black,
          // //                                                               fontWeight:
          // //                                                               FontWeight
          // //                                                                   .bold,
          // //                                                               fontSize:
          // //                                                               36.0,
          // //                                                             ),
          // //                                                           ),
          // //                                                         ),
          // //                                                       ),
          // //                                                     ),
          // //                                                   ),
          // //                                                 ),
          // //                                                 Expanded(
          // //                                                   flex: 2,
          // //                                                   child: Padding(
          // //                                                     padding:
          // //                                                     const EdgeInsets
          // //                                                         .all(2.0),
          // //                                                     child: Container(
          // //                                                       decoration: BoxDecoration(
          // //                                                           shape: BoxShape
          // //                                                               .rectangle,
          // //                                                           borderRadius:
          // //                                                           BorderRadius
          // //                                                               .circular(
          // //                                                               4.0),
          // //                                                           border: Border.all(
          // //                                                               color: Colors
          // //                                                                   .black),
          // //                                                           color:
          // //                                                           (stockOutwardInvoiceListFocusNode.hasFocus &&
          // //                                                               highlightedStockOutwardInvoiceListViewItemIndex ==
          // //                                                                   index)
          // //                                                               ? Colors.green
          // //                                                               : Colors.grey),
          // //                                                       child: Center(
          // //                                                         child: FittedBox(
          // //                                                           fit: BoxFit
          // //                                                               .contain,
          // //                                                           child: Text(
          // //                                                             "${stockOutwardInvoiceList[index]['productBilledQty'].toStringAsFixed(2)}",
          // //                                                             style:
          // //                                                             const TextStyle(
          // //                                                               fontFamily:
          // //                                                               'Montserrat',
          // //                                                               color: Colors
          // //                                                                   .black,
          // //                                                               fontWeight:
          // //                                                               FontWeight
          // //                                                                   .bold,
          // //                                                               fontSize:
          // //                                                               36.0,
          // //                                                             ),
          // //                                                           ),
          // //                                                         ),
          // //                                                       ),
          // //                                                     ),
          // //                                                   ),
          // //                                                 ),
          // //                                                 Expanded(
          // //                                                   flex: 2,
          // //                                                   child: Padding(
          // //                                                     padding:
          // //                                                     const EdgeInsets
          // //                                                         .all(2.0),
          // //                                                     child: Container(
          // //                                                       decoration: BoxDecoration(
          // //                                                           shape: BoxShape
          // //                                                               .rectangle,
          // //                                                           borderRadius:
          // //                                                           BorderRadius
          // //                                                               .circular(
          // //                                                               4.0),
          // //                                                           border: Border.all(
          // //                                                               color: Colors
          // //                                                                   .black),
          // //                                                           color:
          // //                                                           (stockOutwardInvoiceListFocusNode.hasFocus &&
          // //                                                               highlightedStockOutwardInvoiceListViewItemIndex ==
          // //                                                                   index)
          // //                                                               ? Colors.green
          // //                                                               : Colors.grey),
          // //                                                       child: Center(
          // //                                                         child: FittedBox(
          // //                                                           fit: BoxFit
          // //                                                               .contain,
          // //                                                           child: Text(
          // //                                                             "${stockOutwardInvoiceList[index]['paymentMode']}",
          // //                                                             style:
          // //                                                             const TextStyle(
          // //                                                               fontFamily:
          // //                                                               'Montserrat',
          // //                                                               color: Colors
          // //                                                                   .black,
          // //                                                               fontWeight:
          // //                                                               FontWeight
          // //                                                                   .bold,
          // //                                                               fontSize:
          // //                                                               36.0,
          // //                                                             ),
          // //                                                           ),
          // //                                                         ),
          // //                                                       ),
          // //                                                     ),
          // //                                                   ),
          // //                                                 ),
          // //                                               ],
          // //                                             ),
          // //                                           ),
          // //                                         ),
          // //                                       ]),
          // //                                     ),
          // //                                   ],
          // //                                 ),
          // //                               ),
          // //                               // SizedBox(
          // //                               //   height:60,
          // //                               //   child: Row(
          // //                               //     children: [
          // //                               //       Expanded(
          // //                               //         flex:2,
          // //                               //       child: Padding(
          // //                               //         padding: const EdgeInsets.all(2.0),
          // //                               //         child: Container(
          // //                               //           decoration: BoxDecoration(
          // //                               //             shape: BoxShape.rectangle,
          // //                               //             borderRadius:
          // //                               //             BorderRadius.circular(4.0),
          // //                               //             border: Border.all(color: Colors.black),
          // //                               //               color:Colors.grey
          // //                               //           ),
          // //                               //         child:Center(
          // //                               //         child:
          // //                               //         FittedBox(
          // //                               //           fit: BoxFit.contain,
          // //                               //           child: Text("\u20B9${cartProducts[cartProducts.length -  index - 1].productPrice}/-",
          // //                               //             style: const TextStyle(
          // //                               //               fontFamily: 'Montserrat',
          // //                               //               color: Colors.white,
          // //                               //               fontWeight: FontWeight.bold,
          // //                               //               fontSize: 36.0,
          // //                               //             ),
          // //                               //           ),
          // //                               //         ),
          // //                               //
          // //                               //         ),
          // //                               //         ),
          // //                               //       ),
          // //                               //       ),
          // //                               //       Expanded(
          // //                               //         flex:4,
          // //                               //         child:  Padding(
          // //                               //           padding: const EdgeInsets.all(2.0),
          // //                               //           child: Container(
          // //                               //             //margin: new EdgeInsets.only(left: 46.0),
          // //                               //             decoration: BoxDecoration(
          // //                               //               shape: BoxShape.rectangle,
          // //                               //               borderRadius:
          // //                               //               BorderRadius.circular(4.0),
          // //                               //               border: Border.all(color: Colors.black),
          // //                               //               color:Colors.grey
          // //                               //             ),
          // //                               //             child: Center(
          // //                               //               child:
          // //                               //               FittedBox(
          // //                               //                 fit: BoxFit.contain,
          // //                               //                 child: Text('${cartProducts[cartProducts
          // //                               //                     .length -
          // //                               //                     index - 1]
          // //                               //                     .qtyInCart}',
          // //                               //                   style: const TextStyle(
          // //                               //                     fontFamily: 'Montserrat',
          // //                               //                     color: Colors.white,
          // //                               //                     fontWeight: FontWeight.bold,
          // //                               //                     fontSize: 36.0,
          // //                               //                   ),
          // //                               //                 ),
          // //                               //               ),
          // //                               //             ),
          // //                               //           ),
          // //                               //         ),
          // //                               //       ),
          // //                               //       Expanded(
          // //                               //         flex:6,
          // //                               //         child:
          // //                               //         Padding(
          // //                               //           padding: const EdgeInsets.all(2.0),
          // //                               //           child: Container(
          // //                               //           //margin: new EdgeInsets.only(left: 46.0),
          // //                               //           decoration: BoxDecoration(
          // //                               //             shape: BoxShape.rectangle,
          // //                               //             borderRadius:
          // //                               //             BorderRadius.circular(8.0),
          // //                               //             border: Border.all(color: Colors.black),
          // //                               //             color:Colors.grey
          // //                               //           ),
          // //                               //           child:Center(
          // //                               //             child:
          // //                               //
          // //                               //             FittedBox(
          // //                               //               fit: BoxFit.contain,
          // //                               //               child:
          // //                               //                 Text("\u20B9${cartProducts[cartProducts
          // //                               //                     .length -
          // //                               //                     index - 1]
          // //                               //                     .productPrice *
          // //                               //                     cartProducts[cartProducts
          // //                               //                         .length -
          // //                               //                         index - 1]
          // //                               //                         .qtyInCart}/-",
          // //                               //                 style: const TextStyle(
          // //                               //                   fontFamily: 'Montserrat',
          // //                               //                   color: Colors.white,
          // //                               //                   fontWeight: FontWeight.bold,
          // //                               //                   fontSize: 36.0,
          // //                               //                   // backgroundColor: Colors.white,
          // //                               //                 ),
          // //                               //               ),
          // //                               //             ),
          // //                               //
          // //                               //             // Text(
          // //                               //             //   "\u20B9${cartProducts[cartProducts
          // //                               //             //       .length -
          // //                               //             //       index - 1]
          // //                               //             //       .productPrice *
          // //                               //             //       cartProducts[cartProducts
          // //                               //             //           .length -
          // //                               //             //           index - 1]
          // //                               //             //           .qtyInCart}/-",
          // //                               //             //   style: const TextStyle(
          // //                               //             //       color: Colors
          // //                               //             //           .black,
          // //                               //             //       fontSize: 24.0,
          // //                               //             //       fontWeight: FontWeight
          // //                               //             //           .bold,
          // //                               //             //       fontFamily: "Montserrat"),),
          // //                               //           ),
          // //                               //           ),
          // //                               //         )
          // //                               //       ),
          // //                               //     ],
          // //                               //   ),
          // //                               // ),
          // //                             ],
          // //                           ),
          // //                         ));
          // //                   }),
          // //             ),
          // //           ),
          // //
          //           //         )),
          //     )
                  ]
            ),
          ),
              ),
        ));
  }
}
