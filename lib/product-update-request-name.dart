import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:ansimart/text-based-product-lookup.dart';
import '../../main.dart';
import 'inventory-manager-show-product-details.dart';


class ProductUpdateRequestName extends StatefulWidget {
  @override
  _ProductUpdateRequestNameState createState() => _ProductUpdateRequestNameState();
}

class _ProductUpdateRequestNameState extends State<ProductUpdateRequestName> {
  TextEditingController productNameTextController = TextEditingController();

  FocusNode productNameTextFormFieldFocusNode = new FocusNode();
  FocusNode productNameTextInputFieldFocusNode = new FocusNode();

  String inputValue = '';
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    print('ProductUpdateRequestName: SKU' + stockPositionProductSearchResult.productSKU.toString() );
    print('ProductUpdateRequestName: NAME' + stockPositionProductSearchResult.productName);
    productNameTextController.text = stockPositionProductSearchResult.productName;
  }

  @override
  Widget build(BuildContext context) {
    {
      AppBar appBar = AppBar(
        automaticallyImplyLeading: false,
        leading: IconButton(
          icon: Icon(Icons.keyboard_backspace),
          tooltip: 'Go Back',
          onPressed: () {
            Navigator.of(context).pop(null);
          },
        ),
        title:Text('CHANGE PRODUCT NAME',
          style: TextStyle(
            fontFamily: 'Montserrat',
            fontWeight: FontWeight.bold,
            fontSize: 18.0,
            color: Colors.white,
          ),
        ),
      );
      return Scaffold(
          appBar:appBar,
          body:
          Container(
              width: MediaQuery.of(context).size.width,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[

                  Container(
                    width:MediaQuery.of(context).size.width,
                    child: Text('CHANGE NAME',
                      style: TextStyle(
                        fontFamily: 'Montserrat',
                        fontWeight: FontWeight.bold,
                        fontSize: 24.0,
                        color: Colors.black,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  Column(
                    children:<Widget>[
                      Container(
                        width:MediaQuery.of(context).size.width,
                        decoration: BoxDecoration(
                          color: Colors.grey
                        ),
                        child: Text('FROM',
                          style: TextStyle(
                            fontFamily: 'Montserrat',
                            fontWeight: FontWeight.bold,
                            fontSize: 24.0,
                            color: Colors.white,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                      Container(
                        child: Text(stockPositionProductSearchResult.productName,
                          maxLines: 3,
                          style: TextStyle(
                            fontFamily: 'Montserrat',
                            fontWeight: FontWeight.bold,
                            fontSize: 24.0,
                            color: Colors.black,
                          ),
                        ),
                      ),
                    ]

                  ),
                  Column(
                    children: <Widget>[
                      Container(
                        width:MediaQuery.of(context).size.width,
                        decoration: BoxDecoration(
                            color: Colors.grey
                        ),
                        child: Text('TO',
                          style: TextStyle(
                            fontFamily: 'Montserrat',
                            fontWeight: FontWeight.bold,
                            fontSize: 24.0,
                            color: Colors.white,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                      SizedBox(
                          width: MediaQuery.of(context).size.width,
                          height: appBar.preferredSize.height * 2,
                          child: RawKeyboardListener(
                              onKey: (key) {
                                print(key);
                                print(key.data);
                                print(key.runtimeType.toString());
                                print(key.logicalKey.keyId);
                                print(key.logicalKey.keyLabel);
                                if(key.runtimeType.toString() == 'RawKeyDownEvent'){
                                  if(key.logicalKey.keyLabel == 'Arrow Down')
                                  {
                                    print('Arrow Down Pressed');
                                  }
                                  if(key.logicalKey.keyLabel == 'Arrow Up')
                                  {
                                    print('Arrow Up Pressed');
                                  }
                                  if(key.logicalKey.keyLabel == 'Escape')
                                  {
                                    print('Escape Pressed');
                                    if(inventoryManagerSearchMode)
                                    {
                                      Navigator.of(context).pop();
                                      Navigator.of(context).push<dynamic>(
                                          MaterialPageRoute<dynamic>(
                                              builder: (BuildContext context) {
                                                return const TextBasedProductLookup();
                                              })
                                      );
                                    }
                                    if(inventoryManagerSingleProductMode)
                                    {
                                      singleProductStockInwardQuantity = 0;
                                      stockInwardQuantityAvailable = false;
                                      Navigator.of(context).pop(null);
                                      Navigator.of(context).push<dynamic>(
                                          MaterialPageRoute(builder: (BuildContext context) {
                                            return InventoryManagerShowProductDetails();
                                          }));
                                    }
                                  }
                                }
                              },
                              focusNode: productNameTextFormFieldFocusNode,
                              child: TextFormField(
                                  focusNode: productNameTextInputFieldFocusNode,
                                  controller: productNameTextController,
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
                                  onChanged: (value) {
                                      inputValue = value;
                                  },
                                onFieldSubmitted: (value){
                                  print('RequestValue:inputValue:' + productNameTextController.text);
                                  if(productNameTextController.text != null && productNameTextController.text != '')
    {
    FirebaseFirestore.instance.collection('stores').doc('KIRANAWALA_STORE_11').collection('PRODUCTS').doc(stockPositionProductSearchResult.productSKU.toString()).update(<String,dynamic>{'name':productNameTextController.text.toUpperCase()});

    FirebaseDatabase
        .instance
        .ref()
        .child('stores')
        .child('KIRANAWALA_STORE_11')
        .child('products')
        .child(stockPositionProductSearchResult.productSKU.toString())
        .child('title')
        .set(productNameTextController.text.toUpperCase())
        .then((value) {
    print('PRODUCT NAME UPDATE SUCCESSFUL :' +
        stockPositionProductSearchResult.productSKU.toString());

    FirebaseDatabase
        .instance
        .ref()
        .child('stores')
        .child('KIRANAWALA_STORE_11')
        .child('stockPosition')
        .child(stockPositionProductSearchResult.productSKU.toString())
        .child('productName')
        .set(productNameTextController.text.toUpperCase()).then((value) {
          stockPositionProductSearchResult.productName = productNameTextController.text.toUpperCase();

          print(
          'stockPositionBa ProductList Size :' +
          stockPositionSKUToProductDetailsMap
              .length.toString());
          // print('stockPositionCategoryProductSearchList Size :' + stockPositionCategoryProductsSearchResultList.length.toString());

          print(
          'Removing Product from stockPositionBarCodeSearchResultsList with SKU :' +
              stockPositionProductSearchResult.productSKU.toString());

          stockPositionSKUToProductDetailsMap.remove(
          int.parse(
              stockPositionProductSearchResult.productSKU
              .toString()));

          print(
          'stockPositionBarCodeSearchResultsMap Size :' +
              stockPositionBarCodeSearchResultsMap
              .length.toString());
          print(
          'stockPositionBarCodeSearchResultsMap Size :' +
              stockPositionSKUToProductDetailsMap
              .length.toString());
          // print('stockPositionCategoryProductSearchList Size :' + stockPositionCategoryProductsSearchResultList.length.toString());

          stockPositionSKUToProductDetailsMap[int
              .parse(
              stockPositionProductSearchResult.productSKU
              .toString())] =
          stockPositionProductSearchResult;

          print(
          'stockPositionCategoryProductMap Size :' +
              stockPositionSKUToProductDetailsMap
              .length.toString());
          print(
          'stockPositionCategoryProductSearchResultsMap Size :' +
              stockPositionSKUToProductDetailsMap
              .length.toString());
          // print('stockPositionCategoryProductSearchMap Size :' + stockPositionCategoryProductsSearchResultList.length.toString());

          stockPositionProductDetailsList = [];

          stockPositionSKUToProductDetailsMap
              .forEach((key, value) {
            stockPositionProductDetailsList.add(
          value);
          });

          print(
          'stockPositionProductDetailsList Size :' +
              stockPositionProductDetailsList
              .length.toString());
    // print(
    // 'stockPositionCategoryProductSearchResultsMap Size :' +
    // stockPositionCategoryProductsSearchResultsMap
    //     .length.toString());
    //
    // stockPositionCategoryProductsSearchResultList
    //     .sort((dynamic a, dynamic b) {
    // return (a.productName).compareTo(
    // b.productName);
    // });

    // categoryProductCodeToProductDetailsMap[imSKUToUpdate]?.productName =  productNameTextController.text.toUpperCase();
    // categoryProducts.clear();
    // categoryProductCodeToProductDetailsMap.forEach((key, value) {
    //   categoryProducts.add(value);
    // });

    // productMapForCategory[imSKUToUpdate]
    //     ?.productName =
    // productNameTextController.text
    //     .toUpperCase();
    // categoryProducts.clear();
    // productMapForCategory.forEach((key,
    // value) {
    // categoryProducts.add(value);
    // });

    // playAddToCartSound();
    imProductFound = true;
    stockPositionBarCodeSearchResultsMap = {};
    stockPositionBarCodeSearchResultsList = [];

    Navigator.of(context).pop(null);
    Navigator.of(context).push<dynamic>(
        MaterialPageRoute(builder: (BuildContext context) {
          return InventoryManagerShowProductDetails();
        }));

    // if(categoryProducts.length > 0)
    // {
    //   Navigator.of(context).pop();
    //
    // }
    // else if(textBasedSearchResultList.length > 0)
    //   {
    //     Navigator.of(context).pop();
    //     Navigator.of(context).push<dynamic>(
    //         MaterialPageRoute<dynamic>(
    //             builder:(BuildContext context){
    //               return InventoryManagerTextBasedProductLookup();
    //             }
    //         )
    //     );
    //   }
    // else
    //   {
    //     imProductFound = true;
    //     Navigator.of(context).pop();
    //     Navigator.of(context).push<dynamic>(
    //         MaterialPageRoute<dynamic>(
    //             builder:(BuildContext context){
    //               return ShowProductDetails();
    //             }
    //         )
    //     );
    //   }

    // Navigator.of(context).pop();
    // Navigator.of(context).push<dynamic>(
    //     MaterialPageRoute<dynamic>(
    //         builder:(BuildContext context){
    //           return ShowProductDetails();
    //         }
    //     )
    // );

    }).catchError((dynamic error) {
    print('PRODUCT NAME UPDATE TO PRODUCTS DATABASE FAILED :' + stockPositionProductSearchResult.productSKU.toString());
    Navigator.of(context).pop();
    // Navigator.of(context).push<dynamic>(
    //     MaterialPageRoute<dynamic>(
    //         builder:(BuildContext context){
    //           return ShowNameUpdateError();
    //         }
    //     )
    // );
    });
    })
        .catchError((dynamic error) {
          print('PRODUCT NAME UPDATE TO STOCKPOSITION FAILED :' + stockPositionProductSearchResult.productSKU.toString());
          Navigator.of(context).pop();
          // Navigator.of(context).push<dynamic>(
          //     MaterialPageRoute<dynamic>(
          //         builder:(BuildContext context){
          //           return ShowNameUpdateError();
          //         }
          //     )
          // );
        });
      }
                                  }
                              ))),
                    ],
                  ),

                  Container(
                    width: MediaQuery.of(context).size.width,
                    child: ElevatedButton(
                        // color: Colors.blue,
                        onPressed: () {
                          print('RequestValue:inputValue:' + productNameTextController.text);
                          if(productNameTextController.text != null && productNameTextController.text != '')
                            print('RequestValue:inputValue:' + productNameTextController.text);
                          if(productNameTextController.text != null && productNameTextController.text != '')
                          {
                            FirebaseFirestore.instance.collection('stores').doc('KIRANAWALA_STORE_11').collection('PRODUCTS').doc(stockPositionProductSearchResult.productSKU.toString()).update(<String,dynamic>{'name':productNameTextController.text.toUpperCase()});

                            FirebaseDatabase
                                .instance
                                .ref()
                                .child('stores')
                                .child('KIRANAWALA_STORE_11')
                                .child('products')
                                .child(stockPositionProductSearchResult.productSKU.toString())
                                .child('title')
                                .set(productNameTextController.text.toUpperCase())
                                .then((value) {
                              print('PRODUCT NAME UPDATE SUCCESSFUL :' +
                                  stockPositionProductSearchResult.productSKU.toString());

                              FirebaseDatabase
                                  .instance
                                  .ref()
                                  .child('stores')
                                  .child('KIRANAWALA_STORE_11')
                                  .child('stockPosition')
                                  .child(stockPositionProductSearchResult.productSKU.toString())
                                  .child('productName')
                                  .set(productNameTextController.text.toUpperCase()).then((value) {
                                stockPositionProductSearchResult.productName = productNameTextController.text.toUpperCase();

                                print(
                                    'stockPositionBa ProductList Size :' +
                                        stockPositionSKUToProductDetailsMap
                                            .length.toString());
                                // print('stockPositionCategoryProductSearchList Size :' + stockPositionCategoryProductsSearchResultList.length.toString());

                                print(
                                    'Removing Product from stockPositionBarCodeSearchResultsList with SKU :' +
                                        stockPositionProductSearchResult.productSKU.toString());

                                stockPositionSKUToProductDetailsMap.remove(
                                    int.parse(
                                        stockPositionProductSearchResult.productSKU
                                            .toString()));

                                print(
                                    'stockPositionBarCodeSearchResultsMap Size :' +
                                        stockPositionBarCodeSearchResultsMap
                                            .length.toString());
                                print(
                                    'stockPositionBarCodeSearchResultsMap Size :' +
                                        stockPositionSKUToProductDetailsMap
                                            .length.toString());
                                // print('stockPositionCategoryProductSearchList Size :' + stockPositionCategoryProductsSearchResultList.length.toString());

                                stockPositionSKUToProductDetailsMap[int
                                    .parse(
                                    stockPositionProductSearchResult.productSKU
                                        .toString())] =
                                    stockPositionProductSearchResult;

                                print(
                                    'stockPositionCategoryProductMap Size :' +
                                        stockPositionSKUToProductDetailsMap
                                            .length.toString());
                                print(
                                    'stockPositionCategoryProductSearchResultsMap Size :' +
                                        stockPositionSKUToProductDetailsMap
                                            .length.toString());
                                // print('stockPositionCategoryProductSearchMap Size :' + stockPositionCategoryProductsSearchResultList.length.toString());

                                stockPositionProductDetailsList = [];

                                stockPositionSKUToProductDetailsMap
                                    .forEach((key, value) {
                                  stockPositionProductDetailsList.add(
                                      value);
                                });

                                print(
                                    'stockPositionProductDetailsList Size :' +
                                        stockPositionProductDetailsList
                                            .length.toString());
                                // print(
                                // 'stockPositionCategoryProductSearchResultsMap Size :' +
                                // stockPositionCategoryProductsSearchResultsMap
                                //     .length.toString());
                                //
                                // stockPositionCategoryProductsSearchResultList
                                //     .sort((dynamic a, dynamic b) {
                                // return (a.productName).compareTo(
                                // b.productName);
                                // });

                                // categoryProductCodeToProductDetailsMap[imSKUToUpdate]?.productName =  productNameTextController.text.toUpperCase();
                                // categoryProducts.clear();
                                // categoryProductCodeToProductDetailsMap.forEach((key, value) {
                                //   categoryProducts.add(value);
                                // });

                                // productMapForCategory[imSKUToUpdate]
                                //     ?.productName =
                                // productNameTextController.text
                                //     .toUpperCase();
                                // categoryProducts.clear();
                                // productMapForCategory.forEach((key,
                                // value) {
                                // categoryProducts.add(value);
                                // });

                                // playAddToCartSound();
                                imProductFound = true;
                                stockPositionBarCodeSearchResultsMap = {};
                                stockPositionBarCodeSearchResultsList = [];

                                Navigator.of(context).pop(null);
                                Navigator.of(context).push<dynamic>(
                                    MaterialPageRoute(builder: (BuildContext context) {
                                      return InventoryManagerShowProductDetails();
                                    }));

                                // if(categoryProducts.length > 0)
                                // {
                                //   Navigator.of(context).pop();
                                //
                                // }
                                // else if(textBasedSearchResultList.length > 0)
                                //   {
                                //     Navigator.of(context).pop();
                                //     Navigator.of(context).push<dynamic>(
                                //         MaterialPageRoute<dynamic>(
                                //             builder:(BuildContext context){
                                //               return InventoryManagerTextBasedProductLookup();
                                //             }
                                //         )
                                //     );
                                //   }
                                // else
                                //   {
                                //     imProductFound = true;
                                //     Navigator.of(context).pop();
                                //     Navigator.of(context).push<dynamic>(
                                //         MaterialPageRoute<dynamic>(
                                //             builder:(BuildContext context){
                                //               return ShowProductDetails();
                                //             }
                                //         )
                                //     );
                                //   }

                                // Navigator.of(context).pop();
                                // Navigator.of(context).push<dynamic>(
                                //     MaterialPageRoute<dynamic>(
                                //         builder:(BuildContext context){
                                //           return ShowProductDetails();
                                //         }
                                //     )
                                // );

                              }).catchError((dynamic error) {
                                print('PRODUCT NAME UPDATE TO PRODUCTS DATABASE FAILED :' + stockPositionProductSearchResult.productSKU.toString());
                                Navigator.of(context).pop();
                                // Navigator.of(context).push<dynamic>(
                                //     MaterialPageRoute<dynamic>(
                                //         builder:(BuildContext context){
                                //           return ShowNameUpdateError();
                                //         }
                                //     )
                                // );
                              });
                            })
                                .catchError((dynamic error) {
                              print('PRODUCT NAME UPDATE TO STOCKPOSITION FAILED :' + stockPositionProductSearchResult.productSKU.toString());
                              Navigator.of(context).pop();
                              // Navigator.of(context).push<dynamic>(
                              //     MaterialPageRoute<dynamic>(
                              //         builder:(BuildContext context){
                              //           return ShowNameUpdateError();
                              //         }
                              //     )
                              // );
                            });
                          }
                        },
                        child: Text('CONFIRM',
                            style: TextStyle(
                              fontFamily: 'Montserrat',
                              fontWeight: FontWeight.bold,
                              fontSize: 24.0,
                              color: Colors.blueGrey,
                            ))),
                  )
                ],
              )));
    }
  }
}
