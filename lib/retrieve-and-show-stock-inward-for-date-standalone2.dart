import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_datetime_picker_plus/flutter_datetime_picker_plus.dart';
import 'package:intl/intl.dart';
import 'package:ansimart/request-date-object.dart';
import 'package:ansimart/show-stock-inward-invoices.dart';
import 'package:ansimart/store-admin.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';

import 'add-grn-step-1.dart';
import 'inventory-cleaner.dart';
import 'inventory-manager.dart';
import 'main.dart';
import 'online-store-home.dart';


bool stockInwardSearchByNameEnabled = false;
List<dynamic> stockInwardForDate = [];
Map<String,dynamic> stockInwardForDateMap = {};
List<dynamic> stockInwardForDateFilteredList = [];
Map<String,dynamic> stockInwardForDateFilteredMap = {};
int stockInwardForDateFilteredProductCount = 0;
double stockInwardForDateFilteredProductItemCount = 0;
int stockInwardForDateProductCount = 0;
double stockInwardForDateProductItemCount = 0;
double stockInwardForDateMRPValue = 0;
double stockInwardForDateInwardValue = 0;
double stockInwardForDateFilteredProductMRPValue = 0;
double stockInwardForDateFilteredProductInwardValue = 0;
String stockInwardForDateAsDDMMYYYY = '12042023';


final FocusNode scrollablePositionedListFocusNode = FocusNode();
final ItemScrollController stockInwardForDateFilteredListItemScrollController = ItemScrollController();
final ScrollOffsetController stockInwardForDateFilteredListScrollOffsetController = ScrollOffsetController();
final ItemPositionsListener stockInwardForDateFilteredListItemPositionsListener = ItemPositionsListener.create();

int highlightedStockInwardListViewItemIndex  = 0;
TextEditingController stockInwardForDateSearchTextEditingController = new TextEditingController();
String stockInwardForDateSearchText = '';

FocusNode stockInwardForDateSearchTextFormFieldFocusNode = FocusNode();
FocusNode stockInwardForDateSearchTextInputFocusNode = FocusNode();
FocusNode stockInwardForDateFilteredListFocusNode = FocusNode();

class StockInwardForDateStandAlone extends StatefulWidget {
  const StockInwardForDateStandAlone({super.key});

  @override
  _StockInwardForDateStandAloneState createState() =>
      _StockInwardForDateStandAloneState();
}

class _StockInwardForDateStandAloneState extends State<StockInwardForDateStandAlone> {

  int highlightedStockInwardForDateListItemIndex = 0;
  final GlobalKey<ScaffoldState> _stockInwardForDateScaffoldStateKey = GlobalKey();
  List<GlobalKey> stockInwardForDateFilteredListItemKeys = [];

