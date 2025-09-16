import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:ansimart/request-customer-details.dart';
import 'package:ansimart/show-billed-products.dart';
import 'package:ansimart/stock-outward-dashboard.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';
import 'package:firebase_database/firebase_database.dart';

import 'package:ansimart/point-of-sale.dart';

class ShowCustomerDetails extends StatefulWidget {
  final String title = "KIRANAWALA";

  const ShowCustomerDetails({super.key});

  @override
  _ShowCustomerDetailsState createState() => _ShowCustomerDetailsState();
}

class _ShowCustomerDetailsState extends State<ShowCustomerDetails> {
  _ShowCustomerDetailsState() : super();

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
    newCustomerButtonEnabled = false;

    filteredCustomerList = [];

    DatabaseReference ref = FirebaseDatabase.instance
        .ref('customerDetails/');

    // Get the Stream
    Stream<DatabaseEvent> stream = ref.onValue;

    // Subscribe to the stream!
    stream.listen((DatabaseEvent databaseEvent) {
      // print(
      //     'ShowCustomerDetails:Event Type: ${databaseEvent.type}'); // DatabaseEventType.value;
      // print(
      //     'getStockOutwardProductsForDate:Snapshot: ${databaseEvent.snapshot}'); // DataSnapshot
      // print(databaseEvent);
      if (databaseEvent != null && databaseEvent.snapshot.value != null) {
        // productSnapshotMap = databaseEvent.snapshot.value as Map;
        // print(databaseEvent.snapshot.value);
        Map<dynamic, dynamic> customerDetailsMap =
            databaseEvent.snapshot.value as Map;
        // print(customerDetailsMap);
        customerDetailsMap.forEach((key, value) {
          customerList.add(value);
        });
        // print(customerList);
        customerList.forEach((element) {
          filteredCustomerList.add(element);
        });
        // filteredCustomerList = customerList;
        // print(filteredCustomerList);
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
    billedProductListItemKeys = List.generate(
        productListFromSelectedInvoice.length, (index) => GlobalKey());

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
                      Navigator.of(context).pop(null);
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
                onDoubleTap: () {
                  print('Double Tap Captured In Customer List');
                  print('Selected Customer Details(See Below)');
                  print('Customer Name:' + filteredCustomerList[index]['customerName']);
                  print('Customer Mobile Number:' + filteredCustomerList[index]['customerMobileNumber']);
                  print('Customer Address:' + filteredCustomerList[index]['customerAddress']);

                  print('Selected Customer Details As dynamic Object (See Below');
                  selectedCustomerDetails = filteredCustomerList[index];
                  print(selectedCustomerDetails);
                  print('Credit Customer Number:' + selectedCustomerDetails['customerMobileNumber']);
                  creditCustomerDetailsAvailable = true;
                  print(selectedStockOutwardInvoice);
                  dynamic invoiceDetails = selectedStockOutwardInvoice;
                  invoiceDetails['paymentStatus'] = 'PENDING';
                  invoiceDetails['paymentMode'] = 'CREDIT';
                  invoiceDetails['customerId'] = selectedCustomerDetails['customerMobileNumber'];
                  print('UPDATED INVOICE DETAILS:');
                  print(invoiceDetails);
                  print('Saving Bill to Firebase');

                  print('Calling showBilledProducts:saveInvoiceDetailsToStockOutwardInvoices()');
                  saveInvoiceDetailsToStockOutwardInvoices(invoiceDetails);

                  print('Calling showBilledProducts:saveInvoiceDetailsToStockOutwardInvoiceByDateAsYYYYMMDD()');
                  saveInvoiceDetailsToStockOutwardInvoiceByDateAsYYYYMMDD(invoiceDetails);

                  print('Calling showBilledProducts:saveInvoiceDetailsToStockOutwardInvoicesByCustomer()');
                  saveInvoiceDetailsToStockOutwardInvoicesByCustomer(invoiceDetails);

                  print('Calling ShowBilledProducts:saveInvoiceDetailsTostockOutwardCreditInvoicesByDateAsYYYYMMDD(invoiceDetails)');
                  saveInvoiceDetailsTostockOutwardCreditInvoicesByDateAsYYYYMMDD(invoiceDetails);

                  selectedStockOutwardInvoice = {};
                  creditCustomerDetailsAvailable = false;
                  customerMobileNumber = '1234567890';
                  Navigator.of(context).pop(null);
                  Navigator.of(context).push<dynamic>(MaterialPageRoute(builder:(BuildContext context){
                    return StockOutwardDashboard();
                  }));
                  //
                  // Navigator.of(context).push<dynamic>(MaterialPageRoute(builder: (BuildContext context){
                  //   return StockOutwardDashboard();
                  // }));
                },
                onTap: () {
                  // print('StockOutwardInvoiceList:Clicked item $index');
                  // highlightedStockOutwardInvoiceListViewItemIndex = index;
                  // setState(() {
                  // });
                },
                child: SizedBox(
                  height: 120,
                  child: Container(
                    margin: const EdgeInsets.all(2.0),
                    decoration: BoxDecoration(
                        shape: BoxShape.rectangle,
                        borderRadius: const BorderRadius.all(
                            Radius.circular(5.0)),
                        border: Border.all(color: Colors.black),
                        color: (customerListFocusNode.hasFocus &&
                                highlightedCustomerListViewItemIndex == index)
                            ? Colors.green
                            : Colors.blue),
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
