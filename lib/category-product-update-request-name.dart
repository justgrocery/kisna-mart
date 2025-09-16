// import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:ansimart/inventory-manager-text-based-product-lookup.dart';
import 'package:ansimart/show-category-products-2.dart';
import 'package:ansimart/show-product-details.dart';
import '../../main.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';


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
    print('ProductUpdateRequestName: SKU' + imSKUToUpdate.toString() );
    print('ProductUpdateRequestName: NAME' + stockPositionBarCodeSearchResultsMap[imSKUToUpdate]!.productName);
    productNameTextController.text = stockPositionBarCodeSearchResultsMap[imSKUToUpdate]!.productName;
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
                        child: Text(stockPositionBarCodeSearchResultsMap[imSKUToUpdate]!.productName,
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
                                    Navigator.of(context).pop();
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
    // FirebaseFirestore.instance.collection('stores').doc('KIRANAWALA_STORE_11').collection('PRODUCTS').doc(imSKUToUpdate.toString()).update(<String,dynamic>{'name':productNameTextController.text.toUpperCase()});

    FirebaseDatabase
        .instance
        .ref()
        .child('stores')
        .child('KIRANAWALA_STORE_11')
        .child('products')
        .child(imSKUToUpdate.toString())
        .update(<String, String>{
    'title':productNameTextController.text.toUpperCase()
    }).then((value) {
    print('PRODUCT NAME UPDATE SUCCESSFUL :' +
    imSKUToUpdate.toString());

    FirebaseDatabase
        .instance
        .ref()
        .child('stores')
        .child('KIRANAWALA_STORE_11')
        .child('stockPosition')
        .child(imSKUToUpdate.toString())
        .update(<String, String>{
    'productName': productNameTextController
        .text.toUpperCase()
    }).then((value) {
    imProductBasicDetails l_imProductBasicDetails = new imProductBasicDetails(
    productNameTextController.text
        .toUpperCase(),
    imProductSearchResult
        .productPrice,
    imSKUToUpdate,
    imProductSearchResult
        .productBarCode,
    imProductSearchResult
        .productImageURL,
    imProductSearchResult
        .productCategory,
    imProductSearchResult
        .productBrand,
    'ACTIVE',
      'ACTIVE',
    imProductSearchResult
        .productParentStore,
    imProductSearchResult
        .productCreationTimeStamp,
    imProductSearchResult
        .productRecentStockOutwardDate,
    imProductSearchResult
        .productRecentStockOutwardTime,
    imProductSearchResult
        .productRecentStockOutwardTimeStamp,
    imProductSearchResult
        .productRecentStockOutwardTimeAsMilliSecondsSinceEpoch,
      imProductSearchResult.productRecentAccessTimeStamp
    );

    // barCodeSearchResultsMap = <int, ProductBasicDetails>{};
    // barCodeSearchResultsMap[skuToUpdate] = l_productBasicDetails;
    //
    // barCodeSearchResults = <ProductBasicDetails>[];
    // barCodeSearchResultsMap.forEach((key, value) {
    //   barCodeSearchResults.add(value);
    // });

    imProductSearchResult =
    l_imProductBasicDetails;

    print(l_imProductBasicDetails);
    print(imProductSearchResult);

    imProductCodeToProductBasicDetailsMap
        .remove(imSKUToUpdate);
    imProductCodeToProductBasicDetailsMap[imSKUToUpdate] =
    l_imProductBasicDetails;

    imProductBasicDetailsList.clear();
    imProductCodeToProductBasicDetailsMap
        .forEach((key, value) {
    imProductBasicDetailsList.add(value);
    });

    textBasedSearchResultMap[imSKUToUpdate]
        ?.productName =
    productNameTextController.text
        .toUpperCase();
    textBasedSearchResultList.clear();
    textBasedSearchResultMap.forEach((key,
    value) {
    textBasedSearchResultList.add(value);
    });

    String recentStockOutwardDate = 'N/A';
    String recentStockOutwardTime = 'N/A';
    String recentStockOutwardTimeStamp = 'N/A';
    int recentStockOutwardTimeAsMilliSecondsSinceEpoch = 0;

    num stockInwardTillDate = 0;
    num stockOutwardTillDate = 0;
    String recentStockInwardDate = 'N/A';
    String recentStockInwardTime = 'N/A';
    String recentStockPositionResetDate = 'N/A';
    String recentStockPositionResetTime = 'N/A';
    num recentStockInwardQty = 0;

    stockPositionProductDetails l_stockPositionProductDetails = stockPositionProductDetails
    (
    productNameTextController.text
        .toUpperCase(),
    imProductSearchResult.productPrice,
    int.parse(
    imProductSearchResult.productID
        .toString()),
    imProductSearchResult.productBarCode,
    imProductSearchResult.productImageURL,
    imProductSearchResult.productCategory,
    imProductSearchResult.productBrand,
    recentStockOutwardDate,
    recentStockOutwardTime,
    recentStockOutwardTimeStamp,
    recentStockOutwardTimeAsMilliSecondsSinceEpoch,
    stockInwardTillDate,
    stockOutwardTillDate,
    recentStockInwardDate,
    recentStockInwardTime,
    recentStockPositionResetDate,
    recentStockPositionResetTime,
    recentStockInwardQty,
        0,
        'N/A',
        'N/A',
      imProductSearchResult.productStatus,
        imProductSearchResult.productOnlineStatus
    );

    print(
    'stockPositionCategoryProductList Size :' +
    stockPositionCategoryProductList
        .length.toString());
    // print('stockPositionCategoryProductSearchList Size :' + stockPositionCategoryProductsSearchResultList.length.toString());

    print(
    'Removing Product from stockPositionCategoryProductMap with SKU :' +
    imSKUToUpdate.toString());

    stockPositionCategoryProductMap.remove(
    int.parse(
    imProductSearchResult.productID
        .toString()));
    stockPositionCategoryProductsSearchResultsMap
        .remove(int.parse(
    imProductSearchResult.productID
        .toString()));

    print(
    'stockPositionCategoryProductMap Size :' +
    stockPositionCategoryProductMap
        .length.toString());
    print(
    'stockPositionCategoryProductSearchResultsMap Size :' +
    stockPositionCategoryProductsSearchResultsMap
        .length.toString());
    // print('stockPositionCategoryProductSearchList Size :' + stockPositionCategoryProductsSearchResultList.length.toString());

    stockPositionCategoryProductMap[int
        .parse(
    imProductSearchResult.productID
        .toString())] =
    l_stockPositionProductDetails;
    stockPositionCategoryProductsSearchResultsMap[int
        .parse(
    imProductSearchResult.productID
        .toString())] =
    l_stockPositionProductDetails;

    print(
    'stockPositionCategoryProductMap Size :' +
    stockPositionCategoryProductMap
        .length.toString());
    print(
    'stockPositionCategoryProductSearchResultsMap Size :' +
    stockPositionCategoryProductsSearchResultsMap
        .length.toString());
    // print('stockPositionCategoryProductSearchMap Size :' + stockPositionCategoryProductsSearchResultList.length.toString());

    stockPositionCategoryProductList = [];
    stockPositionCategoryProductsSearchResultList =
    [];

    stockPositionCategoryProductMap
        .forEach((key, value) {
    stockPositionCategoryProductList.add(
    value);
    });

    stockPositionCategoryProductsSearchResultsMap
        .forEach((key, value) {
    stockPositionCategoryProductsSearchResultList
        .add(value);
    });

    print(
    'stockPositionCategoryProductMap Size :' +
    stockPositionCategoryProductMap
        .length.toString());
    print(
    'stockPositionCategoryProductSearchResultsMap Size :' +
    stockPositionCategoryProductsSearchResultsMap
        .length.toString());

    stockPositionCategoryProductsSearchResultList
        .sort((dynamic a, dynamic b) {
    return (a.productName).compareTo(
    b.productName);
    });

    // categoryProductCodeToProductDetailsMap[imSKUToUpdate]?.productName =  productNameTextController.text.toUpperCase();
    // categoryProducts.clear();
    // categoryProductCodeToProductDetailsMap.forEach((key, value) {
    //   categoryProducts.add(value);
    // });

    productMapForCategory[imSKUToUpdate]
        ?.productName =
    productNameTextController.text
        .toUpperCase();
    categoryProducts.clear();
    productMapForCategory.forEach((key,
    value) {
    categoryProducts.add(value);
    });

    Navigator.of(context).pop();
    // Navigator.of(context).push<dynamic>(
    // MaterialPageRoute<dynamic>(
    // builder: (
    // BuildContext context) {
    // return ShowCategoryProducts();
    // }
    // )
    // );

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
    print('PRODUCT NAME UPDATE TO PRODUCTS DATABASE FAILED :' +
    skuToUpdate.toString());
    Navigator.of(context).pop();
    // Navigator.of(context).push<dynamic>(
    //     MaterialPageRoute<dynamic>(
    //         builder:(BuildContext context){
    //           return ShowNameUpdateError();
    //         }
    //     )
    // );
    });
    }).catchError((dynamic error) {
    print('PRODUCT NAME UPDATE TO STOCKPOSITION FAILED :' +
    skuToUpdate.toString());
    Navigator.of(context).pop();
    // Navigator.of(context).push<dynamic>(
    //     MaterialPageRoute<dynamic>(
    //         builder:(BuildContext context){
    //           return ShowNameUpdateError();
    //         }
    //     )
    // );
    });
    }}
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
                            {
                              // FirebaseFirestore.instance.collection('stores').doc('KIRANAWALA_STORE_11').collection('PRODUCTS').doc(imSKUToUpdate.toString()).update(<String,dynamic>{'name':productNameTextController.text});

                              FirebaseDatabase
                                  .instance
                                  .ref()
                                  .child('stores')
                                  .child('KIRANAWALA_STORE_11')
                                  .child('products')
                                  .child(imSKUToUpdate.toString())
                                  .update(<String, String>{
                                'title':productNameTextController.text
                              }).then((value){
                                print('PRODUCT NAME UPDATE SUCCESSFUL :' + imSKUToUpdate.toString());
                                imProductBasicDetails l_imProductBasicDetails = new imProductBasicDetails(
                                    productNameTextController.text.toUpperCase(),
                                    imProductSearchResult
                                        .productPrice,
                                    imSKUToUpdate,
                                    imProductSearchResult
                                        .productBarCode,
                                    imProductSearchResult
                                        .productImageURL,
                                    imProductSearchResult
                                        .productCategory,
                                    imProductSearchResult
                                        .productBrand,
                                    'ACTIVE',
                                  'ACTIVE',
                                    imProductSearchResult
                                        .productParentStore,
                                    imProductSearchResult
                                        .productCreationTimeStamp,
                                  'NA',
                                  'NA',
                                  'NA',
                                  'NA',
                                  'N/A'
                                );

                                imBarCodeSearchResultsMap[imSKUToUpdate] = l_imProductBasicDetails;

                                imBarCodeSearchResults = [];
                                imBarCodeSearchResultsMap.forEach((key, value) {
                                  imBarCodeSearchResults.add(value);
                                });

                                imProductSearchResult = l_imProductBasicDetails;

                                print(l_imProductBasicDetails);
                                print(imProductSearchResult);

                                imProductCodeToProductBasicDetailsMap.remove(imSKUToUpdate);
                                imProductCodeToProductBasicDetailsMap[imSKUToUpdate] = l_imProductBasicDetails;

                                imProductBasicDetailsList.clear();
                                imProductCodeToProductBasicDetailsMap.forEach((key, value) {
                                  imProductBasicDetailsList.add(value);
                                });

                                textBasedSearchResultMap[imSKUToUpdate]?.productImageURL = newProductImageURL;
                                textBasedSearchResultList.clear();
                                textBasedSearchResultMap.forEach((key, value) {
                                  textBasedSearchResultList.add(value);
                                });


                                String recentStockOutwardDate = 'N/A';
                                String recentStockOutwardTime = 'N/A';
                                String recentStockOutwardTimeStamp = 'N/A';
                                int recentStockOutwardTimeAsMilliSecondsSinceEpoch = 0;

                                num stockInwardTillDate = 0;
                                num stockOutwardTillDate = 0;
                                String recentStockInwardDate = 'N/A';
                                String recentStockInwardTime = 'N/A';
                                String recentStockPositionResetDate = 'N/A';
                                String recentStockPositionResetTime = 'N/A';
                                num recentStockOutwardQty = 0;

                                stockPositionProductDetails l_stockPositionProductDetails = stockPositionProductDetails
                                  (
                                  productNameTextController.text.toUpperCase(),
                                  imProductSearchResult.productPrice,
                                  int.parse(imProductSearchResult.productID.toString()),
                                  imProductSearchResult.productBarCode,
                                  imProductSearchResult.productImageURL,
                                  imProductSearchResult.productCategory,
                                  imProductSearchResult.productBrand,
                                  recentStockOutwardDate,
                                  recentStockOutwardTime,
                                  recentStockOutwardTimeStamp,
                                  recentStockOutwardTimeAsMilliSecondsSinceEpoch,
                                  stockInwardTillDate,
                                  stockOutwardTillDate,
                                  recentStockInwardDate,
                                  recentStockInwardTime,
                                  recentStockPositionResetDate,
                                  recentStockPositionResetTime,
                                  recentStockOutwardQty,
                                    0,
                                    'N/A',
                                    'N/A',
                                  imProductSearchResult.productStatus,
                                  imProductSearchResult.productOnlineStatus,

                                );
                                print(l_stockPositionProductDetails);

                                stockPositionProductSearchResult = l_stockPositionProductDetails;
                                print(stockPositionProductSearchResult);
                                stockPositionCategoryProductMap[int.parse(imProductSearchResult.productID.toString())] =
                                    l_stockPositionProductDetails;

                                print('stockPositionCategoryProductList Size :' + stockPositionCategoryProductList.length.toString());
                                print('stockPositionCategoryProductSearchList Size :' + stockPositionCategoryProductsSearchResultList.length.toString());

                                stockPositionCategoryProductList = [];
                                stockPositionCategoryProductsSearchResultList = [];

                                stockPositionCategoryProductMap.forEach((key, value) {
                                  stockPositionCategoryProductList.add(value);
                                  stockPositionCategoryProductsSearchResultList.add(value);
                                });

                                print('stockPositionCategoryProductList Size :' + stockPositionCategoryProductList.length.toString());
                                print('stockPositionCategoryProductSearchList Size :' + stockPositionCategoryProductsSearchResultList.length.toString());

                                Navigator.of(context).pop();

                              }).catchError((dynamic error){
                                print('PRODUCT NAME UPDATE FAILED :' + skuToUpdate.toString());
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
