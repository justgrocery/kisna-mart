import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:ansimart/show-product-details.dart';
import 'package:ansimart/main.dart';

bool refreshing = false;


class ShowProductLookupResults extends StatefulWidget {
  const ShowProductLookupResults({super.key});

  @override
  _ShowProductLookupResultsState createState() => _ShowProductLookupResultsState();
}

class _ShowProductLookupResultsState extends State<ShowProductLookupResults> {

  void getProductDetails()
  {

    setState(() {
      searchingBarCode = true;
      barCodeSearchResults = [];
      barCodeSearchResultsMap = Map<int, ProductBasicDetails>();
    });

    print('getProductDetails:' + barCodeToSearch);

    FirebaseDatabase.instance
        .ref()
        .child('stores')
        .child('KIRANAWALA_STORE_11')
        .child('products')
        .orderByChild('barcode')
        .equalTo(barCodeToSearch.trim().toLowerCase())
        .once()
        .then((databaseEvent) {
      if (databaseEvent.snapshot.value != null) {
        Map<dynamic, dynamic> productSnapshotMap = databaseEvent.snapshot.value as Map;
        productSnapshotMap.forEach((dynamic key, dynamic value) {
          print(value);
          print(key);
          barCodeSearchResultsMap[int.parse(key)] = ProductBasicDetails(
              value['title'],
              value['price'],
              value['productcode'],
              value['barcode'],
              value['imageurl'],
              value['category'],
              value['brand'],
              'N/A',
              'N/A',
              'N/A'
          );
        });
        print(barCodeSearchResultsMap);
        print(barCodeSearchResultsMap.length);

        barCodeSearchResultsMap.forEach((key, value) {
          barCodeSearchResults.add(value);
        });

        setState(() {
          searchingBarCode = false;
        });
        Navigator.of(context).pop();
        Navigator.of(context).push<dynamic>(
            MaterialPageRoute<dynamic>(
                builder:(BuildContext context){
                  return ShowProductLookupResults();
                }
            )
        );
      }
      else
      {
        setState(() {
          searchingBarCode = false;
        });
        Navigator.of(context).pop();
        Navigator.of(context).push<dynamic>(
            MaterialPageRoute<dynamic>(
                builder:(BuildContext context){
                  return ShowProductLookupResults();
                }
            )
        );
      }
    });





  }

//   Future scan() async {
//     setState(() {
//       searchingBarCode = true;
//       barCodeSearchResults = List<ProductBasicDetails>();
//       barCodeSearchResultsMap = Map<int, ProductBasicDetails>();
//     });
//
//     try {
//       barCodeToSearch = (await BarcodeScanner.scan()).toString();
//       print('Scanned BarCode:' + barCodeToSearch.trim());
//
//       print(barCodeToSearch);
//       if (barCodeToSearch.length > 0) {
//         getProductDetails();
//       }
//     } on PlatformException catch (e) {
//       print('Platform Exception');
//       if (e.code == BarcodeScanner.CameraAccessDenied) {
//         print('Camera Access Denied');
//         setState(() {
//           searchingBarCode = false;
// //          Navigator.of(context).pop();
// //          Navigator.of(context).push<dynamic>(MaterialPageRoute<dynamic>(
// //              builder:(BuildContext context){
// //                return ProductLookUp();
// //              }));
//         });
//       } else {
//         print('Scan Error. Not Camera Access Error');
//         setState(() {
//           searchingBarCode = false;
// //          Navigator.of(context).pop();
// //          Navigator.of(context).push<dynamic>(MaterialPageRoute<dynamic>(
// //              builder:(BuildContext context){
// //                return ProductLookUp();
// //              }));
//         });
//
//       }
//     } on FormatException {
//       print('Scan Format Exception');
//       setState(() {
//         searchingBarCode = false;
// //        Navigator.of(context).pop();
// //        Navigator.of(context).push<dynamic>(MaterialPageRoute<dynamic>(
// //            builder:(BuildContext context){
// //              return ProductLookUp();
// //            }));
//       });
//     } catch (e) {
//       print('Error Caught in Catch Statement');
//       setState(() {
//         searchingBarCode = false;
// //        Navigator.of(context).pop();
// //        Navigator.of(context).push<dynamic>(MaterialPageRoute<dynamic>(
// //            builder:(BuildContext context){
// //              return ProductLookUp();
// //            }));
//       });
//     }
//   }

