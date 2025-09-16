import 'package:ansimart/show-payment-images.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:ansimart/main.dart';
import 'package:ansimart/request-date-as-datetime.dart';
// import 'package:date_picker_plus/date_picker_plus.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';

import 'admin-home-page.dart';
import 'inventory-manager.dart';

bool stockInwardSearchByNameEnabled = false;
List<dynamic> stockInwardForDate = [];
Map<String, dynamic> stockInwardForDateMap = {};

List<dynamic> stockInwardFilteredResults = [];
int stockInwardFilteredProductCount = 0;
double stockInwardFilteredProductItemQty = 0;
int stockInwardForDateProductCount = 0;
double stockInwardForDateProductItemQty = 0;
double stockInwardForDateMRPValue = 0;
double stockInwardForDateInwardValue = 0;
double stockInwardFilteredProductMRPValue = 0;
double stockInwardFilteredProductInwardValue = 0;
String stockInwardDate = '';

Map<String, dynamic> stockInwardAggregatesBySupplier = Map();
Map<String, dynamic> stockInwardAggregatesForSupplierByDate = Map();

Map<String, List<dynamic>> stockInwardForDateBySupplier = Map();
Map<String, List<dynamic>> stockInwardForSupplierByDate = Map();
List<dynamic> supplierStockInwardAggregates = [];
bool showSupplierInvoicedProductsEnabled = false;
bool showInvoicedProductsEnabled = false;
bool showSupplierAggregatesEnabled = false;
List<dynamic> selectedSupplierInvoicedProducts = [];

final FocusNode scrollablePositionedListFocusNode = FocusNode();
final ItemScrollController inwardItemsScrollController = ItemScrollController();
final ScrollOffsetController inwardItemsScrollOffsetController =
    ScrollOffsetController();
final ItemPositionsListener inwardItemsPositionsListener =
    ItemPositionsListener.create();
int highlightedStockInwardListViewItemIndex = 0;

double selectedSupplierInvoicedProductsMRPValue = 0;
int selectedSupplierInvoicedProductCount = 0;
double selectedSupplierInvoicedProductsItemCount = 0;
double selectedSupplierInvoicedProductsInwardValue = 0;

class PaymentsForSupplier extends StatefulWidget {
  const PaymentsForSupplier({super.key});

  @override
  _PaymentsForSupplierState createState() => _PaymentsForSupplierState();
}

class _PaymentsForSupplierState extends State<PaymentsForSupplier> {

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

  void retrievePaymentsForDate() {
    paymentList = [];
    totalPaymentForSelectedSupplier = 0.0;
    paymentCountForSelectedSupplier = 0;

    setState(() {

    });

    FirebaseDatabase.instance
        .ref()
        .child('stores')
        .child('KIRANAWALA_STORE_11')
        .child('dailyPayments')
        .orderByChild('receiverName')
        .equalTo(selectedSupplierToShowPayments)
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
          totalPaymentForSelectedSupplier = totalPaymentForSelectedSupplier + value['amountPaid'];
        });

        // String dateString = value.toString().substring(0,4) + '-' + value.toString().substring(4,6) + '-' + value.toString().substring(6,8) + ' ' + '00:00:00';


        paymentList.forEach((dynamic payment){
          print(payment['paymentId'].toString().substring(5,9) + '-' +
                monthStringToNum[payment['paymentId'].toString().substring(2,5)]! + '-' +
                payment['paymentId'].toString().toString().substring(0,2) + ' ' +
                ' ' +
                payment['paymentId'].toString().toString().substring(10,12) + ':' +
                payment['paymentId'].toString().toString().substring(12,14) + ':' +
                payment['paymentId'].toString().toString().substring(14,16)
                );

          // String dateString = payment[paymentId].toString().substring(5,9) + '-' + payment[paymentId].toString().substring(5,9) + '-' + payment[paymentId].toString().toString().substring(3,5) + ' ' + '00:00:00';
          // stockOutwardInvoicesBetweenDatesEndDateAsDateTime = DateTime.parse(dateString);

        });

        print(paymentList);
        print(paymentList.length);
        paymentCountForSelectedSupplier  = paymentList.length;

        paymentList.forEach((_paymentDate){
          print(
              _paymentDate['paymentDate'].toString().substring(7,11) +
                  monthStringToNum[_paymentDate['paymentDate'].toString().substring(3,6)]! +
                  _paymentDate['paymentDate'].toString().toString().substring(0,2));
        });

        paymentList.sort((dynamic a, dynamic b) {
          return
            (b['paymentDate'].toString().substring(8,11) +
              monthStringToNum[b['paymentDate'].toString().substring(3,6)]! +
              b['paymentDate'].toString().toString().substring(0,2))
          .compareTo(a['paymentDate'].toString().substring(8,11) +
                monthStringToNum[a['paymentDate'].toString().substring(3,6)]! +
                a['paymentDate'].toString().toString().substring(0,2)
                // +
                // a['paymentId'].toString().toString().substring(10,12) + ':' +
                // a['paymentId'].toString().toString().substring(12,14) + ':' +
                // a['paymentId'].toString().toString().substring(14,16)
            );
        });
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
    // TODO: implement initState
    super.initState();
    print('Selected Supplier : ' + selectedSupplierToShowPayments);
    retrievePaymentsForDate();
  }

  Future<void> onEventKey(RawKeyEvent event) async {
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
                                  selectedSupplierToShowPayments.toUpperCase()),
                              onPressed: () {
                                // print('Opening Calender for Payment Start Date Selection.');
                                // Navigator.of(context).push<dynamic>(
                                //     MaterialPageRoute(builder: (BuildContext context) {
                                //       return ShowDailyPaymentsRequestStartDate();
                                //     }
                                //     )
                                // ).then((value) {
                                //   print('Selected Start Date:' + value.toString());
                                //   dailyPaymentsSelectedStartDateAsDDMMMYYYY =
                                //       value.toString().toUpperCase();
                                //   setState(() {
                                //     retrievePaymentsForDate();
                                //   });
                                // });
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
                                              child: Text(paymentCountForSelectedSupplier.toString(),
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
                                                child: Text('\u20B9' + totalPaymentForSelectedSupplier.toString() + '/-',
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
                                    height: appBar.preferredSize.height * 1,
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
                                        // Expanded(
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
                                        //           Colors.white),
                                        //       child: Center(
                                        //         child: Text(
                                        //           paymentList[index]['paymentDate'],
                                        //           style:
                                        //           const TextStyle(
                                        //             fontFamily:
                                        //             'Montserrat',
                                        //             color: Colors
                                        //                 .black,
                                        //             fontWeight:
                                        //             FontWeight
                                        //                 .bold,
                                        //             fontSize:
                                        //             12.0,
                                        //           ),
                                        //         ),
                                        //       ),
                                        //     ),
                                        //   ),
                                        // ),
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
                                                          paymentList[index]['paymentDate'],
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
