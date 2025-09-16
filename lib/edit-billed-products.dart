
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:ansimart/request-number.dart';
import 'package:ansimart/show-customers-old.dart';
import 'package:ansimart/show-outward-invoices.dart';
import 'package:ansimart/show-stock-outward-invoices-2.dart';
import 'package:ansimart/stock-outward-dashboard.dart';
import 'package:ansimart/update-stock-outward-invoice.dart';
import 'package:intl/intl.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:truncate/truncate.dart';
import 'package:validators/validators.dart';
import 'package:print_bluetooth_thermal/print_bluetooth_thermal.dart';
import 'package:esc_pos_utils_plus/esc_pos_utils_plus.dart';
// import 'point-of-sale.dart';

class EditBilledProducts extends StatefulWidget {
  final String title = "KIRANAWALA";

  const EditBilledProducts({super.key});

  @override
  _EditBilledProductsState createState() => _EditBilledProductsState();
}

class _EditBilledProductsState extends State<EditBilledProducts> {
  _EditBilledProductsState() : super();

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
    print('Show Billed Products2:initState()');
    print('Show Billed Products2:productListFromSelectedInvoice2:');
    // print('ShowBilledProducts:billedProductList:');
    print(selectedStockOutwardInvoice2);
    productListFromSelectedInvoice2 =
        selectedStockOutwardInvoice2['billedProducts'];
    // print(productListFromSelectedInvoice);
    print(selectedStockOutwardInvoice2['invoiceId']);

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
        productListFromSelectedInvoice2.length, (index) => GlobalKey());

    // _scrollablePositionedListFocusNode.requestFocus();

    appBar = AppBar(
      automaticallyImplyLeading: false,
      leading: IconButton(
        icon: Icon(Icons.keyboard_backspace),
        onPressed: () {
          Navigator.of(context).pop(null);
        },
      ),
      centerTitle: true,
      title: SizedBox(
        child: FittedBox(
          child: Text(
            selectedStockOutwardInvoice2['invoiceId'].toString(),
            style: const TextStyle(
              fontFamily: 'Montserrat',
              color: Colors.black,
              fontWeight: FontWeight.bold,
              fontSize: 30.0,
            ),
          ),
        ),
      ),
      actions: [
        IconButton(
            onPressed: ()
            {
              String productList = '';
              productListFromSelectedInvoice2.forEach((_cartProduct){
                productList = productList + truncator(_cartProduct['productName'], 24, CutStrategy()).padLeft(24);
                productList = productList + truncator(_cartProduct['productPrice'].toString(),8, CutStrategy()).padLeft(8);
                productList = productList + truncator(_cartProduct['productBilledQty'].toString(),6, CutStrategy()).padLeft(6);
                productList = productList + truncator(_cartProduct['productBillAmount'].toString(),8, CutStrategy()).padLeft(8);
                productList = productList + '\n';
              });

              print(productList);

              PrintBluetoothThermal.connect(macPrinterAddress: '03:BD:88:AB:A1:18').then((connectionStatus){
                print('Bluetooth Printer Connection Status:' + connectionStatus.toString());
                if(connectionStatus == 'true');
                {
                  print('Connection to Printer Successful');
                }
                CapabilityProfile.load().then((loadResult){
                  print('CapabilityProfile load returned:');
                  CapabilityProfile profile = loadResult;
                  print(profile.name);
                  Generator generator = Generator(PaperSize.mm80, profile);
                  List<int> bytes = [];
                  bytes += generator.hr();
                  bytes += generator.text("KIRANAWALA",
                      styles: const PosStyles(bold: true, underline: true, align: PosAlign.center));
                  bytes += generator.text("THE MINI SUPERMARKET",
                      styles: const PosStyles(bold: true, underline: true, align: PosAlign.center));
                  bytes += generator.text("KONDAPUR, 500084",
                      styles: const PosStyles(bold: true, underline: true, align: PosAlign.center));
                  bytes += generator.text("CONT:7893704037",
                      styles: const PosStyles(bold: true, underline: true, align: PosAlign.center));
                  bytes += generator.text("GSTIN:36EZDPR0893E1Z4",
                      styles: const PosStyles(bold: true, underline: true, align: PosAlign.center));
                  bytes += generator.hr();

                    // bytes += generator.row([
                    //   PosColumn(text: "DATE", width: 6, styles: PosStyles(bold: true, underline: false)),
                    //   PosColumn(text: "TIME", width: 6, styles: PosStyles(bold: true, underline: false)),
                    // ]);

                  bytes += generator.hr();
                  bytes += generator.row([
                    PosColumn(text: "INVOICE ID:", width: 6),
                    PosColumn(text: selectedStockOutwardInvoice2['invoiceId'], width: 6),
                  ]);

                  bytes += generator.row([
                    PosColumn(text: "DATE/TIME:", width: 6),
                    PosColumn(text: selectedStockOutwardInvoice2['invoiceDate'] + '@' + selectedStockOutwardInvoice2['invoiceTime'], width: 6),
                  ]);
                  bytes += generator.hr();

                  // for (CartProduct _product in _cartProducts) {
                  //   print(_product);
                  //   print(_product.productName);
                  //   print(_product.productPrice);
                  //   print(_product.qtyInCart);
                  //   bytes += generator.row([
                  //     PosColumn(text: _product.productName, width: 6, styles: PosStyles(bold: true, underline: false)),
                  //     PosColumn(text: _product.productPrice.toString(), width: 2, styles: PosStyles(bold: true, underline: false)),
                  //     PosColumn(text: _product.qtyInCart.toString(), width: 2, styles: PosStyles(bold: true, underline: false)),
                  //     PosColumn(text: (_product.productPrice * _product.qtyInCart).toString(), width: 2, styles: PosStyles(bold: true, underline: false)),
                  //   ]);
                  // }

                  // print(prods);

                  bytes += generator.text(productList,
                      styles: const PosStyles(bold: true, underline: true, align: PosAlign.center));

                  bytes += generator.hr();
                  bytes += generator.row([
                    PosColumn(text: 'No. Of Products:', width: 10, styles: PosStyles(bold: true, underline: false)),
                    PosColumn(text: selectedStockOutwardInvoice2['productCount'].toString(), width: 2, styles: PosStyles(bold: true, underline: false)),
                  ]);

                  bytes += generator.row([
                    PosColumn(text: 'No. Of Items:', width: 10, styles: PosStyles(bold: true, underline: false)),
                    PosColumn(text: selectedStockOutwardInvoice2['productBilledQty'].toString(), width: 2, styles: PosStyles(bold: true, underline: false)),
                  ]);

                  bytes += generator.row([
                    PosColumn(text: 'Total Bill Amount:', width: 10, styles: PosStyles(bold: true, underline: false)),
                    PosColumn(text: selectedStockOutwardInvoice2['stockOutwardValue'].toString(), width: 2, styles: PosStyles(bold: true, underline: false)),
                  ]);

                  bytes += generator.emptyLines(6);

                  // bytes += generator.cut(mode:PosCutMode.full);

                  PrintBluetoothThermal.writeBytes(bytes);
                });
              });
            },
          icon: Icon(Icons.local_print_shop_outlined)
        )
      ],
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
              if (productListFromSelectedInvoice2.length > 0) {
                highlightedBilledProductListViewItemIndex =
                    highlightedBilledProductListViewItemIndex + 1;
                if (highlightedBilledProductListViewItemIndex ==
                    productListFromSelectedInvoice2.length) {
                  highlightedBilledProductListViewItemIndex = 0;
                }
                // cartProductsListViewFocusNode.requestFocus();
                setState(() {
                  scrollToBilledProductListItem(
                      highlightedBilledProductListViewItemIndex);
                });
              }
            } else {
              if (productListFromSelectedInvoice2.length > 0) {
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
              if (productListFromSelectedInvoice2.length > 0) {
                highlightedBilledProductListViewItemIndex =
                    highlightedBilledProductListViewItemIndex - 1;
                if (highlightedBilledProductListViewItemIndex < 0) {
                  highlightedBilledProductListViewItemIndex =
                      productListFromSelectedInvoice2.length - 1;
                }
                setState(() {
                  scrollToBilledProductListItem(
                      highlightedBilledProductListViewItemIndex);
                });
              }
            } else {
              if (productListFromSelectedInvoice2.length > 0) {
                // billedProductListFocusNode.unfocus();
                FocusScope.of(context).requestFocus(billedProductListFocusNode);

                highlightedBilledProductListViewItemIndex =
                    productListFromSelectedInvoice2.length - 1;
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
          appBar:appBar,
          body: SingleChildScrollView(
            child: Column(
                children: [
              SizedBox(
                child: Container(
                  // decoration: BoxDecoration(
                  //     shape: BoxShape.rectangle,
                  //     borderRadius: BorderRadius.circular(4.0),
                  //     border: Border.all(color: Colors.black),
                  //     color: Colors.grey),
                    child: Row(
                        children: [
                      SizedBox(
                        width: MediaQuery.of(context).size.width * 0.5,
                        height: appBar.preferredSize.height,
                        child:FittedBox(
                          child:
                        TextButton(
                          onPressed: (){
                          } ,
                          style: ButtonStyle(
                            backgroundColor:(MaterialStateProperty.all(Colors.white)),
                            shape: MaterialStateProperty.all(RoundedRectangleBorder(side: BorderSide(color: Colors.white),borderRadius: BorderRadius.circular(2))),
                          ),
                          child: Text(selectedStockOutwardInvoice2['invoiceId']
                              .toString().substring(7,9) + '/' + selectedStockOutwardInvoice2['invoiceId']
                              .toString().substring(9,11) + '/' + selectedStockOutwardInvoice2['invoiceId']
                            .toString().substring(11,15),
                            style: const TextStyle(
                              fontFamily: 'Montserrat',
                              color: Colors.red,
                              fontWeight: FontWeight.bold,
                              fontSize: 36.0,
                              backgroundColor: Colors.white,
                            ),
                          ),
                        ),),
                      ),
                      SizedBox(
                        width: MediaQuery.of(context).size.width * 0.5,
                        height: appBar.preferredSize.height,
                        child:
                        FittedBox(
                          child: TextButton(
                            onPressed: (){
                            }      ,
                            style: ButtonStyle(
                              backgroundColor:(MaterialStateProperty.all(Colors.white)),
                              shape: MaterialStateProperty.all(RoundedRectangleBorder(side: BorderSide(color: Colors.white),borderRadius: BorderRadius.circular(2))),
                            ),
                            child: Text(selectedStockOutwardInvoice2['invoiceId']
                                .toString().substring(16,18) + ':' + selectedStockOutwardInvoice2['invoiceId']
                                .toString().substring(18,20) + ':' + selectedStockOutwardInvoice2['invoiceId']
                                .toString().substring(20,22),
                              style: const TextStyle(
                                fontFamily: 'Montserrat',
                                color: Colors.red,
                                fontWeight: FontWeight.bold,
                                fontSize: 36.0,
                                backgroundColor: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ])),
              ),
              SizedBox(
                height: appBar.preferredSize.height * 1,
                width: MediaQuery.of(context).size.width,
                child: Container(
                  // decoration: BoxDecoration(
                  //     shape: BoxShape.rectangle,
                  //     borderRadius: BorderRadius.circular(4.0),
                  //     border: Border.all(color: Colors.black),
                  //     color: Colors.grey),
                    child: Row(children: [
                      SizedBox(
                        width: MediaQuery.of(context).size.width * 0.2,
                        height: appBar.preferredSize.height,
                        child:
                        FittedBox(
                          fit:BoxFit.contain,
                          child: Text(selectedStockOutwardInvoice2['productCount']
                              .toString(),
                            style: const TextStyle(
                              fontFamily: 'Montserrat',
                              color: Colors.red,
                              fontWeight: FontWeight.bold,
                              fontSize: 36.0,
                              backgroundColor: Colors.white,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(
                        width: MediaQuery.of(context).size.width * 0.2  ,
                        height: appBar.preferredSize.height,
                        child:
                        FittedBox(
                          fit:BoxFit.contain,
                          child: Text(selectedStockOutwardInvoice2['productBilledQty']
                              .toStringAsFixed(2) ,
                            style: const TextStyle(
                              fontFamily: 'Montserrat',
                              color: Colors.red,
                              fontWeight: FontWeight.bold,
                              fontSize: 36.0,
                              backgroundColor: Colors.white,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(
                        width: MediaQuery.of(context).size.width * 0.6,
                        height: appBar.preferredSize.height,
                        child:
                        FittedBox(
                          fit:BoxFit.contain,
                          child: Text("\u20B9${selectedStockOutwardInvoice2['stockOutwardValue'].toStringAsFixed(2)}/-",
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
                    ])),
              ),
              SizedBox(
                height: (MediaQuery.of(context).size.height -
                    (appBar.preferredSize.height * 4)),
                child: RawKeyboardListener(
                  focusNode: billedProductListFocusNode,
                  onKey: _onEventKey,
                  child: ScrollablePositionedList.builder(
                      itemScrollController:
                          billedProductListViewItemScrollController,
                      itemPositionsListener:
                          billedProductListViewItemPositionsListener,
                      scrollOffsetController:
                          billedProductListViewItemScrollOffsetController,
                      reverse: false,
                      initialScrollIndex: 0,
                      scrollDirection: Axis.vertical,
                      itemCount: productListFromSelectedInvoice2.length,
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
                                    child:

                                    Row(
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
                                                      productListFromSelectedInvoice2[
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
                                                  productListFromSelectedInvoice2[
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
                                                                "\u20B9${productListFromSelectedInvoice2[index]['productPrice']}/-",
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
                                                                productListFromSelectedInvoice2[index]['productBilledQty'].toString(),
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
                                                                '\u20B9'+ (productListFromSelectedInvoice2[index]['productBillAmount'].toString()) + '/-',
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
      ),
    );
  }
}
