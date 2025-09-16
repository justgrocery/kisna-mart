import 'package:ansimart/admin-home-page.dart';
import 'package:ansimart/point-of-sale-android-ver1.dart';
import 'package:ansimart/show-payment-images.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:ansimart/add-payment.dart';
import 'package:ansimart/inventory-manager.dart';
import 'package:ansimart/point-of-sale-2.dart';
import 'package:ansimart/retrieve-and-show-stock-inward-for-date-standalone2.dart';
import 'package:ansimart/select-supplier-and-show-stock-inwards.dart';
import 'package:ansimart/show-daily-payments-request-end-date.dart';
import 'package:ansimart/show-daily-payments-request-start-date.dart';
import 'package:ansimart/show-stock-inward-invoices.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';
import 'add-grn-step-1.dart';
import 'main.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:intl/intl.dart';
import 'dart:io' show File, Platform;

class ShowDailyPayments extends StatefulWidget {
  final String title = "KIRANAWALA";

  const ShowDailyPayments({super.key});

  @override
  _ShowDailyPaymentsState createState() =>
      _ShowDailyPaymentsState();
}

class _ShowDailyPaymentsState extends State<ShowDailyPayments> {
  _ShowDailyPaymentsState() : super();

  double totalPaymentForSelectedDate = 0.0;
  int paymentCountForSelectedDate = 0;

  final GlobalKey<ScaffoldState> _key = GlobalKey();
  List<GlobalKey> paymentListItemKeys = [];

  late AppBar appBar;
  Color paymentListViewItemHighlightedColor = Colors.green;
  int highlightedPaymentListViewItemIndex = 0;

  // String selectedPaymentDate = DateFormat('dd-MMM-yyyy').format(DateTime.now()).toString().toUpperCase();
  // String dailyPaymentsStartDate = DateFormat('dd-MMM-yyyy').format(DateTime.now()).toString().toUpperCase();

  TextEditingController dailyPaymentsStartDateTextEditingController = TextEditingController();


  final ItemScrollController paymentListItemScrollController =
  ItemScrollController();
  final ScrollOffsetController paymentListItemScrollOffsetController =
  ScrollOffsetController();
  final ItemPositionsListener paymentListItemPositionsListener =
  ItemPositionsListener.create();

  FocusNode paymentListFocusNode = FocusNode();


  late DateTime dailyPaymentsSelectedStartDate = DateTime.now();
  late DateTime dailyPaymentsSelectedEndDate = DateTime.now();
  late String dailyPaymentsSelectedStartDateAsDDMMMYYYY;
  late String dailyPaymentsSelectedEndDateAsDDMMMYYYY;

  void retrievePaymentsForDate() {
    paymentList = [];
    totalPaymentForSelectedDate = 0.0;
    paymentCountForSelectedDate = 0;

    setState(() {

    });

    FirebaseDatabase.instance
        .ref()
        .child('stores')
        .child('KIRANAWALA_STORE_11')
        .child('dailyPayments')
        .orderByChild('paymentDate')
        .equalTo(dailyPaymentsSelectedStartDateAsDDMMMYYYY)
        .once()
        .then((databaseEvent) {
      if (databaseEvent.snapshot.value != null) {

        print(databaseEvent.snapshot.value);
        Map<dynamic, dynamic> dailyPaymentsMap =
        databaseEvent.snapshot.value as Map;
        print(dailyPaymentsMap.values.length);
        dailyPaymentsMap.forEach((key, value) {
          print(value);
          paymentList.add(value);
          totalPaymentForSelectedDate = totalPaymentForSelectedDate + value['amountPaid'];
        });

        print(paymentList);
        print(paymentList.length);
        paymentCountForSelectedDate  = paymentList.length;
        if (paymentList.length > 0) {
          highlightedPaymentListViewItemIndex = 0;
        }
        setState(() {});
      } else {
        print('No Stock Outward for Selected Period:');
      }
    });
  }

