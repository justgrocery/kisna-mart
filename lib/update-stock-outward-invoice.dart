import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:ansimart/request-invoice-product-qty-2.dart';
import 'package:ansimart/show-customers-old.dart';
import 'package:ansimart/stock-outward-dashboard.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:validators/validators.dart';
import 'point-of-sale-2.dart';

class UpdateStockOutwardInvoice extends StatefulWidget {
  final String title = "KIRANAWALA";

  const UpdateStockOutwardInvoice({super.key});

  @override
  _UpdateStockOutwardInvoiceState createState() => _UpdateStockOutwardInvoiceState();
}

class _UpdateStockOutwardInvoiceState extends State<UpdateStockOutwardInvoice> {
  _UpdateStockOutwardInvoiceState() : super();

  final GlobalKey<ScaffoldState> _key = GlobalKey();
  List<GlobalKey> invoicedProductListItemKeys = [];

  late AppBar appBar;
  Color highlightedInvoicedProductListViewItemColor = Colors.green;
  int highlightedInvoicedProductListViewItemIndex = 0;

  final ItemScrollController invoicedProductListViewItemScrollController =
      ItemScrollController();
  final ScrollOffsetController invoicedProductListViewItemScrollOffsetController =
      ScrollOffsetController();
  final ItemPositionsListener invoicedProductListViewItemPositionsListener =
      ItemPositionsListener.create();

  FocusNode invoicedProductListFocusNode = FocusNode();

  dynamic updatedStockOutwardInvoice = {};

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

    updatedStockOutwardInvoice = selectedStockOutwardInvoice;

