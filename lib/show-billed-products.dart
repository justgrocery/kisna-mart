import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:ansimart/request-number.dart';
import 'package:ansimart/show-customers-old.dart';
import 'package:ansimart/stock-outward-dashboard.dart';
import 'package:ansimart/update-stock-outward-invoice.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';
import 'point-of-sale.dart';

class ShowBilledProducts extends StatefulWidget {
  final String title = "KIRANAWALA";

  const ShowBilledProducts({super.key});

  @override
  _ShowBilledProductsState createState() => _ShowBilledProductsState();
}

class _ShowBilledProductsState extends State<ShowBilledProducts> {
  _ShowBilledProductsState() : super();

  final GlobalKey<ScaffoldState> _key = GlobalKey();
  List<GlobalKey> billedProductListItemKeys = [];

  late AppBar appBar;
  Color highlightedBilledProductListViewItemColor = Colors.green;
  int highlightedListViewItemIndex = 0;
  int highlightedBilledProductListViewItemIndex = 0;

  final ItemScrollController billedProductListViewItemScrollController =
      ItemScrollController();
  final ScrollOffsetController billedProductListViewItemScrollOffsetController =
      ScrollOffsetController();
  final ItemPositionsListener billedProductListViewItemPositionsListener =
      ItemPositionsListener.create();

  FocusNode billedProductListFocusNode = FocusNode();

  @override
  void initState() {
    WidgetsFlutterBinding.ensureInitialized();
    super.initState();
    print('Show Billed Products:initState()');
    print('Show Billed Products:productListFromSelectedInvoice:');
    // print('ShowBilledProducts:billedProductList:');
    print(selectedStockOutwardInvoice);
    productListFromSelectedInvoice =
        selectedStockOutwardInvoice['billedProducts'];
    // print(productListFromSelectedInvoice);
    print(selectedStockOutwardInvoice['invoiceId']);

    WidgetsBinding.instance?.addPostFrameCallback((_) {
      // do something
      print("Build Completed");
      FocusScope.of(context).requestFocus(billedProductListFocusNode);
    });
  }

  @override
  void dispose() {
    super.dispose();
  }

