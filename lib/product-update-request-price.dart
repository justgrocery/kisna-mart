import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../main.dart';
import 'package:firebase_database/firebase_database.dart';


class ProductUpdateRequestPrice extends StatefulWidget {
  @override
  _ProductUpdateRequestPriceState createState() => _ProductUpdateRequestPriceState();
}

class _ProductUpdateRequestPriceState extends State<ProductUpdateRequestPrice> {
  TextEditingController productPriceTextController = TextEditingController();
  String inputValue = '';

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    productPriceTextController.text = newProductPrice.toString();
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
              // Navigator.of(context).pop();
              // Navigator.of(context).push<dynamic>(
              //     MaterialPageRoute<dynamic>(
              //         builder:(BuildContext context){
              //           return ProductUpdateOptions();
              //         }
              //     )
              // );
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
                    child: Text(barCodeSearchResultsMap[imSKUToUpdate]!.productName.toString(),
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
                          child: Text('\u20B9 ' + barCodeSearchResultsMap[skuToUpdate]!.productPrice.toString(),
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
                            FirebaseFirestore.instance.collection('stores').doc('KIRANAWALA_STORE_11').collection('PRODUCTS').doc(skuToUpdate.toString()).update(<String,dynamic>{'price':num.parse(inputValue)});
                            FirebaseDatabase.instance
                                .ref()
                                .child('stores')
                                .child('KIRANAWALA_STORE_11')
                                .child('products')
                                .child(imSKUToUpdate.toString())
                                .update(<String, dynamic>{
                              'barcode': imBarCodeSearchResultsMap[imSKUToUpdate]!
                                  .productBarCode.toString(),
                              'productcode': imSKUToUpdate,
                              'title': imBarCodeSearchResultsMap[imSKUToUpdate]!
                                  .productName.toUpperCase(),
                              'price': num.parse(inputValue),
                              'category': imBarCodeSearchResultsMap[imSKUToUpdate]!
                                  .productCategory.toUpperCase(),
                              'brand': imBarCodeSearchResultsMap[imSKUToUpdate]!
                                  .productBrand.toUpperCase(),
                              'imageurl': imBarCodeSearchResultsMap[imSKUToUpdate]!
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
                              print('Product Added Successfully.');
                              imProductBasicDetails l_productBasicDetails = new imProductBasicDetails(
                                  imBarCodeSearchResultsMap[imSKUToUpdate]!
                                      .productName.toUpperCase(),
                                  num.parse(inputValue),
                                  imSKUToUpdate,
                                  imBarCodeSearchResultsMap[imSKUToUpdate]!
                                      .productBarCode,
                                  imBarCodeSearchResultsMap[imSKUToUpdate]!
                                      .productImageURL,
                                  imBarCodeSearchResultsMap[imSKUToUpdate]!
                                      .productCategory,
                                  imBarCodeSearchResultsMap[imSKUToUpdate]!
                                      .productBrand,
                                  'ACTIVE',
                                'ACTIVE',
                                  imBarCodeSearchResultsMap[imSKUToUpdate]!
                                      .productParentStore,
                                  imBarCodeSearchResultsMap[imSKUToUpdate]!
                                      .productCreationTimeStamp,
                                  'N/A',
                                  'N/A',
                                  'N/A',
                                  'N/A',
                                imBarCodeSearchResultsMap[imSKUToUpdate]!
                                    .productRecentAccessTimeStamp,
                              );

                              imBarCodeSearchResultsMap = Map<int, imProductBasicDetails>();
                              imBarCodeSearchResultsMap[skuToUpdate] = l_productBasicDetails;

                              imBarCodeSearchResults = <imProductBasicDetails>[];
                              imBarCodeSearchResultsMap.forEach((key, value) {
                                imBarCodeSearchResults.add(value);
                              });

                              imProductBarCodeToProductBasicDetailsMap.remove(imProductSearchResult.productBarCode.toString());
                              imProductBarCodeToProductBasicDetailsMap[imProductSearchResult.productBarCode.toString()] = imProductSearchResult;

                              imProductBasicDetailsList.clear();
                              imProductBarCodeToProductBasicDetailsMap.forEach((key, value) {
                                imProductBasicDetailsList.add(value);
                              });

                              Navigator.of(context).pop();
                              // Navigator.of(context).push<dynamic>(
                              //     MaterialPageRoute<dynamic>(
                              //         builder: (BuildContext context) {
                              //           return InventoryManagerProductNameLookUp();
                              //         }
                              //     )
                              // );
                            });
                          }
                        },
                        child:Text('CONFIRM',
                            style:TextStyle(
                              fontFamily: 'Montserrat',
                              fontWeight:FontWeight.bold,
                              fontSize: 24.0,
                              color:Colors.white,
                            ))
                    ),
                  )
                ],
              )

          )
      );

  }
}
