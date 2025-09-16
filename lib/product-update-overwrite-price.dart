import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:ansimart/show-product-details.dart';
import 'package:firebase_database/firebase_database.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';

import 'inventory-manager-text-based-product-lookup.dart';
import 'main.dart';

class ProductUpdateOverwritePrice extends StatefulWidget {
  @override
  _ProductUpdateOverwritePriceState createState() => _ProductUpdateOverwritePriceState();
}

class _ProductUpdateOverwritePriceState extends State<ProductUpdateOverwritePrice> {
  TextEditingController productPriceTextController = TextEditingController();
  String inputValue = '';

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    productPriceTextController.text = stockPositionProductSearchResult.productPrice.toString();
  }


  @override
  Widget build(BuildContext context) {
    return
      Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          leading: IconButton(
            icon:Icon(Icons.keyboard_backspace),
            tooltip: 'Go Back',
            onPressed: (){
              Navigator.of(context).pop(null);
            },
          ),
          title:Text('CHANGE PRODUCT PRICE',
            style: TextStyle(
              fontFamily: 'Montserrat',
              fontWeight: FontWeight.bold,
              fontSize: 18.0,
              color: Colors.white,
            ),
          ),

        ),
          body:

          Container(
              width:MediaQuery.of(context).size.width,
              child:
              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
              Container(
                width:MediaQuery.of(context).size.width,
                    child: Text(stockPositionProductSearchResult.productName.toString(),
                      maxLines: 3,
                      style: TextStyle(
                        fontFamily: 'Montserrat',
                        fontWeight: FontWeight.bold,
                        fontSize: 24.0,
                        color: Colors.black,
                      ),
                    ),
                  ),
                  Container(
                    width:MediaQuery.of(context).size.width,
                    child: Text('CHANGE PRICE',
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
                          child: Text('\u20B9 ' + stockPositionProductSearchResult.productPrice.toString(),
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
                      Container(
                        child: TextField(
                          controller:productPriceTextController,
                          keyboardType: TextInputType.number,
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
                          onChanged: (value) {
                            inputValue = value.toString();
                          },
                          onSubmitted: (inputValue){
                            print('RequestValue:inputValue:' + inputValue);
                            if (inputValue != null &&
                            num.parse(inputValue) > 0) {
                              Navigator.of(context).pop(inputValue);
                            }
                            // overwritePrice();
                            // if (inputValue != null &&
                            //     num.parse(inputValue) > 0) {
                            //   FirebaseFirestore
                            //       .instance
                            //       .collection('stores')
                            //       .doc('KIRANAWALA_STORE_11')
                            //       .collection('PRODUCTS')
                            //       .doc(imSKUToUpdate.toString())
                            //       .set(
                            //       <String,dynamic>
                            //       {
                            //         'name':imProductSearchResult
                            //             .productName.toUpperCase(),
                            //         'price':num.parse(inputValue),
                            //         'barcode':imProductSearchResult
                            //             .productBarCode.toString(),
                            //         'productcode':skuToUpdate,
                            //         'category':imProductSearchResult
                            //             .productCategory.toUpperCase(),
                            //         'brand':imProductSearchResult
                            //             .productBrand.toUpperCase(),
                            //         'imageurl':imProductSearchResult
                            //             .productImageURL,
                            //       }
                            //   );
                            //   FirebaseDatabase.instance
                            //       .ref()
                            //       .child('stores')
                            //       .child('KIRANAWALA_STORE_11')
                            //       .child('products')
                            //       .child(imSKUToUpdate.toString())
                            //       .update(<String, dynamic>{
                            //     'barcode': imProductSearchResult
                            //         .productBarCode.toString(),
                            //     'productcode': imSKUToUpdate,
                            //     'title': imProductSearchResult
                            //         .productName.toUpperCase(),
                            //     'price': num.parse(inputValue),
                            //     'category': imProductSearchResult
                            //         .productCategory.toUpperCase(),
                            //     'brand': imProductSearchResult
                            //         .productBrand.toUpperCase(),
                            //     'imageurl': imProductSearchResult
                            //         .productImageURL,
                            //     'stockposition': 0,
                            //     'productStatus': 'ACTIVE',
                            //     'creationTimeStamp': DateFormat(
                            //         'yyyy-mm-dd HHmmss.SSS').format(
                            //         DateTime.now()).toString(),
                            //     'parentStore': 'KIRANAWALA_STORE_11',
                            //     'milliSecondsSinceEpoch': DateTime
                            //         .now()
                            //         .millisecondsSinceEpoch / 1000
                            //   }).then((value) {
                            //     print('Product Price Overwritten Successfully.');
                            //     imProductBasicDetails l_imProductBasicDetails = new imProductBasicDetails(
                            //         imProductSearchResult
                            //             .productName.toUpperCase(),
                            //         num.parse(inputValue),
                            //         imSKUToUpdate,
                            //         imProductSearchResult
                            //             .productBarCode,
                            //         imProductSearchResult
                            //             .productImageURL,
                            //         imProductSearchResult
                            //             .productCategory,
                            //         imProductSearchResult
                            //             .productBrand,
                            //         'ACTIVE',
                            //         imProductSearchResult
                            //             .productParentStore,
                            //         imProductSearchResult
                            //             .productCreationTimeStamp,
                            //       'NA',
                            //       'NA',
                            //       'NA',
                            //       'NA',
                            //     );
                            //
                            //     print('ProductUpdateOverwritePrice -> imProductCodeToProductBasicDetailsMap -> Size ->' + imProductCodeToProductBasicDetailsMap.length.toString());
                            //     imProductCodeToProductBasicDetailsMap.remove(imSKUToUpdate);
                            //     print('ProductUpdateOverwritePrice -> imProductCodeToProductBasicDetailsMap -> Size ->' + imProductCodeToProductBasicDetailsMap.length.toString());
                            //     imProductCodeToProductBasicDetailsMap[imSKUToUpdate] = l_imProductBasicDetails;
                            //     print('ProductUpdateOverwritePrice -> imProductCodeToProductBasicDetailsMap -> Size ->' + imProductCodeToProductBasicDetailsMap.length.toString());
                            //
                            //     imBarCodeSearchResultsMap[imSKUToUpdate] = l_imProductBasicDetails;
                            //
                            //     imBarCodeSearchResults = [];
                            //     imBarCodeSearchResultsMap.forEach((key, value) {
                            //       imBarCodeSearchResults.add(value);
                            //     });
                            //
                            //     imProductSearchResult = l_imProductBasicDetails;
                            //
                            //     print(l_imProductBasicDetails);
                            //     print(imProductSearchResult);
                            //
                            //     imProductCodeToProductBasicDetailsMap.remove(imSKUToUpdate);
                            //     imProductCodeToProductBasicDetailsMap[imSKUToUpdate] = l_imProductBasicDetails;
                            //
                            //     imProductBasicDetailsList.clear();
                            //     imProductCodeToProductBasicDetailsMap.forEach((key, value) {
                            //       imProductBasicDetailsList.add(value);
                            //     });
                            //
                            //     textBasedSearchResultMap[imSKUToUpdate]?.productImageURL = newProductImageURL;
                            //     textBasedSearchResultList.clear();
                            //     textBasedSearchResultMap.forEach((key, value) {
                            //       textBasedSearchResultList.add(value);
                            //     });
                            //     if(textBasedSearchResultList.length > 0)
                            //     {
                            //       Navigator.of(context).pop();
                            //       Navigator.of(context).push<dynamic>(
                            //           MaterialPageRoute<dynamic>(
                            //               builder:(BuildContext context){
                            //                 return InventoryManagerTextBasedProductLookup();
                            //               }
                            //           )
                            //       );
                            //     }
                            //     else {
                            //       imProductFound = true;
                            //       Navigator.of(context).pop();
                            //       Navigator.of(context).push<dynamic>(
                            //           MaterialPageRoute<dynamic>(
                            //               builder: (BuildContext context) {
                            //                 return ShowProductDetails();
                            //               }
                            //           )
                            //       );
                            //     }
                            //
                            //
                            //     // imBarCodeSearchResultsMap = Map<int, imProductBasicDetails>();
                            //     // imBarCodeSearchResultsMap[imSKUToUpdate] = l_productBasicDetails;
                            //     //
                            //     // imBarCodeSearchResults = [];
                            //     // imBarCodeSearchResultsMap.forEach((key, value) {
                            //     //   imBarCodeSearchResults.add(value);
                            //     // });
                            //     //
                            //     // imProductSearchResult = l_productBasicDetails;
                            //     // productUpdateInProgress = false;
                            //     //
                            //     // Navigator.of(context).pop();
                            //     // Navigator.of(context).push<dynamic>(
                            //     //     MaterialPageRoute<dynamic>(
                            //     //         builder: (BuildContext context) {
                            //     //           return ShowProductDetails();
                            //     //         }
                            //     //     )
                            //     // );
                            //   });
                            // }
                          },
                        ),
                      ),
                    ],
                  ),
//                    Container(
//                      child: Text(barCodeSearchResultsMap[skuToUpdate].productName.toString(),
//                        maxLines: 3,
//                        style: TextStyle(
//                          fontFamily: 'Montserrat',
//                          fontWeight: FontWeight.bold,
//                          fontSize: 24.0,
//                          color: Colors.black,
//                        ),
//                      ),
//                    ),
//                    Container(
//                      child: Text(barCodeSearchResultsMap[skuToUpdate].productPrice.toString(),
//                        maxLines: 3,
//                        style: TextStyle(
//                          fontFamily: 'Montserrat',
//                          fontWeight: FontWeight.bold,
//                          fontSize: 24.0,
//                          color: Colors.black,
//                        ),
//                      ),
//                    ),
//                    Container(
//                      height:100.0,
//                      child: TextField(
//                        textCapitalization: TextCapitalization.characters,
//                        keyboardType: TextInputType.number,
//                    minLines: 3,
//                    maxLines: 3,
////                    keyboardType: TextInputType.text,
//                        style:TextStyle(
//                          fontFamily: 'Montserrat',
//                          fontWeight:FontWeight.bold,
//                          fontSize: 24.0,
//                          color:Colors.black,
//                        ),
//                        autofocus: true,
//                        textAlign: TextAlign.center,
//                        cursorColor: Colors.black,
//                        cursorWidth: 8.0,
//                        decoration: InputDecoration(
//                          hintText: barCodeSearchResultsMap[skuToUpdate].productPrice.toString(),
//                            hintStyle: TextStyle(
//                                fontFamily: 'Montserrat',
//                                fontSize: 30.0,
//                                fontWeight: FontWeight.bold)),
//                        onChanged: (value) {
//                          inputValue = value.toString();
//                        },
//                      ),
//                    ),
                  Container(
                    width: MediaQuery.of(context).size.width,
                    child: ElevatedButton(
                        // color:Colors.blue,
                        onPressed:() {
                          print('RequestValue:inputValue:' + inputValue);
                          if (inputValue != null &&
                              num.parse(inputValue) > 0) {
                            Navigator.of(context).pop(inputValue);
                          }
                        },
                        child:Text('CONFIRM',
                            style:TextStyle(
                              fontFamily: 'Montserrat',
                              fontWeight:FontWeight.bold,
                              fontSize: 24.0,
                              color:Colors.blueGrey,
                            ))
                    ),
                  )
                ],
              )
          )
      );

  }

  overwritePrice()
  {
    if (inputValue != null &&
        num.parse(inputValue) > 0) {
      // FirebaseFirestore
      //     .instance
      //     .collection('stores')
      //     .doc('KIRANAWALA_STORE_11')
      //     .collection('PRODUCTS')
      //     .doc(stockPositionProductSearchResult.productSKU.toString())
      //     .set(
      //     <String,dynamic>
      //     {
      //       'name':stockPositionProductSearchResult
      //           .productName.toUpperCase(),
      //       'price':num.parse(inputValue),
      //       'barcode':stockPositionProductSearchResult
      //           .productBarCode.toString(),
      //       'productcode':skuToUpdate,
      //       'category':stockPositionProductSearchResult
      //           .productCategory.toUpperCase(),
      //       'brand':stockPositionProductSearchResult
      //           .productBrand.toUpperCase(),
      //       'imageurl':stockPositionProductSearchResult
      //           .productImageURL,
      //     }
      // );
      FirebaseDatabase.instance
          .ref()
          .child('stores')
          .child('KIRANAWALA_STORE_11')
          .child('products')
          .child(stockPositionProductSearchResult.productSKU.toString())
          .child('price')
          .set(num.parse(inputValue)
      ).then((value) {
        print('products Node updated sucessfully with New Price');
        FirebaseDatabase.instance
            .ref()
            .child('stores')
            .child('KIRANAWALA_STORE_11')
            .child('stockPosition')
            .child(stockPositionProductSearchResult.productSKU.toString())
            .child('productPrice')
            .set(num.parse(inputValue)
        ).then((value) {
          print('stockPositin Node udpated successfully with New Price.');
          imProductBasicDetails l_imProductBasicDetails = new imProductBasicDetails(
            stockPositionProductSearchResult
                .productName.toUpperCase(),
            num.parse(inputValue),
            stockPositionProductSearchResult.productSKU,
            stockPositionProductSearchResult
                .productBarCode,
            stockPositionProductSearchResult
                .productImageURL,
            stockPositionProductSearchResult
                .productCategory,
            stockPositionProductSearchResult
                .productBrand,
            'ACTIVE',
            'ACTIVE',
            'N/A',
            'N/A',
            'NA',
            'NA',
            'NA',
            'NA',
            stockPositionProductSearchResult.productRecentIMAccessTimeStamp
          );


          print(
              'ProductUpdateOverwritePrice -> imProductCodeToProductBasicDetailsMap -> Size ->' +
                  imProductCodeToProductBasicDetailsMap.length.toString());
          imProductCodeToProductBasicDetailsMap.remove(imSKUToUpdate);
          print(
              'ProductUpdateOverwritePrice -> imProductCodeToProductBasicDetailsMap -> Size ->' +
                  imProductCodeToProductBasicDetailsMap.length.toString());
          imProductCodeToProductBasicDetailsMap[imSKUToUpdate] =
              l_imProductBasicDetails;
          print(
              'ProductUpdateOverwritePrice -> imProductCodeToProductBasicDetailsMap -> Size ->' +
                  imProductCodeToProductBasicDetailsMap.length.toString());

          imBarCodeSearchResultsMap[imSKUToUpdate] = l_imProductBasicDetails;

          imBarCodeSearchResults = [];
          imBarCodeSearchResultsMap.forEach((key, value) {
            imBarCodeSearchResults.add(value);
          });

          imProductSearchResult = l_imProductBasicDetails;

          print(l_imProductBasicDetails);
          print(imProductSearchResult);

          imProductCodeToProductBasicDetailsMap.remove(imSKUToUpdate);
          imProductCodeToProductBasicDetailsMap[imSKUToUpdate] =
              l_imProductBasicDetails;

          imProductBasicDetailsList.clear();
          imProductCodeToProductBasicDetailsMap.forEach((key, value) {
            imProductBasicDetailsList.add(value);
          });

          textBasedSearchResultMap[imSKUToUpdate]?.productPrice =
              num.parse(inputValue);
          textBasedSearchResultList.clear();
          textBasedSearchResultMap.forEach((key, value) {
            textBasedSearchResultList.add(value);
          });

          stockPositionProductSearchResult.productPrice = num.parse(inputValue);
          Navigator.of(context).pop();

          // if(textBasedSearchResultList.length > 0)
          // {
          //   Navigator.of(context).pop();
          //   Navigator.of(context).push<dynamic>(
          //       MaterialPageRoute<dynamic>(
          //           builder:(BuildContext context){
          //             return InventoryManagerTextBasedProductLookup();
          //           }
          //       )
          //   );
          // }
          // else {
          //   imProductFound = true;
          //   Navigator.of(context).pop();
          //   Navigator.of(context).push<dynamic>(
          //       MaterialPageRoute<dynamic>(
          //           builder: (BuildContext context) {
          //             return ShowProductDetails();
          //           }
          //       )
          //   );
          // }


          // imBarCodeSearchResultsMap = Map<int, imProductBasicDetails>();
          // imBarCodeSearchResultsMap[imSKUToUpdate] = l_productBasicDetails;
          //
          // imBarCodeSearchResults = [];
          // imBarCodeSearchResultsMap.forEach((key, value) {
          //   imBarCodeSearchResults.add(value);
          // });
          //
          // imProductSearchResult = l_productBasicDetails;
          // productUpdateInProgress = false;
          //
          // Navigator.of(context).pop();
          // Navigator.of(context).push<dynamic>(
          //     MaterialPageRoute<dynamic>(
          //         builder: (BuildContext context) {
          //           return ShowProductDetails();
          //         }
          //     )
          // );
        });
      });
    }
  }
}