  @override
  void initState() {
    WidgetsFlutterBinding.ensureInitialized();
    super.initState();


    dailyPaymentsSelectedStartDate = DateTime.now();
    dailyPaymentsSelectedEndDate = DateTime.now();

    dailyPaymentsSelectedStartDateAsDDMMMYYYY =
        DateFormat('dd-MMM-yyyy').format(dailyPaymentsSelectedStartDate)
            .toString()
            .toUpperCase();
    dailyPaymentsSelectedEndDateAsDDMMMYYYY =
        DateFormat('dd-MMM-yyyy').format(dailyPaymentsSelectedEndDate)
            .toString()
            .toUpperCase();

    retrievePaymentsForDate();

    WidgetsBinding.instance?.addPostFrameCallback((_) {
      // do something
      print("Build Completed");
      FocusScope.of(context).requestFocus(paymentListFocusNode);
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

  Future scrollToPaymentListItem(int index) async {
    paymentListItemScrollController.scrollTo(
        index: index, duration: Duration(seconds: 1));
    // productBarcodeInputFocusNode.requestFocus();
  }

  @override
  Widget build(BuildContext context) {
    final GlobalKey<ScaffoldState> _dailyPaymentsScaffoldStateKey = GlobalKey();
    paymentListItemKeys =
        List.generate(paymentList.length, (index) => GlobalKey());
    final dailyPaymentsStartDateTextFieldKey = GlobalKey();
    final dailyPaymentsEndDateTextFieldKey = GlobalKey();

    // _scrollablePositionedListFocusNode.requestFocus();

    appBar = AppBar(
        automaticallyImplyLeading: false,
        centerTitle: true,
        leading: IconButton(
          icon:Icon(Icons.home),
          onPressed:(){
            Navigator.pop(context);
            Navigator.of(context).push<dynamic>(
              MaterialPageRoute<dynamic>(
                builder: (BuildContext context){
                  return AdminHomePage();
                }
              )
            );
          }
        ),
        title: Text('DAILY PAYMENTS'),
    );
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
    // if (paymentList.length > 0)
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
              print('Putting Cart on Hold.');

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

              // if (stockOutwardListFocusNode.hasFocus) {
              //   print(
              //       'FocusScope:_scrollablePositionedListFocusNode.hasFocus:' +
              //           stockOutwardListFocusNode.hasFocus.toString());
              //   if (stockOutwardSearchTextResultList.length > 0) {
              //     highlightedStockOutwardListViewItemIndex =
              //         highlightedStockOutwardListViewItemIndex + 1;
              //     if (highlightedStockOutwardListViewItemIndex ==
              //         stockOutwardSearchTextResultList.length) {
              //       highlightedStockOutwardListViewItemIndex = 0;
              //     }
              //     // cartProductsListViewFocusNode.requestFocus();
              //     setState(() {
              //       scrollToStockOutwardListItem(
              //           highlightedStockOutwardListViewItemIndex);
              //     });
              //   }
              // } else {
              //   // _scrollablePositionedListFocusNode.requestFocus();
              //   if (stockOutwardSearchTextResultList.length > 0) {
              //     FocusScope.of(context)
              //         .requestFocus(stockOutwardListFocusNode);
              //
              //     setState(() {
              //       highlightedStockOutwardListViewItemIndex = 0;
              //       scrollToStockOutwardListItem(
              //           highlightedStockOutwardListViewItemIndex);
              //     });
              //   }
              // }

              print('FocusScope -> Focus ->arrowDown:Handled');
              return KeyEventResult.handled;
            }
            if (event.isKeyPressed(LogicalKeyboardKey.arrowUp)) {
              print('FocusScope:Arrow Key Up Pressed.');
              // if (stockOutwardListFocusNode.hasFocus) {
              //   print(
              //       'FocusScope:_scrollablePositionedListFocusNode.hasFocus:' +
              //           stockOutwardListFocusNode.hasFocus.toString());
              //   if (stockOutwardSearchTextResultList.length > 0) {
              //     highlightedStockOutwardListViewItemIndex =
              //         highlightedStockOutwardListViewItemIndex - 1;
              //     if (highlightedStockOutwardListViewItemIndex < 0) {
              //       highlightedStockOutwardListViewItemIndex =
              //           stockOutwardList.length - 1;
              //     }
              //     setState(() {
              //       scrollToStockOutwardListItem(
              //           highlightedStockOutwardListViewItemIndex);
              //     });
              //   }
              // } else {
              //   if (stockOutwardSearchTextInputFocusNode.hasFocus) {
              //     if (stockOutwardSearchTextResultList.length > 0) {
              //       FocusScope.of(context)
              //           .requestFocus(stockOutwardListFocusNode);
              //
              //       highlightedStockOutwardListViewItemIndex =
              //           stockOutwardSearchTextResultList.length - 1;
              //       setState(() {
              //         scrollToStockOutwardListItem(
              //             highlightedStockOutwardListViewItemIndex);
              //       });
              //     }
              //   }
              // }
              print('FocusScope -> Focus ->arrowUp:Handled');
              return KeyEventResult.handled;
            }
            if (event.isKeyPressed(LogicalKeyboardKey.tab)) {
              print('FocusScope -> Focus ->Tab:Handled');
              return KeyEventResult.handled;
            }
            if (event.isKeyPressed(LogicalKeyboardKey.escape)) {
              print('FocusScope -> Focus ->Escape:Handled');
              // if (stockOutwardListFocusNode.hasFocus) {
              //   scrollToStockOutwardListItem(0);
              //   FocusScope.of(context)
              //       .requestFocus(stockOutwardSearchTextInputFocusNode);
              // }
              // if (stockOutwardSearchTextInputFocusNode.hasFocus) {
              //   if (stockOutwardSearchTextEditingController
              //       .value.text.isEmpty) {
              //     Navigator.of(context).pop();
              //   } else {
              //     stockOutwardSearchTextInput = '';
              //     stockOutwardSearchTextEditingController.clear();
              //     FocusScope.of(context)
              //         .requestFocus(stockOutwardSearchTextInputFocusNode);
              //   }
              // }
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
            key:_dailyPaymentsScaffoldStateKey,
            appBar: appBar,
            body:
            SingleChildScrollView(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(
                        height: appBar.preferredSize.height,
                        child:         Row(
                          children: [
                            Expanded(
                              flex:6,
                              child: ElevatedButton(
                                child: Text(
                                    dailyPaymentsSelectedStartDateAsDDMMMYYYY.toUpperCase()),
                                onPressed: () {
                                  print('Opening Calender for Payment Start Date Selection.');
                                  Navigator.of(context).push<dynamic>(
                                      MaterialPageRoute(builder: (BuildContext context) {
                                        return ShowDailyPaymentsRequestStartDate();
                                      }
                                      )
                                  ).then((value) {
                                    print('Selected Start Date:' + value.toString());
                                    dailyPaymentsSelectedStartDateAsDDMMMYYYY =
                                        value.toString().toUpperCase();
                                    setState(() {
                                      retrievePaymentsForDate();
                                    });
                                  });
                                },
                              ),
                            ),
                            // Expanded(
                            //   flex:6,
                            //   child: ElevatedButton(
                            //     child: Text(
                            //         dailyPaymentsSelectedEndDateAsDDMMMYYYY.toUpperCase()),
                            //     onPressed: () {
                            //       print('Opening Calender for Payments End Date Selection.');
                            //       if (Platform.isAndroid) {
                            //         Navigator.of(context).push<dynamic>(
                            //             MaterialPageRoute(builder: (BuildContext context) {
                            //               return ShowDailyPaymentsRequestEndDate();
                            //             }
                            //             )
                            //         ).then((value) {
                            //           print('Selected End Date:' + value.toString());
                            //           dailyPaymentsSelectedEndDateAsDDMMMYYYY =
                            //               value.toString().toUpperCase();
                            //           setState(() {
                            //             // retrievePaymentsForDate();
                            //           });
                            //         });
                            //       }
                            //     },
                            //   ),
                            // ),
                          ],
                        )
                    ),
                    SizedBox(
                      height: appBar.preferredSize.height,
                      child:
                      Padding(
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
                  child:    Row(
                      children: [
                      Expanded(
                        child:
    Padding(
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
    child:                    Center(
                          child: Text(paymentCountForSelectedDate.toString(),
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
                              24.0,
                            ),
                          ),
                        ))
                      ),
                      ),
                        Expanded(
                            child:
    Padding(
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
                  child:          Center(
                              child: Text('\u20B9' + totalPaymentForSelectedDate.toString() + '/-',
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
                                  24.0,
                                ),
                              ),
                            )
                        )))
                      ],
                      )))

                    ),
                    SizedBox(
                        height: MediaQuery
                            .of(context)
                            .size
                            .height - (appBar.preferredSize.height * 4),
                        child: RawKeyboardListener(
                            focusNode: paymentListFocusNode,
                            onKey: _onEventKey,
                            child: ScrollablePositionedList.builder(
                                itemScrollController:
                                paymentListItemScrollController,
                                itemPositionsListener:
                                paymentListItemPositionsListener,
                                scrollOffsetController:
                                paymentListItemScrollOffsetController,
                                reverse: false,
                                initialScrollIndex: 0,
                                scrollDirection: Axis.vertical,
                                itemCount: paymentList.length,
                                itemBuilder: (BuildContext context, int index) {
                                  return InkWell(
                                    focusColor: Colors.blue,
                                    hoverColor: Colors.blue,
                                    onTap: () {
                                      print('clicked item $index');
                                      highlightedPaymentListViewItemIndex =
                                          index;
                                      print(paymentList[index]);
                                      uploadedImagesForSelectedPayment  = [];
                                      uploadedImagePathListFromFirebaseStorage = [];
                                      imagePathListFromFirebaseStorage = [];
                                      if(paymentList[index]['uploadedImages'] != null)
                                        {
                                          print(paymentList[index]['uploadedImages'].length.toString());
                                          // imagePathListFromFirebaseStorage = paymentList[index]['uploadedImages'];

                                          uploadedImagePathListFromFirebaseStorage = paymentList[index]['uploadedImages'];
                                          uploadedImagePathListFromFirebaseStorage.forEach((dynamic image){
                                            imagePathListFromFirebaseStorage.add(image.toString());
                                          });
                                        }
                                      else
                                        {
                                          print('No Payment Related Images Uploaded');
                                        }

                                      paymentReceiver = paymentList[index]['receiverName'];
                                      amountPaid = double.parse(paymentList[index]['amountPaid'].toString());
                                      paymentMode = paymentList[index]['paymentMode'];
                                      paymentDate = paymentList[index]['paymentDate'];
                                      paymentIdForUpdation = paymentList[index]['paymentId'];

                                      Navigator.of(context).push<dynamic>(
                                          MaterialPageRoute(
                                              builder:(BuildContext context){
                                                return ShowPaymentImages();
                                              }
                                          )
                                      );
                                    },
                                    child: Container(
                                      height: appBar.preferredSize.height * 2,
                                      key: paymentListItemKeys[index],
                                      margin: const EdgeInsets.all(2.0),
                                      decoration: BoxDecoration(
                                        // color: (highlightedListViewItemIndex == index)
                                        //     ? listViewItemHighlightedColor
                                        //     : Colors.grey,
                                          color: (paymentListFocusNode
                                              .hasFocus &&
                                              highlightedPaymentListViewItemIndex ==
                                                  index)
                                              ? Colors.blue
                                              : Colors.grey,
                                          borderRadius: const BorderRadius.all(
                                              Radius.circular(5.0)),
                                          border: Border.all(
                                              color: Colors.blueGrey)),
                                      child: Column(
                                        children: [
                                          Expanded(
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
                                                child: Center(
                                                  child: Text(
                                                    paymentList[index]['receiverName'],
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
                                                      12.0,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                          Expanded(
                                            child: Row(
                                              children: [
                                                Expanded(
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
                                                          Colors.white
                                                      ),
                                                      child: Center(
                                                        child: Text(
                                                          "\u20B9${paymentList[index]['amountPaid']}/-",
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
                                                            12.0,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                                Expanded(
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
                                                        child: Center(
                                                          child: Text(
                                                            paymentList[index]['paymentMode'],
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
                                                              12.0,
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    )
                                                )
                                              ],
                                            ),
                                          )
                                        ],
                                      ),
                                    ),
                                  );
                                }
                            )
                        ))
                  ]
              ),
            ),
          ),
        ),
        // ListView.builder(
        //     itemCount: cartProducts.length,
        //     itemBuilder: (BuildContext context, int index)
      );
    // else
    //   return Scaffold(
    //     appBar: appBar,
    //     body: SingleChildScrollView(
    //       child: Column(
    //           crossAxisAlignment: CrossAxisAlignment.center,
    //           mainAxisAlignment: MainAxisAlignment.center,
    //           children:
    //           [
    //             Text('NO PAYMENTS MADE')
    //           ]
    //       ),
    //     ),
    //   );
  }
}