  retrieveStockInwardForDate(String stockInwardDate)
  {
    if(kDebugMode)
    {
      print('stockInwardForDate:Retrieving Stock Inward For Date:$stockInwardDate');
    }

    stockInwardForDate = [];
    stockInwardForDateProductCount = 0;
    stockInwardForDateProductItemCount = 0;
    stockInwardForDateMRPValue = 0;
    stockInwardForDateInwardValue = 0;

    stockInwardForDateFilteredList = [];
    stockInwardForDateFilteredProductMRPValue = 0;
    stockInwardForDateFilteredProductInwardValue = 0;
    stockInwardForDateFilteredProductCount = 0;
    stockInwardForDateFilteredProductItemCount = 0;


    DatabaseReference ref = FirebaseDatabase.instance.ref('stores/KIRANAWALA_STORE_11/singleProductStockInwardInvoices/');
    // DatabaseReference ref = FirebaseDatabase.instance.ref('singleProductStockInwardInvoices/');


// Get the Stream
    Stream<DatabaseEvent> stream = ref.onValue;

// Subscribe to the stream!
    stream.listen((DatabaseEvent databaseEvent) {
      // print('Event Type: ${databaseEvent.type}'); // DatabaseEventType.value;
      // print('Snapshot: ${databaseEvent.snapshot}'); // DataSnapshot
      // print(databaseEvent);
      if (databaseEvent != null && databaseEvent.snapshot.value != null) {
        // print(databaseEvent.snapshot.value);
        Map<dynamic, dynamic> stockInwardSnapshotMap = databaseEvent.snapshot
            .value as Map;
        stockInwardForDate = [];
        stockInwardForDateProductCount = 0;
        stockInwardForDateProductItemCount = 0;
        stockInwardForDateMRPValue = 0;
        stockInwardForDateInwardValue = 0;
        stockInwardForDateFilteredList = [];
        stockInwardForDateFilteredProductCount = 0;
        stockInwardForDateFilteredProductMRPValue = 0.0;
        stockInwardForDateFilteredProductInwardValue = 0.0;
        stockInwardSnapshotMap.forEach((key, value) {
          if (value['stockInwardDate'].toString().toUpperCase() == stockInwardDate.toUpperCase()) {
            // if (kDebugMode) {
            //   print('${value['productName']}:${value['stockInwardQty']}');
            // }
            var supplier = 'N/A';
            var landingPrice = value['productPrice'].toString();
            var margin = 0.0;
            var marginAsPercent = 0.0;
            if (value['supplier'] != null) {
              supplier = value['supplier'];
            }
            if (value['landingPrice'] != null) {
              landingPrice = value['landingPrice'].toString();
            }

            stockInwardForDateMap[value['stockInwardInvoiceId']] =  {
              'productName': value['productName'].toString(),
              'productPrice': value['productPrice'].toString(),
              'productImageURL': value['productImageURL'].toString(),
              'stockInwardQuantity': value['stockInwardQty'],
              'landingPrice': landingPrice,
              'supplier': supplier,
              'productCode': value['productCode'],
              'productBarCode': value['productBarCode'],
              'productBrand': value['productBrand'],
              'productCategory': value['productCategory'],
              'margin': value['margin'],
              'marginAsPercentage': value['marginAsPercentage'],
              'stockInwardInvoiceId': value['stockInwardInvoiceId'],
              'supplierInvoiceId': value['supplierInvoiceId']
            };

            stockInwardForDate.add(
                {
                  'productName': value['productName'].toString(),
                  'productPrice': value['productPrice'].toString(),
                  'productImageURL': value['productImageURL'].toString(),
                  'stockInwardQuantity': value['stockInwardQty'],
                  'landingPrice': landingPrice,
                  'supplier': supplier,
                  'productCode': value['productCode'],
                  'productBarCode': value['productBarCode'],
                  'productBrand': value['productBrand'],
                  'productCategory': value['productCategory'],
                  'margin': value['margin'],
                  'marginAsPercentage': value['marginAsPercentage'],
                  'stockInwardInvoiceId': value['stockInwardInvoiceId'],
                  'supplierInvoiceId': value['supplierInvoiceId']
                });
            stockInwardForDateMRPValue = stockInwardForDateMRPValue +
                (double.parse(value['productPrice'].toString()) *
                    double.parse(value['stockInwardQty'].toString()));
            if (value['landingPrice'] != null) {
              stockInwardForDateInwardValue = stockInwardForDateInwardValue +
                  (double.parse(value['landingPrice'].toString()) *
                      double.parse(value['stockInwardQty'].toString()));
            }
            else {
              stockInwardForDateInwardValue = stockInwardForDateInwardValue +
                  (value['productPrice'] * value['stockInwardQty']);
            }
            stockInwardForDateProductItemCount =
                stockInwardForDateProductItemCount + value['stockInwardQty'];
          }
        });

        stockInwardForDateProductCount = stockInwardForDate.length;

        // print('StockInwardForDateStandAlone -> stockInwardDate -> ' + stockInwardDate );
        // print('StockInwardForDateStandAlone -> stockInwardForDateProductCount -> ' + stockInwardForDateProductCount.toString() );

        stockInwardForDateFilteredList = stockInwardForDate;
        stockInwardForDateFilteredMap = stockInwardForDateMap;

        stockInwardForDateFilteredProductMRPValue = stockInwardForDateMRPValue;
        stockInwardForDateFilteredProductInwardValue = stockInwardForDateInwardValue;
        stockInwardForDateFilteredProductCount = stockInwardForDateProductCount;
        stockInwardForDateFilteredProductItemCount =
            stockInwardForDateProductItemCount;

        // if (kDebugMode) {
        //   print('StockInwardForDateStandAlone -> stockInwardFilteredResults -> ' + stockInwardForDateFilteredList.length.toString());
        //   print('StockInwardForDateStandAlone -> stockInwardDate -> ' + stockInwardDate );
        //   print('StockInwardForDateStandAlone -> stockInwardForDateProductCount -> ' + stockInwardForDateProductCount.toString() );
        //   print('StockInwardForDateStandAlone -> stockInwardForDateMRPValue -> ' + stockInwardForDateMRPValue.toString() );
        //   print('StockInwardForDateStandAlone -> stockInwardForDateInwardValue -> ' + stockInwardForDateInwardValue.toString() );
        // }

        setState(() {
          FocusScope.of(context).requestFocus(stockInwardForDateSearchTextInputFocusNode);
        });
      }
    });



    // FirebaseDatabase
    //     .instance
    //     .ref()
    //     .child('stores')
    //     .child('KIRANAWALA_STORE_11')
    //     .child('singleProductStockInwardInvoices')
    //     .orderByChild('stockInwardDate')
    //     .equalTo(dateAsDDMMYYYY)
    //     .once()
    //     .then((stockInwardForDateDatabaseEvent) {
    //   if (stockInwardForDateDatabaseEvent.snapshot.value != null) {
    //     if(kDebugMode)
    //     {
    //       print(stockInwardForDateDatabaseEvent.snapshot.value);
    //     }
    //     Map<dynamic, dynamic> stockInwardForDateSnapshotMap = stockInwardForDateDatabaseEvent.snapshot.value as Map;
    //     stockInwardFilteredResults = [];
    //     stockInwardFilteredProductCount = 0;
    //     stockInwardFilteredProductMRPValue = 0.0;
    //     stockInwardFilteredProductInwardValue = 0.0;
    //     stockInwardForDateSnapshotMap.forEach((key, value) {
    //       if (kDebugMode) {
    //         print('${value['productName']}:${value['stockInwardQty']}');
    //       }
    //       var supplier = 'N/A';
    //       var landingPrice = value['productPrice'].toString();
    //       var margin = 0.0;
    //       var marginAsPercent = 0.0;
    //       if(value['supplier'] != null)
    //       {
    //         supplier = value['supplier'];
    //       }
    //       if(value['landingPrice'] != null)
    //       {
    //         landingPrice = value['landingPrice'].toString();
    //       }
    //       stockInwardForDate.add(
    //           {
    //             'productName':value['productName'].toString(),
    //             'productPrice':value['productPrice'].toString(),
    //             'productImageURL':value['productImageURL'].toString(),
    //             'stockInwardQuantity':value['stockInwardQty'],
    //             'landingPrice':landingPrice,
    //             'supplier':supplier,
    //             'productCode':value['productCode'],
    //             'productBarCode':value['productBarCode'],
    //             'productBrand':value['productBrand'],
    //             'productCategory':value['productCategory'],
    //             'margin':value['margin'],
    //             'marginAsPercentage':value['marginAsPercentage'],
    //             'stockInwardInvoiceId':value['stockInwardInvoiceId']
    //           });
    //       stockInwardForDateMRPValue = stockInwardForDateMRPValue + (double.parse(value['productPrice'].toString()) * double.parse(value['stockInwardQty'].toString()));
    //       if(value['landingPrice'] != null) {
    //         stockInwardForDateInwardValue = stockInwardForDateInwardValue + (double.parse(value['landingPrice'].toString()) * double.parse(value['stockInwardQty'].toString()));
    //       }
    //       else
    //         {
    //           stockInwardForDateInwardValue = stockInwardForDateInwardValue +
    //               (value['productPrice'] * value['stockInwardQty']);
    //         }
    //       stockInwardForDateProductItemCount = stockInwardForDateProductItemCount + value['stockInwardQty'];
    //     });
    //
    //     stockInwardForDateProductCount = stockInwardForDate.length;
    //
    //     stockInwardFilteredResults = stockInwardForDate;
    //     stockInwardFilteredProductMRPValue = stockInwardForDateMRPValue;
    //     stockInwardFilteredProductInwardValue = stockInwardForDateInwardValue;
    //     stockInwardFilteredProductCount = stockInwardForDateProductCount;
    //     stockInwardFilteredProductItemCount  = stockInwardForDateProductItemCount;
    //
    //     if(kDebugMode)
    //     {
    //       print(stockInwardFilteredResults);
    //       print(stockInwardFilteredResults.length);
    //       print(stockInwardFilteredProductMRPValue);
    //       print(stockInwardFilteredProductInwardValue);
    //     }
    //     if(kDebugMode) {
    //       print(stockInwardForDateProductCount);
    //       print(stockInwardForDateMRPValue);
    //       print(stockInwardForDateInwardValue);
    //     }
    //
    //     setState(() {
    //
    //     });
    //
    //   }
    //   else
    //     {
    //       if(kDebugMode) {
    //         print('NO STOCK INWARD YET!!');
    //       }
    //       setState(() {
    //
    //       });
    //     }
    // });
  }

