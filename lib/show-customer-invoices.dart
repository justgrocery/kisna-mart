import 'package:flutter/cupertino.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:ansimart/request-customer-details.dart';
import 'package:ansimart/request-date.dart';
import 'package:ansimart/request-number.dart';
import 'package:ansimart/show-billed-products.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:intl/intl.dart';
import 'main.dart';

class RetrieveCustomerInvoices extends StatefulWidget {
  final String title = "KIRANAWALA";

  const RetrieveCustomerInvoices({super.key});

  @override
  _RetrieveCustomerInvoicesState createState() => _RetrieveCustomerInvoicesState();
}

class _RetrieveCustomerInvoicesState extends State<RetrieveCustomerInvoices> {
  _RetrieveCustomerInvoicesState() : super();

  final GlobalKey<ScaffoldState> _key = GlobalKey();
  List<GlobalKey> billedProductListItemKeys = [];

  late AppBar appBar;
  Color highlightedBilledProductListViewItemColor = Colors.green;
  int highlightedListViewItemIndex = 0;
  int highlightedCustomerListViewItemIndex = 0;

  final ItemScrollController customerDetailsListViewItemScrollController =
      ItemScrollController();
  final ScrollOffsetController
      customerDetailsListViewItemScrollOffsetController =
      ScrollOffsetController();
  final ItemPositionsListener customerDetailsListViewItemPositionsListener =
      ItemPositionsListener.create();

  FocusNode customerListFocusNode = FocusNode();
  FocusNode customerSearchTextFocusNode = FocusNode();
  FocusNode customerSearchTextFormFieldFocusNode = FocusNode();
  TextEditingController customerSearchTextEditimgController =
      TextEditingController();

  List<Map<String, dynamic>> customerList = [];
  List<Map<String, dynamic>> filteredCustomerList = [];
  String customerSearchText = '';

  bool newCustomerButtonEnabled = false;

  @override
  void initState() {
    WidgetsFlutterBinding.ensureInitialized();
    super.initState();
    filteredCustomerList = [];

    DatabaseReference ref = FirebaseDatabase.instance
        .ref('stores/KIRANAWALA_STORE_11/customerDetails/');

    // Get the Stream
    Stream<DatabaseEvent> stream = ref.onValue;

    // Subscribe to the stream!
    stream.listen((DatabaseEvent databaseEvent) {
      print(
          'ShowCustomerDetails:Event Type: ${databaseEvent.type}'); // DatabaseEventType.value;
      print(
          'getStockOutwardProductsForDate:Snapshot: ${databaseEvent.snapshot}'); // DataSnapshot
      // print(databaseEvent);
      if (databaseEvent != null && databaseEvent.snapshot.value != null) {
        // productSnapshotMap = databaseEvent.snapshot.value as Map;
        // print(databaseEvent.snapshot.value);
        Map<dynamic, dynamic> customerDetailsMap =
            databaseEvent.snapshot.value as Map;
        print(customerDetailsMap);
        customerDetailsMap.forEach((key, value) {
          customerList.add(value);
        });
        print(customerList);
        customerList.forEach((element) {
          filteredCustomerList.add(element);
        });
        // filteredCustomerList = customerList;
        print(filteredCustomerList);
        setState(() {});
      }
    });

    WidgetsBinding.instance?.addPostFrameCallback((_) {
      // do something
      print("Build Completed");
      FocusScope.of(context).requestFocus(customerSearchTextFocusNode);
    });
  }

  @override
  void dispose() {
    super.dispose();
  }

  Future scrollToBilledProductListItem(int index) async {
    customerDetailsListViewItemScrollController.scrollTo(
        index: index, duration: Duration(seconds: 1));
  }

  final itemkey = GlobalKey();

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

