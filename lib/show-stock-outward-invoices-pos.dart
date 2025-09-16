import 'package:esc_pos_utils_plus/esc_pos_utils_plus.dart';
import 'package:flutter/cupertino.dart';
import
'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:just_audio/just_audio.dart';
import 'package:ansimart/main.dart';
import 'package:ansimart/request-date.dart';
import 'package:ansimart/request-number.dart';
import 'package:ansimart/show-billed-products-2.dart';
import 'package:ansimart/show-stock-outward-invoices-2.dart';
// import 'package:print_bluetooth_thermal/print_bluetooth_thermal.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:intl/intl.dart';
import 'package:truncate/truncate.dart';

List<dynamic> billedProductList = [];
List<dynamic> stockOutwardInvoiceList = [];

class ShowStockOutwardInvoicesPOS extends StatefulWidget {
  final String title = "KIRANAWALA";

  const ShowStockOutwardInvoicesPOS({super.key});

  @override
  _ShowStockOutwardInvoicesPOSState createState() =>
      _ShowStockOutwardInvoicesPOSState();
}

class _ShowStockOutwardInvoicesPOSState extends State<ShowStockOutwardInvoicesPOS> {
  _ShowStockOutwardInvoicesPOSState() : super();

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

  Map<dynamic, dynamic> productSnapshotMap = {};
  List<dynamic> stockOutwardInvoiceList = [];
  // List<dynamic> billedProductList = [];