  Future scrollToItem(int index) async {
    stockInwardForDateFilteredListItemScrollController.scrollTo(index: index, duration: Duration(seconds: 1));
    // productBarcodeInputFocusNode.requestFocus();
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsFlutterBinding.ensureInitialized();

    stockInwardForDateSearchTextEditingController.text = stockInwardForDateSearchText;

    stockInwardForDateAsDDMMYYYY = DateFormat('dd-MMM-yyyy').format(DateTime.now());
    // stockInwardForDateAsDDMMYYYY = '24-OCT-2024';
    // retrieveStockInwardForDate(stockInwardForDateAsDDMMYYYY.toString().toUpperCase());

    WidgetsBinding.instance?.addPostFrameCallback((_) {
      // do something
      // print("Build Completed");
      FocusScope.of(context).requestFocus(stockInwardForDateSearchTextInputFocusNode);
    });
  }

  Future<void> onEventKey(RawKeyEvent event) async {
    return;
  }

  @override
  Widget build(BuildContext context) {
    stockInwardForDateFilteredListItemKeys = List.generate(stockInwardForDateFilteredList.length, (index) => GlobalKey());

    AppBar appBar = AppBar(
      centerTitle: true,
      title:const Text(
        'STOCK INWARD',
        style:TextStyle(
          fontFamily: 'Montserrat',
          fontSize:18.0,
          fontWeight: FontWeight.bold,
          color:Colors.black,
        ),
      ),
      automaticallyImplyLeading: false,
      // leading: IconButton(
      //     icon:const Icon(Icons.keyboard_backspace),
      //     onPressed:(){
      //       if(stockInwardSearchByNameEnabled)
      //         {
      //           stockInwardSearchByNameEnabled = false;
      //           stockInwardFilteredResults = stockInwardForDate;
      //           stockInwardFilteredProductMRPValue = stockInwardForDateMRPValue;
      //           stockInwardFilteredProductInwardValue = stockInwardForDateInwardValue;
      //           stockInwardFilteredProductCount = stockInwardForDateProductCount;
      //           setState(() {
      //
      //           });
      //         }
      //       else
      //         {
      //           Navigator.of(context).pop();
      //           Navigator.of(context).push<dynamic>(
      //               MaterialPageRoute<dynamic>(
      //                   builder:(BuildContext context){
      //                     return const HomePageListViewSearch();
      //                   }
      //               )
      //           );
      //         }
      //     }
      // ),
      // actions: [
      //   IconButton(
      //     icon:const Icon(Icons.search),
      //     onPressed:(){
      //       Navigator.of(context).push<dynamic>(MaterialPageRoute<dynamic>(
      //           builder:(BuildContext context){
      //             return StockInwardSearchOptions();
      //           })).then((dynamic value){
      //             selectedSupplier = value.toString();
      //             stockInwardFilteredResults  = [];
      //             if (kDebugMode) {
      //               print('Selected Supplier:$selectedSupplier');
      //             }
      //             stockInwardFilteredProductMRPValue = 0.0;
      //             stockInwardFilteredProductInwardValue = 0.0;
      //             stockInwardFilteredProductCount = 0;
      //             stockInwardFilteredProductItemCount = 0;
      //             for (var value in stockInwardForDate) {
      //               if (kDebugMode) {
      //                 print('Checking Stock Inward Entry:');
      //                 print(value);
      //               }
      //               if(value['supplier'].toString().toLowerCase() == selectedSupplier.toString().toLowerCase() )
      //               {
      //                 stockInwardFilteredResults.add(value);
      //                 stockInwardFilteredProductMRPValue = stockInwardFilteredProductMRPValue + ((double.parse(value['productPrice'].toString())) * double.parse(value['stockInwardQuantity'].toString()));
      //                 stockInwardFilteredProductInwardValue = stockInwardFilteredProductInwardValue + ((double.parse(value['landingPrice'].toString())) * double.parse(value['stockInwardQuantity'].toString()));
      //                 stockInwardFilteredProductItemCount = stockInwardFilteredProductItemCount + double.parse(value['stockInwardQuantity'].toString());
      //               }
      //             }
      //             stockInwardFilteredProductCount = stockInwardFilteredResults.length;
      //             if (kDebugMode) {
      //               print(stockInwardFilteredResults);
      //             }
      //             if (kDebugMode) {
      //               print(stockInwardFilteredResults.length);
      //             }
      //             setState(() {
      //
      //             });
      //       });
      //     }
      //   )
      // ],
    );

    return
      FocusScope(
        autofocus: true,
        child: Focus(
        autofocus: true,
        canRequestFocus: true,
        onKey: (data, event) {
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
        if(stockInwardForDateFilteredListFocusNode .hasFocus)
        {
          print('FocusScope:_scrollablePositionedListFocusNode.hasFocus:' + stockInwardForDateFilteredListFocusNode.hasFocus.toString());
          if (stockInwardForDateFilteredList.length > 0)
          {
            highlightedStockInwardForDateListItemIndex = highlightedStockInwardForDateListItemIndex + 1;
            if (highlightedStockInwardForDateListItemIndex == stockInwardForDateFilteredList.length) {
              highlightedStockInwardForDateListItemIndex = 0;
            }
            setState(() {
              scrollToItem(highlightedStockInwardForDateListItemIndex);
            });
          }
        }
        else
        {
          if (stockInwardForDateFilteredList.length > 0)
          {
            FocusScope.of(context).requestFocus(stockInwardForDateFilteredListFocusNode);

            setState(() {
              highlightedStockInwardForDateListItemIndex = 0;
              scrollToItem(highlightedStockInwardForDateListItemIndex);
            });
          }
        }
        print('FocusScope -> Focus ->arrowDown:Handled');
        return KeyEventResult.handled;
      }
      if (event.isKeyPressed(LogicalKeyboardKey.arrowUp)) {
        print('FocusScope:Arrow Key Up Pressed.');
        if(stockInwardForDateFilteredListFocusNode.hasFocus)
        {
          print('FocusScope:_scrollablePositionedListFocusNode.hasFocus:' + stockInwardForDateFilteredListFocusNode.hasFocus.toString());
          if (stockInwardForDateFilteredList.length > 0)
          {
            highlightedStockInwardForDateListItemIndex = highlightedStockInwardForDateListItemIndex - 1;
            if (highlightedStockInwardForDateListItemIndex < 0) {
              highlightedStockInwardForDateListItemIndex = stockInwardForDateFilteredList.length - 1;
            }
            setState(() {
              scrollToItem(highlightedStockInwardForDateListItemIndex);
            });
          }
        }
        else
        {
          if (stockInwardForDateFilteredList.length > 0)
          {
            FocusScope.of(context).requestFocus(stockInwardForDateFilteredListFocusNode);

            highlightedStockInwardForDateListItemIndex = highlightedStockInwardForDateListItemIndex - 1;
            if(highlightedStockInwardForDateListItemIndex < 0)
            {
              highlightedStockInwardForDateListItemIndex = stockInwardForDateFilteredList.length - 1;
            }
            setState(() {
              scrollToItem(highlightedStockInwardForDateListItemIndex);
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
        print('FocusScope:t.stockInwardForDateFilteredListFocusNode.hasFocus:' + stockInwardForDateFilteredListFocusNode.hasFocus.toString());
        print('FocusScope:t.stockInwardForDateSearchTextInputFocusNode.hasFocus:' + stockInwardForDateSearchTextInputFocusNode.hasFocus.toString());
        if(stockInwardForDateFilteredListFocusNode.hasFocus) {

          FocusScope.of(context).requestFocus(stockInwardForDateSearchTextInputFocusNode);

          if(stockInwardForDateFilteredList.length > 0) {
            highlightedStockInwardForDateListItemIndex = 0;

            setState(() {
              scrollToItem(highlightedStockInwardForDateListItemIndex);
            });
          }

        }
        else if(stockInwardForDateSearchTextInputFocusNode.hasFocus)
        {
          print(stockInwardForDateSearchText);
          print(stockInwardForDateSearchTextEditingController.text);
          if(stockInwardForDateSearchText.length >0 )
          {
            stockInwardForDateSearchText = '';
            stockInwardForDateSearchTextEditingController.text = '';
            stockInwardForDateFilteredList = [];

            FocusScope.of(context).requestFocus(stockInwardForDateSearchTextInputFocusNode);
          }
        }

        return KeyEventResult.handled;
      }
      if (event.isKeyPressed(LogicalKeyboardKey.enter) || event.isKeyPressed(LogicalKeyboardKey.numpadEnter)) {
        print('FocusScope -> Focus ->Enter:Handled');
        if(stockInwardForDateFilteredListFocusNode.hasFocus)
        {
          print('FocusScope:_scrollablePositionedListFocusNode.hasFocus:' + stockInwardForDateFilteredListFocusNode.hasFocus.toString());
          print('Highlighted Item Index:' + highlightedStockInwardForDateListItemIndex.toString());
          Navigator.of(context).pop(stockInwardForDateFilteredList[highlightedStockInwardForDateListItemIndex]);
        }
        else
        {
          FocusScope.of(context).requestFocus(stockInwardForDateFilteredListFocusNode);
        }
        return KeyEventResult.handled;
      }
      return KeyEventResult.ignored;
    },
    child:
      Scaffold(
        key: _stockInwardForDateScaffoldStateKey,
        drawer: Drawer(

          child: ListView(
            // Important: Remove any padding from the ListView.
            padding: EdgeInsets.zero,
            children: [
              DrawerHeader(
                decoration: BoxDecoration(color: Colors.blue),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      height:MediaQuery.of(context).size.height * 0.1,
                      alignment: Alignment.center,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(5.0),
                        child: Image.asset('assets/sounds/kiranawala.jpg'),
                      ),
                    ),
                    //These can go here or below the header with the same background color
                    //Divider(height: 1.0, thickness: 1.0, color: Colors.black),
                    Container(
                        alignment: Alignment.center,
                        child: Text("KIRANAWALA")),
                    //...additional header items here
                  ],
                ),
              ),
              ListTile(
                leading: const Icon(
                  Icons.train,
                ),
                title: const Text('ONLINE STORE'),
                onTap: () {
                  Navigator.of(context).pop();
                  Navigator.of(context).push<dynamic>(
                      MaterialPageRoute<dynamic>(
                          builder: (BuildContext context) {
                            return OnlineStoreHome();
                          }
                      )
                  );
                },
              ),
              ListTile(
                  leading: const Icon(
                    Icons.train,
                  ),
                  title: const Text('STORE ADMIN'),
                  onTap: () {
                    Navigator.of(context).pop();
                    Navigator.of(context).push<dynamic>(
                        MaterialPageRoute<dynamic>(
                            builder: (BuildContext context) {
                              return StoreAdmin();
                            }
                        )
                    );
                  }
              ),
              ListTile(
                leading: const Icon(
                  Icons.train,
                ),
                title: const Text('INVENTORY MANAGER'),
                onTap: () {

                  Navigator.of(context).pop();
                  Navigator.of(context).push<dynamic>(
                      MaterialPageRoute<dynamic>(
                          builder:(BuildContext context){
                            return const InventoryManager();
                          }
                      )
                  );
                },
              ),
              ListTile(
                leading: const Icon(
                  Icons.train,
                ),
                title: const Text('INVENTORY CLEANER'),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.of(context).push<dynamic>(
                      MaterialPageRoute<dynamic>(
                          builder:(BuildContext context){
                            return const InventoryCleaner();
                          }
                      )
                  );
                },
              ),

              ListTile(
                leading: const Icon(
                  Icons.train,
                ),
                title: const Text('INVENTORY MANAGER'),
                onTap: () {
                  imProductFound = false;

                  HomePageMode = false;
                  InventoryManagerMode = true;
                  PointOfSaleMode = false;

                  newProductBarCode = 'N/A';
                  newProductSKU = 0;
                  newProductName = 'PRODUCT NAME';
                  newProductPrice = 1.0;
                  newProductImageURL = 'https://firebasestorage.googleapis.com/v0/b/oshop-21421.appspot.com/o/organization%2Fkiranawala.jpg?alt=media&token=07614d66-6dbc-4e09-a2c5-7db7bf4efdad';
                  newProductBrand = 'NO BRAND';
                  newProductCategory = 'NO CATEGORY';

                  newProductBarCodeAvailable = false;
                  newProductNameAvailable = false;
                  newProductPriceAvailable = false;
                  newProductImageAvailable = false;

                  productNameAvailable = false;
                  focusProductBarCodeButton = true;
                  focusProductNameButton = false;
                  focusProductPriceButton = false;
                  focusProductCategoryButton = false;
                  focusProductBrandButton = false;
                  focusAddProductButton = false;
                  focusAddProductImageButton = false;

                  Navigator.pop(context);
                  Navigator.of(context).push<dynamic>(
                      MaterialPageRoute<dynamic>(
                          builder:(BuildContext context){
                            return const InventoryManager();
                          }
                      )
                  );
                },
              ),

              ListTile(
                leading: const Icon(
                  Icons.train,
                ),
                title: const Text('ADD SUPPLIER INVOICE ID'),
                onTap: () {

                  focusGRNSupplierInvoiceIdButtonNode = false;
                  focusGRNSupplierInvoiceAmountButtonNode = false;
                  focusGRNStockInwardAmountButtonNode = false;
                  focusGRNStockInwardProductCountButtonNode = false;
                  focusGRNStockInwardItemQtyButtonNode = false;
                  focusGRNSupplierNameButtonNode = true;
                  focusGRNSupplierInvoiceDateButtonNode = false;
                  focusGRNStockInwardDateButtonNode = false;
                  focusConfirmGRNDetailsButtonNode = false;


                  grnSupplierInvoiceAmount = 0.0;
                  grnStockInwardAmount = 0.0;
                  grnStockInwardProductCount = 0;
                  grnStockInwardItemQty = 0.0;
                  grnSupplierName = 'N/A';
                  grnSupplierInvoiceId = 'N/A';
                  grnSupplierInvoiceDate = 'N/A';
                  grnStockInwardDate = 'N/A';

                  Navigator.pop(context);
                  Navigator.of(context).push<dynamic>(
                      MaterialPageRoute<dynamic>(
                          builder:(BuildContext context){
                            return const AddGRNStep1();
                          }
                      )
                  );
                },
              ),
              ListTile(
                leading: const Icon(
                  Icons.train,
                ),
                title: const Text('SHOW SUPPLIER INVOICES'),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.of(context).push<dynamic>(
                      MaterialPageRoute<dynamic>(
                          builder:(BuildContext context){
                            return ShowStockInwardInvoices();
                          }
                      )
                  );
                },
              ),
            ],
          ),
        ),
        appBar: AppBar(
          automaticallyImplyLeading: false,
          centerTitle: true,
          title: const Text('KIRANAWALA',
            style: TextStyle(
                fontFamily: 'Montserrat',
                fontWeight: FontWeight.bold,
                color:Colors.white
            ),
          ),

          actions: <Widget>[
            InkWell(
              onTap: (){
                _stockInwardForDateScaffoldStateKey.currentState!.openDrawer();
              },
              child: const Icon(
                Icons.menu,
              ),
            ),
            // IconButton(
            //   tooltip: 'Search',
            //   icon: const Icon(Icons.menu),
            //   onPressed: () {
            //     // Navigator.of(context).pop();
            //     // Navigator.of(context).push<dynamic>(MaterialPageRoute<dynamic>(
            //     //     builder:(BuildContext context){
            //     //       return const ScanRetrieveAndShowBarCodeResults();                                                                                                                                                                                                             const ScanRetrieveAndShowBarCodeResults();
            //     //     })
            //     // );
            //     Navigator.of(context).push<dynamic>(MaterialPageRoute<dynamic>(builder:(BuildContext context){
            //       return const BarCodeScanner();
            //     })).then((dynamic value){
            //       if (kDebugMode) {
            //         print(value);
            //         print(value.rawContent);
            //       }
            //       if(value.type != ResultType.Error)
            //       {
            //           barCodeToSearch = value.rawContent;
            //           Navigator.push<dynamic>(context,
            //               MaterialPageRoute<dynamic>(builder: (BuildContext context) {
            //                 return const RetrieveAndShowBarCodeResults();
            //               }));
            //       }
            //       else
            //       {
            //         setState(() {
            //           retrievingProductDetails = false;
            //           Navigator.of(context).pop();
            //         });
            //       }
            //     });
            //   }
            // ),
            // IconButton(
            //     tooltip: 'Search',
            //     icon: const Icon(Icons.edit_rounded),
            //     onPressed: () {
            //       // Navigator.of(context).pop();
            //       // Navigator.of(context).push<dynamic>(MaterialPageRoute<dynamic>(
            //       //     builder:(BuildContext context){
            //       //       return const ScanRetrieveAndShowBarCodeResults();                                                                                                                                                                                                             const ScanRetrieveAndShowBarCodeResults();
            //       //     })
            //       // );
            //       Navigator.of(context).push<dynamic>(
            //           MaterialPageRoute<dynamic>(builder: (BuildContext context) {
            //             return const AddProductRequestBarCode();
            //           })).then((dynamic value){
            //         if (kDebugMode) {
            //           print(value);
            //         }
            //         barCodeToSearch = value;
            //         if(barCodeToSearch.isNotEmpty)
            //         {
            //           Navigator.push<dynamic>(context,
            //               MaterialPageRoute<dynamic>(builder: (BuildContext context) {
            //                 return const RetrieveAndShowBarCodeResults();
            //               }));
            //         }
            //         else
            //         {
            //           setState(() {
            //             retrievingProductDetails = false;
            //             Navigator.of(context).pop();
            //           });
            //         }
            //       });
            //     }
            // ),
            IconButton(
                tooltip: 'Search',
                icon: const Icon(Icons.search),
                onPressed: () {
                  imProductFound = false;
                  HomePageMode = false;
                  InventoryManagerMode = true;
                  PointOfSaleMode = false;
                  Navigator.of(context).pop(null);
                  Navigator.of(context).push<dynamic>(
                      MaterialPageRoute(builder: (BuildContext context) {
                        return InventoryManager();
                      }
                      ));
                }
            ),
          ],
        ),
      body: SingleChildScrollView(
        child: Column(
          children:<Widget> [
              SizedBox(
                height: appBar.preferredSize.height,
                child:
                RawKeyboardListener(
                  onKey:(key){
                  },
                  focusNode: stockInwardForDateSearchTextFormFieldFocusNode,
                  child: TextFormField(
                    focusNode: stockInwardForDateSearchTextInputFocusNode,
                    controller: stockInwardForDateSearchTextEditingController,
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
                            fontSize: 24.0,
                            fontWeight: FontWeight.bold)),
                    onChanged: (value){
                      if (kDebugMode) {
                        print(value);
                      }
                      if(value.isNotEmpty)
                      {
                        stockInwardForDateSearchText = value.toString();
                        stockInwardForDateFilteredList = [];
                        stockInwardForDateFilteredProductCount = 0;
                        stockInwardForDateFilteredProductItemCount = 0;
                        stockInwardForDateFilteredProductMRPValue = 0;
                        stockInwardForDateFilteredProductInwardValue = 0;
                        // if (kDebugMode) {
                        //   print(stores);
                        // }
                        for (var x in stockInwardForDate) {
                          if(
                          x['productName'].toLowerCase().contains(stockInwardForDateSearchText.toLowerCase())
                              || x['supplier'].toLowerCase().contains(stockInwardForDateSearchText.toLowerCase())
                              || x['supplierInvoiceId'].toLowerCase().contains(stockInwardForDateSearchText.toLowerCase())
                              || x['productBarCode'].toLowerCase().contains(stockInwardForDateSearchText.toLowerCase())
                          )
                          {
                            stockInwardForDateFilteredList.add(x);
                            stockInwardForDateFilteredProductCount = stockInwardForDateFilteredProductCount + 1;
                            stockInwardForDateFilteredProductItemCount = stockInwardForDateFilteredProductItemCount + double.parse(x['stockInwardQuantity'].toString());
                            stockInwardForDateFilteredProductMRPValue = stockInwardForDateFilteredProductMRPValue +
                                (double.parse(x['productPrice'].toString()) * double.parse(x['stockInwardQuantity'].toString()));
                            stockInwardForDateFilteredProductInwardValue = stockInwardForDateFilteredProductInwardValue +
                                (double.parse(x['landingPrice'].toString()) * double.parse(x['stockInwardQuantity'].toString()));
                          }
                        }
                        if (kDebugMode) {
                          print('StockInwardForDateStandAlone -> stockInwardFilteredResults -> ' + stockInwardForDateFilteredList.length.toString());
                          print('StockInwardForDateStandAlone -> stockInwardDate -> ' + stockInwardForDateAsDDMMYYYY );
                          print('StockInwardForDateStandAlone -> stockInwardForDateProductCount -> ' + stockInwardForDateFilteredProductCount.toString() );
                          print('StockInwardForDateStandAlone -> stockInwardForDateProductItemCount -> ' + stockInwardForDateFilteredProductItemCount.toString() );
                          print('StockInwardForDateStandAlone -> stockInwardForDateMRPValue -> ' + stockInwardForDateFilteredProductMRPValue.toString() );
                          print('StockInwardForDateStandAlone -> stockInwardForDateInwardValue -> ' + stockInwardForDateFilteredProductInwardValue.toString() );
                        }
                      }
                      else
                      {
                        stockInwardForDateFilteredList = stockInwardForDate;
                      }
                      setState(() {

                      });
                    },
                    onFieldSubmitted: (value) {
                      FocusScope.of(context).requestFocus(stockInwardForDateSearchTextInputFocusNode);
                    },
                  ),
                )
              ),
            SizedBox(
              height: appBar.preferredSize.height,
              child: Row(
                children: [
                  Expanded(
                    flex:8,
                child:ElevatedButton(
                    onPressed:() {
                      Navigator.of(context).push<dynamic>(
                        MaterialPageRoute(builder: (BuildContext context) {
                          return RequestDateObject();
                        }
                      )).then((value){
                          print('Returned Object From RequestDataObject:');
                          print(value);
                          stockInwardForDateAsDDMMYYYY = value['day'].toString() + '-' + monthNumtoString[value['month']]!+ '-' + value['year'].toString();
                          print('stockInwardForDateAsDDMMYYYY:' + stockInwardForDateAsDDMMYYYY.toString());
                          stockInwardForDateFilteredProductCount = 0;
                          stockInwardForDateFilteredProductItemCount = 0;
                          stockInwardForDateFilteredProductMRPValue = 0;
                          stockInwardForDateFilteredProductInwardValue = 0;

                          stockInwardForDateFilteredList = [];
                          retrieveStockInwardForDate(stockInwardForDateAsDDMMYYYY);

                          if (kDebugMode) {
                            print(stockInwardForDateAsDDMMYYYY);
                          }
                          setState(() {

                          });
                        });
                    },
                    child:Text(stockInwardForDateAsDDMMYYYY)
                  )),
                  Expanded(
                      flex:4,
                      child: Center(child: Text('\u20B9$stockInwardForDateFilteredProductMRPValue/-'))),
                  Expanded(
                    flex:8,
                      child: Center(child: Text('$stockInwardForDateFilteredProductCount/$stockInwardForDateFilteredProductItemCount@\u20B9' + stockInwardForDateFilteredProductInwardValue.toStringAsFixed(0) + '/-'))),
                ],
              ),
            ),
            SizedBox(
              height: MediaQuery.of(context).size.height - (appBar.preferredSize.height * 3),
              child: RawKeyboardListener
                (
                focusNode: stockInwardForDateFilteredListFocusNode,
                onKey: onEventKey,
                child: ScrollablePositionedList.builder(
                    itemScrollController: stockInwardForDateFilteredListItemScrollController,
                    itemPositionsListener: stockInwardForDateFilteredListItemPositionsListener,
                    scrollOffsetController: stockInwardForDateFilteredListScrollOffsetController,
                    reverse: false,
                    initialScrollIndex: 0,
                    scrollDirection: Axis.vertical,
                    itemCount: stockInwardForDateFilteredList.length,
                    itemBuilder: (BuildContext context, int index) {
                      return InkWell(
                          focusColor: Colors.blue,
                          hoverColor: Colors.blue,
                          onTap: (){
                            print('clicked item $index');
                            highlightedStockInwardListViewItemIndex = stockInwardForDateFilteredList.length - index - 1;
                            print(stockInwardForDateFilteredList[stockInwardForDateFilteredList.length - index - 1]);
                            print(stockInwardForDateFilteredList[stockInwardForDateFilteredList.length - index - 1]['stockInwardInvoiceId']);

                            setState(() {

                            });
                          },
                          child:
                          Container(
                            margin: const EdgeInsets.all(2.0),
                            decoration: BoxDecoration(
                                color: (highlightedStockInwardForDateListItemIndex == index && stockInwardForDateFilteredListFocusNode.hasFocus)
                                    ? Colors.lightGreen:((highlightedStockInwardForDateListItemIndex == index)?Colors.blue:Colors.white),
                                // color:(_scrollablePositionedListFocusNode.hasFocus && highlightedListViewItemIndex == index) ? Colors.blue:Colors.white,
                                borderRadius:
                                const BorderRadius.all(Radius.circular(5.0)),
                                border: Border.all(color: Colors.blueGrey)),
                            child: Column(
                              children: [
                                SizedBox(
                                  height: 160,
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
                                                image: NetworkImage(stockInwardForDateFilteredList[stockInwardForDateFilteredList.length - index - 1]['productImageURL']),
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
                                                  stockInwardForDateFilteredList[stockInwardForDateFilteredList.length -
                                                    index -
                                                    1]
                                                    ['productName']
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
                                              height: 60,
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
                                                              "\u20B9${stockInwardForDateFilteredList[stockInwardForDateFilteredList.length - index - 1]['landingPrice']}/-",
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
                                                  Expanded(
                                                    flex: 4,
                                                    child: Padding(
                                                      padding:
                                                      const EdgeInsets.all(2.0),
                                                      child: Container(
                                                        //margin: new EdgeInsets.only(left: 46.0),
                                                        decoration: BoxDecoration(
                                                            shape: BoxShape.rectangle,
                                                            borderRadius:
                                                            BorderRadius.circular(
                                                                4.0),
                                                            border: Border.all(
                                                                color: Colors.black),
                                                            color: Colors.white),
                                                        child: Center(
                                                          child: FittedBox(
                                                            fit: BoxFit.contain,
                                                            child: Text(
    stockInwardForDateFilteredList[stockInwardForDateFilteredList
                                                                  .length -
                                                                  index -
                                                                  1]
                                                                  ['stockInwardQuantity']
                                                                  .toStringAsFixed(2),
                                                              style: const TextStyle(
                                                                fontFamily:
                                                                'Montserrat',
                                                                color: Colors.black,
                                                                fontWeight:
                                                                FontWeight.bold,
                                                                fontSize: 36.0,
                                                                backgroundColor: Colors.white,
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  Expanded(
                                                      flex: 6,
                                                      child: Padding(
                                                        padding:
                                                        const EdgeInsets.all(2.0),
                                                        child: Container(
                                                          //margin: new EdgeInsets.only(left: 46.0),
                                                          decoration: BoxDecoration(
                                                              shape:
                                                              BoxShape.rectangle,
                                                              borderRadius:
                                                              BorderRadius
                                                                  .circular(8.0),
                                                              border: Border.all(
                                                                  color:
                                                                  Colors.black),
                                                              color: Colors.lightGreen),
                                                          child: Center(
                                                            child: FittedBox(
                                                              fit: BoxFit.contain,
                                                              child: Text(
                                                                '\u20B9${(double.parse(stockInwardForDateFilteredList[stockInwardForDateFilteredList.length - index - 1]['landingPrice'].toString()) * double.parse(stockInwardForDateFilteredList[stockInwardForDateFilteredList.length - index - 1]['stockInwardQuantity'].toString())).toStringAsFixed(2)}/-',
                                                                style:
                                                                const TextStyle(
                                                                  fontFamily:
                                                                  'Montserrat',
                                                                  color: Colors.black,
                                                                  fontWeight:
                                                                  FontWeight.bold,
                                                                  fontSize: 36.0,
                                                                  // backgroundColor: Colors.white,
                                                                ),
                                                              ),
                                                            ),

                                                            // Text(
                                                            //   "\u20B9${cartProducts[cartProducts
                                                            //       .length -
                                                            //       index - 1]
                                                            //       .productPrice *
                                                            //       cartProducts[cartProducts
                                                            //           .length -
                                                            //           index - 1]
                                                            //           .qtyInCart}/-",
                                                            //   style: const TextStyle(
                                                            //       color: Colors
                                                            //           .black,
                                                            //       fontSize: 24.0,
                                                            //       fontWeight: FontWeight
                                                            //           .bold,
                                                            //       fontFamily: "Montserrat"),),
                                                          ),
                                                        ),
                                                      )),
                                                ],
                                              ),
                                            ),
                                          ),
                                          Expanded(
                                            flex: 2,
                                            child: SizedBox(
                                              height: 60,
                                              child: Row(
                                                children: [
                                                  Expanded(
                                                    child: Row(
                                                        children:[
                                                          Expanded(
                                                            flex:2,
                                                            child:
                                                            IconButton(
                                                              style: ButtonStyle(
                                                                  backgroundColor: MaterialStatePropertyAll(Colors.white)
                                                              ),
                                                              icon:Icon(Icons.delete_forever_rounded),
                                                              onPressed: () {

                                                                print('clicked item $index');
                                                                highlightedStockInwardListViewItemIndex = stockInwardForDateFilteredList.length - index - 1;
                                                                print(stockInwardForDateFilteredList[stockInwardForDateFilteredList.length - index - 1]);
                                                                print(stockInwardForDateFilteredList[stockInwardForDateFilteredList.length - index - 1]['stockInwardInvoiceId']);
                                                                String selectedSingleProductStockInwardInvoiceId =  stockInwardForDateFilteredList[stockInwardForDateFilteredList.length - index - 1]['stockInwardInvoiceId'];
                                                                print(selectedSingleProductStockInwardInvoiceId);

                                                                showDialog(
                                                                  context: context,
                                                                  barrierDismissible: false,
                                                                  builder: (BuildContext context) {
                                                                    return AlertDialog(
                                                                        title: const Text('REMOVING STOCK INVOICE ENTRY FOR THE SELECTED PRODUCT'),
                                                                      content: const Text('ARE YOU SURE?'),
                                                                      actions: <Widget>[
                                                                        ElevatedButton(
                                                                            child: const Text('YES'),
                                                                            onPressed: () {
                                                                              FirebaseDatabase
                                                                                  .instance
                                                                                  .ref()
                                                                                  .child('stores')
                                                                                  .child('KIRANAWALA_STORE_11')
                                                                                  .child('singleProductStockInwardInvoices')
                                                                                  .child(selectedSingleProductStockInwardInvoiceId)
                                                                                  .remove()
                                                                                  .then((value){
                                                                                    print('Removed Selected Invoice Entry from singleProductStockInwardInvoices :' + selectedSingleProductStockInwardInvoiceId);
                                                                                    stockInwardForDateFilteredList = [];
                                                                                    stockInwardForDateFilteredMap.remove(selectedSingleProductStockInwardInvoiceId);
                                                                                    stockInwardForDateFilteredMap.forEach((key, value) {
                                                                                        stockInwardForDateFilteredList.add(value);
                                                                                    });
                                                                                Navigator.of(context).pop();
                                                                                  });
                                                                                setState(() {

                                                                                });
                                                                              }),
                                                                              // setState(() {
                                                                              //   clearCartEnabled = true;
                                                                              // });

                                                                              // if(clearCartEnabled)
                                                                              // {
                                                                              //   cartProducts.clear();
                                                                              //   cartProductMap = {};
                                                                              //   cartTotal = 0.0;
                                                                              //   cartProductCount = 0;
                                                                              //   cartItemQty = 0.0;
                                                                              //   Navigator.of(context).pop();
                                                                              //   setState(() {
                                                                              //   });
                                                                              // }
                                                                            // }),
                                                                        ElevatedButton(
                                                                            child: const Text('NO'),
                                                                            onPressed: () {
                                                                              Navigator.of(context).pop();
                                                                            }),
                                                                      ],
                                                                    );
                                                                  },
                                                                );
                                                              },
                                                            ),
                                                          ),
                                                          Expanded(
                                                            flex: 2,
                                                            child: Text(
                                                              stockInwardForDateFilteredList[stockInwardForDateFilteredList.length - index - 1]['stockInwardQuantity'].toString(),
                                                              style: const TextStyle(
                                                                  color: Colors.black,
                                                                  fontWeight: FontWeight.bold,
                                                                  fontSize: 16.0,
                                                                  fontFamily: "Montserrat"),
                                                            ),
                                                          ),
                                                          Expanded(
                                                            flex: 4,
                                                            child: Text(
                                                              (double.parse(stockInwardForDateFilteredList[stockInwardForDateFilteredList.length - index - 1]
                                                              ['landingPrice'].toString()) * double.parse(stockInwardForDateFilteredList[stockInwardForDateFilteredList.length - index - 1]['stockInwardQuantity'].toString())).toStringAsFixed(2),
                                                              style: const TextStyle(
                                                                  color: Colors.black,
                                                                  fontWeight: FontWeight.bold,
                                                                  fontSize: 16.0,
                                                                  fontFamily: "Montserrat"),
                                                            ),
                                                          ),
                                                        ]),
                                                  ),
                                                  Expanded(
                                                    child: Row(
                                                        children:[
                                                          Expanded(
                                                            flex: 4,
                                                            child: Text(
                                                              '\u20B9' + stockInwardForDateFilteredList[stockInwardForDateFilteredList.length - index - 1]['margin'].toString() + '/-',
                                                              style: const TextStyle(
                                                                  color: Colors.black,
                                                                  fontWeight: FontWeight.bold,
                                                                  fontSize: 16.0,
                                                                  fontFamily: "Montserrat"),
                                                            ),
                                                          ),
                                                          Expanded(
                                                            flex: 4,
                                                            child: Text(
                                                              stockInwardForDateFilteredList[stockInwardForDateFilteredList.length - index - 1]['marginAsPercentage'].toString() + '%',
                                                              style: const TextStyle(
                                                                  color: Colors.black,
                                                                  fontWeight: FontWeight.bold,
                                                                  fontSize: 16.0,
                                                                  fontFamily: "Montserrat"),
                                                            ),
                                                          ),
                                                        ]),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                          Expanded(
                                            flex: 2,
                                            child: SizedBox(
                                              height: 60,
                                              child: Row(
                                                children: [
                                                  Expanded(
                                                    child:
                                                      Row(
                                                        children:[
                                                          Expanded(
                                                            flex: 2,
                                                            child: Text(
                                                              stockInwardForDateFilteredList[stockInwardForDateFilteredList.length - index - 1]['supplierInvoiceId'].toString(),
                                                              style: const TextStyle(
                                                                  color: Colors.black,
                                                                  fontWeight: FontWeight.bold,
                                                                  fontSize: 16.0,
                                                                  fontFamily: "Montserrat"),
                                                            ),
                                                          ),
                                                          Expanded(
                                                            flex: 2,
                                                            child: Text(
                                                              stockInwardForDateFilteredList[stockInwardForDateFilteredList.length - index - 1]['supplier'].toString(),
                                                              style: const TextStyle(
                                                                  color: Colors.black,
                                                                  fontWeight: FontWeight.bold,
                                                                  fontSize: 16.0,
                                                                  fontFamily: "Montserrat"),
                                                            ),
                                                          ),
                                                        ]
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
            ),
          ]
        ),
      ),
    )
  )
);
  }
}
