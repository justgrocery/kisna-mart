import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:ansimart/inventory-manager.dart';
import '../../main.dart';

class ProductUpdateCreateDuplicate extends StatefulWidget {
  @override
  _ProductUpdateCreateDuplicateState createState() => _ProductUpdateCreateDuplicateState();
}

class _ProductUpdateCreateDuplicateState extends State<ProductUpdateCreateDuplicate> {
  TextEditingController productPriceTextController = TextEditingController();
  String inputValue = '';

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    productPriceTextController.text = stockPositionProductSearchResult.productPrice.toString();
    if(kDebugMode) {
      print('ProductUpdateOverwritePrice:initState');
      print('Creating Duplicate for:' +
          stockPositionProductSearchResult.productName +
          ' BarCode:' + stockPositionProductSearchResult.productBarCode +
          ' Price:' + stockPositionProductSearchResult.productPrice.toString());
    }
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
          title:Text('DUPLICATE PRODUCT PRICE',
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
                          onSubmitted: (value){
                            inputValue = value;

                            if (kDebugMode) {
                              print('RequestValue:inputValue:$inputValue');
                            }
                            if (num.parse(inputValue) > 0) {

                              newProductSKU = int.parse(DateFormat('yyMMddHHmmss').format(DateTime.now()));

                              FirebaseFirestore.instance.collection('stores').doc('KIRANAWALA_STORE_11').collection('PRODUCTS').doc(newProductSKU.toString()).set(<String,dynamic>{
                                'name':stockPositionProductSearchResult
                                    .productName.toUpperCase(),
                                'price':num.parse(inputValue),
                                'barcode':stockPositionProductSearchResult
                                    .productBarCode.toString(),
                                'productcode':newProductSKU,
                                'category':stockPositionProductSearchResult
                                    .productCategory.toUpperCase(),
                                'brand':stockPositionProductSearchResult
                                    .productBrand.toUpperCase(),
                                'imageurl':stockPositionProductSearchResult
                                    .productImageURL,
                              });
                              FirebaseDatabase.instance
                                  .ref()
                                  .child('stores')
                                  .child('KIRANAWALA_STORE_11')
                                  .child('products')
                                  .child(newProductSKU.toString())
                                  .set(<String, dynamic>{
                                'barcode': stockPositionProductSearchResult
                                    .productBarCode.toString(),
                                'productcode': newProductSKU,
                                'title': stockPositionProductSearchResult
                                    .productName.toUpperCase(),
                                'price': num.parse(inputValue),
                                'category': stockPositionProductSearchResult
                                    .productCategory.toUpperCase(),
                                'brand': stockPositionProductSearchResult
                                    .productBrand.toUpperCase(),
                                'imageurl': stockPositionProductSearchResult
                                    .productImageURL,
                                'stockposition': 0,
                                'productStatus': 'ACTIVE',
                                'creationTimeStamp': DateFormat(
                                    'yyyy-mm-dd HHmmss.SSS').format(
                                    DateTime.now()).toString(),
                                'parentStore': 'KIRANAWALA_STORE_11',
                                'milliSecondsSinceEpoch': DateTime
                                    .now()
                                    .millisecondsSinceEpoch / 1000
                              }).then((value) {
                                if (kDebugMode) {
                                  print('Product Added Successfully.');
                                }
                                String recentStockOutwardDate = 'N/A';
                                String recentStockOutwardTime = 'N/A';
                                String recentStockOutwardTimeStamp = 'N/A';
                                int recentStockOutwardTimeAsMilliSecondsSinceEpoch = 0;

                                num stockInwardTillDate = 0;
                                num stockOutwardTillDate = 0;
                                String recentStockInwardDate = 'N/A';
                                String recentStockInwardTime = 'N/A';
                                String recentStockInwardTimeStamp = 'N/A';
                                String recentStockPositionResetDate = 'N/A';
                                String recentStockPositionResetTime = 'N/A';
                                String recentStockPositionResetTimeStamp = 'N/A';
                                num recentStockInwardQty = 0;
                                num recentStockOutwardQty = 0;

                                stockPositionProductDetails l_stockPositionProductDetails = stockPositionProductDetails
                                  (
                                    stockPositionProductSearchResult
                                        .productName.toUpperCase(),
                                    num.parse(inputValue),
                                    int.parse(
                                        newProductSKU.toString()),
                                    stockPositionProductSearchResult
                                        .productBarCode.toString(),
                                    stockPositionProductSearchResult
                                        .productImageURL,
                                    stockPositionProductSearchResult.productCategory
                                        .toUpperCase(),
                                    stockPositionProductSearchResult
                                        .productBrand.toUpperCase(),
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
                                    stockPositionProductSearchResult
                                    .productStatus.toUpperCase(),
                                  stockPositionProductSearchResult
                                      .productOnlineStatus.toUpperCase(),
                                );

                                FirebaseDatabase.instance
                                    .ref()
                                    .child('stores')
                                    .child('KIRANAWALA_STORE_11')
                                    .child('stockPosition')
                                    .child(newProductSKU.toString())
                                    .set({
                                  'milliSecondsSinceEpoch': recentStockOutwardTimeAsMilliSecondsSinceEpoch,
                                  'productBarCode': stockPositionProductSearchResult
                                      .productBarCode.toString(),
                                  'productBrand': stockPositionProductSearchResult
                                      .productBrand.toString(),
                                  'productCategory': stockPositionProductSearchResult
                                      .productCategory.toString(),
                                  'productImageURL': stockPositionProductSearchResult
                                      .productImageURL,
                                  'productName': stockPositionProductSearchResult
                                      .productName.toUpperCase(),
                                  'productPrice': num.parse(inputValue),
                                  'productSKU': newProductSKU,
                                  'recentStockInwardDate': recentStockInwardDate,
                                  'recentStockInwardQty': recentStockInwardQty,
                                  'recentStockInwardTime': recentStockInwardTime,
                                  'recentStockInwardTimeAsMilliSecondsSinceEpoch': recentStockOutwardTimeAsMilliSecondsSinceEpoch,
                                  'recentStockInwardTimeStamp': recentStockInwardTimeStamp,
                                  'recentStockOutwardDate': recentStockOutwardDate,
                                  'recentStockOutwardQty': recentStockOutwardQty,
                                  'recentStockOutwardTime': recentStockOutwardTime,
                                  'recentStockOutwardTimeAsMilliSecondsSinceEpoch': recentStockOutwardTimeAsMilliSecondsSinceEpoch,
                                  'recentStockOutwardTimeStamp': recentStockOutwardTimeStamp,
                                  'recentStockPositionResetDate': recentStockPositionResetDate,
                                  'recentStockPositionResetTime': recentStockPositionResetTime,
                                  'recentStockPositionResetTimeStamp': recentStockPositionResetTimeStamp,
                                  'stockInwardTillDate': stockInwardTillDate,
                                }).then((value) {

                                  stockPositionProductSearchResult = l_stockPositionProductDetails;
                                  stockPositionSKUToProductDetailsMap.remove(imSKUToUpdate);
                                  stockPositionSKUToProductDetailsMap[imSKUToUpdate] = l_stockPositionProductDetails;

                                  stockPositionProductDetailsList = [];
                                  stockPositionSKUToProductDetailsMap.forEach((key, value) {
                                    stockPositionProductDetailsList.add(value);
                                  });


                                  imProductFound = true;
                                  productUpdateInProgress = false;
                                  Navigator.of(context).pop();
                                  Navigator.of(context).push<dynamic>(
                                      MaterialPageRoute(
                                          builder: (BuildContext context) {
                                            return InventoryManager();
                                          })
                                    );
                                });
                              });
                            }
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
                          if (kDebugMode) {
                            print('RequestValue:inputValue:$inputValue');
                          }
                          if (num.parse(inputValue) > 0) {

                            newProductSKU = int.parse(DateFormat('yyMMddHHmmss').format(DateTime.now()));

                            FirebaseFirestore.instance.collection('stores').doc('KIRANAWALA_STORE_11').collection('PRODUCTS').doc(newProductSKU.toString()).set(<String,dynamic>{
                              'name':stockPositionProductSearchResult
                                  .productName.toUpperCase(),
                              'price':num.parse(inputValue),
                              'barcode':stockPositionProductSearchResult
                                  .productBarCode.toString(),
                              'productcode':newProductSKU,
                              'category':stockPositionProductSearchResult
                                  .productCategory.toUpperCase(),
                              'brand':stockPositionProductSearchResult
                                  .productBrand.toUpperCase(),
                              'imageurl':stockPositionProductSearchResult
                                  .productImageURL,
                            });
                            FirebaseDatabase.instance
                                .ref()
                            .child('stores')
                            .child('KIRANAWALA_STORE_11')
                                .child('products')
                                .child(newProductSKU.toString())
                                .set(<String, dynamic>{
                              'barcode': stockPositionProductSearchResult
                                  .productBarCode.toString(),
                              'productcode': newProductSKU,
                              'title': stockPositionProductSearchResult
                                  .productName.toUpperCase(),
                              'price': num.parse(inputValue),
                              'category': stockPositionProductSearchResult
                                  .productCategory.toUpperCase(),
                              'brand': stockPositionProductSearchResult
                                  .productBrand.toUpperCase(),
                              'imageurl': stockPositionProductSearchResult
                                  .productImageURL,
                              'stockposition': 0,
                              'productStatus': 'ACTIVE',
                              'creationTimeStamp': DateFormat(
                                  'yyyy-mm-dd HHmmss.SSS').format(
                                  DateTime.now()).toString(),
                              'parentStore': 'KIRANAWALA_STORE_11',
                              'milliSecondsSinceEpoch': DateTime
                                  .now()
                                  .millisecondsSinceEpoch / 1000
                            }).then((value) {
                              if (kDebugMode) {
                                print('Product Added Successfully.');
                              }
                              String recentStockOutwardDate = 'N/A';
                              String recentStockOutwardTime = 'N/A';
                              String recentStockOutwardTimeStamp = 'N/A';
                              int recentStockOutwardTimeAsMilliSecondsSinceEpoch = 0;

                              num stockInwardTillDate = 0;
                              num stockOutwardTillDate = 0;
                              String recentStockInwardDate = 'N/A';
                              String recentStockInwardTime = 'N/A';
                              String recentStockInwardTimeStamp = 'N/A';
                              String recentStockPositionResetDate = 'N/A';
                              String recentStockPositionResetTime = 'N/A';
                              String recentStockPositionResetTimeStamp = 'N/A';
                              num recentStockInwardQty = 0;
                              num recentStockOutwardQty = 0;

                              stockPositionProductDetails l_stockPositionProductDetails = stockPositionProductDetails
                                (
                                  stockPositionProductSearchResult
                                      .productName.toUpperCase(),
                                  num.parse(inputValue),
                                  int.parse(
                                      newProductSKU.toString()),
                                  stockPositionProductSearchResult
                                      .productBarCode.toString(),
                                  stockPositionProductSearchResult
                                      .productImageURL,
                                  stockPositionProductSearchResult.productCategory
                                      .toUpperCase(),
                                  stockPositionProductSearchResult
                                      .productBrand.toUpperCase(),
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
                                stockPositionProductSearchResult
                                    .productStatus.toUpperCase(),
                                  stockPositionProductSearchResult
                                      .productOnlineStatus.toUpperCase()
                              );

                              FirebaseDatabase.instance
                                  .ref()
                                  .child('stores')
                                  .child('KIRANAWALA_STORE_11')
                                  .child('stockPosition')
                                  .child(newProductSKU.toString())
                                  .set({
                                'milliSecondsSinceEpoch': recentStockOutwardTimeAsMilliSecondsSinceEpoch,
                                'productBarCode': imProductSearchResult
                                    .productBarCode.toString(),
                                'productBrand': imProductSearchResult
                                    .productBrand.toString(),
                                'productCategory': imProductSearchResult
                                    .productCategory.toString(),
                                'productImageURL': 'https://firebasestorage.googleapis.com/v0/b/oshop-21421.appspot.com/o/organization%2Fkiranawala.jpg?alt=media&token=07614d66-6dbc-4e09-a2c5-7db7bf4efdad',
                                'productName': imProductSearchResult
                                    .productName.toUpperCase(),
                                'productPrice': num.parse(inputValue),
                                'productSKU': newProductSKU,
                                'recentStockInwardDate': recentStockInwardDate,
                                'recentStockInwardQty': recentStockInwardQty,
                                'recentStockInwardTime': recentStockInwardTime,
                                'recentStockInwardTimeAsMilliSecondsSinceEpoch': recentStockOutwardTimeAsMilliSecondsSinceEpoch,
                                'recentStockInwardTimeStamp': recentStockInwardTimeStamp,
                                'recentStockOutwardDate': recentStockOutwardDate,
                                'recentStockOutwardQty': recentStockOutwardQty,
                                'recentStockOutwardTime': recentStockOutwardTime,
                                'recentStockOutwardTimeAsMilliSecondsSinceEpoch': recentStockOutwardTimeAsMilliSecondsSinceEpoch,
                                'recentStockOutwardTimeStamp': recentStockOutwardTimeStamp,
                                'recentStockPositionResetDate': recentStockPositionResetDate,
                                'recentStockPositionResetTime': recentStockPositionResetTime,
                                'recentStockPositionResetTimeStamp': recentStockPositionResetTimeStamp,
                                'stockInwardTillDate': stockInwardTillDate,
                              }).then((value) {

                                stockPositionProductSearchResult = l_stockPositionProductDetails;
                                stockPositionSKUToProductDetailsMap.remove(imSKUToUpdate);
                                stockPositionSKUToProductDetailsMap[imSKUToUpdate] = l_stockPositionProductDetails;

                                stockPositionProductDetailsList = [];
                                stockPositionSKUToProductDetailsMap.forEach((key, value) {
                                  stockPositionProductDetailsList.add(value);
                                });


                                imProductFound = true;
                                productUpdateInProgress = false;
                                Navigator.of(context).pop();
                                Navigator.of(context).push<dynamic>(
                                    MaterialPageRoute(
                                        builder: (BuildContext context) {
                                          return InventoryManager();
                                        })
                                );
                              });
                            });
                          }
                        },
                        child:const Text('CONFIRM',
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
}