    WidgetsBinding.instance?.addPostFrameCallback((_) {
      // do something
      print("Build Completed");
      FocusScope.of(context).requestFocus(invoicedProductListFocusNode);
    });
  }

  @override
  void dispose() {
    super.dispose();
  }

  Future scrollToBilledProductListItem(int index) async {
    invoicedProductListViewItemScrollController.scrollTo(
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
    invoicedProductListItemKeys = List.generate(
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
            if (invoicedProductListFocusNode.hasFocus) {
              print('FocusScope:_scrollablePositionedListFocusNode.hasFocus:' +
                  invoicedProductListFocusNode.hasFocus.toString());
              if (productListFromSelectedInvoice.length > 0) {
                highlightedInvoicedProductListViewItemIndex =
                    highlightedInvoicedProductListViewItemIndex + 1;
                if (highlightedInvoicedProductListViewItemIndex ==
                    productListFromSelectedInvoice.length) {
                  highlightedInvoicedProductListViewItemIndex = 0;
                }
                // cartProductsListViewFocusNode.requestFocus();
                setState(() {
                  scrollToBilledProductListItem(
                      highlightedInvoicedProductListViewItemIndex);
                });
              }
            } else {
              if (productListFromSelectedInvoice.length > 0) {
                FocusScope.of(context).requestFocus(
                    invoicedProductListFocusNode);

                setState(() {
                  highlightedInvoicedProductListViewItemIndex = 0;
                  scrollToBilledProductListItem(
                      highlightedInvoicedProductListViewItemIndex);
                });
              }
            }
            print('FocusScope -> Focus ->arrowDown:Handled');
            return KeyEventResult.handled;
          }
          if (event.isKeyPressed(LogicalKeyboardKey.arrowUp)) {
            print('FocusScope:Arrow Key Up Pressed.');
            if (invoicedProductListFocusNode.hasFocus) {
              print('FocusScope:_scrollablePositionedListFocusNode.hasFocus:' +
                  invoicedProductListFocusNode.hasFocus.toString());
              if (productListFromSelectedInvoice.length > 0) {
                highlightedInvoicedProductListViewItemIndex =
                    highlightedInvoicedProductListViewItemIndex - 1;
                if (highlightedInvoicedProductListViewItemIndex < 0) {
                  highlightedInvoicedProductListViewItemIndex =
                      productListFromSelectedInvoice.length - 1;
                }
                setState(() {
                  scrollToBilledProductListItem(
                      highlightedInvoicedProductListViewItemIndex);
                });
              }
            } else {
              if (productListFromSelectedInvoice.length > 0) {
                // billedProductListFocusNode.unfocus();
                FocusScope.of(context).requestFocus(
                    invoicedProductListFocusNode);

                highlightedInvoicedProductListViewItemIndex =
                    productListFromSelectedInvoice.length - 1;
                setState(() {
                  scrollToBilledProductListItem(
                      highlightedInvoicedProductListViewItemIndex);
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
                invoicedProductListFocusNode.hasFocus.toString());
            Navigator.of(context).pop();
            Navigator.of(context).push<dynamic>(
                MaterialPageRoute(builder: (BuildContext context) {
                  return StockOutwardDashboard();
                }));
            return KeyEventResult.handled;
          }
          if (event.isKeyPressed(LogicalKeyboardKey.enter) ||
              event.isKeyPressed(LogicalKeyboardKey.numpadEnter)) {
            print('FocusScope -> Focus ->Enter:Captured');
            if (invoicedProductListFocusNode.hasFocus) {
              selectedInvoiceProduct =
              productListFromSelectedInvoice[highlightedInvoicedProductListViewItemIndex];
              print(selectedInvoiceProduct);
              print('Updating Selected Invoice Product');

              print('Preserving Original Values As Before');

              if(productListFromSelectedInvoice[highlightedInvoicedProductListViewItemIndex]['invoiceUpdated'] != 'YES') {
                productListFromSelectedInvoice[highlightedInvoicedProductListViewItemIndex]['productBilledQtyBefore'] =
                productListFromSelectedInvoice[highlightedInvoicedProductListViewItemIndex]['productBilledQty'];

                productListFromSelectedInvoice[highlightedInvoicedProductListViewItemIndex]['productBillAmountBefore'] =
                productListFromSelectedInvoice[highlightedInvoicedProductListViewItemIndex]['productBillAmount'];
              }

              Navigator.of(context).push<dynamic>(
                  MaterialPageRoute(
                      builder: (BuildContext context) {
                        return RequestInvoiceProductQty();
                      })).then((returnedQty) {
                // print('Revised Qty:' + returnedQty.toString());
                if(returnedQty != null && isNumeric(returnedQty.toString()) && double.parse(returnedQty.toString()) > 0) {
                    print('Revised Quantity:' + returnedQty.toString());

                    print('Updated Qty:' + returnedQty);
                    print('Updated Value:' + (double.parse(productListFromSelectedInvoice[highlightedInvoicedProductListViewItemIndex]['productPrice'].toString()) * double.parse(returnedQty.toString())).toString());
                    productListFromSelectedInvoice[highlightedInvoicedProductListViewItemIndex]['productBilledQty'] = double.parse(returnedQty.toString());
                    productListFromSelectedInvoice[highlightedInvoicedProductListViewItemIndex]['productBillAmount'] = double.parse(productListFromSelectedInvoice[highlightedInvoicedProductListViewItemIndex]['productPrice'].toString()) * double.parse(returnedQty.toString());
                    productListFromSelectedInvoice[highlightedInvoicedProductListViewItemIndex]['invoiceUpdated'] = 'YES';

                    print(productListFromSelectedInvoice);

                    print('Calling setState()');
                    setState(() {
                    });
                  }
                else if (double.parse(returnedQty.toString()) == 0) {
                  print('Returned Zero:' + returnedQty.toString());
                  setState(() {});
                }
              });
              print('FocusScope -> Focus ->Enter:Handled');

              return KeyEventResult.handled;
            }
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
                                print('SAVING UPDATED INVOICE TO FIREBASE');
                                print(productListFromSelectedInvoice);
                                print('Stock Outward Invoice Before:');
                                print(selectedStockOutwardInvoice);
                                selectedStockOutwardInvoice['billedProducts'] = productListFromSelectedInvoice;
                                print('Stock Outward Invoice After:');
                                print(selectedStockOutwardInvoice);

                                },
                                child: Text(
                                  "SAVE UPDATED INVOICE",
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
                focusNode: invoicedProductListFocusNode,
                onKey: _onEventKey,
                child: ScrollablePositionedList.builder(
                    itemScrollController:
                        invoicedProductListViewItemScrollController,
                    itemPositionsListener:
                        invoicedProductListViewItemPositionsListener,
                    scrollOffsetController:
                        invoicedProductListViewItemScrollOffsetController,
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
                            highlightedInvoicedProductListViewItemIndex = index;
                            selectedInvoiceProduct = productListFromSelectedInvoice[index];
                            print(selectedInvoiceProduct);
                            print('Updating Selected Invoice Product');
                            Navigator.of(context).push<dynamic>(MaterialPageRoute(builder:(BuildContext context){
                              return RequestInvoiceProductQty();
                            })).then((value) => {
                                  if(isNumeric(value.toString()) && double.parse(value.toString()) > 0)
                                    {
                                      print('Returned non-null && non-negative value:' + value.toString())
                                    }
                                  else
                                    {
                                      print('Returned null')
                                    }
                            });
                          },
                          child: Container(
                            key: invoicedProductListItemKeys[index],
                            margin: const EdgeInsets.all(2.0),
                            decoration: BoxDecoration(
                                // color: (highlightedListViewItemIndex == index)
                                //     ? listViewItemHighlightedColor
                                //     : Colors.grey,
                                color: (invoicedProductListFocusNode.hasFocus &&
                                        highlightedInvoicedProductListViewItemIndex ==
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
                                                  if(productListFromSelectedInvoice[index]['invoiceUpdated'] == 'YES')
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
                                                              "${productListFromSelectedInvoice[index]['productBilledQtyBefore']}",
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
                                                  if(productListFromSelectedInvoice[index]['invoiceUpdated'] == 'YES')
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
                                                              "\u20B9${productListFromSelectedInvoice[index]['productBillAmountBefore']}/-",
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
                                                    child:
                                                    SizedBox(
                                                        width: MediaQuery.of(context).size.width,
                                                        height: appBar.preferredSize.height,
                                                        child: TextFormField(
                                                            // focusNode: stockOutwardSearchTextInputFocusNode,
                                                            // controller: stockOutwardSearchTextEditingController,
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
                                                            // onChanged: (value) {
                                                            //   if (value != null && isNumeric(value.toString()) && double.parse(value.toString()) > 0) {
                                                            //     print('Updated Qty:' + value);
                                                            //     print('Updated Value:' + (double.parse(productListFromSelectedInvoice[index]['productPrice'].toString()) * double.parse(value.toString())).toString());
                                                            //   }
                                                            // },
                                                          onFieldSubmitted: (value){
                                                            if (value != null && isNumeric(value.toString()) && double.parse(value.toString()) > 0) {

                                                              print('Preserving Original Values As Before');
                                                              productListFromSelectedInvoice[index]['productBilledQtyBefore'] = productListFromSelectedInvoice[index]['productBilledQty'];
                                                              productListFromSelectedInvoice[index]['productBillAmountBefore'] = productListFromSelectedInvoice[index]['productBillAmount'];

                                                              print('Updated Qty:' + value);
                                                              print('Updated Value:' + (double.parse(productListFromSelectedInvoice[index]['productPrice'].toString()) * double.parse(value.toString())).toString());
                                                              productListFromSelectedInvoice[index]['productBilledQty'] = double.parse(value.toString());
                                                              productListFromSelectedInvoice[index]['productBillAmount'] = double.parse(productListFromSelectedInvoice[index]['productPrice'].toString()) * double.parse(value.toString());
                                                              productListFromSelectedInvoice[index]['invoiceUpdated'] = 'YES';

                                                              selectedStockOutwardInvoice['billedProducts'] = productListFromSelectedInvoice;

                                                              print(productListFromSelectedInvoice);
                                                              print('Calling setState()');
                                                              setState(() {

                                                              });
                                                            }
                                                          },
                                                            )),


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