  getProductUpdates()
  {
    print('InitState:Retrieving Product List:');

    DatabaseReference ref = FirebaseDatabase.instance.ref().child('stores/KIRANAWALA_STORE_11/products');

// Get the Stream
    Stream<DatabaseEvent> stream = ref.onValue;

// Subscribe to the stream!
    stream.listen((DatabaseEvent databaseEvent) {
      // print('Event Type: ${databaseEvent.type}'); // DatabaseEventType.value;
      // print('Snapshot: ${databaseEvent.snapshot}'); // DataSnapshot
      // print(databaseEvent);
      print('ShowStockOutwardInvoicesPOS -> getProductUpdates -> DatabaseEvent received.');
      if (databaseEvent != null && databaseEvent.snapshot.value != null) {
        productSnapshotMap = databaseEvent.snapshot.value as Map;
        print('ShowStockOutwardInvoicesPOS -> getProductUpdates -> DatabaseEvent Snapshot Available');

        Map<dynamic, dynamic> productDetailsMap = databaseEvent.snapshot.value as Map;
        print('ShowStockOutwardInvoicesPOS -> getProductUpdates -> Snapshot Size:' +  productDetailsMap.length.toString());
      }
      else {
        print('ShowStockOutwardInvoicesPOS -> getProductUpdates -> Products Node not Available:');
      }
    });
  }
  getStockOutwardInvoicesForDate()
  {
    print('InitState:Retrieving Sale Position for Date:' +
        stockOutwardInvoiceStartDateShortFormat);

    DatabaseReference ref = FirebaseDatabase.instance.ref().child('stores/KIRANAWALA_STORE_11/stockOutwardInvoicesByDateAsYYYYMMDD/' + stockOutwardInvoiceStartDateShortFormat);

// Get the Stream
    Stream<DatabaseEvent> stream = ref.onValue;

// Subscribe to the stream!
    stream.listen((DatabaseEvent databaseEvent) {
      // print('Event Type: ${databaseEvent.type}'); // DatabaseEventType.value;
      // print('Snapshot: ${databaseEvent.snapshot}'); // DataSnapshot
      // print(databaseEvent);
      print('ShowStockOutwardInvoicesPOS -> getStockOutwardInvoicesForDate -> DatabaseEvent received.');
      if (databaseEvent != null && databaseEvent.snapshot.value != null) {
        productSnapshotMap = databaseEvent.snapshot.value as Map;
        print('ShowStockOutwardInvoicesPOS -> getStockOutwardInvoicesForDate -> DatabaseEvent Snapshot Available');

        stockOutwardValue = 0;
        stockOutwardInvoiceCount = 0;
        stockOutwardProductCount = 0;
        stockOutwardProductQty = 0;

        // print(databaseEvent.snapshot.value);
        Map<dynamic, dynamic> stockOutwardInvoiceMap = databaseEvent.snapshot.value as Map;
        print('ShowStockOutwardInvoicesPOS -> getStockOutwardInvoicesForDate -> Snapshot Size:' +  stockOutwardInvoiceMap.length.toString());
        // print(stockOutwardInvoiceMap.values.length);

        // singleProductStockOutwardMap.forEach((key, value) {
        //   // print(key);
        //   // print(value);
        //   if(stockOutwardInvoiceMap.containsKey(value['invoiceId']))
        //   {
        //     // print('Invoice already exists:' + value['invoiceId']);
        //     List<dynamic> billedProducts = stockOutwardInvoiceMap[value['invoiceId']]['billedProducts'];
        //     // print(billedProducts);
        //     billedProducts.add(value);
        //
        //     stockOutwardInvoiceMap[value['invoiceId']]['billedProducts'] = billedProducts;
        //
        //     stockOutwardInvoiceMap[value['invoiceId']]['productCount'] = stockOutwardInvoiceMap[value['invoiceId']]['productCount'] + 1;
        //     stockOutwardInvoiceMap[value['invoiceId']]['productBilledQty'] = stockOutwardInvoiceMap[value['invoiceId']]['productBilledQty'] + value['productBilledQty'];
        //     stockOutwardInvoiceMap[value['invoiceId']]['stockOutwardValue'] = stockOutwardInvoiceMap[value['invoiceId']]['stockOutwardValue'] + value['productBillAmount'];
        //
        //   }
        //   else
        //   {
        //     List<dynamic> billedProducts = [];
        //     billedProducts.add(value);
        //     // print(billedProducts);
        //     stockOutwardInvoiceMap[value['invoiceId']] = {
        //       'invoiceId':value['invoiceId'],
        //       'customerId':value['customerId'],
        //       'paymentMode':value['paymentMode'],
        //       'invoiceDate':value['stockOutwardDate'],
        //       'billedProducts': billedProducts,
        //       'productCount':1,
        //       'productBilledQty':value['productBilledQty'],
        //       'stockOutwardValue':value['productBillAmount'],
        //       'invoiceTime':value['invoiceId'].toString().substring(16,22),
        //
        //     };
        //   }
        //
        //   // stockOutwardProductCount = stockOutwardProductCount + 1;
        //   // stockOutwardProductQty = stockOutwardProductQty + value['productBilledQty'];
        //   stockOutwardValue = stockOutwardValue + (value['productBilledQty'] * value['productPrice']);
        //
        // });

        print('ShowStockOutwardInvoicesPOS -> getStockOutwardInvoicesForDate -> No. Of Invoices:' + stockOutwardInvoiceMap.length.toString());
        stockOutwardValue = 0;

        stockOutwardInvoiceMap.forEach((key, value) {
          stockOutwardProductCount = stockOutwardProductCount + int.parse(value['productCount'].toString());
          stockOutwardProductQty = stockOutwardProductQty + double.parse(value['productBilledQty'].toString());
          stockOutwardValue = stockOutwardValue + double.parse(value['stockOutwardValue'].toString());
        });

        stockOutwardInvoiceList = [];
        List<dynamic> tempStockOutwardInvoiceList = [];
        stockOutwardInvoiceList = List.from(stockOutwardInvoiceMap.values);
        // stockOutwardInvoiceMap.forEach((key, value) {
        //   tempStockOutwardInvopm1046
        //   iceList.add(value);
        // });

        // stockOutwardInvoiceList = List.from(tempStockOutwardInvoiceList.reversed);
        // tempStockOutwardInvoiceList.forEach((element) {
        //   print(element['invoiceTime']);
        //   print(
        //       element['invoiceTime'].substring(0, 2) +
        //           element['invoiceTime'].substring(3, 5) +
        //           element['invoiceTime'].substring(6, 8) +
        //           element['invoiceTime'].substring(9, 12));
        // });


        stockOutwardInvoiceList.sort((dynamic a, dynamic b) {
          return (b['invoiceTime'].substring(0, 2) +
              b['invoiceTime'].substring(3, 5) +
              b['invoiceTime'].substring(6, 8) +
              b['invoiceTime'].substring(9, 12))
              .compareTo(
              a['invoiceTime'].substring(0, 2) +
              a['invoiceTime'].substring(3, 5) +
              a['invoiceTime'].substring(6, 8) +
              a['invoiceTime'].substring(9, 12)
          );
        });

        stockOutwardInvoiceCount = stockOutwardInvoiceList.length;

        // FocusScope.of(context).requestFocus(stockOutwardInvoiceListFocusNode);
        // highlightedStockOutwardInvoiceListViewItemIndex = 0;
        // scrollToStockOutwardInvoiceListItem(highlightedStockOutwardInvoiceListViewItemIndex);
        if(showingStockOutwardInvoices) {
          setState(() {

          });
        }
      }
      else {
        print('ShowStockOutwardInvoicesPOS -> getStockOutwardInvoicesForDate -> No Stock Outward Invoices for Selected Period:');
      }
    });
  }