  Future scrollToBilledProductListItem(int index) async {
    billedProductListViewItemScrollController.scrollTo(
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
          Navigator.of(context).pop(null);
          Navigator.of(context).push<dynamic>(MaterialPageRoute(builder: (BuildContext context){
            return StockOutwardDashboard();
          }));
        },
      ),
      centerTitle: true,
      title: Container(
        margin: const EdgeInsets.all(2.0),
        decoration: BoxDecoration(
            color: Colors.black,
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
            if (billedProductListFocusNode.hasFocus) {
              print('FocusScope:_scrollablePositionedListFocusNode.hasFocus:' +
                  billedProductListFocusNode.hasFocus.toString());
              if (productListFromSelectedInvoice.length > 0) {
                highlightedBilledProductListViewItemIndex =
                    highlightedBilledProductListViewItemIndex + 1;
                if (highlightedBilledProductListViewItemIndex ==
                    productListFromSelectedInvoice.length) {
                  highlightedBilledProductListViewItemIndex = 0;
                }
                // cartProductsListViewFocusNode.requestFocus();
                setState(() {
                  scrollToBilledProductListItem(
                      highlightedBilledProductListViewItemIndex);
                });
              }
            } else {
              if (productListFromSelectedInvoice.length > 0) {
                FocusScope.of(context).requestFocus(billedProductListFocusNode);

                setState(() {
                  highlightedBilledProductListViewItemIndex = 0;
                  scrollToBilledProductListItem(
                      highlightedBilledProductListViewItemIndex);
                });
              }
            }
            print('FocusScope -> Focus ->arrowDown:Handled');
            return KeyEventResult.handled;
          }
          if (event.isKeyPressed(LogicalKeyboardKey.arrowUp)) {
            print('FocusScope:Arrow Key Up Pressed.');
            if (billedProductListFocusNode.hasFocus) {
              print('FocusScope:_scrollablePositionedListFocusNode.hasFocus:' +
                  billedProductListFocusNode.hasFocus.toString());
              if (productListFromSelectedInvoice.length > 0) {
                highlightedBilledProductListViewItemIndex =
                    highlightedBilledProductListViewItemIndex - 1;
                if (highlightedBilledProductListViewItemIndex < 0) {
                  highlightedBilledProductListViewItemIndex =
                      productListFromSelectedInvoice.length - 1;
                }
                setState(() {
                  scrollToBilledProductListItem(
                      highlightedBilledProductListViewItemIndex);
                });
              }
            } else {
              if (productListFromSelectedInvoice.length > 0) {
                // billedProductListFocusNode.unfocus();
                FocusScope.of(context).requestFocus(billedProductListFocusNode);

                highlightedBilledProductListViewItemIndex =
                    productListFromSelectedInvoice.length - 1;
                setState(() {
                  scrollToBilledProductListItem(
                      highlightedBilledProductListViewItemIndex);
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
            print('FocusScope:_scrollablePositionedListFocusNode.hasFocus:' +
                billedProductListFocusNode.hasFocus.toString());
            Navigator.of(context).pop();
            // Navigator.of(context).push<dynamic>(MaterialPageRoute(builder: (BuildContext context){
            //   return StockOutwardDashboard();
            // }));
            return KeyEventResult.handled;
          }
          if (event.isKeyPressed(LogicalKeyboardKey.enter) ||
              event.isKeyPressed(LogicalKeyboardKey.numpadEnter)) {
            print('FocusScope -> Focus ->Enter:Captured');
            // print(highlightedBilledProductListViewItemIndex);
            // print(billedProductList[highlightedBilledProductListViewItemIndex]);
            // print(billedProductList[highlightedBilledProductListViewItemIndex].productName);
            // print(billedProductList[highlightedBilledProductListViewItemIndex].productPrice);
            // print(billedProductList[highlightedBilledProductListViewItemIndex].productID);
            // Navigator.of(context).pop(barCodeSearchResults[highlightedBilledProductListViewItemIndex]);
            print('FocusScope -> Focus ->Enter:Handled');

            return KeyEventResult.handled;
          }
          return KeyEventResult.ignored;
        },
        child: Scaffold(
          body: Column(children: [
            SizedBox(
              height: appBar.preferredSize.height * 5,
              child: Column(children: [
                Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: SizedBox(
                        child: Text(
                          'NO. OF PRODUCTS:',
                          textAlign: TextAlign.left,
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
                        child: Text(
                          selectedStockOutwardInvoice['productCount']
                              .toString(),
                          textAlign: TextAlign.left,
                          style: const TextStyle(
                              color: Colors.black,
                              fontSize: 16.0,
                              fontWeight: FontWeight.bold,
                              fontFamily: "Montserrat"),
                        ),
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: SizedBox(
                        child: Text(
                          'NO. OF ITEMS:',
                          textAlign: TextAlign.left,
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
                        child: Text(
                          selectedStockOutwardInvoice['productBilledQty']
                              .toStringAsFixed(2),
                          textAlign: TextAlign.left,
                          style: const TextStyle(
                              color: Colors.black,
                              fontSize: 16.0,
                              fontWeight: FontWeight.bold,
                              fontFamily: "Montserrat"),
                        ),
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: SizedBox(
                        child: Text(
                          'TOTAL INVOICE AMOUNT:',
                          textAlign: TextAlign.left,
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
                        child: Text(
                          "\u20B9${selectedStockOutwardInvoice['stockOutwardValue'].toStringAsFixed(2)}/-",
                          // Text(selectedStockOutwardInvoice['stockOutwardValue'].toStringAsFixed(2),
                          textAlign: TextAlign.left,
                          style: const TextStyle(
                              color: Colors.black,
                              fontSize: 16.0,
                              fontWeight: FontWeight.bold,
                              fontFamily: "Montserrat"),
                        ),
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: SizedBox(
                        child: Text(
                          'INVOICE DATE:',
                          textAlign: TextAlign.left,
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
                        child: Text(
                          selectedStockOutwardInvoice['invoiceDate'].toString(),
                          textAlign: TextAlign.left,
                          style: const TextStyle(
                              color: Colors.black,
                              fontSize: 16.0,
                              fontWeight: FontWeight.bold,
                              fontFamily: "Montserrat"),
                        ),
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: SizedBox(
                        child: Text(
                          'INVOICE TIME:',
                          textAlign: TextAlign.left,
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
                        child: Text(
                          selectedStockOutwardInvoice['invoiceTime'].toString(),
                          textAlign: TextAlign.left,
                          style: const TextStyle(
                              color: Colors.black,
                              fontSize: 16.0,
                              fontWeight: FontWeight.bold,
                              fontFamily: "Montserrat"),
                        ),
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: SizedBox(
                        child: Text(
                          'PAYMENT STATUS:',
                          textAlign: TextAlign.left,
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
                        child: Text(
                          selectedStockOutwardInvoice['paymentStatus']
                              .toString(),
                          textAlign: TextAlign.left,
                          style: const TextStyle(
                              color: Colors.black,
                              fontSize: 16.0,
                              fontWeight: FontWeight.bold,
                              fontFamily: "Montserrat"),
                        ),
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: SizedBox(
                        child: Text(
                          'CUSTOMER MOBILE NUMBER(ID):',
                          textAlign: TextAlign.left,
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
                        child: Text(
                          selectedStockOutwardInvoice['customerId']
                              .toString(),
                          textAlign: TextAlign.left,
                          style: const TextStyle(
                              color: Colors.black,
                              fontSize: 16.0,
                              fontWeight: FontWeight.bold,
                              fontFamily: "Montserrat"),
                        ),
                      ),
                    ),
                  ],
                ),
                // if (selectedStockOutwardInvoice['paymentStatus'].toString() ==
                //         'PENDING' ||
                //     selectedStockOutwardInvoice['paymentMode'].toString() ==
                //         'CREDIT')
                //   Row(
                //     children: [
                //       Expanded(
                //         flex: 2,
                //         child: Padding(
                //           padding: const EdgeInsets.all(2.0),
                //           child: Container(
                //             decoration: BoxDecoration(
                //                 shape: BoxShape.rectangle,
                //                 borderRadius: BorderRadius.circular(4.0),
                //                 border: Border.all(color: Colors.black),
                //                 color: Colors.grey),
                //             child: Center(
                //               child: FittedBox(
                //                 fit: BoxFit.contain,
                //                 child: TextButton(
                //                   onPressed: () {
                //                     print('MARKING INVOICE AS CREDIT');
                //                     print('INVOICE ID:' + selectedStockOutwardInvoice['invoiceId'].toString());
                //
                //                     // print('saveStockOutwardInvoiceToFirebase:invoiceDetails:');
                //                     // print(invoiceDetails);
                //
                //                     if(creditCustomerDetailsAvailable)
                //                     {
                //                       if(selectedCustomerDetails != null && selectedCustomerDetails.isDefinedAndNotNull && selectedCustomerDetails.isNotEmpty && selectedCustomerDetails['customerMobileNumber'] != '1234567890')
                //                       {
                //                         customerMobileNumber = selectedCustomerDetails['customerMobileNumber'];
                //                         if (selectedCustomerDetails['customerMobileNumber']
                //                             .toString()
                //                             .length == 10 && isNumeric(selectedCustomerDetails['customerMobileNumber'].toString())) {
                //                           customerMobileNumber = selectedCustomerDetails['customerMobileNumber'].toString();
                //                           print('Mobile Number for this invoice:' +
                //                               customerMobileNumber);
                //                           dynamic invoiceDetails = selectedStockOutwardInvoice;
                //                           invoiceDetails['paymentStatus'] = 'PENDING';
                //                           invoiceDetails['paymentMode'] = 'CREDIT';
                //                           invoiceDetails['customerId'] = customerMobileNumber;
                //                           print('UPDATED INVOICE DETAILS:');
                //                           print(invoiceDetails);
                //                           print('Saving Bill to Firebase');
                //
                //                           print('Calling showBilledProducts:saveInvoiceDetailsToStockOutwardInvoices()');
                //                           saveInvoiceDetailsToStockOutwardInvoices(invoiceDetails);
                //
                //                           print('Calling showBilledProducts:saveInvoiceDetailsToStockOutwardInvoiceByDateAsYYYYMMDD()');
                //                           saveInvoiceDetailsToStockOutwardInvoiceByDateAsYYYYMMDD(invoiceDetails);
                //
                //                           print('Calling ShowBilledProducts:saveInvoiceDetailsTostockOutwardCreditInvoicesByDateAsYYYYMMDD(invoiceDetails)');
                //                           saveInvoiceDetailsTostockOutwardCreditInvoicesByDateAsYYYYMMDD(invoiceDetails);
                //
                //                           print('Calling ShowBilledProducts:saveInvoiceDetailsToStockOutwardInvoicesByCustomer(invoiceDetails)');
                //                           saveInvoiceDetailsToStockOutwardInvoicesByCustomer(invoiceDetails);
                //
                //                           selectedStockOutwardInvoice = {};
                //                           creditCustomerDetailsAvailable = false;
                //                           customerMobileNumber = '1234567890';
                //                           Navigator.of(context).pop(null);
                //                           Navigator.of(context).push<dynamic>(MaterialPageRoute(builder:(BuildContext context){
                //                             return StockOutwardDashboard();
                //                           }));
                //                         }
                //                       }
                //                     }
                //                     else {
                //                       print(
                //                           'Requesting Mobile Number for this Invoice.');
                //                       paymentStatus = 'PENDING';
                //                       requestNumberMessage =
                //                       '10-DIGIT MOBILE NUMBER';
                //                       Navigator.of(context).pop(null);
                //                       Navigator.of(context).push<dynamic>(
                //                           MaterialPageRoute(
                //                               builder: (BuildContext context) {
                //                                 return ShowCustomerDetails();
                //                               }));
                //
                //                       // .then((value) {
                //                       //   if (value != null) {
                //                       //     if (value
                //                       //         .toString()
                //                       //         .length == 10 &&
                //                       //         isNumeric(value.toString())) {
                //                       //       customerMobileNumber =
                //                       //           value.toString();
                //                       //       print(
                //                       //           'Mobile Number for this invoice:' +
                //                       //               customerMobileNumber);
                //                       //       customerMobileNumber =
                //                       //           value.toString();
                //                       //       dynamic invoiceDetails = selectedStockOutwardInvoice;
                //                       //       invoiceDetails['paymentStatus'] =
                //                       //       'PENDING';
                //                       //       invoiceDetails['paymentMode'] =
                //                       //       'CREDIT';
                //                       //       invoiceDetails['customerId'] =
                //                       //           customerMobileNumber;
                //                       //       print('UPDATED INVOICE DETAILS:');
                //                       //       print(invoiceDetails);
                //                       //       print('Saving Bill to Firebase');
                //                       //       FirebaseDatabase
                //                       //           .instance
                //                       //           .ref()
                //                       //           .child('stores')
                //                       //           .child('KIRANAWALA_STORE_11')
                //                       //           .child('stockOutwardInvoices')
                //                       //           .child(
                //                       //           invoiceDetails['invoiceId']
                //                       //               .toString())
                //                       //           .update(invoiceDetails)
                //                       //           .then((result) {
                //                       //         // print(
                //                       //         //     'Stock Outward Invoice saved Successfully. Invoice Id: ' +
                //                       //         //         invoiceId);
                //                       //       });
                //                       //
                //                       //       FirebaseDatabase
                //                       //           .instance
                //                       //           .ref()
                //                       //           .child('stores')
                //                       //           .child('KIRANAWALA_STORE_11')
                //                       //           .child(
                //                       //           'stockOutwardInvoicesByDateAsYYYYMMDD')
                //                       //           .child(
                //                       //           invoiceDetails['invoiceDate'])
                //                       //           .child(
                //                       //           invoiceDetails['invoiceId']
                //                       //               .toString())
                //                       //           .update(invoiceDetails)
                //                       //           .then((result) {
                //                       //         print(
                //                       //             'Stock Outward Invoice removed Successfully. Invoice Id: ' +
                //                       //                 invoiceDetails['invoiceId']
                //                       //                     .toString());
                //                       //         creditCustomerDetailsAvailable = false;
                //                       //         selectedCustomerDetails = {};
                //                       //         selectedStockOutwardInvoice = {};
                //                       //
                //                       //         // FirebaseDatabase
                //                       //         //     .instance
                //                       //         //     .ref()
                //                       //         //     .child('stores')
                //                       //         //     .child('KIRANAWALA_STORE_11')
                //                       //         //     .child(
                //                       //         //     'stockOutwardInvoicesByDateAsYYYYMMDD')
                //                       //         //     .child(invoiceDetails['invoiceDate'])
                //                       //         //     .child(invoiceDetails['invoiceId']
                //                       //         //     .toString())
                //                       //         //     .set(invoiceDetails)
                //                       //         //     .then((result) {
                //                       //         //   // playSaveToCartSound();
                //                       //         //   // saveCartToFirebase(cartProducts);
                //                       //         //   // clearCart();
                //                       //         // });
                //                       //       });
                //                       //
                //                       //       // FirebaseDatabase
                //                       //       //     .instance
                //                       //       //     .ref()
                //                       //       //     .child('stores')
                //                       //       //     .child('KIRANAWALA_STORE_11')
                //                       //       //     .child('stockOutwardCreditInvoices')
                //                       //       //     .child(invoiceDetails['invoiceId'].toString())
                //                       //       //     .update(invoiceDetails)
                //                       //       //     .then((result) {
                //                       //       //   // print(
                //                       //       //   //     'Stock Outward Invoice saved Successfully. Invoice Ifd: ' +
                //                       //       //   //         invoiceId);
                //                       //       // });
                //                       //
                //                       //
                //                       //       FirebaseDatabase
                //                       //           .instance
                //                       //           .ref()
                //                       //           .child('stores')
                //                       //           .child('KIRANAWALA_STORE_11')
                //                       //           .child(
                //                       //           'stockOutwardCreditInvoicesByDateAsYYYYMMDD')
                //                       //           .child(
                //                       //           invoiceDetails['invoiceDate'])
                //                       //           .child(
                //                       //           invoiceDetails['invoiceId']
                //                       //               .toString())
                //                       //           .update(invoiceDetails)
                //                       //           .then((result) {
                //                       //         // print(
                //                       //         //     'Stock Outward Invoice saved Successfully. Invoice Id: ' + invoiceId);
                //                       //         // playSaveToCartSound();
                //                       //         // saveCartToFirebase(cartProducts);
                //                       //         // clearCart();
                //                       //       });
                //                       //       //
                //                       //       FirebaseDatabase
                //                       //           .instance
                //                       //           .ref()
                //                       //           .child('stores')
                //                       //           .child('KIRANAWALA_STORE_11')
                //                       //           .child(
                //                       //           'stockOutwardInvoicesByCustomer')
                //                       //           .child(customerMobileNumber)
                //                       //           .child(
                //                       //           invoiceDetails['invoiceId']
                //                       //               .toString())
                //                       //           .update(invoiceDetails)
                //                       //           .then((result) {
                //                       //         // print(
                //                       //         //     'Stock Outward Invoice saved Successfully. Invoice Id: ' + invoiceId);
                //                       //         // playSaveToCartSound();
                //                       //         // saveCartToFirebase(cartProducts);
                //                       //         // clearCart();
                //                       //       });
                //                       //     }
                //                       //   }
                //                       // });
                //                     }
                //                   },
                //                   child: Text(
                //                     "MARK AS CREDIT",
                //                     style: const TextStyle(
                //                       fontFamily: 'Montserrat',
                //                       color: Colors.black,
                //                       fontWeight: FontWeight.bold,
                //                       fontSize: 24.0,
                //                     ),
                //                   ),
                //                 ),
                //               ),
                //             ),
                //           ),
                //         ),
                //       ),
                //     ],
                //   ),
                if (selectedStockOutwardInvoice['paymentStatus'].toString() ==
                    'PAID')
                  Row(
                    children: [
                      Expanded(
                        flex: 2,
                        child: Padding(
                          padding: const EdgeInsets.all(2.0),
                          child: Container(
                            decoration: BoxDecoration(
                                shape: BoxShape.rectangle,
                                borderRadius: BorderRadius.circular(4.0),
                                border: Border.all(color: Colors.black),
                                color: Colors.grey),
                            child: Center(
                              child: FittedBox(
                                fit: BoxFit.contain,
                                child: TextButton(
                                  onPressed: () {
                                    print('MARKING INVOICE AS CREDIT');
                                    print('INVOICE ID:' + selectedStockOutwardInvoice['invoiceId'].toString());

                                      // print('saveStockOutwardInvoiceToFirebase:invoiceDetails:');
                                      // print(invoiceDetails);

                                    // if(creditCustomerDetailsAvailable)
                                    //   {
                                    //     if(selectedCustomerDetails != null && selectedCustomerDetails.isDefinedAndNotNull && selectedCustomerDetails.isNotEmpty && selectedCustomerDetails['customerMobileNumber'] != '1234567890')
                                    //     {
                                    //       customerMobileNumber = selectedCustomerDetails['customerMobileNumber'];
                                    //       if (selectedCustomerDetails['customerMobileNumber']
                                    //           .toString()
                                    //           .length == 10 && isNumeric(selectedCustomerDetails['customerMobileNumber'].toString())) {
                                    //         customerMobileNumber = selectedCustomerDetails['customerMobileNumber'].toString();
                                    //         print('Mobile Number for this invoice:' +
                                    //             customerMobileNumber);
                                    //         dynamic invoiceDetails = selectedStockOutwardInvoice;
                                    //         invoiceDetails['paymentStatus'] = 'PENDING';
                                    //         invoiceDetails['paymentMode'] = 'CREDIT';
                                    //         invoiceDetails['customerId'] = customerMobileNumber;
                                    //         print('UPDATED INVOICE DETAILS:');
                                    //         print(invoiceDetails);
                                    //         print('Saving Bill to Firebase');
                                    //
                                    //         print('Calling showBilledProducts:saveInvoiceDetailsToStockOutwardInvoices()');
                                    //         saveInvoiceDetailsToStockOutwardInvoices(invoiceDetails);
                                    //
                                    //         print('Calling showBilledProducts:saveInvoiceDetailsToStockOutwardInvoiceByDateAsYYYYMMDD()');
                                    //         saveInvoiceDetailsToStockOutwardInvoiceByDateAsYYYYMMDD(invoiceDetails);
                                    //
                                    //         print('Calling ShowBilledProducts:saveInvoiceDetailsTostockOutwardCreditInvoicesByDateAsYYYYMMDD(invoiceDetails)');
                                    //         saveInvoiceDetailsTostockOutwardCreditInvoicesByDateAsYYYYMMDD(invoiceDetails);
                                    //
                                    //         print('Calling ShowBilledProducts:saveInvoiceDetailsToStockOutwardInvoicesByCustomer(invoiceDetails)');
                                    //         saveInvoiceDetailsToStockOutwardInvoicesByCustomer(invoiceDetails);
                                    //
                                    //         selectedStockOutwardInvoice = {};
                                    //         creditCustomerDetailsAvailable = false;
                                    //         customerMobileNumber = '1234567890';
                                    //         Navigator.of(context).pop(null);
                                    //         Navigator.of(context).push<dynamic>(MaterialPageRoute(builder:(BuildContext context){
                                    //           return StockOutwardDashboard();
                                    //         }));
                                    //       }
                                    //     }
                                    //   }
                                    // else {
                                      print(
                                          'Requesting Mobile Number for this Invoice.');
                                      paymentStatus = 'PENDING';
                                      // requestNumberMessage =
                                      // '10-DIGIT MOBILE NUMBER';
                                      Navigator.of(context).pop(null);
                                      Navigator.of(context).push<dynamic>(
                                          MaterialPageRoute(
                                              builder: (BuildContext context) {
                                                return ShowCustomerDetails();
                                              }));

                                      // .then((value) {
                                      //   if (value != null) {
                                      //     if (value
                                      //         .toString()
                                      //         .length == 10 &&
                                      //         isNumeric(value.toString())) {
                                      //       customerMobileNumber =
                                      //           value.toString();
                                      //       print(
                                      //           'Mobile Number for this invoice:' +
                                      //               customerMobileNumber);
                                      //       customerMobileNumber =
                                      //           value.toString();
                                      //       dynamic invoiceDetails = selectedStockOutwardInvoice;
                                      //       invoiceDetails['paymentStatus'] =
                                      //       'PENDING';
                                      //       invoiceDetails['paymentMode'] =
                                      //       'CREDIT';
                                      //       invoiceDetails['customerId'] =
                                      //           customerMobileNumber;
                                      //       print('UPDATED INVOICE DETAILS:');
                                      //       print(invoiceDetails);
                                      //       print('Saving Bill to Firebase');
                                      //       FirebaseDatabase
                                      //           .instance
                                      //           .ref()
                                      //           .child('stores')
                                      //           .child('KIRANAWALA_STORE_11')
                                      //           .child('stockOutwardInvoices')
                                      //           .child(
                                      //           invoiceDetails['invoiceId']
                                      //               .toString())
                                      //           .update(invoiceDetails)
                                      //           .then((result) {
                                      //         // print(
                                      //         //     'Stock Outward Invoice saved Successfully. Invoice Id: ' +
                                      //         //         invoiceId);
                                      //       });
                                      //
                                      //       FirebaseDatabase
                                      //           .instance
                                      //           .ref()
                                      //           .child('stores')
                                      //           .child('KIRANAWALA_STORE_11')
                                      //           .child(
                                      //           'stockOutwardInvoicesByDateAsYYYYMMDD')
                                      //           .child(
                                      //           invoiceDetails['invoiceDate'])
                                      //           .child(
                                      //           invoiceDetails['invoiceId']
                                      //               .toString())
                                      //           .update(invoiceDetails)
                                      //           .then((result) {
                                      //         print(
                                      //             'Stock Outward Invoice removed Successfully. Invoice Id: ' +
                                      //                 invoiceDetails['invoiceId']
                                      //                     .toString());
                                      //         creditCustomerDetailsAvailable = false;
                                      //         selectedCustomerDetails = {};
                                      //         selectedStockOutwardInvoice = {};
                                      //
                                      //         // FirebaseDatabase
                                      //         //     .instance
                                      //         //     .ref()
                                      //         //     .child('stores')
                                      //         //     .child('KIRANAWALA_STORE_11')
                                      //         //     .child(
                                      //         //     'stockOutwardInvoicesByDateAsYYYYMMDD')
                                      //         //     .child(invoiceDetails['invoiceDate'])
                                      //         //     .child(invoiceDetails['invoiceId']
                                      //         //     .toString())
                                      //         //     .set(invoiceDetails)
                                      //         //     .then((result) {
                                      //         //   // playSaveToCartSound();
                                      //         //   // saveCartToFirebase(cartProducts);
                                      //         //   // clearCart();
                                      //         // });
                                      //       });
                                      //
                                      //       // FirebaseDatabase
                                      //       //     .instance
                                      //       //     .ref()
                                      //       //     .child('stores')
                                      //       //     .child('KIRANAWALA_STORE_11')
                                      //       //     .child('stockOutwardCreditInvoices')
                                      //       //     .child(invoiceDetails['invoiceId'].toString())
                                      //       //     .update(invoiceDetails)
                                      //       //     .then((result) {
                                      //       //   // print(
                                      //       //   //     'Stock Outward Invoice saved Successfully. Invoice Ifd: ' +
                                      //       //   //         invoiceId);
                                      //       // });
                                      //
                                      //
                                      //       FirebaseDatabase
                                      //           .instance
                                      //           .ref()
                                      //           .child('stores')
                                      //           .child('KIRANAWALA_STORE_11')
                                      //           .child(
                                      //           'stockOutwardCreditInvoicesByDateAsYYYYMMDD')
                                      //           .child(
                                      //           invoiceDetails['invoiceDate'])
                                      //           .child(
                                      //           invoiceDetails['invoiceId']
                                      //               .toString())
                                      //           .update(invoiceDetails)
                                      //           .then((result) {
                                      //         // print(
                                      //         //     'Stock Outward Invoice saved Successfully. Invoice Id: ' + invoiceId);
                                      //         // playSaveToCartSound();
                                      //         // saveCartToFirebase(cartProducts);
                                      //         // clearCart();
                                      //       });
                                      //       //
                                      //       FirebaseDatabase
                                      //           .instance
                                      //           .ref()
                                      //           .child('stores')
                                      //           .child('KIRANAWALA_STORE_11')
                                      //           .child(
                                      //           'stockOutwardInvoicesByCustomer')
                                      //           .child(customerMobileNumber)
                                      //           .child(
                                      //           invoiceDetails['invoiceId']
                                      //               .toString())
                                      //           .update(invoiceDetails)
                                      //           .then((result) {
                                      //         // print(
                                      //         //     'Stock Outward Invoice saved Successfully. Invoice Id: ' + invoiceId);
                                      //         // playSaveToCartSound();
                                      //         // saveCartToFirebase(cartProducts);
                                      //         // clearCart();
                                      //       });
                                      //     }
                                      //   }
                                      // });
                                    // }
                                  },
                                  child: Text(
                                    "MARK AS CREDIT",
                                    style: const TextStyle(
                                      fontFamily: 'Montserrat',
                                      color: Colors.black,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 24.0,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                if (selectedStockOutwardInvoice['paymentStatus'].toString() ==
                    'PENDING' || selectedStockOutwardInvoice['paymentMode'].toString() ==
                    'CREDIT')
                  Row(
                    children: [
                      Expanded(
                        flex: 2,
                        child: Padding(
                          padding: const EdgeInsets.all(2.0),
                          child: Container(
                            decoration: BoxDecoration(
                                shape: BoxShape.rectangle,
                                borderRadius: BorderRadius.circular(4.0),
                                border: Border.all(color: Colors.black),
                                color: Colors.grey),
                            child: Center(
                              child: FittedBox(
                                fit: BoxFit.contain,
                                child: TextButton(
                                  onPressed: () {
                                    print('MARKING INVOICE AS PAID');
                                    print('INVOICE ID:' + selectedStockOutwardInvoice['invoiceId'].toString());

                                    // print('saveStockOutwardInvoiceToFirebase:invoiceDetails:');
                                    // print(invoiceDetails);

                                    // if(creditCustomerDetailsAvailable)
                                    //   {
                                    //     if(selectedCustomerDetails != null && selectedCustomerDetails.isDefinedAndNotNull && selectedCustomerDetails.isNotEmpty && selectedCustomerDetails['customerMobileNumber'] != '1234567890')
                                    //     {
                                    //       customerMobileNumber = selectedCustomerDetails['customerMobileNumber'];
                                    //       if (selectedCustomerDetails['customerMobileNumber']
                                    //           .toString()
                                    //           .length == 10 && isNumeric(selectedCustomerDetails['customerMobileNumber'].toString())) {
                                    //         customerMobileNumber = selectedCustomerDetails['customerMobileNumber'].toString();
                                    //         print('Mobile Number for this invoice:' +
                                    //             customerMobileNumber);

                                                  Navigator.of(context).push<dynamic>(MaterialPageRoute(builder:(BuildContext context){
                                                  return RequestNumber();
                                                  })).then((value) {
                                                    print('Amount being added to Wallet:' + value.toString());
                                                    double walletBalance = 0;
                                                    if(selectedCustomerDetails['walletBalance'] != null)
                                                      {
                                                        walletBalance = double.parse(selectedCustomerDetails['walletBalance'].toString());
                                                      }
                                                    walletBalance = walletBalance + double.parse(value.toString());
                                                    print('FINAL WALLET BALANCE:' + walletBalance.toString());

                                                    double outstandingBalance = double.parse(selectedCustomerDetails['outStandingAmount'].toString());
                                                    print('OUTSTANDING BALANCE:' + outstandingBalance.toString());

                                                  });
                                            // dynamic invoiceDetails = selectedStockOutwardInvoice;
                                            // invoiceDetails['paymentStatus'] = 'PAID';
                                            // invoiceDetails['paymentMode'] = 'CASH';
                                            // // invoiceDetails['customerId'] = customerMobileNumber;
                                            // print('UPDATED INVOICE DETAILS:');
                                            // print(invoiceDetails);
                                            // print('Saving Bill to Firebase');
                                            //
                                            // print('Calling showBilledProducts:saveInvoiceDetailsToStockOutwardInvoices()');
                                            // saveInvoiceDetailsToStockOutwardInvoices(invoiceDetails);
                                            //
                                            // print('Calling showBilledProducts:saveInvoiceDetailsToStockOutwardInvoiceByDateAsYYYYMMDD()');
                                            // saveInvoiceDetailsToStockOutwardInvoiceByDateAsYYYYMMDD(invoiceDetails);
                                            //
                                            // print('Calling ShowBilledProducts:saveInvoiceDetailsTostockOutwardCreditInvoicesByDateAsYYYYMMDD(invoiceDetails)');
                                            // saveInvoiceDetailsToStockOutwardInvoiceByDateAsYYYYMMDD(invoiceDetails);
                                            //
                                            // print('Calling ShowBilledProducts:saveInvoiceDetailsToStockOutwardInvoicesByCustomer(invoiceDetails)');
                                            // saveInvoiceDetailsToStockOutwardInvoicesByCustomer(invoiceDetails);
                                            //
                                            // selectedStockOutwardInvoice = {};
                                            // creditCustomerDetailsAvailable = false;
                                            // customerMobileNumber = '1234567890';
                                            // Navigator.of(context).pop(null);
                                            // Navigator.of(context).push<dynamic>(MaterialPageRoute(builder:(BuildContext context){
                                            //   return ShowOutwardInvoices();
                                            // }));
                                          },
                                          child: Text(
                                          "MARK AS PAID",
                                          style: const TextStyle(
                                          fontFamily: 'Montserrat',
                                          color: Colors.black,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 24.0,
                                          ),
                                          ),
    )
    )
    ))))]),
                Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: Padding(
                        padding: const EdgeInsets.all(2.0),
                        child: Container(
                          decoration: BoxDecoration(
                              shape: BoxShape.rectangle,
                              borderRadius: BorderRadius.circular(4.0),
                              border: Border.all(color: Colors.black),
                              color: Colors.grey),
                          child: Center(
                            child: FittedBox(
                              fit: BoxFit.contain,
                              child: TextButton(
                                onPressed: () {
                                print('EDITING THIS INVOICE');
                                Navigator.of(context).pop(null);
                                Navigator.of(context).push<dynamic>(
                                    MaterialPageRoute(
                                        builder: (BuildContext context) {
                                          return UpdateStockOutwardInvoice();
                                        }));
                                },
                                child: Text(
                                  "RETURN / REPLACE ITEMS",
                                  style: const TextStyle(
                                    fontFamily: 'Montserrat',
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 24.0,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ]),
            ),
            SizedBox(
              height: (MediaQuery.of(context).size.height -
                  (appBar.preferredSize.height * 5)),
              child: RawKeyboardListener(
                focusNode: billedProductListFocusNode,
                onKey: _onEventKey,
                child:
                ScrollablePositionedList.builder(
                    itemScrollController:
                        billedProductListViewItemScrollController,
                    itemPositionsListener:
                        billedProductListViewItemPositionsListener,
                    scrollOffsetController:
                        billedProductListViewItemScrollOffsetController,
                    reverse: false,
                    initialScrollIndex: 0,
                    scrollDirection: Axis.vertical,
                    itemCount: productListFromSelectedInvoice.length,
                    itemBuilder: (BuildContext context, int index) {
                      return InkWell(
                          focusColor: Colors.blue,
                          hoverColor: Colors.blue,
                          onTap: () {
                            print('clicked item $index');
                            highlightedBilledProductListViewItemIndex = index;
                            setState(() {});
                          },
                          child:
                          Container(
                            key: billedProductListItemKeys[index],
                            margin: const EdgeInsets.all(2.0),
                            decoration: BoxDecoration(
                                // color: (highlightedListViewItemIndex == index)
                                //     ? listViewItemHighlightedColor
                                //     : Colors.grey,
                                color: (billedProductListFocusNode.hasFocus &&
                                        highlightedBilledProductListViewItemIndex ==
                                            index)
                                    ? Colors.blue
                                    : Colors.white,
                                borderRadius: const BorderRadius.all(
                                    Radius.circular(5.0)),
                                border: Border.all(color: Colors.blueGrey)),
                            child: Column(
                              children: [
                                SizedBox(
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
                                                image: NetworkImage(
                                                    productListFromSelectedInvoice[
                                                            index]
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
                                                productListFromSelectedInvoice[
                                                        index]['productName']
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
                                              height:
                                                  appBar.preferredSize.height *
                                                      1,
                                              child: Row(
                                                children: [
                                                  Expanded(
                                                    flex: 2,
                                                    child: Padding(
                                                      padding:
                                                          const EdgeInsets.all(
                                                              2.0),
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
                                                            color: Colors.grey),
                                                        child: Center(
                                                          child: FittedBox(
                                                            fit: BoxFit.contain,
                                                            child: Text(
                                                              "\u20B9${productListFromSelectedInvoice[index]['productPrice']}/-",
                                                              style:
                                                                  const TextStyle(
                                                                fontFamily:
                                                                    'Montserrat',
                                                                color: Colors
                                                                    .black,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .bold,
                                                                fontSize: 36.0,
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
                                                          const EdgeInsets.all(
                                                              2.0),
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
                                                            color: Colors.grey),
                                                        child: Center(
                                                          child: FittedBox(
                                                            fit: BoxFit.contain,
                                                            child: Text(
                                                              "${productListFromSelectedInvoice[index]['productBilledQty']}",
                                                              style:
                                                                  const TextStyle(
                                                                fontFamily:
                                                                    'Montserrat',
                                                                color: Colors
                                                                    .black,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .bold,
                                                                fontSize: 36.0,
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
                                                          const EdgeInsets.all(
                                                              2.0),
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
                                                            color: Colors.grey),
                                                        child: Center(
                                                          child: FittedBox(
                                                            fit: BoxFit.contain,
                                                            child: Text(
                                                              "\u20B9${productListFromSelectedInvoice[index]['productBillAmount']}/-",
                                                              style:
                                                                  const TextStyle(
                                                                fontFamily:
                                                                    'Montserrat',
                                                                color: Colors
                                                                    .black,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .bold,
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
            ),
            // ListView.builder(
            //     itemCount: cartProducts.length,
            //     itemBuilder: (BuildContext context, int index)
          ]),
        ),
      ),
    );
  }
}
