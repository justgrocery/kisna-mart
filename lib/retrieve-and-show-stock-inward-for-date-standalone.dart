import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_datetime_picker_plus/flutter_datetime_picker_plus.dart';
import 'package:intl/intl.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';


bool stockInwardSearchByNameEnabled = false;
List<dynamic> stockInwardForDate = [];
List<dynamic> stockInwardFilteredResults = [];
int stockInwardFilteredProductCount = 0;
double stockInwardFilteredProductItemCount = 0;
int stockInwardForDateProductCount = 0;
double stockInwardForDateProductItemCount = 0;
double stockInwardForDateMRPValue = 0;
double stockInwardForDateInwardValue = 0;
double stockInwardFilteredProductMRPValue = 0;
double stockInwardFilteredProductInwardValue = 0;
String stockInwardForDateAsDDMMYYYY = '12042023';


final FocusNode scrollablePositionedListFocusNode = FocusNode();
final ItemScrollController inwardItemsScrollController = ItemScrollController();
final ScrollOffsetController inwardItemsScrollOffsetController = ScrollOffsetController();
final ItemPositionsListener inwardItemsPositionsListener = ItemPositionsListener.create();
int highlightedStockInwardListViewItemIndex  = 0;

class StockInwardForDateStandalone extends StatefulWidget {
  const StockInwardForDateStandalone({super.key});

  @override
  _StockInwardForDateStandaloneState createState() =>
      _StockInwardForDateStandaloneState();
}

class _StockInwardForDateStandaloneState extends State<StockInwardForDateStandalone> {


  retrieveStockInwardForDate(String dateAsDDMMYYYY)
  {
    if(kDebugMode)
    {
      print('stockInwardForDate:Retrieving Stock Inward For Date:$dateAsDDMMYYYY');
    }

    stockInwardForDate = [];
    stockInwardForDateProductCount = 0;
    stockInwardForDateProductItemCount = 0;
    stockInwardForDateMRPValue = 0;
    stockInwardForDateInwardValue = 0;

    stockInwardFilteredResults = [];
    stockInwardFilteredProductMRPValue = 0;
    stockInwardFilteredProductInwardValue = 0;
    stockInwardFilteredProductCount = 0;
    stockInwardFilteredProductItemCount = 0;

    FirebaseDatabase
        .instance
        .ref()
        .child('stores')
        .child('KIRANAWALA_STORE_11')
        .child('singleProductStockInwardInvoices')
        .orderByChild('stockInwardDate')
        .equalTo(dateAsDDMMYYYY)
        .once()
        .then((stockInwardForDateDatabaseEvent) {
      if (stockInwardForDateDatabaseEvent.snapshot.value != null) {
        if(kDebugMode)
        {
          print(stockInwardForDateDatabaseEvent.snapshot.value);
        }
        Map<dynamic, dynamic> stockInwardForDateSnapshotMap = stockInwardForDateDatabaseEvent.snapshot.value as Map;
        stockInwardFilteredResults = [];
        stockInwardFilteredProductCount = 0;
        stockInwardFilteredProductMRPValue = 0.0;
        stockInwardFilteredProductInwardValue = 0.0;
        stockInwardForDateSnapshotMap.forEach((key, value) {
          if (kDebugMode) {
            print('${value['productName']}:${value['stockInwardQty']}');
          }
          var supplier = 'N/A';
          var landingPrice = value['productPrice'].toString();
          var margin = 0.0;
          var marginAsPercent = 0.0;
          if(value['supplier'] != null)
          {
            supplier = value['supplier'];
          }
          if(value['landingPrice'] != null)
          {
            landingPrice = value['landingPrice'].toString();
          }
          stockInwardForDate.add(
              {
                'productName':value['productName'].toString(),
                'productPrice':value['productPrice'].toString(),
                'productImageURL':value['productImageURL'].toString(),
                'stockInwardQuantity':value['stockInwardQty'],
                'landingPrice':landingPrice,
                'supplier':supplier,
                'productCode':value['productCode'],
                'productBarCode':value['productBarCode'],
                'productBrand':value['productBrand'],
                'productCategory':value['productCategory'],
                'margin':value['margin'],
                'marginAsPercentage':value['marginAsPercentage'],
                'stockInwardInvoiceId':value['stockInwardInvoiceId']
              });
          stockInwardForDateMRPValue = stockInwardForDateMRPValue + (double.parse(value['productPrice'].toString()) * double.parse(value['stockInwardQty'].toString()));
          if(value['landingPrice'] != null) {
            stockInwardForDateInwardValue = stockInwardForDateInwardValue + (double.parse(value['landingPrice'].toString()) * double.parse(value['stockInwardQty'].toString()));
          }
          else
            {
              stockInwardForDateInwardValue = stockInwardForDateInwardValue +
                  (value['productPrice'] * value['stockInwardQty']);
            }
          stockInwardForDateProductItemCount = stockInwardForDateProductItemCount + value['stockInwardQty'];
        });

        stockInwardForDateProductCount = stockInwardForDate.length;

        stockInwardFilteredResults = stockInwardForDate;
        stockInwardFilteredProductMRPValue = stockInwardForDateMRPValue;
        stockInwardFilteredProductInwardValue = stockInwardForDateInwardValue;
        stockInwardFilteredProductCount = stockInwardForDateProductCount;
        stockInwardFilteredProductItemCount  = stockInwardForDateProductItemCount;

        if(kDebugMode)
        {
          print(stockInwardFilteredResults);
          print(stockInwardFilteredResults.length);
          print(stockInwardFilteredProductMRPValue);
          print(stockInwardFilteredProductInwardValue);
        }
        if(kDebugMode) {
          print(stockInwardForDateProductCount);
          print(stockInwardForDateMRPValue);
          print(stockInwardForDateInwardValue);
        }

        setState(() {

        });

      }
      else
        {
          if(kDebugMode) {
            print('NO STOCK INWARD YET!!');
          }
          setState(() {

          });
        }
    });
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    stockInwardForDateAsDDMMYYYY = DateFormat('ddMMyyyy').format(DateTime.now());
    retrieveStockInwardForDate(stockInwardForDateAsDDMMYYYY);
  }