  // getStockOutwardInvoicesForDate()
  // {
  //   print('InitState:Retrieving Sale Position for Date:' +
  //       stockOutwardInvoiceStartDateShortFormat);
  //   FirebaseDatabase.instance
  //       .ref()
  //       .child('stores')
  //       .child('KIRANAWALA_STORE_11')
  //       .child('stockOutwardInvoices')
  //       .orderByChild('invoiceDate')
  //       .equalTo(stockOutwardInvoiceStartDateShortFormat)
  //       .get()
  //       .then((databaseSnapshot) {
  //     if (databaseSnapshot.value != null)
  //     {
  //       // stockOutwardProductCount = 0;
  //       // stockOutwardProductQty = 0;
  //       stockOutwardValue = 0;
  //       stockOutwardInvoiceCount = 0;
  //
  //       // print(databaseSnapshot.value);
  //       Map<dynamic, dynamic> stockOutwardInvoiceMap = databaseSnapshot.value as Map;
  //       print('No. Of Invoices:' + stockOutwardInvoiceMap.length.toString());
  //
  //       stockOutwardInvoiceList = [];
  //       List<dynamic> tempStockOutwardInvoiceList = [];
  //       tempStockOutwardInvoiceList = List.from(stockOutwardInvoiceMap.values);
  //       stockOutwardInvoiceList = List.from(tempStockOutwardInvoiceList.reversed);
  //
  //       stockOutwardInvoiceMap.forEach((key, value) {
  //         // stockOutwardProductCount = stockOutwardProductCount + int.parse(value['productCount'].toString());
  //         // stockOutwardProductQty = stockOutwardProductQty + double.parse(value['productBilledQty'].toString());
  //         stockOutwardValue = stockOutwardValue + double.parse(value['stockOutwardValue'].toString());
  //       });
  //
  //       stockOutwardInvoiceCount = stockOutwardInvoiceList.length;
  //
  //       // print('getStockOutwardInvoicesForDate:Invoice List');
  //       // print(stockOutwardInvoiceList);
  //       print('getStockOutwardInvoicesForDate:Invoice Count:' + stockOutwardInvoiceCount.toString());
  //
  //       FocusScope.of(context).requestFocus(stockOutwardInvoiceListFocusNode);
  //       highlightedStockOutwardInvoiceListViewItemIndex = 0;
  //
  //       setState(() {
  //
  //       });
  //     }
  //     else {
  //       print('No Stock Outward for Selected Period:');
  //     }
  //   });
  // }

