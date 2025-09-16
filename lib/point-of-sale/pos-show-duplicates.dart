// import 'package:barcode_scan/barcode_scan.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:store_admin/modules/point-of-sale/pos-home-page.dart';
import 'package:store_admin/pages/home-page.dart';
import 'package:store_admin/pages/show-product-details.dart';

import '../../main.dart';


bool refreshing = false;


class POSShowDuplicates extends StatefulWidget {
  const POSShowDuplicates({super.key});

  @override
  _POSShowDuplicatesState createState() => _POSShowDuplicatesState();
}

class _POSShowDuplicatesState extends State<POSShowDuplicates> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    showOptions = true;
    changeName = false;
    changePrice = false;
    changeCategory = false;
    changeBrand = false;
    changeDiscountDetails = false;
    changeStatus = false;
  }
  @override

  Widget build(BuildContext context) {
    barCodeSearchResults = [];
    barCodeSearchResultsMap.forEach((key, value) {
      barCodeSearchResults.add(value);
      if (kDebugMode) {
        print(key);
      }
      print(value.productID);
    });
    if (kDebugMode) {
      print('BarcodeSearchResults:');
    }
    if (kDebugMode) {
      print(barCodeSearchResults);
    }

    barCodeSearchResults.sort((a, b) {
      return a.productName.compareTo(b.productName);
    });

    if (barCodeSearchResults.isNotEmpty) {
      return Scaffold(
          appBar: AppBar(
            automaticallyImplyLeading: false,
            leading: IconButton(
              icon: Icon(Icons.keyboard_backspace),
              onPressed: () {
                Navigator.of(context).pop();
                Navigator.of(context).push<dynamic>(
                    MaterialPageRoute<dynamic>(
                        builder: (BuildContext context) {
                          return const POSHomePage();
                        }));
              },
            ),

            title: const Text(
              'BARCODE DUPLICATES',
              style: TextStyle(
                  fontFamily: 'Montserrat',
                  fontWeight: FontWeight.bold,
                  fontSize: 20.0),
            ),
            centerTitle: true,

          ),
          body:
          Container(
            color:Colors.white,
              child: Column(
                children: <Widget>[
                  Expanded(
                      flex: 20,
                      child:
                      Container(
                        color:Colors.white,
                        child:
                        ListView.builder(
                            itemCount: barCodeSearchResults.length,
                            itemBuilder: (BuildContext context, int index) {
                              return
                                Container(
                                  padding: EdgeInsets.all(8.0),
                                  color:Colors.white,
                                  child: ElevatedButton(
                                    onPressed: ()
                                    {
                                      if (kDebugMode) {
                                        print('Product Selected');
                                      }
                                      skuToUpdate = barCodeSearchResults[index].productID;
                                      productSearchResult = barCodeSearchResults[index];
                                      Navigator.of(context).pop(productSearchResult);
                                    },
                                    child: Container(
                                      margin: const EdgeInsets.all(2.0),
                                      decoration: BoxDecoration(
                                          borderRadius: const BorderRadius.all(Radius.circular(5.0)),
                                          border: Border.all(color: Colors.blueGrey)),
                                      height: 120,
                                      child: Row(
                                        children: <Widget>[
                                          Expanded(
                                            flex: 4,
                                            child: Stack(
                                              children: <Widget>[
                                                Padding(
                                                  padding: const EdgeInsets.all(8.0),
                                                  child: Container(
                                                    //margin: new EdgeInsets.only(left: 46.0),
                                                    decoration: BoxDecoration(
                                                      shape: BoxShape.rectangle,
                                                      color: new Color(0xFFFFFFFF),
                                                      borderRadius:
                                                      BorderRadius.circular(8.0),
                                                      image: DecorationImage(
                                                        image: NetworkImage(
                                                            barCodeSearchResults[index]
                                                                .productImageURL),
                                                        fit: BoxFit.contain,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                                Positioned(
                                                  right:0,
                                                  child: Container(
                                                    color:Colors.yellow,
                                                    child: Text(
                                                      "\u20B9${barCodeSearchResults[index]
                                                              .productPrice}",
                                                      maxLines: 4,
                                                      style: const TextStyle(
                                                          color: Colors.black,
                                                          fontSize: 18.0,
                                                          fontWeight: FontWeight.bold,
                                                          fontFamily: "Montserrat"),
                                                    ),
                                                  ),
                                                ),
                                                Positioned(
                                                  right:0,
                                                  bottom:0,
                                                  child: Container(
                                                    child: (barCodeSearchResults[index]
                                                        .productStatus == 'ACTIVE')?Icon(Icons.check_circle,color:Colors.green):Icon(Icons.check_circle,color:Colors.red),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          Expanded(
                                            flex: 6,
                                            child: Column(children: <Widget>[
                                              Expanded(
                                                flex:4,
                                                child:  Center(
                                                  child: Text(
                                                    barCodeSearchResults[index]
                                                        .productName
                                                        .toUpperCase(),
                                                    maxLines: 4,
                                                    style: const TextStyle(
                                                        color: Colors.black,
                                                        fontSize: 12.0,
                                                        fontWeight: FontWeight.bold,
                                                        fontFamily: "Montserrat"),
                                                  ),
                                                ),
                                              ),
                                              Expanded(
                                                flex:1,
                                                child:  Center(
                                                  child: Text(
                                                    barCodeSearchResults[index]
                                                        .productBarCode
                                                        .toUpperCase(),
                                                    maxLines: 1,
                                                    style: TextStyle(
                                                        color: Colors.black,
                                                        fontSize: 12.0,
                                                        fontWeight: FontWeight.bold,
                                                        fontFamily: "Montserrat"),
                                                  ),
                                                ),
                                              ),
                                              Expanded(
                                                flex:1,
                                                child:  Center(
                                                  child: Text(
                                                    barCodeSearchResults[index]
                                                        .productID.toString(),
                                                    maxLines: 1,
                                                    style: TextStyle(
                                                        color: Colors.black,
                                                        fontSize: 12.0,
                                                        fontWeight: FontWeight.bold,
                                                        fontFamily: "Montserrat"),
                                                  ),
                                                ),
                                              ),
                                              Expanded(
                                                flex:1,
                                                child:  Center(
                                                  child: Text(
                                                    barCodeSearchResults[index]
                                                        .productCategory.toString(),
                                                    maxLines: 1,
                                                    style: TextStyle(
                                                        color: Colors.black,
                                                        fontSize: 12.0,
                                                        fontWeight: FontWeight.bold,
                                                        fontFamily: "Montserrat"),
                                                  ),
                                                ),
                                              ),
                                              Expanded(
                                                flex:1,
                                                child:  Center(
                                                  child: Text(
                                                    barCodeSearchResults[index]
                                                        .productBrand.toString(),
                                                    maxLines: 1,
                                                    style: TextStyle(
                                                        color: Colors.black,
                                                        fontSize: 12.0,
                                                        fontWeight: FontWeight.bold,
                                                        fontFamily: "Montserrat"),
                                                  ),
                                                ),
                                              ),
                                            ]),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                );
                            }),
                  )
                  )
                ],
              )),
        // floatingActionButton: DraggableFab(
        //   initPosition: Offset(0.0, MediaQuery.of(context).size.height/2),
        //   child: FloatingActionButton(
        //     // isExtended: true,
        //     child: Icon(Icons.arrow_back),
        //     backgroundColor: Colors.green,
        //     onPressed: () {
        //       setState(() {
        //         Navigator.of(context).pop();
        //         Navigator.of(context).push<dynamic>(
        //             MaterialPageRoute<dynamic>(builder: (BuildContext context) {
        //               return ProductLookUp();
        //             }));
        //       });
        //     },
        //   ),
        // ),
      );
    } else
      return Scaffold(
          appBar: AppBar(
            automaticallyImplyLeading: false,
            title: Text('SEARCH RESULTS'),
            centerTitle: true,
            leading: IconButton(
                icon: Icon(Icons.keyboard_backspace),
                onPressed: () {
                  Navigator.of(context).pop();
                  // Navigator.of(context).push<dynamic>(
                  //     MaterialPageRoute<dynamic>(
                  //         builder: (BuildContext context) {
                  //           return ProductLookUp();
                  //         }));
                }),
          ),
          body: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Center(
                child: Text(
                  barCodeToSearch,
                  style: TextStyle(
                      fontFamily: 'Montserrat',
                      fontWeight: FontWeight.bold,
                      fontSize: 20.0),
                ),
              ),
              Center(
                child: Text(
                  'NO PRODUCT(S) IN SYSTEM',
                  style: TextStyle(
                      fontFamily: 'Montserrat',
                      fontWeight: FontWeight.bold,
                      fontSize: 20.0),
                  textAlign: TextAlign.center,
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Container(
                  width: MediaQuery
                      .of(context)
                      .size
                      .width,
                  child: ElevatedButton(
                    // color: Colors.blue,
                    // elevation: 4.0,
                    onPressed: () {
                      Navigator.of(context).pop();
                      // Navigator.of(context).push<dynamic>(
                      //     MaterialPageRoute<dynamic>(
                      //         builder:(BuildContext context){
                      //           return InventoryManagerAddNewProductWithBarcode();
                      //         }
                      //     )
                      // );
                    },
                    child: Text('ADD PRODUCT(BARCODE)',
                      style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 18.0,
                          fontFamily: 'Montserrat'
                      ),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Container(
                  width: MediaQuery
                      .of(context)
                      .size
                      .width,
                  child: ElevatedButton(
                    // color: Colors.blue,
                    // elevation: 4.0,
                    onPressed: () {
                      Navigator.of(context).pop();
                      // Navigator.of(context).push<dynamic>(
                      //     MaterialPageRoute<dynamic>(
                      //         builder:(BuildContext context){
                      //           return InventoryManagerAddNewProductWithoutBarcode();
                      //         }
                      //     )
                      // );
                    },
                    child: Text('ADD PRODUCT(NO BARCODE)',
                      style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 18.0,
                          fontFamily: 'Montserrat'
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ));
  }
}