  Future<void> onEventKey(RawKeyEvent event) async {
    return;
  }

  @override
  Widget build(BuildContext context) {
    AppBar appBar = AppBar(
      centerTitle: true,
      title:const Text(
        'STOCK INWARD',
        style:TextStyle(
          fontFamily: 'Montserrat',
          fontSize:18.0,
          fontWeight: FontWeight.bold,
          color:Colors.white,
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

    return Scaffold(
      appBar: appBar,
      body: SingleChildScrollView(
        child: Column(
          children:<Widget> [
            if(stockInwardSearchByNameEnabled)
              SizedBox(
                height: appBar.preferredSize.height,
                child:
                Center(child:
                TextField(
                  autofocus: false,
                  decoration: const InputDecoration(
                      hintText: 'Search Here...',
                      hintStyle: TextStyle(
                          fontFamily: 'Montserrat',
                          fontSize:24.0,
                          fontWeight: FontWeight.bold,
                          color:Colors.black
                      )
                  ),
                  onChanged: (value){
                    if (kDebugMode) {
                      print(value);
                    }
                    if(value.isNotEmpty)
                    {
                      stockInwardFilteredResults = [];
                      stockInwardFilteredProductCount = 0;
                      stockInwardFilteredProductMRPValue = 0;
                      stockInwardFilteredProductInwardValue = 0;
                      // if (kDebugMode) {
                      //   print(stores);
                      // }
                      for (var x in stockInwardForDate) {
                        if(x['productName'].toLowerCase().contains(value.toLowerCase()))
                        {
                          stockInwardFilteredResults.add(x);
                          // if (kDebugMode) {
                          //   print(storeSearchResults);
                          // }
                        }
                      }
                    }
                    else
                    {
                      stockInwardFilteredResults = [];
                    }
                    setState(() {

                    });
                  },
                ),),
              ),
            if(!stockInwardSearchByNameEnabled)
            SizedBox(
              height: appBar.preferredSize.height,
              child: Row(
                children: [
                  Expanded(
                    flex:8,
                child:ElevatedButton(
                    onPressed:() {
                      DatePicker.showDatePicker(context,
                          showTitleActions: true,
                          minTime: DateTime(2019, 11, 01),
                          maxTime: DateTime.now(),
                          onChanged: (date) {
                            print('change $date');
                          },
                          onConfirm: (date) {
                            stockInwardForDateAsDDMMYYYY = DateFormat('ddMMyyyy').format(date);
                            stockInwardFilteredProductCount = 0;
                            stockInwardFilteredProductItemCount = 0;
                            stockInwardFilteredProductMRPValue = 0;
                            stockInwardFilteredProductInwardValue = 0;

                            stockInwardFilteredResults = [];
                            retrieveStockInwardForDate(stockInwardForDateAsDDMMYYYY);

                            if (kDebugMode) {
                              print(stockInwardForDateAsDDMMYYYY);
                            }
                            setState(() {});
                          },
                          currentTime: DateTime.now(), locale: LocaleType.en);
                    },
                    child:Text(stockInwardForDateAsDDMMYYYY)
                  )),
                  Expanded(
                      flex:4,
                      child: Center(child: Text('\u20B9$stockInwardFilteredProductMRPValue/-'))),
                  Expanded(
                    flex:8,
                      child: Center(child: Text('$stockInwardFilteredProductCount/$stockInwardFilteredProductItemCount@\u20B9' + stockInwardFilteredProductInwardValue.toStringAsFixed(0) + '/-'))),
                ],
              ),
            ),
            SizedBox(
              height: appBar.preferredSize.height * 11,
              child: RawKeyboardListener
                (
                focusNode: scrollablePositionedListFocusNode,
                onKey: onEventKey,
                child: ScrollablePositionedList.builder(
                    itemScrollController: inwardItemsScrollController,
                    itemPositionsListener: inwardItemsPositionsListener,
                    scrollOffsetController: inwardItemsScrollOffsetController,
                    reverse: false,
                    initialScrollIndex: 0,
                    scrollDirection: Axis.vertical,
                    itemCount: stockInwardFilteredResults.length,
                    itemBuilder: (BuildContext context, int index) {
                      return InkWell(
                          focusColor: Colors.blue,
                          hoverColor: Colors.blue,
                          onTap: (){
                            print('clicked item $index');
                            highlightedStockInwardListViewItemIndex = index;
                            setState(() {

                            });
                          },
                          child:
                          Container(
                            margin: const EdgeInsets.all(2.0),
                            decoration: BoxDecoration(
                                color: (highlightedStockInwardListViewItemIndex == index && scrollablePositionedListFocusNode.hasFocus)
                                    ? Colors.lightGreen:((highlightedStockInwardListViewItemIndex == index)?Colors.blue:Colors.white),
                                // color:(_scrollablePositionedListFocusNode.hasFocus && highlightedListViewItemIndex == index) ? Colors.blue:Colors.white,
                                borderRadius:
                                const BorderRadius.all(Radius.circular(5.0)),
                                border: Border.all(color: Colors.blueGrey)),
                            child: Column(
                              children: [
                                SizedBox(
                                  height: 120,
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
                                                image: NetworkImage(stockInwardFilteredResults[stockInwardFilteredResults.length - index - 1]['productImageURL']),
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
                                                stockInwardFilteredResults[stockInwardFilteredResults.length -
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
                                                              "\u20B9${stockInwardFilteredResults[stockInwardFilteredResults.length - index - 1]['landingPrice']}/-",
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
                                                              stockInwardFilteredResults[stockInwardFilteredResults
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
                                                                '\u20B9${(double.parse(stockInwardFilteredResults[stockInwardFilteredResults.length - index - 1]['landingPrice'].toString()) * double.parse(stockInwardFilteredResults[stockInwardFilteredResults.length - index - 1]['stockInwardQuantity'].toString())).toStringAsFixed(2)}/-',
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
                                                            child: Icon(Icons.arrow_circle_down_sharp,
                                                                color: Colors
                                                                    .lightBlueAccent),
                                                          ),
                                                          Expanded(
                                                            flex: 2,
                                                            child: Text(
                                                              stockInwardFilteredResults[stockInwardFilteredResults.length - index - 1]['stockInwardQuantity'].toString(),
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
                                                              (double.parse(stockInwardFilteredResults[stockInwardFilteredResults.length - index - 1]
                                                              ['landingPrice'].toString()) * double.parse(stockInwardFilteredResults[stockInwardFilteredResults.length - index - 1]['stockInwardQuantity'].toString())).toStringAsFixed(2),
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
                                                              '\u20B9' + stockInwardFilteredResults[stockInwardFilteredResults.length - index - 1]['margin'].toString() + '/-',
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
                                                              stockInwardFilteredResults[stockInwardFilteredResults.length - index - 1]['marginAsPercentage'].toString() + '%',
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
          ]

        ),
      ),
    );
  }
}