  @override
  void initState() {
    WidgetsFlutterBinding.ensureInitialized();
    super.initState();
    // showingProducts = false;

    print('InitState:Retrieving Sale Position for Date:' +
        stockOutwardInvoiceStartDateShortFormat);
    getStockOutwardInvoicesForDate();
    // getProductUpdates();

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
      leading: IconButton(
        icon: Icon(Icons.arrow_back_rounded,),
        onPressed: () {
          showingStockOutwardInvoices = false;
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
                    'OUTWARD INVOICES - LIVE',
                    style: const TextStyle(
                      fontFamily: 'Montserrat',
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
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
                    // .child('stores')
                    // .child('KIRANAWALA_STORE_11')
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

              if (stockOutwardInvoiceList.length > 0) {
                print('Stock Outward Invoice List Index:' + highlightedStockOutwardInvoiceListViewItemIndex.toString());
                // print(stockOutwardInvoiceList[highlightedStockOutwardInvoiceListViewItemIndex]);
                selectedStockOutwardInvoice2 = stockOutwardInvoiceList[highlightedStockOutwardInvoiceListViewItemIndex];
                print(selectedStockOutwardInvoice2);
                String productList = '';
                selectedStockOutwardInvoice2 = stockOutwardInvoiceList[highlightedStockOutwardInvoiceListViewItemIndex];
                productListFromSelectedInvoice2 =
                selectedStockOutwardInvoice2['billedProducts'];
                productListFromSelectedInvoice2.forEach((_cartProduct){
                  productList = productList + truncator(_cartProduct['productName'], 24, CutStrategy()).padLeft(30);
                  productList = productList + truncator(_cartProduct['productPrice'].toString(),6, CutStrategy()).padLeft(6);
                  productList = productList + truncator(_cartProduct['productBilledQty'].toString(),4, CutStrategy()).padLeft(6);
                  productList = productList + truncator(_cartProduct['productBillAmount'].toString(),8, CutStrategy()).padLeft(6);
                  productList = productList + '\n';
                });

                print(productList);

                // PrintBluetoothThermal.connect(macPrinterAddress: '03:BD:88:AB:A1:18').then((connectionStatus){
                //   print('Bluetooth Printer Connection Status:' + connectionStatus.toString());
                //   if(connectionStatus == 'true');
                //   {
                //     print('Connection to Printer Successful');
                //   }
                //   CapabilityProfile.load().then((loadResult) {
                //     print('CapabilityProfile load returned:');
                //     CapabilityProfile profile = loadResult;
                //     print(profile.name);
                //     Generator generator = Generator(PaperSize.mm80, profile);
                //     List<int> bytes = [];
                //     bytes += generator.hr();
                //     bytes += generator.text("KIRANAWALA",
                //         styles: const PosStyles(bold: true,
                //             underline: true,
                //             align: PosAlign.center));
                //     bytes += generator.text("THE MINI SUPERMARKET",
                //         styles: const PosStyles(bold: true,
                //             underline: true,
                //             align: PosAlign.center));
                //     bytes += generator.text("KONDAPUR, 500084",
                //         styles: const PosStyles(bold: true,
                //             underline: true,
                //             align: PosAlign.center));
                //     bytes += generator.text("CONT:7893704037",
                //         styles: const PosStyles(bold: true,
                //             underline: true,
                //             align: PosAlign.center));
                //     bytes += generator.text("GSTIN:36EZDPR0893E1Z4",
                //         styles: const PosStyles(bold: true,
                //             underline: true,
                //             align: PosAlign.center));
                //     bytes += generator.hr();
                //
                //     bytes += generator.hr();
                //     bytes += generator.row([
                //       PosColumn(text: "INVOICE ID:", width: 6),
                //       PosColumn(text: selectedStockOutwardInvoice2['invoiceId'],
                //           width: 6),
                //     ]);
                //
                //     bytes += generator.row([
                //       PosColumn(text: "DATE/TIME:", width: 6),
                //       PosColumn(
                //           text: selectedStockOutwardInvoice2['invoiceDate'] +
                //               '@' + selectedStockOutwardInvoice2['invoiceTime'],
                //           width: 6),
                //     ]);
                //     bytes += generator.hr();
                //
                //     bytes += generator.text(productList,
                //         styles: const PosStyles(bold: true,
                //             underline: true,
                //             align: PosAlign.center));
                //
                //     bytes += generator.hr();
                //     bytes += generator.row([
                //       PosColumn(text: 'No. Of Products:',
                //           width: 10,
                //           styles: PosStyles(bold: true, underline: false)),
                //       PosColumn(
                //           text: selectedStockOutwardInvoice2['productCount']
                //               .toString(),
                //           width: 2,
                //           styles: PosStyles(bold: true, underline: false)),
                //     ]);
                //
                //     bytes += generator.row([
                //       PosColumn(text: 'No. Of Items:',
                //           width: 10,
                //           styles: PosStyles(bold: true, underline: false)),
                //       PosColumn(
                //           text: selectedStockOutwardInvoice2['productBilledQty']
                //               .toString(),
                //           width: 2,
                //           styles: PosStyles(bold: true, underline: false)),
                //     ]);
                //
                //     bytes += generator.row([
                //       PosColumn(text: 'Total Bill Amount:',
                //           width: 10,
                //           styles: PosStyles(bold: true, underline: false)),
                //       PosColumn(
                //           text: selectedStockOutwardInvoice2['stockOutwardValue']
                //               .toString(),
                //           width: 2,
                //           styles: PosStyles(bold: true, underline: false)),
                //     ]);
                //
                //     bytes += generator.emptyLines(6);
                //
                //     // bytes += generator.cut(mode:PosCutMode.full);
                //
                //     PrintBluetoothThermal.writeBytes(bytes);
                //   });
                // });
                }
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


              // showDialog(
              //   context: context,
              //   barrierDismissible: false,
              //   builder: (BuildContext context) {
              //     return AlertDialog(
              //       title: Text(
              //           'FocusScope:Arrow Key Down Pressed.'),
              //       content: Text(
              //           'HighlightedStockOutwardInvoiceListViewItemIndex:' + highlightedStockOutwardInvoiceListViewItemIndex.toString() + '\n' +
              //           'FocusScope:stockOutwardInvoiceListFocusNode.hasFocus:' + stockOutwardInvoiceListFocusNode.hasFocus.toString() + '\n' +
              //           'FocusScope:stockOutwardInvoiceList.length:' + stockOutwardInvoiceList.length.toString() + '\n'
              //       ),
              //       actions: <Widget>[
              //         ElevatedButton(
              //             child: const Text('YES'),
              //             onPressed: () {
              //               Navigator.of(context).pop();
              //             }),
              //         ElevatedButton(
              //             child: const Text('NO'),
              //             onPressed: () {
              //               Navigator.of(context).pop();
              //             }),
              //       ],
              //     );
              //   },
              // );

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

              if(highlightedStockOutwardInvoiceListViewItemIndex == 0)
                {
                  Navigator.of(context).pop();
                }
              if(highlightedStockOutwardInvoiceListViewItemIndex > 0 )
              {
                highlightedStockOutwardInvoiceListViewItemIndex = 0;

                setState(() {
                  scrollToStockOutwardInvoiceListItem(highlightedStockOutwardInvoiceListViewItemIndex);
                });
              }
              return KeyEventResult.handled;
            }
            if (event.isKeyPressed(LogicalKeyboardKey.enter) ||
                event.isKeyPressed(LogicalKeyboardKey.numpadEnter)) {
              if(stockOutwardInvoiceListFocusNode.hasFocus)
                {
                  print('Stock Outward Invoice List Index:' + highlightedStockOutwardInvoiceListViewItemIndex.toString());
                  // print(stockOutwardInvoiceList[highlightedStockOutwardInvoiceListViewItemIndex]);
                  selectedStockOutwardInvoice2 = stockOutwardInvoiceList[highlightedStockOutwardInvoiceListViewItemIndex];
                  print(selectedStockOutwardInvoice2);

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
              RawKeyboardListener(
                onKey:(key){
                },
                focusNode: stockOutwardInvoiceDateFocusNode,
                child:
                SizedBox(
                  height: appBar.preferredSize.height * 1,
                  width: MediaQuery.of(context).size.width,
                  child: Container(
                      child: Row(children: [
                        SizedBox(
                          width: MediaQuery.of(context).size.width * 0.2,
                          height: appBar.preferredSize.height,
                          child:
                          FittedBox(
                            child: Text(stockOutwardInvoiceCount.toStringAsFixed(0),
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
                        SizedBox(
                          width: MediaQuery.of(context).size.width * 0.2,
                          height: appBar.preferredSize.height,
                          child:
                          FittedBox(
                            child: Text(stockOutwardProductQty.toStringAsFixed(2),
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
                        SizedBox(
                          width: MediaQuery.of(context).size.width * 0.6,
                          height: appBar.preferredSize.height,
                          child:FittedBox(
                            child:
                            Text('\u20B9'  + stockOutwardValue.toStringAsFixed(0) + '/-',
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
          ),
              // SizedBox(
              //   width: MediaQuery.of(context).size.width,
              //   height: appBar.preferredSize.height * 1,
              //   child: FittedBox(
              //     fit: BoxFit.contain,
              //     child: Text(
              //       stockOutwardInvoiceCount.toString() + '/' + stockOutwardProductQty.toStringAsFixed(2) + '@' + '\u20B9' + stockOutwardValue.toStringAsFixed(2)  + '/-',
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
                                    height: MediaQuery.of(context).size.height - (appBar.preferredSize.height * 3),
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
                                            itemCount: stockOutwardInvoiceList.length,
                                            itemBuilder: (BuildContext context, int index) {
                                              return InkWell(
                                                  focusColor: Colors.blue,
                                                  hoverColor: Colors.blue,
                                                  onDoubleTap: (){
                                                    print('StockOutwardInvoiceList:Double Tap on Index:' + index.toString());
                                                    print(stockOutwardInvoiceList[index]['billedProducts']);
                                                    highlightedStockOutwardInvoiceListViewItemIndex = index;
                                                    selectedStockOutwardInvoice2 = stockOutwardInvoiceList[highlightedStockOutwardInvoiceListViewItemIndex];
                                                    print(selectedStockOutwardInvoice2);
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
                                                                                      "${stockOutwardInvoiceList[index]['invoiceTime']}",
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
                                                                                      "${stockOutwardInvoiceList[index]['stockOutwardValue'].toStringAsFixed(2)}",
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
                                                                                      "${stockOutwardInvoiceList[index]['productCount']}",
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
                                                                                      "${stockOutwardInvoiceList[index]['productBilledQty'].toStringAsFixed(2)}",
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
                                                                                      "${stockOutwardInvoiceList[index]['paymentMode']}",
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
                                                                                      "${stockOutwardInvoiceList[index]['invoiceId'].substring(0,6)}",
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
