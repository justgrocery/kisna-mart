// import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import '../../main.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';


class ProductUpdateCategoryBrand extends StatefulWidget {
  @override
  _ProductUpdateCategoryBrandState createState() => _ProductUpdateCategoryBrandState();
}

class _ProductUpdateCategoryBrandState extends State<ProductUpdateCategoryBrand> {

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    imSelectedCategory = productSearchResult.productCategory;
    imSelectedBrand = productSearchResult.productBrand;
  }

  @override
  Widget build(BuildContext context) {
    return
      Scaffold(appBar:
      AppBar(
        centerTitle: true,
        automaticallyImplyLeading: false,
        leading:IconButton(
          icon:Icon(Icons.keyboard_backspace),
          onPressed:(){
            Navigator.of(context).pop(null);
          }
        ),
        title:Text(
            'CHANGE CATEGORY/BRAND',
            style:TextStyle(
              fontFamily: 'Montserrat',
              fontSize:18.0,
              fontWeight: FontWeight.bold,
            )
        ),
      ),
          body:Column(
            crossAxisAlignment:  CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
              children:<Widget>[
                Container(
                  width:MediaQuery.of(context).size.width,
                  child: Text(productSearchResult.productName.toString(),
                    maxLines: 3,
                    style: const TextStyle(
                      fontFamily: 'Montserrat',
                      fontWeight: FontWeight.bold,
                      fontSize: 24.0,
                      color: Colors.black,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
    Container(
    width:MediaQuery.of(context).size.width,
    child: Text('\u20B9 ' + productSearchResult.productPrice.toString(),
    maxLines: 3,
    style: const TextStyle(
    fontFamily: 'Montserrat',
    fontWeight: FontWeight.bold,
    fontSize: 24.0,
    color: Colors.black,
    ),
      textAlign: TextAlign.center,
    ),
    ),
                Container(
                  decoration: BoxDecoration(
                    border: Border.all(color:Colors.black),
                    borderRadius: BorderRadius.all(Radius.circular(5.0))
                  ),
                  child: Column(
                      crossAxisAlignment:  CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
          children:<Widget>[
            Container(
                  child:const Text('CHANGE CATEGORY',
                      style:TextStyle(
                          fontFamily: 'Montserrat',
                          fontSize:24.0,
                          fontWeight: FontWeight.bold,
                          color:Colors.black
                      )
                  )
            ),
            Row(
                  children:<Widget>[
                    const Expanded(
                      flex:2,
                      child: Padding(
                        padding: EdgeInsets.all(8.0),
                        child: Text(
                            'FROM',
                            style:TextStyle(
                                fontFamily: 'Montserrat',
                                fontSize:24.0,
                                fontWeight: FontWeight.bold,
                                color:Colors.black
                            )
                        ),
                      ),
                    ),
                    Expanded(
                      flex:6,
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                            productSearchResult.productCategory.toString(),
                            style:const TextStyle(
                                fontFamily: 'Montserrat',
                                fontSize:24.0,
                                fontWeight: FontWeight.bold,
                                color:Colors.black
                            )
                        ),
                      ),
                    ),
                  ]),
            Row(
                  children:<Widget>[
                    const Expanded(
                      flex:2,
                      child: Padding(
                        padding: EdgeInsets.all(8.0),
                        child: Text(
                            'TO',
                            style:TextStyle(
                                fontFamily: 'Montserrat',
                                fontSize:24.0,
                                fontWeight: FontWeight.bold,
                                color:Colors.black
                            )
                        ),
                      ),
                    ),
                    Expanded(
                      flex:6,
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: ElevatedButton(
                            onPressed:(){
                              // Navigator.of(context).push<dynamic>(MaterialPageRoute<dynamic>(builder:(BuildContext context){
                              //   return const AddProductSelectProductCategory();
                              // })).then((dynamic value){
                              //   if(value != null)
                              //   {
                              //     setState(() {
                              //       imSelectedCategory = value.toString();
                              //     });
                              //   }
                              // });
                            },
                            child:
                            Text(
                                imSelectedCategory,
                                style:const TextStyle(
                                    fontFamily: 'Montserrat',
                                    fontSize:24.0,
                                    fontWeight: FontWeight.bold,
                                    color:Colors.black
                                )
                            )
                        ),
                      ),
                    ),
                  ]
            ),
            ]),
                ),
                Container(
                  decoration: BoxDecoration(
                      border: Border.all(color:Colors.black),
                      borderRadius: const BorderRadius.all(Radius.circular(5.0))
                  ),
                  child: Column(
                      crossAxisAlignment:  CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children:<Widget>[
                        Container(
                            child:const Text('CHANGE BRAND',
                                style:TextStyle(
                                    fontFamily: 'Montserrat',
                                    fontSize:24.0,
                                    fontWeight: FontWeight.bold,
                                    color:Colors.black
                                )
                            )
                        ),
                        Row(
                            children:<Widget>[
                              const Expanded(
                                flex:2,
                                child: Padding(
                                  padding: EdgeInsets.all(8.0),
                                  child: Text(
                                      'FROM',
                                      style:TextStyle(
                                          fontFamily: 'Montserrat',
                                          fontSize:24.0,
                                          fontWeight: FontWeight.bold,
                                          color:Colors.black
                                      )
                                  ),
                                ),
                              ),
                              Expanded(
                                flex:6,
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Text(
                                      productSearchResult.productBrand.toString(),
                                      style:const TextStyle(
                                          fontFamily: 'Montserrat',
                                          fontSize:24.0,
                                          fontWeight: FontWeight.bold,
                                          color:Colors.black
                                      )
                                  ),
                                ),
                              ),
                            ]),
                        Row(
                            children:<Widget>[
                              const Expanded(
                                flex:2,
                                child: Padding(
                                  padding: EdgeInsets.all(8.0),
                                  child: Text(
                                      'TO',
                                      style:TextStyle(
                                          fontFamily: 'Montserrat',
                                          fontSize:24.0,
                                          fontWeight: FontWeight.bold,
                                          color:Colors.black
                                      )
                                  ),
                                ),
                              ),
                              Expanded(
                                flex:6,
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: ElevatedButton(
                                      onPressed:(){
                                        // Navigator.of(context).push<dynamic>(MaterialPageRoute<dynamic>(builder:(BuildContext context){
                                        //   return const AddProductSelectProductBrand();
                                        // })).then((dynamic value){
                                        //   if(value != null)
                                        //   {
                                        //     setState(() {
                                        //       imSelectedBrand = value.toString();
                                        //     });
                                        //   }
                                        // });
                                      },
                                      child:
                                      Text(
                                          imSelectedBrand,
                                          style:const TextStyle(
                                              fontFamily: 'Montserrat',
                                              fontSize:24.0,
                                              fontWeight: FontWeight.bold,
                                              color:Colors.black
                                          )
                                      )
                                  ),
                                ),
                              ),
                            ]
                        ),
                      ]),
                ),
                Container(
                  padding: const EdgeInsets.all(8.0),
                  width: MediaQuery.of(context).size.width,
                  child:ElevatedButton(
                    // color:Colors.blue,
                    onPressed:(){
                      // if (kDebugMode) {
                      //   print(skuToUpdate.toString());
                      //   print(productNode);
                      //   print(productSearchResult.productCategory.toString());
                      //   print(imSelectedCategory.toString());
                      //   print(productSearchResult.productBrand.toString());
                      // }
                      // if (kDebugMode) {
                      //   print(imSelectedBrand.toString());
                      // }
                      // FirebaseDatabase
                      //     .instance
                      //     .ref()
                      //     .child('stores')
                      //     .child('KIRANAWALA_STORE_11')
                      //     .child('products')
                      //     .child(skuToUpdate.toString())
                      //     .update(<String, String>{
                      //   'category':imSelectedCategory.toString(),
                      //   'brand':imSelectedBrand.toString()
                      //   }
                      // ).then((value) {
                      //   if (kDebugMode) {
                      //     print('FIREBASE: CATEGORY/BRAND UPDATE SUCCESSFUL:$skuToUpdate');
                      //   }
                      //
                      //   FirebaseFirestore
                      //       .instance
                      //       .collection('stores/KIRANAWALA_STORE_11/PRODUCTS')
                      //       .doc(skuToUpdate.toString())
                      //       .set(
                      //         <String,dynamic>
                      //         {
                      //           'name':productSearchResult.productName.toUpperCase(),
                      //           'price':productSearchResult.productPrice,
                      //           'barcode':productSearchResult.productBarCode.toString(),
                      //           'productcode':skuToUpdate,
                      //           'category': imSelectedCategory.toString().toUpperCase(),
                      //           'brand': imSelectedBrand.toString().toUpperCase(),
                      //           'imageurl':productSearchResult.productImageURL
                      //         }
                      //   ).then((value) {
                      //     if (kDebugMode) {
                      //       print(
                      //         'FIRESTORE: CATEGORY/BRAND UPDATE SUCCESSFUL:$skuToUpdate');
                      //     }
                      //           productUpdateStatus = 'SUCCESS';
                      //     productSearchResult
                      //               .productCategory = selectedCategory;
                      //     productSearchResult.productBrand =
                      //               selectedBrand;
                      //           // productSearchResult = barCodeSearchResultsMap[skuToUpdate]!;
                      //           Navigator.of(context).pop();
                      //           Navigator.of(context).push<dynamic>(
                      //               MaterialPageRoute<dynamic>(
                      //                   builder: (BuildContext context) {
                      //                     return const ShowProductDetails();
                      //                   }
                      //               )
                      //     );
                      //   }).catchError((dynamic error) {
                      //     productUpdateStatus = 'FAILURE';
                      //     if (kDebugMode) {
                      //       print('FIRESTORE:CATEGORY/BRAND UPDATE FAILED:$skuToUpdate');
                      //     }
                      //   });
                      // }).catchError((dynamic error) {
                      //   productUpdateStatus = 'FAILURE';
                      //   if (kDebugMode) {
                      //     print('FIREBASE:CATEGORY/BRAND UPDATE FAILED:$skuToUpdate');
                      //   }
                      //  });
                    },
                    child:const Text('CONFIRM',
                        style:TextStyle(
                            fontFamily: 'Montserrat',
                            fontSize:24.0,
                            fontWeight: FontWeight.bold,
                            color:Colors.white
                        ))
                  )
                )
            ])
          );
  }
}