  @override
  Widget build(BuildContext context) {
    // billedProductListItemKeys = List.generate(
    //     productListFromSelectedInvoice.length, (index) => GlobalKey());

    // _scrollablePositionedListFocusNode.requestFocus();

    appBar = AppBar(
      automaticallyImplyLeading: false,
      leading: IconButton(
        icon: Icon(Icons.keyboard_backspace),
        onPressed: () {
          Navigator.of(context).pop();
        },
      ),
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
        body: Column(children: [
      SizedBox(
          width: MediaQuery.of(context).size.width,
          height: appBar.preferredSize.height,
          child: RawKeyboardListener(
              onKey: (key) {},
              focusNode: customerSearchTextFormFieldFocusNode,
              child: TextFormField(
                  focusNode: customerSearchTextFocusNode,
                  controller: customerSearchTextEditimgController,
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
                  onFieldSubmitted: (value){
                    {
                      setState(() {
                        newCustomerButtonEnabled = false;
                      });

                      if (value != null &&
                          value.toString().length == 10 &&
                          int.tryParse(value.toString()) != null) {
                        customerSearchText = value.toString();
                        print('Customer Search Text:' + customerSearchText);
                        print(customerList);
                        filteredCustomerList.clear();
                        customerList.forEach((element) {
                          print(element);
                          if (element['customerMobileNumber'] != null &&
                              element['customerMobileNumber'].toString().toLowerCase() ==
                                  customerSearchText.toLowerCase()) {
                            filteredCustomerList.add(element);
                          }
                        });
                        if(filteredCustomerList.isEmpty)
                        {
                          print('Mobile Number Not Found!!');
                          setState(() {
                            newCustomerButtonEnabled = true;
                          });
                        }
                        FocusScope.of(context)
                            .requestFocus(customerSearchTextFocusNode);
                      }
                      else {
                        print(
                            'Entered Text / Info is insufficient for search. Please enter more info.');
                        if (value.isEmpty) {
                          filteredCustomerList = [];
                          customerList.forEach((element) {
                            filteredCustomerList.add(element);
                          });

                          FocusScope.of(context)
                              .requestFocus(customerSearchTextFocusNode);
                          // setState(() {});
                        } else {
                          filteredCustomerList = [];

                          FocusScope.of(context)
                              .requestFocus(customerSearchTextFocusNode);
                          // setState(() {});
                        }
                      }
                      setState(() {});
                    }
                  },
                  onChanged: (value){
                    setState(() {
                      newCustomerButtonEnabled = false;
                    });
                    filteredCustomerList = [];
                    customerList.forEach((element) {
                      filteredCustomerList.add(element);
                    });
                    FocusScope.of(context)
                        .requestFocus(customerSearchTextFocusNode);
                    setState(() {
                        newCustomerButtonEnabled = false;
                     });



                  },
                  // onChanged: (value) {
                  //   setState(() {
                  //     newCustomerButtonEnabled = false;
                  //   });
                  //
                  //   if (value != null &&
                  //       value.toString().length == 10 &&
                  //       int.tryParse(value.toString()) != null) {
                  //     customerSearchText = value.toString();
                  //     print('Customer Search Text:' + customerSearchText);
                  //     print(customerList);
                  //     filteredCustomerList.clear();
                  //     customerList.forEach((element) {
                  //       print(element);
                  //       if (element['customerMobileNumber'] != null &&
                  //           element['customerMobileNumber'].toString().toLowerCase() ==
                  //               customerSearchText.toLowerCase()) {
                  //         filteredCustomerList.add(element);
                  //       }
                  //     });
                  //     if(filteredCustomerList.isEmpty)
                  //       {
                  //         print('Mobile Number Not Found!!');
                  //         newCustomerButtonEnabled = true;
                  //       }
                  //     FocusScope.of(context)
                  //         .requestFocus(customerSearchTextFocusNode);
                  //   }
                  //   else {
                  //     print(
                  //         'Entered Text / Info is insufficient for search. Please enter more info.');
                  //     if (value.isEmpty) {
                  //       filteredCustomerList = [];
                  //       customerList.forEach((element) {
                  //         filteredCustomerList.add(element);
                  //       });
                  //
                  //       FocusScope.of(context)
                  //           .requestFocus(customerSearchTextFocusNode);
                  //       // setState(() {});
                  //     } else {
                  //       filteredCustomerList = [];
                  //
                  //       FocusScope.of(context)
                  //           .requestFocus(customerSearchTextFocusNode);
                  //       // setState(() {});
                  //     }
                  //   }
                  //   setState(() {});
                  // }
                  )
          )
      ),
      if(newCustomerButtonEnabled)
          SizedBox(
            width: MediaQuery
                .of(context)
                .size
                .width,
            height: appBar.preferredSize.height * 1,
            child: FittedBox(
                fit: BoxFit.contain,
                child: TextButton(
                    child: Text('ADD NEW CUSTOMER',
                      style: const TextStyle(
                        fontFamily: 'Montserrat',
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 48.0,
                        backgroundColor: Colors.blueGrey,
                      ),),
                    onPressed: () {
                      print('Adding New Customer');
                      Navigator.of(context).push<dynamic>(MaterialPageRoute(builder:(BuildContext context){
                        return RequestCustomerDetails();
                      }));
                    }
                )

              // Navigator.of(context).push<dynamic>(MaterialPageRoute(builder: (BuildContext context){
              //   return RequestDate();
              // })).then((value){
              //   print('ShowStockOutwardInvoices:F8:RequestDate:Selected Date:'+ value);
              //   stockOutwardInvoiceStartDateShortFormat = value;
              //   stockOutwardInvoiceStartDateLongFormat = value.toString().substring(6,8) + '/' +  value.toString().substring(4,6) + '/' + value.toString().substring(0,4);
              //   getStockOutwardInvoicesForDate();
              // })
              // style: ButtonStyle(
              //     backgroundColor:(stockOutwardInvoiceDateFocusNode.hasFocus?MaterialStateProperty.all(Colors.blue):MaterialStateProperty.all(Colors.grey))
              // ),
            ),
          ),
      if(!newCustomerButtonEnabled)
        SizedBox(
        height: (MediaQuery.of(context).size.height -
            (appBar.preferredSize.height * 3)),
        child: ScrollablePositionedList.builder(
            itemScrollController: customerDetailsListViewItemScrollController,
            itemPositionsListener: customerDetailsListViewItemPositionsListener,
            scrollOffsetController:
                customerDetailsListViewItemScrollOffsetController,
            reverse: false,
            initialScrollIndex: 0,
            scrollDirection: Axis.vertical,
            itemCount: filteredCustomerList.length,
            itemBuilder: (BuildContext context, int index) {
              return InkWell(
                focusColor: Colors.blue,
                hoverColor: Colors.blue,
                // onDoubleTap: () {
                //   print('Double Tap Captured In Customer List');
                //   print('Selected Customer Details(See Below)');
                //   print('Customer Name:' + filteredCustomerList[index]['customerName']);
                //   print('Customer Mobile Number:' + filteredCustomerList[index]['customerMobileNumber']);
                //   print('Customer Address:' + filteredCustomerList[index]['customerAddress']);
                //
                //   print('Selected Customer Details As dynamic Object (See Below');
                //   selectedCustomerDetails = filteredCustomerList[index];
                //   print(selectedCustomerDetails);
                //
                //   print('Retrieving Invoices For Customer:' + selectedCustomerDetails['customerMobileNumber']);
                //
                //   FirebaseDatabase.instance
                //     .ref()
                //     .child('stores')
                //     .child('KIRANAWALA_STORE_11')
                //     .child('stockOutwardInvoicesByCustomer')
                //     .child(selectedCustomerDetails['customerMobileNumber'])
                //     .get()
                //     .then((databaseSnapshot) {
                //         if (databaseSnapshot.value != null)
                //         {
                //           Map<dynamic, dynamic> customerInvoiceMap = databaseSnapshot.value as Map;
                //           print(customerInvoiceMap);
                //           print('No. Of Invoices:' + customerInvoiceMap.length.toString());
                //           customerInvoiceList = [];
                //           customerInvoiceMap.forEach((key, value) {
                //             customerInvoiceList.add(value);
                //           });
                //           print(customerInvoiceList);
                //           if(customerInvoiceList.length > 0)
                //             {
                //               customerInvoiceList.forEach((element) {
                //               });
                //               Navigator.of(context).push<dynamic>(MaterialPageRoute<dynamic>(
                //                   builder:(BuildContext context){
                //                     return ShowCustomerInvoices();
                //                   }
                //               ));
                //             }
                //           else
                //             {
                //               print('Customer has NO invoices at the moment');
                //             }
                //         }
                //         else
                //           {
                //             print('Customer has NO invoices at the moment');
                //           }
                //     });
                // },
                onTap: () {
                  // print('StockOutwardInvoiceList:Clicked item $index');
                  // highlightedStockOutwardInvoiceListViewItemIndex = index;
                  // setState(() {
                  // });
                },
                child: SizedBox(
                  height: 120,
                  child: Container(
                    decoration: BoxDecoration(
                        shape: BoxShape.rectangle,
                        borderRadius: BorderRadius.circular(4.0),
                        border: Border.all(color: Colors.black),
                        color: (customerListFocusNode.hasFocus &&
                                highlightedCustomerListViewItemIndex == index)
                            ? Colors.green
                            : Colors.grey),
                    child: Column(children: <Widget>[
                      Expanded(
                        flex: 2,
                        child: SizedBox(
                          height: 60,
                          child: Container(
                            decoration: BoxDecoration(
                                shape: BoxShape.rectangle,
                                borderRadius: BorderRadius.circular(4.0),
                                border: Border.all(color: Colors.black),
                                color: (customerListFocusNode.hasFocus &&
                                        highlightedCustomerListViewItemIndex ==
                                            index)
                                    ? Colors.green
                                    : Colors.grey),
                            child: Center(
                              child: Text(
                                "${filteredCustomerList[index]['customerMobileNumber']}",
                                style: const TextStyle(
                                  fontFamily: 'Montserrat',
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 18.0,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: SizedBox(
                          height: 60,
                          child: Container(
                            decoration: BoxDecoration(
                                shape: BoxShape.rectangle,
                                borderRadius: BorderRadius.circular(4.0),
                                border: Border.all(color: Colors.black),
                                color: (customerListFocusNode.hasFocus &&
                                        highlightedCustomerListViewItemIndex ==
                                            index)
                                    ? Colors.green
                                    : Colors.grey),
                            child: Center(
                              child: Text(
                                "${filteredCustomerList[index]['customerName']}",
                                style: const TextStyle(
                                  fontFamily: 'Montserrat',
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 18.0,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 6,
                        child: SizedBox(
                          height: 180,
                          child: Container(
                            decoration: BoxDecoration(
                                shape: BoxShape.rectangle,
                                borderRadius: BorderRadius.circular(4.0),
                                border: Border.all(color: Colors.black),
                                color: (customerListFocusNode.hasFocus &&
                                        highlightedCustomerListViewItemIndex ==
                                            index)
                                    ? Colors.green
                                    : Colors.grey),
                            child: Center(
                              child: Text(
                                "${filteredCustomerList[index]['customerAddress']}",
                                maxLines: 3,
                                style: const TextStyle(
                                  fontFamily: 'Montserrat',
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 18.0,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ]),
                  ),
                ),
              );
            }),
      )
    ]));
  }
}


List<dynamic> billedProductList = [];
List<dynamic> stockOutwardInvoiceList = [];
Map<String, dynamic> customerInvoiceMap = {};
List<dynamic> customerInvoiceList = [];

class ShowCustomerInvoices extends StatefulWidget {
  final String title = "KIRANAWALA";

  const ShowCustomerInvoices({super.key});

  @override
  _ShowCustomerInvoicesState createState() =>
      _ShowCustomerInvoicesState();
}

class _ShowCustomerInvoicesState extends State<ShowCustomerInvoices> {
  _ShowCustomerInvoicesState() : super();

  final GlobalKey<ScaffoldState> _key = GlobalKey();

  late AppBar appBar;


  // int stockOutwardProductCount = 0;
  // double stockOutwardProductQty = 0;
  double stockOutwardValue = 0;
  int stockOutwardInvoiceCount = 0;
  int stockOutwardProductCount = 0;
  double stockOutwardProductQty = 0;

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
  Map<String, dynamic> stockOutwardInvoiceMap = {};

  String stockOutwardInvoiceStartDateShortFormat =
  DateFormat('yyyyMMdd').format(DateTime.now().add(const Duration(days:0)));
  String stockOutwardInvoiceStartDateLongFormat =
  DateFormat('dd/MM/yyyy').format(DateTime.now().add(const Duration(days:0)));
  String stockOutwardInvoiceEndDateShortFormat =
  DateFormat('yyyyMMdd').format(DateTime.now().add(const Duration(days:0)));
  String stockOutwardInvoiceEndDateLongFormat =
  DateFormat('dd/MM/yyyy').format(DateTime.now().add(const Duration(days:0)));

  List<dynamic> stockOutwardInvoiceList = [];

  @override
  void initState() {
    WidgetsFlutterBinding.ensureInitialized();
    super.initState();
    // showingProducts = false;

    print('Customer Invoice List(See Below)');
    print(customerInvoiceList);

    WidgetsBinding.instance?.addPostFrameCallback((_) {
      // do something
      print("Build Completed");
      FocusScope.of(context).requestFocus(stockOutwardInvoiceListFocusNode);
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
    stockOutwardInvoiceListItemScrollController.scrollTo(
        index: index, duration: Duration(seconds: 1));
  }

  Future jumpToStockOutwardInvoiceListItem(int index) async {
    stockOutwardInvoiceListItemScrollController.jumpTo(index: index,alignment: 0);
  }

  @override
  Widget build(BuildContext context) {
    stockOutwardInvoiceListItemKeys = List.generate(stockOutwardInvoiceList.length,(index) => GlobalKey());

    appBar = AppBar(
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
        child:  FittedBox(
          fit:BoxFit.contain,
          child: Text(
            stockOutwardInvoiceCount.toString() + '/' + stockOutwardProductQty.toStringAsFixed(2) + '@' + '\u20B9' + stockOutwardValue.toStringAsFixed(2)  + '/-',
            style: const TextStyle(
              fontFamily: 'Montserrat',
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 36.0,
            ),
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
              print('Selected Bill on the List:' + highlightedStockOutwardInvoiceListViewItemIndex.toString());
              print('Selected Bill Details');
              print(stockOutwardInvoiceList[highlightedStockOutwardInvoiceListViewItemIndex]);
              print('Requesting Mobile Number for this Invoice.');
              Navigator.of(context).push<dynamic>(MaterialPageRoute(builder:(BuildContext context){
                return RequestNumber();
              })).then((value){
                print('Mobile Number for this invoice:' + value.toString());
                dynamic invoiceDetails = stockOutwardInvoiceList[highlightedStockOutwardInvoiceListViewItemIndex];
                print(invoiceDetails);
                invoiceDetails['customerId'] = value.toString();
                stockOutwardInvoiceMap[invoiceDetails['invoiceId']] = invoiceDetails;
                print(stockOutwardInvoiceMap[invoiceDetails['invoiceId']]);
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




              if(stockOutwardInvoiceListFocusNode.hasFocus)
              {
                print('FocusScope:stockOutwardInvoiceListFocusNode.hasFocus:' + stockOutwardInvoiceListFocusNode.hasFocus.toString());

                if (stockOutwardInvoiceList.length > 0) {
                  highlightedStockOutwardInvoiceListViewItemIndex = highlightedStockOutwardInvoiceListViewItemIndex + 1;
                  if (highlightedStockOutwardInvoiceListViewItemIndex == stockOutwardInvoiceList.length) {
                    highlightedStockOutwardInvoiceListViewItemIndex = 0;
                  }
                  setState(() {
                    // jumpToStockOutwardInvoiceListItem(highlightedStockOutwardInvoiceListViewItemIndex);
                    scrollToStockOutwardInvoiceListItem(highlightedStockOutwardInvoiceListViewItemIndex);
                  });
                }
              }
              else {
                if (stockOutwardInvoiceList.length > 0) {
                  FocusScope.of(context).requestFocus(
                      stockOutwardInvoiceListFocusNode);

                  highlightedStockOutwardInvoiceListViewItemIndex = 0;
                  setState(() {
                    // jumpToStockOutwardInvoiceListItem(highlightedStockOutwardInvoiceListViewItemIndex);
                    scrollToStockOutwardInvoiceListItem(highlightedStockOutwardInvoiceListViewItemIndex);

                  });
                }
              }

              print('FocusScope -> Focus ->arrowDown:Handled');
              return KeyEventResult.handled;
            }
            if (event.isKeyPressed(LogicalKeyboardKey.arrowUp)) {
              print('FocusScope:Arrow Key Up Pressed.');
              if(stockOutwardInvoiceListFocusNode.hasFocus) {
                print(
                    'FocusScope:stockOutwardInvoiceListFocusNode.hasFocus:' +
                        stockOutwardInvoiceListFocusNode.hasFocus.toString());

                if (stockOutwardInvoiceList.length > 0) {
                  highlightedStockOutwardInvoiceListViewItemIndex =
                      highlightedStockOutwardInvoiceListViewItemIndex - 1;
                  if (highlightedStockOutwardInvoiceListViewItemIndex < 0) {
                    highlightedStockOutwardInvoiceListViewItemIndex =
                        stockOutwardInvoiceList.length - 1;
                  }
                  setState(() {
                    scrollToStockOutwardInvoiceListItem(highlightedStockOutwardInvoiceListViewItemIndex);
                  });
                }
              }
              else {
                if (stockOutwardInvoiceList.length > 0) {
                  FocusScope.of(context).requestFocus(
                      stockOutwardInvoiceListFocusNode);
                  highlightedStockOutwardInvoiceListViewItemIndex = 0;

                  setState(() {
                    scrollToStockOutwardInvoiceListItem(highlightedStockOutwardInvoiceListViewItemIndex);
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
              if(stockOutwardInvoiceListFocusNode.hasFocus)
              {
                print(
                    'FocusScope:stockOutwardInvoiceListFocusNode.hasFocus:' +
                        stockOutwardInvoiceListFocusNode.hasFocus.toString());
                if(highlightedStockOutwardInvoiceListViewItemIndex > 0 )
                {
                  highlightedStockOutwardInvoiceListViewItemIndex = 0;
                  setState(() {
                    scrollToStockOutwardInvoiceListItem(highlightedStockOutwardInvoiceListViewItemIndex);
                  });
                }
              }
              return KeyEventResult.handled;
            }
            if (event.isKeyPressed(LogicalKeyboardKey.enter) ||
                event.isKeyPressed(LogicalKeyboardKey.numpadEnter)) {
              if(stockOutwardInvoiceListFocusNode.hasFocus)
              {
                print('Stock Outward Invoice List Index:' + highlightedStockOutwardInvoiceListViewItemIndex.toString());
                // print(stockOutwardInvoiceList[highlightedStockOutwardInvoiceListViewItemIndex]);
                dynamic selectedStockOutwardInvoice = stockOutwardInvoiceList[highlightedStockOutwardInvoiceListViewItemIndex];
                print(selectedStockOutwardInvoice);
                print(selectedStockOutwardInvoice['billedProducts']);
                billedProductList = selectedStockOutwardInvoice['billedProducts'];
                Navigator.of(context).push<dynamic>(MaterialPageRoute<dynamic>(
                    builder:(BuildContext context){
                      return ShowBilledProducts();
                    }
                ));
              }
              print('FocusScope -> Focus ->Enter:Handled');

              return KeyEventResult.handled;
            }
            return KeyEventResult.ignored;
          },
          child: Scaffold(
            appBar:appBar,
            body:
            Column(children: [
              // RawKeyboardListener(
              //   onKey:(key){
              //   },
              //   focusNode: stockOutwardInvoiceDateFocusNode,
              //   child:SizedBox(
              //     width: MediaQuery.of(context).size.width,
              //     height: appBar.preferredSize.height * 1,
              //     child: FittedBox(
              //       fit: BoxFit.contain,
              //       child: TextButton(
              //         child:Text(stockOutwardInvoiceStartDateLongFormat.toUpperCase(),
              //           style: const TextStyle(
              //           fontFamily: 'Montserrat',
              //           color: Colors.red,
              //           fontWeight: FontWeight.bold,
              //           fontSize: 48.0,
              //           backgroundColor: Colors.white,
              //         ),),
              //         onPressed:(){
              //             print('stockOutwardInvoiceStartDateLongFormat Pressed');
              //             Navigator.of(context).push<dynamic>(MaterialPageRoute(builder: (BuildContext context){
              //               return RequestDate();
              //             })).then((value){
              //               print('ShowStockOutwardInvoices:F8:RequestDate:Selected Date:'+ value);
              //               stockOutwardInvoiceStartDateShortFormat = value;
              //               stockOutwardInvoiceStartDateLongFormat = value.toString().substring(6,8) + '/' +  value.toString().substring(4,6) + '/' + value.toString().substring(0,4);
              //               getStockOutwardInvoicesForDate();
              //             });
              //         },
              //         // style: ButtonStyle(
              //         //     backgroundColor:(stockOutwardInvoiceDateFocusNode.hasFocus?MaterialStateProperty.all(Colors.blue):MaterialStateProperty.all(Colors.grey))
              //         // ),
              //       ),
              //   ),
              // ),
              // ),
              // SizedBox(
              //   width: MediaQuery.of(context).size.width,
              //   height: appBar.preferredSize.height * 1,
              //   child: FittedBox(
              //     fit: BoxFit.contain,
              //     child: Text(
              //       stockOutwardInvoiceCount.toString() + '@' + '\u20B9' + stockOutwardValue.toStringAsFixed(2)  + '/-',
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
                  height: MediaQuery.of(context).size.height - (appBar.preferredSize.height * 1),
                  child: RawKeyboardListener(
                    focusNode: stockOutwardInvoiceListFocusNode,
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
                          stockOutwardInvoiceListItemScrollController,
                          itemPositionsListener:
                          stockOutwardInvoiceListItemPositionsListener,
                          scrollOffsetController:
                          stockOutwardInvoiceListItemScrollOffsetController,
                          reverse: false,
                          initialScrollIndex: 0,
                          scrollDirection: Axis.vertical,
                          itemCount: customerInvoiceList.length,
                          itemBuilder: (BuildContext context, int index) {
                            return InkWell(
                                focusColor: Colors.blue,
                                hoverColor: Colors.blue,
                                onDoubleTap: (){
                                  print('StockOutwardInvoiceList:Double Tap on Index:' + index.toString());
                                  print(customerInvoiceList[index]['billedProducts']);
                                  highlightedStockOutwardInvoiceListViewItemIndex = index;
                                  // selectedStockOutwardInvoice = customerInvoiceList[highlightedStockOutwardInvoiceListViewItemIndex];
                                  // print(selectedStockOutwardInvoice);
                                  Navigator.of(context).push<dynamic>(MaterialPageRoute<dynamic>(
                                      builder:(BuildContext context){
                                        return ShowBilledProducts();
                                      }
                                  ));
                                },
                                onTap: () {
                                  print('StockOutwardInvoiceList:Clicked item $index');
                                  highlightedStockOutwardInvoiceListViewItemIndex = index;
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
                                      color: (stockOutwardInvoiceListFocusNode.hasFocus &&
                                          highlightedStockOutwardInvoiceListViewItemIndex ==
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
                                                                  (stockOutwardInvoiceListFocusNode.hasFocus &&
                                                                      highlightedStockOutwardInvoiceListViewItemIndex ==
                                                                          index)
                                                                      ? Colors.green
                                                                      : Colors.grey),
                                                              child: Center(
                                                                child: FittedBox(
                                                                  fit: BoxFit
                                                                      .contain,
                                                                  child: Text(
                                                                    "${customerInvoiceList[index]['invoiceDate']}",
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
                                                                  (stockOutwardInvoiceListFocusNode.hasFocus &&
                                                                      highlightedStockOutwardInvoiceListViewItemIndex ==
                                                                          index)
                                                                      ? Colors.green
                                                                      : Colors.grey),
                                                              child: Center(
                                                                child: FittedBox(
                                                                  fit: BoxFit
                                                                      .contain,
                                                                  child: Text(
                                                                    "${customerInvoiceList[index]['invoiceTime']}",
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
                                                                  (stockOutwardInvoiceListFocusNode.hasFocus &&
                                                                      highlightedStockOutwardInvoiceListViewItemIndex ==
                                                                          index)
                                                                      ? Colors.green
                                                                      : Colors.grey),
                                                              child: Center(
                                                                child: FittedBox(
                                                                  fit: BoxFit
                                                                      .contain,
                                                                  child: Text(
                                                                    "${customerInvoiceList[index]['stockOutwardValue'].toStringAsFixed(2)}",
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
                                                                  (stockOutwardInvoiceListFocusNode.hasFocus &&
                                                                      highlightedStockOutwardInvoiceListViewItemIndex ==
                                                                          index)
                                                                      ? Colors.green
                                                                      : Colors.grey),
                                                              child: Center(
                                                                child: FittedBox(
                                                                  fit: BoxFit
                                                                      .contain,
                                                                  child: Text(
                                                                    "${customerInvoiceList[index]['productCount']}",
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
                                                                  (stockOutwardInvoiceListFocusNode.hasFocus &&
                                                                      highlightedStockOutwardInvoiceListViewItemIndex ==
                                                                          index)
                                                                      ? Colors.green
                                                                      : Colors.grey),
                                                              child: Center(
                                                                child: FittedBox(
                                                                  fit: BoxFit
                                                                      .contain,
                                                                  child: Text(
                                                                    "${customerInvoiceList[index]['productBilledQty'].toStringAsFixed(2)}",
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
                                                                  (stockOutwardInvoiceListFocusNode.hasFocus &&
                                                                      highlightedStockOutwardInvoiceListViewItemIndex ==
                                                                          index)
                                                                      ? Colors.green
                                                                      : Colors.grey),
                                                              child: Center(
                                                                child: FittedBox(
                                                                  fit: BoxFit
                                                                      .contain,
                                                                  child: Text(
                                                                    "${customerInvoiceList[index]['paymentMode']}",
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
                                                                  (stockOutwardInvoiceListFocusNode.hasFocus &&
                                                                      highlightedStockOutwardInvoiceListViewItemIndex ==
                                                                          index)
                                                                      ? Colors.green
                                                                      : Colors.grey),
                                                              child: Center(
                                                                child: FittedBox(
                                                                  fit: BoxFit
                                                                      .contain,
                                                                  child: Text(
                                                                    "${customerInvoiceList[index]['invoiceId'].substring(0,6)}",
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