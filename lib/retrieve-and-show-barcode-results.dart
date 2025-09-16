import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:ansimart/im-show-barcode-duplicates.dart';
import 'package:ansimart/show-barcode-duplicates.dart';
import 'package:ansimart/show-stock-position-barcode-duplicates.dart';
import 'add-product-with-barcode.dart';
import 'add-product-without-barcode.dart';
import 'home-page-list-view-search.dart';
import 'main.dart';
import 'show-product-details.dart';

bool refreshing = false;

class RetrieveAndShowBarCodeResults extends StatefulWidget {
  const RetrieveAndShowBarCodeResults({super.key});

  @override
  RetrieveAndShowBarCodeResultsState createState() =>
      RetrieveAndShowBarCodeResultsState();
}

class RetrieveAndShowBarCodeResultsState
    extends State<RetrieveAndShowBarCodeResults> {
  FocusNode addProductWithBarCodeButtonFocusNode = new FocusNode();
  FocusNode addProductWithoutBarCodeButtonFocusNode = new FocusNode();

    void getProductDetailsFromCache() {

    print('RetrieveAndShowBarCodeResults -> getProductDetailsFromCache');
    print('RetrieveAndShowBarCodeResults -> getProductDetailsFromCache -> SKU' + imBarCodeToSearch);
    print('RetrieveAndShowBarCodeResults -> getProductDetailsFromCache -> Full Product Map Size' + stockPositionSKUToProductDetailsMap.length.toString());
    print('RetrieveAndShowBarCodeResults -> getProductDetailsFromCache -> Full Product List Size' + stockPositionProductDetailsList.length.toString());

    String trimmedBarCode = '';
    if(int.tryParse(imBarCodeToSearch.toLowerCase()) != null)
    {
      trimmedBarCode = int.parse(imBarCodeToSearch.toLowerCase()).toString();
    }
    else
    {
      trimmedBarCode = imBarCodeToSearch.toLowerCase();
    }
    print ('Trimmed BarCode:' + trimmedBarCode);


    setState(() {
      imSearchingBarCode = true;
      stockPositionBarCodeSearchResultsList = [];
      stockPositionBarCodeSearchResultsMap = {};

    });

    if (kDebugMode) {
      print('getProductDetails:$imBarCodeToSearch');
    }

    if (
    stockPositionProductDetailsList
        .where((element) => element.productBarCode.toString().toLowerCase() ==
        trimmedBarCode.toLowerCase()).isNotEmpty) {
      print('Product Found!!');
    }

    stockPositionProductDetailsList
        .where((element) =>
    element.productBarCode.toString()
        .toLowerCase() == trimmedBarCode.toLowerCase()).forEach((
        element) {
      print(element.productBarCode);
      stockPositionBarCodeSearchResultsMap[element.productSKU] = element;
    });

    if(stockPositionBarCodeSearchResultsMap.length > 0)
      {
        print('Products Found (Map) : ' + stockPositionBarCodeSearchResultsMap.length.toString());

        stockPositionBarCodeSearchResultsMap.forEach((key, value) {
          stockPositionBarCodeSearchResultsList.add(value);
        });
        print('Products Found (List) : ' + stockPositionBarCodeSearchResultsList.length.toString());

        // setState(() {
        //   imSearchingBarCode = false;
        // });

        if (stockPositionBarCodeSearchResultsMap.length == 1)
        {
          stockPositionProductSearchResult = stockPositionBarCodeSearchResultsList[0];
          imProductFound = true;
          Navigator.of(context).pop();
          Navigator.of(context)
              .push<dynamic>(MaterialPageRoute(builder: (BuildContext context) {
            return ShowProductDetails();
          }));
        }
        else if (stockPositionBarCodeSearchResultsMap.length > 1)
        {
          Navigator.of(context)
              .push<dynamic>(
              MaterialPageRoute(builder: (BuildContext context) {
                return ShowStockPositionBarCodeDuplicates();
              })).then((value) {
                print(value);
            if (value != null) {
              // playAddToCartSound();
              setState(() {
                searchingBarCode = false;
              });
            }
            else {
              // playWarningSound();
              setState(() {
                searchingBarCode = false;
              });
            }
          });
        }
        else
          {
            print('Product not found');
            setState(() {
              imSearchingBarCode = false;
            });
          }
      }
    else
      {
        print('Product not found');
        setState(() {
          imSearchingBarCode = false;
        });
      }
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

  @override
  void initState() {
    WidgetsFlutterBinding.ensureInitialized();

    // TODO: implement initState
    super.initState();
    print('RetrieveAndShowProductResults -> initState');
    // getProductDetails();
    getProductDetailsFromCache();
    WidgetsBinding.instance?.addPostFrameCallback((_) {
      // do something
      print("Build Completed");
      FocusScope.of(context).requestFocus(addProductWithBarCodeButtonFocusNode);
    });
  }

  @override
  Widget build(BuildContext context) {
    imBarCodeSearchResults = [];
    imBarCodeSearchResultsMap.forEach((key, value) {
      imBarCodeSearchResults.add(value);
      if (kDebugMode) {
        print(key);
      }
      if (kDebugMode) {
        print(value.productID);
      }
    });
    if (kDebugMode) {
      print('BarcodeSearchResults:');
    }
    if (kDebugMode) {
      print(imBarCodeSearchResults);
    }

    imBarCodeSearchResults.sort((a, b) {
      return a.productName.compareTo(b.productName);
    });

    if (imSearchingBarCode) {
      return Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          leading: IconButton(
            icon: Icon(Icons.keyboard_backspace),
            onPressed: () {
              Navigator.of(context).pop();
              Navigator.of(context).push<dynamic>(
                  MaterialPageRoute<dynamic>(builder: (BuildContext context) {
                return const HomePageListViewSearch();
              }));
            },
          ),
          centerTitle: true,
        ),
        body: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: <Widget>[
            Text(
              imBarCodeToSearch.toString(),
              style: const TextStyle(
                fontFamily: 'Montserrat',
                fontWeight: FontWeight.bold,
              ),
            ),
            const Text(
              'RETRIEVING BARCODE DETAILS',
              style: TextStyle(
                fontFamily: 'Montserrat',
                fontWeight: FontWeight.bold,
              ),
            ),
            const LinearProgressIndicator()
          ],
        ),
      );
    } else {
      if (imBarCodeSearchResults.isNotEmpty) {
        return Scaffold(
          appBar: AppBar(
            automaticallyImplyLeading: false,
            leading: IconButton(
              icon: Icon(Icons.keyboard_backspace),
              onPressed: () {
                Navigator.of(context).pop();
                Navigator.of(context).push<dynamic>(
                    MaterialPageRoute<dynamic>(builder: (BuildContext context) {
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
          //     child: Column(
          //         mainAxisAlignment: MainAxisAlignment.center,
          //         crossAxisAlignment: CrossAxisAlignment.center,
          //         children: <Widget>[
          //           Padding(
          //             padding: const EdgeInsets.all(8.0),
          //             child: Container(
          //               width: MediaQuery
          //                   .of(context)
          //                   .size
          //                   .width,
          //               child: ElevatedButton(
          //                   onPressed: () {},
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
          //                   Navigator.of(context).push<dynamic>(
          //                       MaterialPageRoute<dynamic>(
          //                           builder: (BuildContext context) {
          //                             return AlgoliaSearch(title: 'KIRANAWALA');
          //                           }
          //                       )).then((dynamic code) {
          //                     if (code != null) {
          //                       setState(() {});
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

          body: Container(
              color: Colors.white,
              child: Column(
                children: <Widget>[
                  Expanded(
                    flex: 1,
                    child: Column(children: <Widget>[
                      Text(
                        'AVAILABLE SKUs :' +
                            imBarCodeSearchResults.length.toString(),
                        style: TextStyle(
                            fontFamily: 'Montserrat',
                            fontWeight: FontWeight.bold,
                            fontSize: 20.0),
                      ),
                    ]),
                  ),
                  Expanded(
                      flex: 20,
                      child: Container(
                        color: Colors.white,
                        child: ListView.builder(
                            itemCount: imBarCodeSearchResults.length,
                            itemBuilder: (BuildContext context, int index) {
                              return Dismissible(
                                key: Key(imBarCodeSearchResults[index]
                                    .productID
                                    .toString()),
                                confirmDismiss: (direction) async {
                                  if (direction ==
                                      DismissDirection.endToStart) {
                                    final bool res = await showDialog(
                                        context: context,
                                        builder: (BuildContext context) {
                                          return AlertDialog(
                                            content: Text(
                                              "ARE YOU SURE?",
                                              style: TextStyle(
                                                  fontFamily: 'Montserrat',
                                                  fontSize: 24.0,
                                                  color: Colors.black),
                                            ),
                                            actions: <Widget>[
                                              ElevatedButton(
                                                child: Text(
                                                  "Cancel",
                                                  style: TextStyle(
                                                      fontFamily: 'Montserrat',
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      fontSize: 24.0,
                                                      color: Colors.black),
                                                ),
                                                onPressed: () {
                                                  Navigator.of(context).pop();
                                                },
                                              ),
                                              ElevatedButton(
                                                  child: Text(
                                                    "Delete",
                                                    style: TextStyle(
                                                        fontFamily:
                                                            'Montserrat',
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        fontSize: 24.0,
                                                        color: Colors.red),
                                                  ),
                                                  onPressed: () {
                                                    imSKUToUpdate =
                                                        imBarCodeSearchResults[
                                                                index]
                                                            .productID;
                                                    // TODO: Delete the item from DB etc..
                                                    FirebaseDatabase.instance
                                                        .ref()
                                                        .child('stores')
                                                        .child('KIRANAWALA_STORE_11')
                                                        .child('products')
                                                        .child(skuToUpdate
                                                            .toString())
                                                        .remove()
                                                        .then((value) {
                                                      print(
                                                          'PRODUCT DELETION SUCCESSFUL:' +
                                                              imSKUToUpdate
                                                                  .toString());
                                                      imProductUpdateStatus =
                                                          'SUCCESS';

                                                      imBarCodeSearchResultsMap
                                                          .remove(
                                                              imSKUToUpdate);

                                                      imBarCodeSearchResults =
                                                          <imProductBasicDetails>[];
                                                      imBarCodeSearchResultsMap
                                                          .forEach(
                                                              (key, value) {
                                                        imBarCodeSearchResults
                                                            .add(value);
                                                      });

                                                      imBarCodeSearchResults
                                                          .sort((a, b) {
                                                        return (a.productName
                                                            .compareTo(
                                                                b.productName));
                                                      });
                                                      setState(() {});
                                                      Navigator.of(context)
                                                          .pop();
                                                    });
                                                  }),
                                            ],
                                          );
                                        });
                                    return res;
                                  } else {
                                    return null;
                                  }
                                },
                                onDismissed: (direction) {},
                                child: Container(
                                  padding: EdgeInsets.all(8.0),
                                  color: Colors.white,
                                  child: ElevatedButton(
                                    onPressed: () {
                                      print('Product Selected');
                                      imProductFound = true;
                                      imSKUToUpdate =
                                          imBarCodeSearchResults[index]
                                              .productID;
                                      imProductSearchResult =
                                          imBarCodeSearchResults[index];
                                      Navigator.of(context).pop();
                                      Navigator.of(context).push<dynamic>(
                                          MaterialPageRoute<dynamic>(
                                              builder: (BuildContext context) {
                                        // return ProductUpdateOptions();
                                        return ShowProductDetails();
                                      }));
                                    },
                                    child: Container(
                                      margin: const EdgeInsets.all(2.0),
                                      decoration: BoxDecoration(
                                          borderRadius: BorderRadius.all(
                                              Radius.circular(5.0)),
                                          border: Border.all(
                                              color: Colors.blueGrey)),
                                      height: 120,
                                      child: Row(
                                        children: <Widget>[
                                          Expanded(
                                            flex: 4,
                                            child: new Stack(
                                              children: <Widget>[
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.all(8.0),
                                                  child: Container(
                                                    //margin: new EdgeInsets.only(left: 46.0),
                                                    decoration:
                                                        new BoxDecoration(
                                                      shape: BoxShape.rectangle,
                                                      color:
                                                          new Color(0xFFFFFFFF),
                                                      borderRadius:
                                                          new BorderRadius
                                                              .circular(8.0),
                                                      image: DecorationImage(
                                                        image: NetworkImage(
                                                            imBarCodeSearchResults[
                                                                    index]
                                                                .productImageURL),
                                                        fit: BoxFit.contain,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                                Positioned(
                                                  right: 0,
                                                  child: Container(
                                                    color: Colors.yellow,
                                                    child: Text(
                                                      "\u20B9" +
                                                          imBarCodeSearchResults[
                                                                  index]
                                                              .productPrice
                                                              .toString(),
                                                      maxLines: 4,
                                                      style: TextStyle(
                                                          color: Colors.black,
                                                          fontSize: 18.0,
                                                          fontWeight:
                                                              FontWeight.bold,
                                                          fontFamily:
                                                              "Montserrat"),
                                                    ),
                                                  ),
                                                ),
                                                Positioned(
                                                  right: 0,
                                                  bottom: 0,
                                                  child: Container(
                                                    child: (imBarCodeSearchResults[
                                                                    index]
                                                                .productStatus ==
                                                            'ACTIVE')
                                                        ? Icon(
                                                            Icons.check_circle,
                                                            color: Colors.green)
                                                        : Icon(
                                                            Icons.check_circle,
                                                            color: Colors.red),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          Expanded(
                                            flex: 6,
                                            child: Column(children: <Widget>[
                                              Expanded(
                                                flex: 4,
                                                child: Center(
                                                  child: Text(
                                                    imBarCodeSearchResults[
                                                            index]
                                                        .productName
                                                        .toUpperCase(),
                                                    maxLines: 4,
                                                    style: TextStyle(
                                                        color: Colors.black,
                                                        fontSize: 12.0,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        fontFamily:
                                                            "Montserrat"),
                                                  ),
                                                ),
                                              ),
                                              Expanded(
                                                flex: 1,
                                                child: Center(
                                                  child: Text(
                                                    imBarCodeSearchResults[
                                                            index]
                                                        .productBarCode
                                                        .toUpperCase(),
                                                    maxLines: 1,
                                                    style: TextStyle(
                                                        color: Colors.black,
                                                        fontSize: 12.0,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        fontFamily:
                                                            "Montserrat"),
                                                  ),
                                                ),
                                              ),
                                              Expanded(
                                                flex: 1,
                                                child: Center(
                                                  child: Text(
                                                    imBarCodeSearchResults[
                                                            index]
                                                        .productID
                                                        .toString(),
                                                    maxLines: 1,
                                                    style: TextStyle(
                                                        color: Colors.black,
                                                        fontSize: 12.0,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        fontFamily:
                                                            "Montserrat"),
                                                  ),
                                                ),
                                              ),
                                              Expanded(
                                                flex: 1,
                                                child: Center(
                                                  child: Text(
                                                    imBarCodeSearchResults[
                                                            index]
                                                        .productCategory
                                                        .toString(),
                                                    maxLines: 1,
                                                    style: TextStyle(
                                                        color: Colors.black,
                                                        fontSize: 12.0,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        fontFamily:
                                                            "Montserrat"),
                                                  ),
                                                ),
                                              ),
                                              Expanded(
                                                flex: 1,
                                                child: Center(
                                                  child: Text(
                                                    imBarCodeSearchResults[
                                                            index]
                                                        .productBrand
                                                        .toString(),
                                                    maxLines: 1,
                                                    style: TextStyle(
                                                        color: Colors.black,
                                                        fontSize: 12.0,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        fontFamily:
                                                            "Montserrat"),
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
                      ))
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
                    if (addProductWithBarCodeButtonFocusNode.hasFocus) {
                      print(
                          'ShowProductOptions -> changeCategoryButtonFocusNode.hasFocus - > ' +
                              addProductWithBarCodeButtonFocusNode.hasFocus
                                  .toString());
                      print(
                          'Switching Focus To: showStockInwardHistoryButtonFocusNode');
                      FocusScope.of(context).requestFocus(
                          addProductWithoutBarCodeButtonFocusNode);
                      setState(() {});
                    }

                    if (addProductWithoutBarCodeButtonFocusNode.hasFocus) {
                      print(
                          'ShowProductOptions -> changeCategoryButtonFocusNode.hasFocus - > ' +
                              addProductWithoutBarCodeButtonFocusNode.hasFocus
                                  .toString());
                      print(
                          'Switching Focus To: showStockInwardHistoryButtonFocusNode');
                      FocusScope.of(context)
                          .requestFocus(addProductWithBarCodeButtonFocusNode);
                      setState(() {});
                    }

                    print('FocusScope -> Focus ->arrowDown:Handled');
                    return KeyEventResult.handled;
                  }
                  if (event.isKeyPressed(LogicalKeyboardKey.arrowUp)) {
                    print('FocusScope:Arrow Key UP Pressed.');
                    if (addProductWithBarCodeButtonFocusNode.hasFocus) {
                      print(
                          'ShowProductOptions -> changeNameButtonFocusNode.hasFocus - > ' +
                              addProductWithBarCodeButtonFocusNode.hasFocus
                                  .toString());
                      print('Switching Focus To: stockInwardButtonFocusNode');
                      FocusScope.of(context).requestFocus(
                          addProductWithoutBarCodeButtonFocusNode);
                      setState(() {});
                    }

                    if (addProductWithoutBarCodeButtonFocusNode.hasFocus) {
                      print(
                          'ShowProductOptions -> changeNameButtonFocusNode.hasFocus - > ' +
                              addProductWithoutBarCodeButtonFocusNode.hasFocus
                                  .toString());
                      print('Switching Focus To: stockInwardButtonFocusNode');
                      FocusScope.of(context)
                          .requestFocus(addProductWithBarCodeButtonFocusNode);
                      setState(() {});
                    }

                    print('FocusScope -> Focus ->arrowDown:Handled');
                    return KeyEventResult.handled;
                  }

                  if (event.isKeyPressed(LogicalKeyboardKey.tab)) {
                    print('FocusScope -> Focus ->Tab:Handled');

                    return KeyEventResult.handled;
                  }
                  if (event.isKeyPressed(LogicalKeyboardKey.escape)) {
                    Navigator.of(context).pop();
                    return KeyEventResult.handled;
                  }
                  if (event.isKeyPressed(LogicalKeyboardKey.enter) ||
                      event.isKeyPressed(LogicalKeyboardKey.numpadEnter)) {
                    print('FocusScope -> Focus ->Enter:Pressed');
                    if (addProductWithBarCodeButtonFocusNode.hasFocus) {
                      // print('ShowProductOptions -> changeNameButtonFocusNode.hasFocus - > ' + getBarCodeButtonFocusNode.hasFocus.toString());

                      newProductName = 'PRODUCT NAME';
                      newProductPrice = 1.0;
                      newProductImageURL = 'https://firebasestorage.googleapis.com/v0/b/oshop-21421.appspot.com/o/organization%2Fkiranawala.jpg?alt=media&token=07614d66-6dbc-4e09-a2c5-7db7bf4efdad';
                      newProductBrand = 'NO BRAND';
                      newProductCategory = 'NO CATEGORY';
                      newProductRecentStockOutwardDate = 'N/A';
                      newProductRecentStockOutwardTime = 'N/A';
                      newProductRecentStockOutwardTimeStamp = 'N/A';
                      newProductRecentStockOutwardTimeAsMilliSecondsSinceEpoch = 0;
                      newProductStockInwardTillDate = 0;
                      newProductStockOutwardTillDate = 0;
                      newProductRecentStockInwardDate = 'N/A';
                      newProductRecentStockInwardTime = 'N/A';
                      newProductRecentStockPositionResetDate = 'N/A';
                      newProductRecentStockPositionResetTime ='N/A';
                      newProductRecentStockInwardQty = 0;

                      focusProductBarCodeButton = false;
                      focusProductNameButton = true;
                      focusProductPriceButton = false;
                      focusProductCategoryButton = false;
                      focusProductBrandButton = false;
                      focusAddProductButton = false;

                      Navigator.of(context).pop();
                      Navigator.of(context).push<dynamic>(
                          MaterialPageRoute<dynamic>(
                              builder: (BuildContext context) {
                        return const AddNewProduct();
                      }));
                    }

                    if (addProductWithoutBarCodeButtonFocusNode.hasFocus) {
                      // print('ShowProductOptions -> changePriceButtonFocusNode.hasFocus - > ' + getNameButtonFocusNode.hasFocus.toString());
                      Navigator.of(context).push<dynamic>(
                          MaterialPageRoute<dynamic>(
                              builder: (BuildContext context) {
                        return const AddProductWithoutBarcode();
                      }));
                    }
                    return KeyEventResult.handled;
                  }
                  return KeyEventResult.ignored;
                },
                child:  WillPopScope(
                onWillPop: () async {
                return false;
                },
                  child: Scaffold(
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
                              imBarCodeToSearch,
                              style: TextStyle(
                                fontFamily: 'Montserrat',
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          Center(
                            child: Text(
                              'NO PRODUCT(S) IN SYSTEM',
                              style: TextStyle(
                                fontFamily: 'Montserrat',
                                fontWeight: FontWeight.bold,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                          RawKeyboardListener(
                            focusNode:addProductWithBarCodeButtonFocusNode,
                            onKey: null,
                            child: Container(
                              padding: EdgeInsets.all(8.0),
                              decoration: BoxDecoration(
                                  color: ((addProductWithBarCodeButtonFocusNode
                                          .hasFocus)
                                      ? Colors.blueGrey
                                      : Colors.white)),
                              width: MediaQuery.of(context).size.width,
                              child: ElevatedButton(
                                // color: Colors.blue,
                                // elevation: 4.0,
                                onPressed: () {
                                  nextBarCode = imBarCodeToSearch;
                                  nextBarCodeAvailable = true;
                                  Navigator.of(context).pop();
                                  Navigator.of(context).push<dynamic>(
                                      MaterialPageRoute<dynamic>(
                                          builder: (BuildContext context) {
                                    return AddNewProduct();
                                  }));
                                },
                                child: Text(
                                  'ADD PRODUCT(BARCODE)',
                                  style: TextStyle(
                                      color: Colors.black,
                                      fontWeight: FontWeight.bold,
                                      fontFamily: 'Montserrat'),
                                ),
                              ),
                            ),
                          ),
                          RawKeyboardListener(
                            focusNode:addProductWithoutBarCodeButtonFocusNode,
                            onKey:null,
                            child: Container(
                              padding: EdgeInsets.all(8.0),
                              decoration: BoxDecoration(
                                  color: (addProductWithoutBarCodeButtonFocusNode
                                          .hasFocus
                                      ? Colors.blueGrey
                                      : Colors.white)),
                              width: MediaQuery.of(context).size.width,
                              child: ElevatedButton(
                                // color: Colors.blue,
                                // elevation: 4.0,
                                onPressed: () {
                                  Navigator.of(context).pop();
                                  Navigator.of(context).push<dynamic>(
                                      MaterialPageRoute<dynamic>(
                                          builder: (BuildContext context) {
                                    return AddProductWithoutBarcode();
                                  }));
                                },
                                child: Text(
                                  'ADD PRODUCT(NO BARCODE)',
                                  style: TextStyle(
                                      color: Colors.black,
                                      fontWeight: FontWeight.bold,
                                      fontFamily: 'Montserrat'),
                                ),
                              ),
                            ),
                          ),
                        ],
                      )),
                )));
    }
  }
}