  Future getBarCode() async {

    setState(() {
      searchingBarCode = true;
      barCodeSearchResults = <ProductBasicDetails>[];
      barCodeSearchResultsMap = Map<int, ProductBasicDetails>();
    });

    barCodeToSearch = await Navigator.of(context).push<dynamic>(
        MaterialPageRoute<dynamic>(builder: (BuildContext context) {
          return ProductLookUpRequestBarCode();
        }));
    print(barCodeToSearch);
    if (barCodeToSearch != null && barCodeToSearch.length > 0) {
      getProductDetails();
    }
  }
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
                          return const HomePageListViewSearch();
                        }));
              },
            ),
            // title: Text(
            //   'Search Results',
            //   style: TextStyle(
            //       fontFamily: 'Montserrat',
            //       fontWeight: FontWeight.bold,
            //       fontSize: 20.0),
            // ),
            centerTitle: true,
            // actions: <Widget>[
            //   IconButton(
            //       onPressed:(){
            //         print('Opening Category Manager');
            //         Navigator.of(context).pop();
            //         Navigator.of(context).push<dynamic>(
            //             MaterialPageRoute<dynamic>(
            //                 builder: (BuildContext context){
            //                   return InventoryManagerCategoryManager();
            //                 }
            //             )
            //         );
            //       },
            //       icon:Icon(Icons.category)
            //   ),
            //
            //   IconButton(
            //     onPressed:(){
            //       print('Adding Product(No BarCode');
            //       Navigator.of(context).pop();
            //       Navigator.of(context).push<dynamic>(
            //           MaterialPageRoute<dynamic>(
            //               builder: (BuildContext context){
            //                 return InventoryManagerAddNewProductWithoutBarcode();
            //               }
            //           )
            //       );
            //
            //     },
            //     icon:Icon(Icons.add_box),
            //     tooltip: 'WITHOUT BARCODE',
            //   ),
            //   IconButton(
            //     onPressed:(){
            //       print('Adding Product(With BarCode');
            //       Navigator.of(context).pop();
            //       Navigator.of(context).push<dynamic>(
            //           MaterialPageRoute<dynamic>(
            //               builder: (BuildContext context){
            //                 return InventoryManagerAddNewProductWithBarcode();
            //               }
            //           )
            //       );
            //
            //     },
            //     icon:Icon(Icons.add_photo_alternate),
            //     tooltip: 'WITHOUT BARCODE',
            //   ),
            //   IconButton(
            //       onPressed:() {
            //         scan();
            //       },
            //       icon:Icon(Icons.scanner)
            //   ),
            //   IconButton(
            //     onPressed:() {
            //       getBarCode();
            //     },
            //     icon:Icon(Icons.add_photo_alternate),
            //   ),
            //   IconButton(
            //       onPressed:() {
            //         Navigator.of(context).pop();
            //         Navigator.of(context).push<dynamic>(MaterialPageRoute<dynamic>(
            //             builder:(BuildContext context){
            //               return InventoryManagerProductNameLookUp();
            //             }
            //         ));
            //       },
            //       icon:Icon(Icons.search)
            //   ),
            // ],
          ),
        // drawer: Drawer(
        //     child:Column(
        //       mainAxisAlignment: MainAxisAlignment.center,
        //         crossAxisAlignment: CrossAxisAlignment.center,
        //         children:<Widget>[
        //           Padding(
        //             padding: const EdgeInsets.all(8.0),
        //             child: Container(
        //               width:MediaQuery.of(context).size.width,
        //               child: ElevatedButton(
        //                   onPressed:(){},
        //                   child: Text('SCAN BARCODE',
        //                     style: TextStyle(color: Colors.white,
        //                         fontSize: 18.0,
        //                         fontFamily: 'Montserrat',
        //                         fontWeight: FontWeight.bold
        //                     ),
        //                   )
        //               ),
        //             ),
        //           ),
        //           Padding(
        //             padding: const EdgeInsets.all(8.0),
        //             child: Container(
        //               width: MediaQuery
        //                   .of(context)
        //                   .size
        //                   .width,
        //               child: ElevatedButton(
        //                 onPressed: () {
        //                   getBarCode();
        //                 },
        //                 child: Text('ENTER BARCODE',
        //                   style: TextStyle(
        //                       color: Colors.white,
        //                       fontWeight: FontWeight.bold,
        //                       fontSize: 18.0,
        //                       fontFamily: 'Montserrat'
        //                   ),
        //                 ),
        //               ),
        //             ),
        //           ),
        //           Padding(
        //             padding: const EdgeInsets.all(8.0),
        //             child: Container(
        //               width: MediaQuery
        //                   .of(context)
        //                   .size
        //                   .width,
        //               child: ElevatedButton(
        //                 onPressed: () {
        //                   Navigator.of(context).push<dynamic>(MaterialPageRoute<dynamic>(
        //                       builder:(BuildContext context){
        //                         return AlgoliaSearch(title:'KIRANAWALA');
        //                       }
        //                   )).then((dynamic code){
        //                     if(code != null)
        //                     {
        //                       setState(() {
        //                       });
        //                       print(code.toString());
        //                     }
        //                   });
        //                 },
        //                 child: Text('SEARCH NAME',
        //                   style: TextStyle(
        //                       color: Colors.white,
        //                       fontWeight: FontWeight.bold,
        //                       fontSize: 18.0,
        //                       fontFamily: 'Montserrat'
        //                   ),
        //                 ),
        //               ),
        //             ),
        //           ),
        //         ]
        //     )
        // ),

          body:
          Container(
            color:Colors.white,
              child: Column(
                children: <Widget>[
                  Expanded(
                    flex: 1,
                    child: Column(
                        children:<Widget>[
                          Text(
                            'AVAILABLE SKUs :' +
                                barCodeSearchResults.length.toString(),
                            style: TextStyle(
                                fontFamily: 'Montserrat',
                                fontWeight: FontWeight.bold,
                                fontSize: 20.0),
                          ),
                        ]

                    ),
                  ),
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
                                Dismissible(
                                  key:Key(barCodeSearchResults[index].productID.toString()),
                                  confirmDismiss: (direction) async {
                                    if (direction == DismissDirection.endToStart) {
                                      final bool res = await showDialog(
                                          context: context,
                                          builder: (BuildContext context) {
                                            return AlertDialog(
                                              content: const Text(
                                                "ARE YOU SURE?",
                                                style: TextStyle(
                                                    fontFamily: 'Montserrat',
                                                    fontSize: 24.0,
                                                    color:Colors.black
                                                ),),
                                              actions: <Widget>[
                                                ElevatedButton(
                                                  child: Text(
                                                    "Cancel",
                                                    style: TextStyle(fontFamily: 'Montserrat', fontWeight:FontWeight.bold,
                                                        fontSize: 24.0,color: Colors.black),
                                                  ),
                                                  onPressed: () {
                                                    Navigator.of(context).pop();
                                                  },
                                                ),
                                                ElevatedButton(
                                                    child: Text(
                                                      "Delete",
                                                      style: TextStyle(fontFamily: 'Montserrat',fontWeight: FontWeight.bold,
                                                          fontSize: 24.0,color: Colors.red),
                                                    ),
                                                    onPressed: () {
                                                      skuToUpdate = barCodeSearchResults[index].productID;
                                                      // TODO: Delete the item from DB etc..
                                                      FirebaseDatabase
                                                          .instance
                                                          .reference()
                                                          .child('stores')
                                                          .child(productNode)
                                                          .child('products')
                                                          .child(skuToUpdate.toString())
                                                          .remove().then((value) {
                                                        print('PRODUCT DELETION SUCCESSFUL:' +
                                                            skuToUpdate.toString());
                                                        productUpdateStatus = 'SUCCESS';

                                                        barCodeSearchResultsMap.remove(
                                                            skuToUpdate);

                                                        barCodeSearchResults =
                                                            <ProductBasicDetails>[];
                                                        barCodeSearchResultsMap.forEach((key,
                                                            value) {
                                                          barCodeSearchResults.add(value);
                                                        });

                                                        barCodeSearchResults.sort((a, b) {
                                                          return (
                                                              a.productName.compareTo(
                                                                  b.productName)
                                                          );
                                                        });
                                                        setState(() {});
                                                        Navigator.of(context).pop();
                                                      });
                                                    }
                                                ),
                                              ],
                                            );
                                          });
                                      return res;
                                    } else {
                                      return null;
                                    }
                                  },
                                  onDismissed:(direction) {},
                                  child: Container(
                                    padding: EdgeInsets.all(8.0),
                                    color:Colors.white,
                                    child: ElevatedButton(
                                      onPressed: ()
                                      {
                                        print('Product Selected');
                                        skuToUpdate = barCodeSearchResults[index].productID;
                                        productSearchResult = barCodeSearchResults[index];
                                        Navigator.of(context).pop();
                                        Navigator.of(context).push<dynamic>(
                                            MaterialPageRoute<dynamic>(
                                                builder: (BuildContext context){
                                                  // return ProductUpdateOptions();
                                                  return ShowProductDetails();
                                                }
                                            )
                                        );
                                      },
                                      child: Container(
                                        margin: const EdgeInsets.all(2.0),
                                        decoration: BoxDecoration(
                                            borderRadius: BorderRadius.all(Radius.circular(5.0)),
                                            border: Border.all(color: Colors.blueGrey)),
                                        height: 120,
                                        child: Row(
                                          children: <Widget>[
                                            Expanded(
                                              flex: 4,
                                              child: new Stack(
                                                children: <Widget>[
                                                  Padding(
                                                    padding: const EdgeInsets.all(8.0),
                                                    child: Container(
                                                      //margin: new EdgeInsets.only(left: 46.0),
                                                      decoration: new BoxDecoration(
                                                        shape: BoxShape.rectangle,
                                                        color: new Color(0xFFFFFFFF),
                                                        borderRadius:
                                                        new BorderRadius.circular(8.0),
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
                                                        "\u20B9" +
                                                            barCodeSearchResults[index]
                                                                .productPrice.toString(),
                                                        maxLines: 4,
                                                        style: TextStyle(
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
