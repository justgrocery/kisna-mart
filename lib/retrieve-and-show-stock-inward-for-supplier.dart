import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:ansimart/main.dart';
import 'package:ansimart/request-date-as-datetime.dart';
// import 'package:date_picker_plus/date_picker_plus.dart';
import 'package:intl/intl.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';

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

class StockInwardForSupplier extends StatefulWidget {
  const StockInwardForSupplier({super.key});

  @override
  _StockInwardForSupplierState createState() => _StockInwardForSupplierState();
}

class _StockInwardForSupplierState extends State<StockInwardForSupplier> {

  retrieveStockInwardForDate(String stockInwardDate) {
    if (kDebugMode) {
      print(
          'stockInwardForDate:Retrieving Stock Inward For Date:$stockInwardDate');
    }

    searchTextInput = '';

    stockInwardForDate = [];
    stockInwardForDateProductCount = 0;
    stockInwardForDateProductItemQty = 0;
    stockInwardForDateMRPValue = 0;
    stockInwardForDateInwardValue = 0;

    stockInwardFilteredResults = [];
    stockInwardFilteredProductMRPValue = 0;
    stockInwardFilteredProductInwardValue = 0;
    stockInwardFilteredProductCount = 0;
    stockInwardFilteredProductItemQty = 0;

    stockInwardAggregatesBySupplier = Map();
    stockInwardForDateBySupplier = Map<String, List<dynamic>>();


    FirebaseDatabase.instance
        .ref()
        .child('stores')
        .child('KIRANAWALA_STORE_11')
        .child('singleProductStockInwardInvoices/')
        .orderByChild('supplier')
        .equalTo(selectedSupplierToShowStockInwards)
        .get()
        .then((DataSnapshot dataSnapshot) {
      if (dataSnapshot != null && dataSnapshot.value != null) {
        // print(dataSnapshot.value);
        Map<dynamic, dynamic> stockInwardSnapshotMap =
            dataSnapshot.value as Map;
        stockInwardForDateMap = {};
        stockInwardForDate = [];
        stockInwardForDateProductCount = 0;
        stockInwardForDateProductItemQty = 0;
        stockInwardForDateMRPValue = 0;
        stockInwardForDateInwardValue = 0;
        stockInwardFilteredResults = [];
        stockInwardFilteredProductCount = 0;
        stockInwardFilteredProductMRPValue = 0.0;
        stockInwardFilteredProductInwardValue = 0.0;
        supplierStockInwardAggregates = [];
        stockInwardForDateBySupplier = {};
        stockInwardSnapshotMap.forEach((key, value) {
            if (kDebugMode) {
              print('${value['productName']}:${value['stockInwardQty']}');
            }
            //
            // print(value);
            var supplier = 'N/A';
            var supplierInvoiceId = 'NOSUPLIERINVOICEID';
            var stockInwardInvoiceId = 'NOSTOCKINWARDINVOICEID';
            var landingPrice = value['productPrice'].toString();
            var margin = 0.0;
            var marginAsPercent = 0.0;


            if (value['supplier'] != null) {
              supplier = value['supplier'];
            }

            if (value['supplierInvoiceId'] != null) {
              supplierInvoiceId = value['supplierInvoiceId'];
            }

            if (value['landingPrice'] != null) {
              landingPrice = value['landingPrice'].toString();
            }

            if(value['stockInwardInvoiceId'] != null && value['stockInwardDate'] != null && value['supplierInvoiceId'] != null)
              {
                // var stockInwardDate = value['stockInwardDate'];
                // print('Stock Inward Date:' + stockInwardDate);
                // print('Stock Inward Entry:');
                // print(value);

                if (stockInwardAggregatesBySupplier[value['stockInwardDate']] != null) {
                  dynamic stockInwardForSupplier =
                  stockInwardAggregatesBySupplier[value['stockInwardDate']];
                  stockInwardForSupplier['stockInwardInvoiceValue'] =
                      stockInwardForSupplier['stockInwardInvoiceValue'] +
                          (double.parse(value['landingPrice'].toString()) *
                              double.parse(value['stockInwardQty'].toString()));

                  stockInwardAggregatesBySupplier[value['stockInwardDate']] =
                      stockInwardForSupplier;
                } else {
                  stockInwardAggregatesBySupplier[value['stockInwardDate']] = {
                    'date': value['stockInwardDate'],
                    'stockInwardInvoiceValue':
                    double.parse(value['landingPrice'].toString()) *
                        double.parse(value['stockInwardQty'].toString())
                  };
                }

                if(stockInwardForSupplierByDate[value['stockInwardDate']] != null)
                {
                  print('Entry Available For Date' + value['stockInwardDate']);
                }
                else
                  {
                    print('Entry Not Available For Date' + value['stockInwardDate']);
                    List<dynamic> stockInwardForDateList = [];
                    stockInwardForDateList.add(value);
                    stockInwardForSupplierByDate[value['stockInwardDate']] = stockInwardForDateList;
                    print(stockInwardForSupplierByDate);
                  }
                // if (stockInwardForSupplierByDate[value['stockInwardDate']] != null) {
                //   List? stockInwardByDate =
                //   stockInwardForSupplierByDate[value['stockInwardDate']];
                //   stockInwardByDate?.add(value);
                //   stockInwardForSupplierByDate[value['stockInwardDate']]  = stockInwardByDate!;
                //
                // } else {
                //   List<dynamic> stockInwardByDate = [];
                //   stockInwardByDate.add(value);
                //
                //   stockInwardForSupplierByDate[value['stockInwardDate']]  = stockInwardByDate!;
                // }

                stockInwardForDateMap[value['stockInwardInvoiceId']] = {
                  'productName': value['productName'].toString(),
                  'productPrice': value['productPrice'].toString(),
                  'productImageURL': value['productImageURL'].toString(),
                  'stockInwardQuantity': value['stockInwardQty'],
                  'landingPrice': landingPrice,
                  'supplier': supplier,
                  'supplierInvoiceId': supplierInvoiceId,
                  'productCode': value['productCode'],
                  'productBarCode': value['productBarCode'],
                  'productBrand': value['productBrand'],
                  'productCategory': value['productCategory'],
                  'margin': value['margin'],
                  'marginAsPercentage': value['marginAsPercentage'],
                  'stockInwardInvoiceId': value['stockInwardInvoiceId'],
                  'stockInwardDate':value['stockInwardDate']
                };
              }


            print(stockInwardForSupplierByDate);


            stockInwardForDateMRPValue = stockInwardForDateMRPValue +
                (double.parse(value['productPrice'].toString()) *
                    double.parse(value['stockInwardQty'].toString()));
            if (value['landingPrice'] != null) {
              stockInwardForDateInwardValue = stockInwardForDateInwardValue +
                  (double.parse(value['landingPrice'].toString()) *
                      double.parse(value['stockInwardQty'].toString()));
            } else {
              stockInwardForDateInwardValue = stockInwardForDateInwardValue +
                  (value['productPrice'] * value['stockInwardQty']);
            }
            stockInwardForDateProductItemQty =
                stockInwardForDateProductItemQty + value['stockInwardQty'];
        });

        // print(stockInwardAggregatesBySupplier);

        stockInwardForDate = [];
        stockInwardForDateMap.forEach((key, value) {
          stockInwardForDate.add(value);
        });

        stockInwardForDateProductCount = stockInwardForDate.length;

        stockInwardFilteredResults = stockInwardForDate;
        stockInwardFilteredProductMRPValue = stockInwardForDateMRPValue;
        stockInwardFilteredProductInwardValue = stockInwardForDateInwardValue;
        stockInwardFilteredProductCount = stockInwardForDateProductCount;
        stockInwardFilteredProductItemQty = stockInwardForDateProductItemQty;


        // if (kDebugMode) {
        //   print(stockInwardFilteredResults);
        //   print(stockInwardFilteredResults.length);
        //   print(stockInwardFilteredProductMRPValue);
        //   print(stockInwardFilteredProductInwardValue);
        // }
        // if (kDebugMode) {
        //   print(stockInwardForDateProductCount);
        //   print(stockInwardForDateMRPValue);
        //   print(stockInwardForDateInwardValue);
        // }
        setState(() {});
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

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    showInvoicedProductsEnabled = true;
    stockInwardDate =
        DateFormat('dd-MMM-yyyy').format(DateTime.now()).toUpperCase();
    print(stockInwardDate);
    retrieveStockInwardForDate(selectedSupplier);
  }

  Future<void> onEventKey(RawKeyEvent event) async {
    return;
  }

  @override
  Widget build(BuildContext context) {
    AppBar appBar = AppBar(
      centerTitle: true,
      title:  Row(
    children: [
    Expanded(
    flex: 8,
        child: ElevatedButton(
            onPressed: (){},
            // {
            //   showDatePickerDialog(
            //     context: context,
            //     minDate: DateTime(2024, 06, 01),
            //     maxDate: DateTime.now(),
            //   ).then((value) {
            //     print(value);
            //     DateTime? selectedDate = value;
            //     stockInwardDate = DateFormat('dd-MMM-yyyy')
            //         .format(selectedDate!)
            //         .toUpperCase();
            //     setState(() {});
            //   });
            // },
            child: Text(stockInwardDate))),
        Expanded(
    flex: 4,
    child: IconButton(
      icon: Icon(Icons.refresh),
      color: Colors.black,
      onPressed: () {
        print(
            'Selected Stock Inward Date: ' + stockInwardDate);
        print('Retrieving Stock Inward Details For Date: ' +
            stockInwardDate);
        stockInwardForDate = [];
        stockInwardFilteredProductMRPValue = 0;
        stockInwardFilteredProductCount = 0;
        stockInwardFilteredProductInwardValue = 0;
        stockInwardFilteredProductItemQty = 0;
        stockInwardFilteredResults = [];
        showInvoicedProductsEnabled = true;

        showSupplierAggregatesEnabled = false;
        supplierStockInwardAggregates = [];

        selectedSupplierInvoicedProducts = [];
        selectedSupplierInvoicedProductsMRPValue = 0;
        selectedSupplierInvoicedProductsInwardValue = 0;
        selectedSupplierInvoicedProductsItemCount = 0;
        selectedSupplierInvoicedProductCount = 0;

        showSupplierInvoicedProductsEnabled = false;
        setState(() {});
        retrieveStockInwardForDate(stockInwardDate);
      },
    ),
    ),
    // Expanded(
    // flex: 4,
    // child: ElevatedButton(
    // onPressed: () {
    // showInvoicedProductsEnabled = false;
    // showSupplierAggregatesEnabled = true;
    // showSupplierInvoicedProductsEnabled = false;
    // setState(() {});
    // },
    // child: Center(
    // child: Text(
    // '\u20B9$stockInwardFilteredProductMRPValue/-')),
    // )),
    // Expanded(
    // flex: 8,
    // child: ElevatedButton(
    // child: Center(
    // child: Text(
    // '$stockInwardFilteredProductCount/$stockInwardFilteredProductItemQty@\u20B9' +
    // stockInwardFilteredProductInwardValue
    //     .toStringAsFixed(0) +
    // '/-')),
    // onPressed: () {
    // showInvoicedProductsEnabled = true;
    // showSupplierAggregatesEnabled = false;
    // showSupplierInvoicedProductsEnabled = false;
    // setState(() {});
    // }),
    // ),
    ],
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
      //             return StockInwardSearchOptions();9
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

    return WillPopScope(
      onWillPop: () async {
        Navigator.pop(context);
        Navigator.of(context).push<dynamic>(
          MaterialPageRoute(builder: (BuildContext context){
            return InventoryManager();
          }
        ));
        return true;
      },
      child:
      Scaffold(
          appBar: appBar,
          body: SingleChildScrollView(
        child: Column(children: <Widget>[
          SizedBox(
              height: MediaQuery.of(context).size.height,
              child: Column(children: [
                // SizedBox(
                //   height: appBar.preferredSize.height,
                //   child: Row(
                //     children: [
                //       Expanded(
                //           flex: 8,
                //           child: ElevatedButton(
                //               onPressed: () {
                //                 showDatePickerDialog(
                //                   context: context,
                //                   minDate: DateTime(2024, 06, 01),
                //                   maxDate: DateTime.now(),
                //                 ).then((value) {
                //                   print(value);
                //                   DateTime? selectedDate = value;
                //                   stockInwardDate = DateFormat('dd-MMM-yyyy')
                //                       .format(selectedDate!)
                //                       .toUpperCase();
                //                   setState(() {});
                //                 });
                //               },
                //               child: Text(stockInwardDate))),
                //       Expanded(
                //         flex: 4,
                //         child: IconButton(
                //           icon: Icon(Icons.refresh),
                //           color: Colors.black,
                //           onPressed: () {
                //             print(
                //                 'Selected Stock Inward Date: ' + stockInwardDate);
                //             print('Retrieving Stock Inward Details For Date: ' +
                //                 stockInwardDate);
                //             stockInwardForDate = [];
                //             stockInwardFilteredProductMRPValue = 0;
                //             stockInwardFilteredProductCount = 0;
                //             stockInwardFilteredProductInwardValue = 0;
                //             stockInwardFilteredProductItemQty = 0;
                //             stockInwardFilteredResults = [];
                //             showInvoicedProductsEnabled = true;
                //
                //             showSupplierAggregatesEnabled = false;
                //             supplierStockInwardAggregates = [];
                //
                //             selectedSupplierInvoicedProducts = [];
                //             selectedSupplierInvoicedProductsMRPValue = 0;
                //             selectedSupplierInvoicedProductsInwardValue = 0;
                //             selectedSupplierInvoicedProductsItemCount = 0;
                //             selectedSupplierInvoicedProductCount = 0;
                //
                //             showSupplierInvoicedProductsEnabled = false;
                //             setState(() {});
                //             retrieveStockInwardForDate(stockInwardDate);
                //           },
                //         ),
                //       ),
                //       Expanded(
                //           flex: 4,
                //           child: ElevatedButton(
                //             onPressed: () {
                //               showInvoicedProductsEnabled = false;
                //               showSupplierAggregatesEnabled = true;
                //               showSupplierInvoicedProductsEnabled = false;
                //               setState(() {});
                //             },
                //             child: Center(
                //                 child: Text(
                //                     '\u20B9$stockInwardFilteredProductMRPValue/-')),
                //           )),
                //       Expanded(
                //         flex: 8,
                //         child: ElevatedButton(
                //             child: Center(
                //                 child: Text(
                //                     '$stockInwardFilteredProductCount/$stockInwardFilteredProductItemQty@\u20B9' +
                //                         stockInwardFilteredProductInwardValue
                //                             .toStringAsFixed(0) +
                //                         '/-')),
                //             onPressed: () {
                //               showInvoicedProductsEnabled = true;
                //               showSupplierAggregatesEnabled = false;
                //               showSupplierInvoicedProductsEnabled = false;
                //               setState(() {});
                //             }),
                //       ),
                //     ],
                //   ),
                // ),
                SizedBox(
                  height: appBar.preferredSize.height,
                  child: Center(
                    child: TextField(
                      autofocus: false,
                      decoration: const InputDecoration(
                          hintText: 'Search Here...',
                          hintStyle: TextStyle(
                              fontFamily: 'Montserrat',
                              fontSize: 24.0,
                              // fontWeight: FontWeight.bold,
                              color: Colors.black)),
                      onChanged: (value) {
                        if (kDebugMode) {
                          print(value);
                        }
                        if (value.isNotEmpty) {
                          stockInwardFilteredResults = [];
                          stockInwardFilteredProductCount = 0;
                          stockInwardFilteredProductMRPValue = 0;
                          stockInwardFilteredProductInwardValue = 0;
                          stockInwardFilteredProductItemQty = 0;

                          for (var x in stockInwardForDate) {
                            if (x['productName']
                                    .toLowerCase()
                                    .contains(value.toLowerCase()) ||
                                x['supplier']
                                    .toLowerCase()
                                    .contains(value.toLowerCase()) ||
                                x['productBarCode']
                                    .toLowerCase()
                                    .contains(value.toLowerCase()) ||
                                x['supplierInvoiceId']
                                    .toLowerCase()
                                    .contains(value.toLowerCase()) ||
                                x['stockInwardDate']
                                    .toLowerCase()
                                    .contains(value.toLowerCase()) ||
                                x['productCode']
                                    .toString()
                                    .toLowerCase()
                                    .contains(value.toLowerCase())) {
                              stockInwardFilteredResults.add(x);
                              stockInwardFilteredProductMRPValue =
                                  stockInwardFilteredProductMRPValue +
                                      (double.parse(
                                              x['productPrice'].toString()) *
                                          double.parse(x['stockInwardQuantity']
                                              .toString()));
                              stockInwardFilteredProductInwardValue =
                                  stockInwardFilteredProductInwardValue +
                                      (double.parse(
                                              x['landingPrice'].toString()) *
                                          double.parse(x['stockInwardQuantity']
                                              .toString()));
                              stockInwardFilteredProductItemQty =
                                  stockInwardFilteredProductItemQty +
                                      double.parse(
                                          x['stockInwardQuantity'].toString());
                            }
                          }
                          stockInwardFilteredProductCount =
                              stockInwardFilteredResults.length;
                        } else {
                          stockInwardFilteredResults = stockInwardForDate;
                          stockInwardFilteredProductMRPValue =
                              stockInwardForDateMRPValue;
                          stockInwardFilteredProductInwardValue =
                              stockInwardForDateInwardValue;
                          stockInwardFilteredProductCount =
                              stockInwardForDateProductCount;
                          stockInwardFilteredProductItemQty =
                              stockInwardForDateProductItemQty;
                        }
                        setState(() {});
                      },
                    ),
                  ),
                ),
                SizedBox(
                  width: MediaQuery.of(context).size.width,
                  height: appBar.preferredSize.height,
                  child: FittedBox(
                    fit: BoxFit.contain,
                    child: Text(
                      stockInwardFilteredProductCount.toStringAsFixed(0) +
                          ' / ' +
                          stockInwardFilteredProductItemQty.toStringAsFixed(2) +
                          ' / ' +
                          '\u20B9${stockInwardFilteredProductMRPValue.toStringAsFixed(2)}/-' +
                          ' @ ' +
                          '\u20B9${stockInwardFilteredProductInwardValue.toStringAsFixed(2)}/-',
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
                if (showSupplierInvoicedProductsEnabled)
                  SizedBox(
                      height: appBar.preferredSize.height,
                      child: Row(
                        children: [
                          Expanded(
                              child: Text(selectedSupplierInvoicedProductCount
                                  .toString())),
                          Expanded(
                              child: Text(
                                  selectedSupplierInvoicedProductsItemCount
                                      .toString())),
                          Expanded(
                              child: Text('\u20B9' +
                                  selectedSupplierInvoicedProductsInwardValue
                                      .toString() +
                                  '/-')),
                          Expanded(
                              child: Text('\u20B9' +
                                  selectedSupplierInvoicedProductsMRPValue
                                      .toString() +
                                  '/-')),
                        ],
                      )),
                if (showSupplierInvoicedProductsEnabled)
                  SizedBox(
                    height: MediaQuery.of(context).size.height -
                        (appBar.preferredSize.height * 4),
                    child: RawKeyboardListener(
                      focusNode: scrollablePositionedListFocusNode,
                      onKey: onEventKey,
                      child: ScrollablePositionedList.builder(
                          itemScrollController: inwardItemsScrollController,
                          itemPositionsListener: inwardItemsPositionsListener,
                          scrollOffsetController:
                              inwardItemsScrollOffsetController,
                          reverse: false,
                          initialScrollIndex: 0,
                          scrollDirection: Axis.vertical,
                          itemCount: selectedSupplierInvoicedProducts.length,
                          itemBuilder: (BuildContext context, int index) {
                            return InkWell(
                                focusColor: Colors.blue,
                                hoverColor: Colors.blue,
                                onTap: () {
                                  print('clicked item $index');
                                  highlightedStockInwardListViewItemIndex = index;
                                  setState(() {});
                                },
                                child: Container(
                                  margin: const EdgeInsets.all(2.0),
                                  decoration: BoxDecoration(
                                      color: (highlightedStockInwardListViewItemIndex ==
                                                  index &&
                                              scrollablePositionedListFocusNode
                                                  .hasFocus)
                                          ? Colors.lightGreen
                                          : ((highlightedStockInwardListViewItemIndex ==
                                                  index)
                                              ? Colors.blue
                                              : Colors.white),
                                      // color:(_scrollablePositionedListFocusNode.hasFocus && highlightedListViewItemIndex == index) ? Colors.blue:Colors.white,
                                      borderRadius: const BorderRadius.all(
                                          Radius.circular(5.0)),
                                      border: Border.all(color: Colors.blueGrey)),
                                  child: SizedBox(
                                    height: appBar.preferredSize.height * 12,
                                    child:
                                    Row(
                                      children: <Widget>[
                                        Expanded(
                                          flex: 4,
                                          child: Padding(
                                            padding:
                                                const EdgeInsets.all(8.0),
                                            child: Container(
                                              //margin: new EdgeInsets.only(left: 46.0),
                                              decoration: BoxDecoration(
                                                shape: BoxShape.rectangle,
                                                borderRadius:
                                                    BorderRadius.circular(
                                                        8.0),
                                                image: DecorationImage(
                                                  image: NetworkImage(
                                                      selectedSupplierInvoicedProducts[
                                                              selectedSupplierInvoicedProducts
                                                                      .length -
                                                                  index -
                                                                  1][
                                                          'productImageURL']),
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
                                                  selectedSupplierInvoicedProducts[
                                                          selectedSupplierInvoicedProducts
                                                                  .length -
                                                              index -
                                                              1]['productName']
                                                      .toUpperCase(),
                                                  maxLines: 3,
                                                  style: const TextStyle(
                                                      color: Colors.black,
                                                      fontSize: 16.0,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      fontFamily:
                                                          "Montserrat"),
                                                ),
                                              ),
                                            ),
                                            Expanded(
                                              flex: 2,
                                              child: SizedBox(
                                                height: appBar.preferredSize.height * 3,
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
                                                              color: Colors
                                                                  .grey),
                                                          child: Center(
                                                            child: FittedBox(
                                                              fit: BoxFit
                                                                  .contain,
                                                              child: Text(
                                                                "\u20B9${selectedSupplierInvoicedProducts[selectedSupplierInvoicedProducts.length - index - 1]['landingPrice']}/-",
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
                                                          //margin: new EdgeInsets.only(left: 46.0),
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
                                                              color: Colors
                                                                  .white),
                                                          child: Center(
                                                            child: FittedBox(
                                                              fit: BoxFit
                                                                  .contain,
                                                              child: Text(
                                                                selectedSupplierInvoicedProducts[selectedSupplierInvoicedProducts
                                                                            .length -
                                                                        index -
                                                                        1]['stockInwardQuantity']
                                                                    .toStringAsFixed(2),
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
                                                                  backgroundColor:
                                                                      Colors
                                                                          .white,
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
                                                              const EdgeInsets
                                                                  .all(2.0),
                                                          child: Container(
                                                            //margin: new EdgeInsets.only(left: 46.0),
                                                            decoration: BoxDecoration(
                                                                shape: BoxShape
                                                                    .rectangle,
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            8.0),
                                                                border: Border.all(
                                                                    color: Colors
                                                                        .black),
                                                                color: Colors
                                                                    .lightGreen),
                                                            child: Center(
                                                              child:
                                                                  FittedBox(
                                                                fit: BoxFit
                                                                    .contain,
                                                                child: Text(
                                                                  '\u20B9${(double.parse(selectedSupplierInvoicedProducts[selectedSupplierInvoicedProducts.length - index - 1]['landingPrice'].toString()) * double.parse(selectedSupplierInvoicedProducts[selectedSupplierInvoicedProducts.length - index - 1]['stockInwardQuantity'].toString())).toStringAsFixed(2)}/-',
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
                                              child: SizedBox (
                                                height: appBar.preferredSize.height * 3,
                                                child: Row(
                                                  children: [
                                                    Expanded(
                                                      child: Row(children: [
                                                        Expanded(
                                                          flex: 2,
                                                          child: Icon(
                                                              Icons
                                                                  .delete_sharp,
                                                              color: Colors
                                                                  .lightBlueAccent),
                                                        ),
                                                        Expanded(
                                                          flex: 2,
                                                          child: Text(
                                                            selectedSupplierInvoicedProducts[
                                                                    selectedSupplierInvoicedProducts
                                                                            .length -
                                                                        index -
                                                                        1]['stockInwardQuantity']
                                                                .toString(),
                                                            style: const TextStyle(
                                                                color: Colors
                                                                    .black,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .bold,
                                                                fontSize:
                                                                    16.0,
                                                                fontFamily:
                                                                    "Montserrat"),
                                                          ),
                                                        ),
                                                        Expanded(
                                                          flex: 4,
                                                          child: Text(
                                                            (double.parse(selectedSupplierInvoicedProducts[selectedSupplierInvoicedProducts.length - index - 1]
                                                                            [
                                                                            'landingPrice']
                                                                        .toString()) *
                                                                    double.parse(selectedSupplierInvoicedProducts[selectedSupplierInvoicedProducts.length -
                                                                            index -
                                                                            1]['stockInwardQuantity']
                                                                        .toString()))
                                                                .toStringAsFixed(2),
                                                            style: const TextStyle(
                                                                color: Colors
                                                                    .black,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .bold,
                                                                fontSize:
                                                                    16.0,
                                                                fontFamily:
                                                                    "Montserrat"),
                                                          ),
                                                        ),
                                                      ]),
                                                    ),
                                                    Expanded(
                                                      child: Row(children: [
                                                        Expanded(
                                                          flex: 4,
                                                          child: Text(
                                                            '\u20B9' +
                                                                selectedSupplierInvoicedProducts[selectedSupplierInvoicedProducts
                                                                            .length -
                                                                        index -
                                                                        1]['margin']
                                                                    .toString() +
                                                                '/-',
                                                            style: const TextStyle(
                                                                color: Colors
                                                                    .black,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .bold,
                                                                fontSize:
                                                                    16.0,
                                                                fontFamily:
                                                                    "Montserrat"),
                                                          ),
                                                        ),
                                                        Expanded(
                                                          flex: 4,
                                                          child: Text(
                                                            selectedSupplierInvoicedProducts[selectedSupplierInvoicedProducts
                                                                            .length -
                                                                        index -
                                                                        1]['marginAsPercentage']
                                                                    .toString() +
                                                                '%',
                                                            style: const TextStyle(
                                                                color: Colors
                                                                    .black,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .bold,
                                                                fontSize:
                                                                    16.0,
                                                                fontFamily:
                                                                    "Montserrat"),
                                                          ),
                                                        ),
                                                      ]),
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
                                ));
                          }),
                    ),
                  ),
                if (showSupplierAggregatesEnabled)
                  SizedBox(
                    height: MediaQuery.of(context).size.height -
                        (appBar.preferredSize.height * 2),
                    child: RawKeyboardListener(
                      focusNode: scrollablePositionedListFocusNode,
                      onKey: onEventKey,
                      child: ScrollablePositionedList.builder(
                          itemScrollController: inwardItemsScrollController,
                          itemPositionsListener: inwardItemsPositionsListener,
                          scrollOffsetController:
                              inwardItemsScrollOffsetController,
                          reverse: false,
                          initialScrollIndex: 0,
                          scrollDirection: Axis.vertical,
                          itemCount: supplierStockInwardAggregates.length,
                          itemBuilder: (BuildContext context, int index) {
                            return InkWell(
                                focusColor: Colors.blue,
                                hoverColor: Colors.blue,
                                onTap: () {
                                  print('clicked item $index');
                                  print('Clicked on Supplier:' +
                                      supplierStockInwardAggregates[index]
                                          ['supplier']);
                                  showSupplierInvoicedProductsEnabled = true;
                                  showInvoicedProductsEnabled = false;
                                  showSupplierAggregatesEnabled = false;
                                  selectedSupplierInvoicedProductsMRPValue = 0;
                                  selectedSupplierInvoicedProductCount = 0;
                                  selectedSupplierInvoicedProductsItemCount = 0;
                                  selectedSupplierInvoicedProductsInwardValue = 0;
                                  selectedSupplierInvoicedProducts =
                                      stockInwardForDateBySupplier[
                                          supplierStockInwardAggregates[index]
                                              ['supplier']]!;
                                  print(
                                      'Invoiced Products For Selected Supplier:' +
                                          supplierStockInwardAggregates[index]
                                              ['supplier']);
                                  print(selectedSupplierInvoicedProducts);
                                  selectedSupplierInvoicedProducts
                                      .forEach((element) {
                                    print(element);
                                    print(element['productPrice'].toString());
                                    print(element['stockInwardQuantity']
                                        .toString());
                                    print(element['landingPrice'].toString());
                                    selectedSupplierInvoicedProductsMRPValue =
                                        selectedSupplierInvoicedProductsMRPValue +
                                            (double.parse(element['productPrice']
                                                    .toString()) *
                                                double.parse(
                                                    element['stockInwardQuantity']
                                                        .toString()));
                                    selectedSupplierInvoicedProductsInwardValue =
                                        selectedSupplierInvoicedProductsInwardValue +
                                            (double.parse(element['landingPrice']
                                                    .toString()) *
                                                double.parse(
                                                    element['stockInwardQuantity']
                                                        .toString()));

                                    selectedSupplierInvoicedProductCount =
                                        selectedSupplierInvoicedProducts.length;
                                    selectedSupplierInvoicedProductsItemCount =
                                        selectedSupplierInvoicedProductsItemCount +
                                            double.parse(
                                                element['stockInwardQuantity']
                                                    .toString());
                                  });
                                  print(
                                      'Selected Supplier Invoice Product Count:' +
                                          selectedSupplierInvoicedProductCount
                                              .toString());
                                  print(
                                      'Selected Supplier Invoice Product Item Count:' +
                                          selectedSupplierInvoicedProductsItemCount
                                              .toString());
                                  print('Selected Supplier Invoice Product Inward Value:' +
                                      selectedSupplierInvoicedProductsInwardValue
                                          .toString());
                                  print(
                                      'Selected Supplier Invoice Product MRP Value:' +
                                          selectedSupplierInvoicedProductsMRPValue
                                              .toString());
                                  highlightedStockInwardListViewItemIndex = index;
                                  setState(() {});
                                },
                                child: Container(
                                  margin: const EdgeInsets.all(2.0),
                                  decoration: BoxDecoration(
                                      color: (highlightedStockInwardListViewItemIndex ==
                                                  index &&
                                              scrollablePositionedListFocusNode
                                                  .hasFocus)
                                          ? Colors.lightGreen
                                          : ((highlightedStockInwardListViewItemIndex ==
                                                  index)
                                              ? Colors.blue
                                              : Colors.white),
                                      // color:(_scrollablePositionedListFocusNode.hasFocus && highlightedListViewItemIndex == index) ? Colors.blue:Colors.white,
                                      borderRadius: const BorderRadius.all(
                                          Radius.circular(5.0)),
                                      border: Border.all(color: Colors.blueGrey)),
                                  child: Column(
                                    children: [
                                      SizedBox(
                                        height: appBar.preferredSize.height,
                                        child: Row(
                                          children: <Widget>[
                                            Expanded(
                                              flex: 4,
                                              child: Text(
                                                supplierStockInwardAggregates[
                                                    index]['supplier'],
                                                style: const TextStyle(
                                                    color: Colors.black,
                                                    fontSize: 16.0,
                                                    fontWeight: FontWeight.bold,
                                                    fontFamily: "Montserrat"),
                                              ),
                                            ),
                                            Expanded(
                                              flex: 8,
                                              child: Center(
                                                child: Text(
                                                  supplierStockInwardAggregates[
                                                              index][
                                                          'stockInwardInvoiceValue']
                                                      .toString(),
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
                if (showInvoicedProductsEnabled)
                  SizedBox(
                    height: MediaQuery.of(context).size.height -
                        (appBar.preferredSize.height * 3),
                    child: RawKeyboardListener(
                      focusNode: scrollablePositionedListFocusNode,
                      onKey: onEventKey,
                      child: ScrollablePositionedList.builder(
                          itemScrollController: inwardItemsScrollController,
                          itemPositionsListener: inwardItemsPositionsListener,
                          scrollOffsetController:
                              inwardItemsScrollOffsetController,
                          reverse: false,
                          initialScrollIndex: 0,
                          scrollDirection: Axis.vertical,
                          itemCount: stockInwardFilteredResults.length,
                          itemBuilder: (BuildContext context, int index) {
                            return InkWell(
                                focusColor: Colors.blue,
                                hoverColor: Colors.blue,
                                onTap: () {
                                  print('clicked item $index');
                                  highlightedStockInwardListViewItemIndex = index;
                                  setState(() {});
                                },
                                child: Container(
                                  margin: const EdgeInsets.all(2.0),
                                  decoration: BoxDecoration(
                                      color: (highlightedStockInwardListViewItemIndex ==
                                                  index &&
                                              scrollablePositionedListFocusNode
                                                  .hasFocus)
                                          ? Colors.lightGreen
                                          : ((highlightedStockInwardListViewItemIndex ==
                                                  index)
                                              ? Colors.blue
                                              : Colors.white),
                                      // color:(_scrollablePositionedListFocusNode.hasFocus && highlightedListViewItemIndex == index) ? Colors.blue:Colors.white,
                                      borderRadius: const BorderRadius.all(
                                          Radius.circular(5.0)),
                                      border: Border.all(color: Colors.blueGrey)),
                                  child: SizedBox(
                                    height: appBar.preferredSize.height * 2,
                                    child: Row(
                                      children: <Widget>[
                                        Expanded(
                                          flex: 4,
                                          child: Padding(
                                            padding:
                                                const EdgeInsets.all(8.0),
                                            child: Container(
                                              //margin: new EdgeInsets.only(left: 46.0),
                                              decoration: BoxDecoration(
                                                shape: BoxShape.rectangle,
                                                borderRadius:
                                                    BorderRadius.circular(
                                                        8.0),
                                                image: DecorationImage(
                                                  image: NetworkImage(
                                                      stockInwardFilteredResults[
                                                              stockInwardFilteredResults
                                                                      .length -
                                                                  index -
                                                                  1][
                                                          'productImageURL']),
                                                  fit: BoxFit.contain,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                        Expanded(
                                          flex: 8,
                                          child: Builder(
                                            builder: (context) {
                                              return Column(children: <Widget>[
                                                SizedBox(
                                                  height: appBar.preferredSize.height,
                                                  child: Center(
                                                    child: Text(
                                                      stockInwardFilteredResults[
                                                              stockInwardFilteredResults
                                                                      .length -
                                                                  index -
                                                                  1]['productName']
                                                          .toUpperCase(),
                                                      maxLines: 3,
                                                      style: const TextStyle(
                                                          color: Colors.black,
                                                          fontSize: 16.0,
                                                          fontWeight:
                                                              FontWeight.bold,
                                                          fontFamily:
                                                              "Montserrat"),
                                                    ),
                                                  ),
                                                ),
                                                SizedBox(
                                                  height: appBar.preferredSize.height,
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
                                                                color: Colors
                                                                    .grey),
                                                            child: Center(
                                                              child: FittedBox(
                                                                fit: BoxFit
                                                                    .contain,
                                                                child: Text(
                                                                  "\u20B9${stockInwardFilteredResults[stockInwardFilteredResults.length - index - 1]['productPrice']}/-",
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
                                                                color: Colors
                                                                    .grey),
                                                            child: Center(
                                                              child: FittedBox(
                                                                fit: BoxFit
                                                                    .contain,
                                                                child: Text(
                                                                  "\u20B9${stockInwardFilteredResults[stockInwardFilteredResults.length - index - 1]['landingPrice']}/-",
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
                                                            //margin: new EdgeInsets.only(left: 46.0),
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
                                                                color: Colors
                                                                    .white),
                                                            child: Center(
                                                              child: FittedBox(
                                                                fit: BoxFit
                                                                    .contain,
                                                                child: Text(
                                                                  stockInwardFilteredResults[stockInwardFilteredResults
                                                                              .length -
                                                                          index -
                                                                          1]['stockInwardQuantity']
                                                                      .toStringAsFixed(2),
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
                                                                    backgroundColor:
                                                                        Colors
                                                                            .white,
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
                                                              //margin: new EdgeInsets.only(left: 46.0),
                                                              decoration: BoxDecoration(
                                                                  shape: BoxShape
                                                                      .rectangle,
                                                                  borderRadius:
                                                                      BorderRadius
                                                                          .circular(
                                                                              8.0),
                                                                  border: Border.all(
                                                                      color: Colors
                                                                          .black),
                                                                  color: Colors
                                                                      .lightGreen),
                                                              child: Center(
                                                                child:
                                                                    FittedBox(
                                                                  fit: BoxFit
                                                                      .contain,
                                                                  child: Text(
                                                                    '\u20B9${(double.parse(stockInwardFilteredResults[stockInwardFilteredResults.length - index - 1]['landingPrice'].toString()) * double.parse(stockInwardFilteredResults[stockInwardFilteredResults.length - index - 1]['stockInwardQuantity'].toString())).toStringAsFixed(0)}/-',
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
                                                // SizedBox(
                                                //   height: appBar.preferredSize.height,
                                                //   child: Row(
                                                //     children: [
                                                //       Expanded(
                                                //         child: Row(children: [
                                                //           Expanded(
                                                //             flex: 2,
                                                //             child: IconButton(
                                                //               icon: Icon(
                                                //                   Icons
                                                //                       .delete_sharp,
                                                //                   color: Colors
                                                //                       .red),
                                                //               onPressed: () {
                                                //                 print('Deleting Stock Inward Entry for:' +
                                                //                     stockInwardFilteredResults[stockInwardFilteredResults.length -
                                                //                         index -
                                                //                         1]['productName']
                                                //                         .toString());
                                                //                 print(stockInwardFilteredResults[stockInwardFilteredResults.length -
                                                //                     index -
                                                //                     1]);
                                                //                 print('Stock Inward Date:' +
                                                //                     stockInwardDate);
                                                //                 print('Stock Inward Product Code:' +
                                                //                     stockInwardFilteredResults[stockInwardFilteredResults.length -
                                                //                         index -
                                                //                         1]['productCode']
                                                //                         .toString());
                                                //                 FirebaseDatabase
                                                //                     .instance
                                                //                     .ref()
                                                //                     .child(
                                                //                     'stores')
                                                //                     .child(
                                                //                     'KIRANAWALA_STORE_11')
                                                //                     .child(
                                                //                     'stockInwards')
                                                //                 // .child(DateFormat('ddMMyyyy').format(DateTime.now()).toString())
                                                //                     .child(
                                                //                     stockInwardDate)
                                                //                     .child(stockInwardFilteredResults[stockInwardFilteredResults.length -
                                                //                     index -
                                                //                     1]['stockInwardInvoiceId']
                                                //                     .toString())
                                                //                     .remove()
                                                //                     .then((value) {
                                                //                   print('Stock Inward Entry Removed Successfully For:' +
                                                //                       stockInwardFilteredResults[stockInwardFilteredResults.length - index -                                                                               1]['productName']
                                                //                           .toString());
                                                //                   print('Stock Inward Map Before:' + stockInwardForDateMap.length.toString());
                                                //                   stockInwardForDateMap.remove(stockInwardFilteredResults[
                                                //                   stockInwardFilteredResults
                                                //                       .length -
                                                //                       index -
                                                //                       1]['stockInwardInvoiceId']);
                                                //                   print('Stock Inward Map After:' + stockInwardForDateMap.length.toString());
                                                //
                                                //                   stockInwardForDate = [];
                                                //                   stockInwardForDateMRPValue = 0;
                                                //                   stockInwardForDateInwardValue = 0;
                                                //                   stockInwardForDateProductCount = 0;
                                                //                   stockInwardForDateProductItemQty = 0;
                                                //
                                                //                   stockInwardFilteredResults = [];
                                                //                   stockInwardFilteredProductCount = 0;
                                                //                   stockInwardFilteredProductMRPValue = 0;
                                                //                   stockInwardFilteredProductInwardValue = 0;
                                                //                   stockInwardFilteredProductItemQty = 0;
                                                //
                                                //                   stockInwardForDateMap
                                                //                       .forEach((key,
                                                //                       value) {
                                                //                     print(key);
                                                //                     print(value);
                                                //                     stockInwardForDate
                                                //                         .add(value);
                                                //
                                                //                     stockInwardForDateMRPValue =
                                                //                         stockInwardForDateMRPValue +
                                                //                             (double.parse(value['productPrice'].toString()) *
                                                //                                 double.parse(value['stockInwardQuantity'].toString()));
                                                //                     stockInwardForDateInwardValue =
                                                //                         stockInwardForDateInwardValue +
                                                //                             (double.parse(value['landingPrice'].toString()) *
                                                //                                 double.parse(value['stockInwardQuantity'].toString()));
                                                //                     stockInwardForDateProductItemQty =
                                                //                         stockInwardForDateProductItemQty +
                                                //                             value['stockInwardQuantity'];
                                                //                     stockInwardForDateProductCount = stockInwardForDateProductCount + 1;
                                                //                   });
                                                //
                                                //                   print(stockInwardForDate.length.toString());
                                                //
                                                //                   // stockInwardForDateProductCount = stockInwardForDate.length;
                                                //
                                                //                   stockInwardFilteredResults =
                                                //                       stockInwardForDate;
                                                //                   stockInwardFilteredProductMRPValue =
                                                //                       stockInwardForDateMRPValue;
                                                //                   stockInwardFilteredProductInwardValue =
                                                //                       stockInwardForDateInwardValue;
                                                //                   stockInwardFilteredProductCount =
                                                //                       stockInwardForDateProductCount;
                                                //                   stockInwardFilteredProductItemQty =
                                                //                       stockInwardForDateProductItemQty;
                                                //
                                                //                   setState(
                                                //                           () {});
                                                //                 });
                                                //               },
                                                //             ),
                                                //           ),
                                                //           // Expanded(
                                                //           //   flex: 2,
                                                //           //   child: Text(
                                                //           //     stockInwardFilteredResults[
                                                //           //             stockInwardFilteredResults
                                                //           //                     .length -
                                                //           //                 index -
                                                //           //                 1]['stockInwardQuantity']
                                                //           //         .toString(),
                                                //           //     style: const TextStyle(
                                                //           //         color: Colors
                                                //           //             .black,
                                                //           //         fontWeight:
                                                //           //             FontWeight
                                                //           //                 .bold,
                                                //           //         fontSize:
                                                //           //             16.0,
                                                //           //         fontFamily:
                                                //           //             "Montserrat"),
                                                //           //   ),
                                                //           // ),
                                                //           // Expanded(
                                                //           //   flex: 4,
                                                //           //   child: Text(
                                                //           //     (double.parse(stockInwardFilteredResults[stockInwardFilteredResults.length - index - 1]
                                                //           //                     [
                                                //           //                     'landingPrice']
                                                //           //                 .toString()) *
                                                //           //             double.parse(stockInwardFilteredResults[stockInwardFilteredResults.length -
                                                //           //                     index -
                                                //           //                     1]['stockInwardQuantity']
                                                //           //                 .toString()))
                                                //           //         .toStringAsFixed(2),
                                                //           //     style: const TextStyle(
                                                //           //         color: Colors
                                                //           //             .black,
                                                //           //         fontWeight:
                                                //           //             FontWeight
                                                //           //                 .bold,
                                                //           //         fontSize:
                                                //           //             16.0,
                                                //           //         fontFamily:
                                                //           //             "Montserrat"),
                                                //           //   ),
                                                //           // ),
                                                //         ]),
                                                //       ),
                                                //       Expanded(
                                                //         child: Row(children: [
                                                //           Expanded(
                                                //             flex: 4,
                                                //             child: Text(
                                                //               '\u20B9' +
                                                //                   stockInwardFilteredResults[stockInwardFilteredResults
                                                //                       .length -
                                                //                       index -
                                                //                       1]['margin']
                                                //                       .toString() +
                                                //                   '/-',
                                                //               style: const TextStyle(
                                                //                   color: Colors
                                                //                       .black,
                                                //                   fontWeight:
                                                //                   FontWeight
                                                //                       .bold,
                                                //                   fontSize:
                                                //                   36.0,
                                                //                   fontFamily:
                                                //                   "Montserrat"),
                                                //             ),
                                                //           ),
                                                //           Expanded(
                                                //             flex: 4,
                                                //             child: Text(
                                                //               stockInwardFilteredResults[stockInwardFilteredResults
                                                //                   .length -
                                                //                   index -
                                                //                   1]['marginAsPercentage']
                                                //                   .toString() +
                                                //                   '%',
                                                //               style: const TextStyle(
                                                //                   color: Colors
                                                //                       .black,
                                                //                   fontWeight:
                                                //                   FontWeight
                                                //                       .bold,
                                                //                   fontSize:
                                                //                   36.0,
                                                //                   fontFamily:
                                                //                   "Montserrat"),
                                                //             ),
                                                //           ),
                                                //         ]),
                                                //       ),
                                                //     ],
                                                //   ),
                                                // ),
                                                // SizedBox(
                                                //   height: appBar.preferredSize.height / 2,
                                                //   child:
                                                //   Text(
                                                //       stockInwardFilteredResults[stockInwardFilteredResults
                                                //           .length -
                                                //           index -
                                                //           1]['supplier']
                                                //           .toString().toUpperCase(),
                                                //       style: const TextStyle(
                                                //       color: Colors.black,
                                                //       fontSize: 16.0,
                                                //       fontWeight:
                                                //       FontWeight.bold,
                                                //       fontFamily:
                                                //       "Montserrat")
                                                //   ),
                                                // ),
                                                // SizedBox(
                                                //   height: appBar.preferredSize.height / 2,
                                                //   child:
                                                //   Text(
                                                //       stockInwardFilteredResults[stockInwardFilteredResults
                                                //           .length -
                                                //           index -
                                                //           1]['supplierInvoiceId']
                                                //           .toString().toUpperCase(),
                                                //       style: const TextStyle(
                                                //       color: Colors.black,
                                                //       fontSize: 16.0,
                                                //       fontWeight:
                                                //       FontWeight.bold,
                                                //       fontFamily:
                                                //       "Montserrat")
                                                //   ),
                                                // ),
                                                // SizedBox(
                                                //   height: appBar.preferredSize.height / 2,
                                                //   child:
                                                //   Text(
                                                //       stockInwardFilteredResults[stockInwardFilteredResults
                                                //           .length -
                                                //           index -
                                                //           1]['stockInwardDate']
                                                //           .toString().toUpperCase(),
                                                //       style: const TextStyle(
                                                //           color: Colors.black,
                                                //           fontSize: 16.0,
                                                //           fontWeight:
                                                //           FontWeight.bold,
                                                //           fontFamily:
                                                //           "Montserrat")
                                                //   ),
                                                // ),
                                              ]);
                                            }
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ));
                          }),
                    ),
                  ),
              ])
              // SizedBox(
              //   height: MediaQuery.of(context).size.height - (5 * appBar.preferredSize.height),
              //   child: ListView.builder(
              //       itemCount: stockInwardFilteredResults.length,
              //       itemBuilder: (BuildContext context, index) {
              //         // num qtyInCart = (cartProductMap.containsKey(
              //         //     categoryProducts[index].productID.toString()))
              //         //     ? cartProductMap[categoryProducts[index]
              //         //     .productID]!
              //         //     .qtyInCart
              //         //     : 0;
              //         return GestureDetector(
              //           onTap: () {
              //             print('Editing Stock Inward for Product :');
              //             print(stockInwardForDateAsDDMMYYYY);
              //             dynamic stockInwardProductToEdit = stockInwardFilteredResults[index];
              //             print(stockInwardProductToEdit);
              //             print('Editing stock Inward Details for sku:' + stockInwardProductToEdit['productCode'].toString() + ' for Date:' + stockInwardForDateAsDDMMYYYY);
              //             print('Editing stock Inward Details for ' + stockInwardProductToEdit['productName'] + ' for Date:' + stockInwardForDateAsDDMMYYYY);
              //             print('Single Product Stock Inward Invoice Id:' + stockInwardProductToEdit['stockInwardInvoiceId'].toString());
              //
              //             showDialog(
              //               context: context,
              //               barrierDismissible: false,
              //               builder: (BuildContext context) {
              //                 return AlertDialog(
              //                   title: const Text('REMOVING INVOICE ENTRY!!'),
              //                   content: const Text('ARE YOU SURE?'),
              //                   actions: <Widget>[
              //                     ElevatedButton(
              //                         child: const Text('YES'),
              //                         onPressed: () {
              //                           print('Removing product from Stock Inward List For Date');
              //
              //                             FirebaseDatabase
              //                                 .instance
              //                                 .ref()
              //                                 .child('stores')
              //                                 .child('KIRANAWALA_STORE_11')
              //                                 .child('stockInwards')
              //                                 .child(stockInwardForDateAsDDMMYYYY)
              //                                 .child(stockInwardFilteredResults[index]['productCode'].toString())
              //                                 .remove()
              //                                 .then((dynamic value) {
              //                             FirebaseDatabase
              //                                 .instance
              //                                 .ref()
              //                                 .child('stores')
              //                                 .child('KIRANAWALA_STORE_11')
              //                                 .child(
              //                                 'singleProductStockInwardInvoices')
              //                                 .child(
              //                                 stockInwardFilteredResults[index]['stockInwardInvoiceId']
              //                                     .toString())
              //                                 .remove()
              //                                 .then((dynamic value) {
              //                               print(
              //                                   'Product removed successfully.');
              //                               stockInwardFilteredResults.removeAt(
              //                                   index);
              //                               setState(() {
              //
              //                               });
              //                               Navigator.of(context).pop();
              //                             }).catchError((dynamic error) {
              //                               print('Product could not be removed');
              //                               Navigator.of(context).pop();
              //                             });
              //                           }).catchError((dynamic error) {
              //                             print('Product could not be removed');
              //                             Navigator.of(context).pop();
              //                           });
              //
              //                           // if(clearCartEnabled)
              //                           // {
              //                           //   cartProducts.clear();
              //                           //   cartProductMap = {};
              //                           //   cartTotal = 0.0;
              //                           //   cartProductCount = 0;
              //                           //   cartItemCount = 0.0;
              //                           //   Navigator.of(context).pop();
              //                           //   setState(() {
              //                           //   });
              //                           // }
              //                         }),
              //                     ElevatedButton(
              //                         child: const Text('NO'),
              //                         onPressed: () {
              //                           Navigator.of(context).pop();
              //                         }),
              //                   ],
              //                 );
              //               },
              //             );
              //
              //             // Future<void> future = showModalBottomSheet(
              //             //     context: context,
              //             //     builder: (BuildContext context) {
              //             //       return BottomSheet(
              //             //           onClosing: () {
              //             //
              //             //           },
              //             //           builder: (BuildContext context) {
              //             //             return ShowCartOptions(key:Key('sadfasdfasdf'),index: index);
              //             //           });
              //             //     });
              //             // future.then((void value) =>
              //             // {
              //             //   setState(() {
              //             //     qtyInCart = (cartProductMap.containsKey(
              //             //         categoryProducts[index].productID
              //             //             .toString()))
              //             //         ? cartProductMap[categoryProducts[index]
              //             //         .productID]!
              //             //         .qtyInCart
              //             //         : 0;
              //             //   })
              //             // });
              //           },
              //           child: Container(
              //             margin: const EdgeInsets.all(2.0),
              //             decoration: BoxDecoration(
              //                 borderRadius: const BorderRadius.all(
              //                     Radius.circular(5.0)),
              //                 border: Border.all(
              //                     color: Colors.blueGrey)),
              //             height: 180,
              //             child: Row(
              //               children: <Widget>[
              //                 Expanded(
              //                   flex: 4,
              //                   child: Container(
              //                     decoration: BoxDecoration(
              //                       shape: BoxShape.rectangle,
              //                       color: const Color(0xFFFFFFFF),
              //                       borderRadius: BorderRadius.circular(
              //                           8.0),
              //                       image: DecorationImage(
              //                         image: NetworkImage(
              //                             stockInwardFilteredResults[index]['productImageURL']
              //                                 ),
              //                         fit: BoxFit.contain,
              //                       ),
              //                     ),
              //                     child: Container(),
              //                   ),
              //                 ),
              //                 Expanded(
              //                   flex: 6,
              //                   child: Column(children: <Widget>[
              //                     Expanded(
              //                       child: Text(
              //                         stockInwardFilteredResults[index]['productName']
              //                             .toUpperCase(),
              //                         maxLines: 2,
              //                         style: const TextStyle(
              //                             color: Colors.black,
              //                             fontSize: 16.0,
              //                             fontWeight: FontWeight.bold,
              //                             fontFamily: "Montserrat"),
              //                       ),
              //                     ),
              //                     // Text(
              //                     //   stockInwardFilteredResults[index]['supplier']
              //                     //       .toUpperCase(),
              //                     //   maxLines: 2,
              //                     //   style: const TextStyle(
              //                     //       color: Colors.black,
              //                     //       fontSize: 12.0,
              //                     //       fontWeight: FontWeight.bold,
              //                     //       fontFamily: "Montserrat"),
              //                     // ),
              //                     Expanded(
              //                       child: Row(children: <Widget>[
              //                         Expanded(
              //                           child: Text(
              //                             "\u20B9${stockInwardFilteredResults[index]
              //                                 ['productPrice']}@${stockInwardFilteredResults[index]
              //                             ['landingPrice']}",
              //                             style: const TextStyle(
              //                                 color: Colors.black,
              //                                 fontSize: 16.0,
              //                                 fontWeight: FontWeight.bold,
              //                                 fontFamily: "Montserrat"),
              //                           ),
              //                         ),
              //             ]
              //                           ),
              //                     ),
              //                       Expanded(
              //                         child: Row(
              //                           children:[
              //                         Expanded(
              //                           flex:2,
              //                           child: Icon(Icons.arrow_circle_down_sharp,
              //                               color: Colors
              //                                   .lightBlueAccent),
              //                         ),
              //                         Expanded(
              //                           flex: 2,
              //                           child: Text(
              //                             stockInwardFilteredResults[index]['stockInwardQuantity'].toString(),
              //                             style: const TextStyle(
              //                                 color: Colors.black,
              //                                 fontWeight: FontWeight.bold,
              //                                 fontSize: 16.0,
              //                                 fontFamily: "Montserrat"),
              //                           ),
              //                         ),
              //                         Expanded(
              //                           flex: 4,
              //                           child: Text(
              //                               (double.parse(stockInwardFilteredResults[index]
              //                               ['landingPrice'].toString()) * double.parse(stockInwardFilteredResults[index]['stockInwardQuantity'].toString())).toStringAsFixed(2),
              //                             style: const TextStyle(
              //                                 color: Colors.black,
              //                                 fontWeight: FontWeight.bold,
              //                                 fontSize: 16.0,
              //                                 fontFamily: "Montserrat"),
              //                           ),
              //                         ),
              //                     ]),
              //                       ),
              //                     Expanded(
              //                       child: Row(
              //                           children:[
              //                             Expanded(
              //                               flex: 4,
              //                               child: Text(
              //                               '\u20B9' + stockInwardFilteredResults[index]['margin'].toString() + '/-',
              //                                 style: const TextStyle(
              //                                     color: Colors.black,
              //                                     fontWeight: FontWeight.bold,
              //                                     fontSize: 16.0,
              //                                     fontFamily: "Montserrat"),
              //                               ),
              //                             ),
              //                             Expanded(
              //                               flex: 4,
              //                               child: Text(
              //                                 stockInwardFilteredResults[index]['marginAsPercentage'].toString() + '%',
              //                                 style: const TextStyle(
              //                                     color: Colors.black,
              //                                     fontWeight: FontWeight.bold,
              //                                     fontSize: 16.0,
              //                                     fontFamily: "Montserrat"),
              //                               ),
              //                             ),
              //                           ]),
              //                     ),
              //                     Row(children: <Widget>[
              //                       Expanded(
              //                         child: Text(
              //                           "${stockInwardFilteredResults[index]
              //                           ['supplier']}",
              //                           style: const TextStyle(
              //                               color: Colors.black,
              //                               fontSize: 14.0,
              //                               fontWeight: FontWeight.bold,
              //                               fontFamily: "Montserrat"),
              //                         ),
              //                       ),
              //                     ])
              //                   ]),
              //                 ),
              //               ],
              //             ),
              //           ),
              //         );
              //       }),
              // )
              //   ListView.builder(
              //       itemCount: stockInwardForDate.length,
              //       itemBuilder: (BuildContext context, int index){
              //         return Padding(
              //           padding: const EdgeInsets.all(8.0),
              //           child: Row(
              //               children:<Widget>[
              //                 Expanded(
              //                   flex:10,
              //                   child: Text(stockInwardForDate[index]['productName']),
              //                 ),
              //                 Expanded(
              //                   flex:2,
              //                   child: Text(stockInwardForDate[index]['productPrice'].toString()),
              //                 ),
              //                 Expanded(
              //                   flex:2,
              //                   child: Text(stockInwardForDate[index]['stockInwardQuantity'].toString()),
              //                 )
              //               ]
              //
              //           ),
              //         );
              //
              //       }),
              // ),
              ),
        ]),
      )),
    );
  }
}
