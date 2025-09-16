// import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:draggable_fab/draggable_fab.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:barcode_scan2/barcode_scan2.dart';
import 'package:ansimart/product-update-options.dart';
import 'package:ansimart/retrieve-and-show-barcode-results.dart';
import 'package:ansimart/show-product-details.dart';
import '../../main.dart';
import 'add-product-request-barcode.dart';
import 'home-page-list-view-search.dart';

class AddProductWithBarcodeAdding extends StatefulWidget {
  const AddProductWithBarcodeAdding({super.key});

  @override
  _AddProductWithBarcodeAddingState createState() => _AddProductWithBarcodeAddingState();
}

class _AddProductWithBarcodeAddingState extends State<AddProductWithBarcodeAdding> {

  bool addingProduct = false;

  @override
  void initState() {
    super.initState();
    // addingProduct = true;
    productUpdateInProgress = true;
    if (kDebugMode) {
      print(newProductSKU.toString());
      print(nextBarCode.toString());
      print(newProductName);
      print(newProductPrice);
      print(selectedCategoryName);
      print(selectedBrandName);
      print(newProductImageURL);
    }


    FirebaseFirestore.instance.collection('stores').doc('KIRANAWALA_STORE_11')
        .collection('PRODUCTS').doc(newProductSKU.toString())
        .set(<String, dynamic>{
      'name': newProductName,
      'price': num.parse(newProductPrice.toString()),
      'barcode': nextBarCode.toString(),
      'productcode': newProductSKU,
      'category': selectedCategoryName.toUpperCase(),
      'brand': selectedBrandName.toUpperCase(),
      'imageurl': newProductImageURL,
    });
    FirebaseDatabase.instance
        .ref()
        .child('stores')
        .child('KIRANAWALA_STORE_11')
        .child('products')
        .child(newProductSKU.toString())
        .update(<String, dynamic>
    {
      'barcode': nextBarCode,
      'productcode': newProductSKU,
      'title': newProductName.toUpperCase(),
      'price': num.parse(newProductPrice.toString()),
      'category': selectedCategoryName,
      'brand': selectedBrandName,
      'imageurl': newProductImageURL,
      'stockposition': 0,
      'productStatus': 'ACTIVE',
      'creationTimeStamp': DateFormat('yyyy-mm-dd HHmmss.SSS').format(
          DateTime.now()).toString(),
      'parentStore': 'KIRANAWALA_STORE_11',
      'milliSecondsSinceEpoch': DateTime
          .now()
          .millisecondsSinceEpoch / 1000
    }).then((value) {
      if (kDebugMode) {
        print('Product Added Successfully.');
        imProductBasicDetails l_imProductBasicDetails = imProductBasicDetails(
            newProductName.toUpperCase(),
            num.parse(newProductPrice.toString()),
            newProductSKU,
            nextBarCode.toString(),
            newProductImageURL,
            selectedCategoryName,
            selectedBrandName,
            'ACTIVE',
            'KIRANAWALA_STORE_11',
            DateFormat('dd-MMM-yyyy HH:mm:ss.SSS')
                .format(DateTime.now())
                .toString().toUpperCase(),
            'N/A',
            'N/A',
            'N/A',
            'N/A',
                'ACTIVE',
            DateFormat('dd-MMM-yyyy HH:mm:ss.SSS')
                .format(DateTime.now())
                .toString().toUpperCase()
        );
        imBarCodeSearchResultsMap[newProductSKU] =
            l_imProductBasicDetails;
        imProductSearchResult = l_imProductBasicDetails;
        imProductCodeToProductBasicDetailsMap[newProductSKU] = l_imProductBasicDetails;

        // setState(() {
        //   productUpdateInProgress = false;
        //   addingProduct = false;
        // });

        newProductSKUAvailable = false;
        imProductFound = true;
        Navigator.of(context).pop(null);
        Navigator.of(context).push<dynamic>(
            MaterialPageRoute<dynamic>(
                builder: (BuildContext context) {
                  return ShowProductDetails();
                }
            )
        );

        // setState(() {
        //   addingProduct = false;
        // });
      }
    }).catchError((onError) {
      newProductSKUAvailable = false;
      print('Product Addition Failed. Please try again later');
    });
    // imProductBasicDetails product = imProductBasicDetails(
    //     newProductName.toUpperCase(),
    //     num.parse(newProductPrice.toString()),
    //     newProductSKU,
    //     nextBarCode.toString(),
    //     newProductImageURL,
    //     selectedCategoryName,
    //     selectedBrandName,
    //     'ACTIVE',
    //     'KIRANAWALA_STORE_11',
    //     DateFormat('dd-MMM-yyyy HH:mm:ss.SSS')
    //         .format(DateTime.now())
    //         .toString().toUpperCase(),
    //   'N/A',
    //   'N/A',
    //   'N/A',
    //   'N/A'
    // );
    // imBarCodeSearchResultsMap[newProductSKU] =
    //     product;
    // imProductSearchResult = product;
    // imProductCodeToProductBasicDetailsMap[newProductSKU] = product;

    // setState(() {
    //   addingProduct = false;
    // });

    // });
  }

  @override
  Widget build(BuildContext context) {
    // if (addingProduct) {
    return
      Scaffold(
        resizeToAvoidBottomInset: false,
        appBar: AppBar(
          centerTitle: true,
          title: const Text(
              'NEW PRODUCT(WITH BARCODE)',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: 'Montserrat',
                fontSize: 14.0,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              )
          ),
          automaticallyImplyLeading: false,
          leading: IconButton(
            icon: const Icon(Icons.keyboard_backspace),
            onPressed: () {
              Navigator.of(context).pop(null);
              Navigator.of(context).push<dynamic>(
                  MaterialPageRoute<dynamic>(builder: (BuildContext context) {
                    return const ShowProductDetails();
                  }));
            },
          ),
        ),
        body:

        GestureDetector(
          onTap: () {
            Future<void> future = showModalBottomSheet(
                context: context,
                builder: (BuildContext context) {
                  return BottomSheet(
                      onClosing: () {

                      },
                      builder: (BuildContext context) {
                        skuToUpdate = productSearchResult.productID;
                        return ProductUpdateOptions();
                      });
                });
            future.then((void value) =>
            {
              setState(() {})
            });
          },
          child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                    width: MediaQuery
                        .of(context)
                        .size
                        .width,
                    child: ElevatedButton(
                      // color: Colors.grey[300],
                      onPressed: () {},
                      child: Text(newProductSKU.toString(),
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontFamily: 'Montserrat',
                            fontSize: 24.0,
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                          )),
                    )
                ),
                SizedBox(
                    width: MediaQuery
                        .of(context)
                        .size
                        .width,
                    child:
                    ElevatedButton(
                      // color: Colors.blue,
                      onPressed: () {},
                      child: Text(nextBarCode,
                          textAlign: TextAlign.center,
                          maxLines: 3,
                          style: const TextStyle(
                              fontFamily: 'Montserrat',
                              fontSize: 24.0,
                              color: Colors.white,
                              fontWeight: FontWeight.bold)),
                    )
                ),
                SizedBox(
                  width: MediaQuery
                      .of(context)
                      .size
                      .width,
                  child: ElevatedButton(
                    // color:Colors.grey[300],
                    child: Text(
                      newProductName,
                      style: const TextStyle(
                          color: Colors.black,
                          fontFamily: "Montserrat",
                          fontWeight: FontWeight.bold,
                          fontSize: 24.0),
                    ),
                    onPressed: () {},
                  ),
                ),
                SizedBox(
                  width: MediaQuery
                      .of(context)
                      .size
                      .width,
                  child: ElevatedButton(
                    // color:Colors.grey[300],
                      child: Text(
                        newProductPrice.toString(),
                        style: const TextStyle(
                            color: Colors.black,
                            fontFamily: "Montserrat",
                            fontWeight: FontWeight.bold,
                            fontSize: 24.0),
                      ),
                      onPressed: () {}
                  ),
                ),
                SizedBox(
                  width: MediaQuery
                      .of(context)
                      .size
                      .width,
                  child: ElevatedButton(
                    // color:Colors.grey[300],
                    child: Text(
                      selectedCategoryName,
                      style: const TextStyle(
                        color: Colors.black,
                        fontFamily: 'Montserrat',
                        fontWeight: FontWeight.bold,
                        fontSize: 24.0,
                      ),
                    ),
                    onPressed: () {},
                  ),
                ),
                SizedBox(
                  width: MediaQuery
                      .of(context)
                      .size
                      .width,
                  child: ElevatedButton(
                    // color: Colors.grey[300],
                    child: Text(
                      selectedBrandName,
                      style: const TextStyle(
                        color: Colors.black,
                        fontFamily: 'Montserrat',
                        fontWeight: FontWeight.bold,
                        fontSize: 24.0,
                      ),
                    ),
                    onPressed: () {},
                  ),
                ),
                SizedBox(
                    width: MediaQuery
                        .of(context)
                        .size
                        .width,
                    child: Column(
                        children: const <Widget>[
                          Expanded(
                            child: LinearProgressIndicator(),
                          ),
                          Expanded(
                              child: Text(
                                  'ADDING PRODUCT....'
                              )
                          )
                        ])
                )
              ]
          ),
        ),
      );
  }
// else {
//   return
//     Scaffold(
//         resizeToAvoidBottomInset: false,
//         appBar: AppBar(
//           centerTitle: true,
//           title: const Text(
//               'NEW PRODUCT(WITH BARCODE)',
//               textAlign: TextAlign.center,
//               style: TextStyle(
//                 fontFamily: 'Montserrat',
//                 fontSize: 14.0,
//                 color: Colors.black,
//                 fontWeight: FontWeight.bold,
//               )
//           ),
//           automaticallyImplyLeading: false,
//           leading: IconButton(
//             icon:const Icon(Icons.keyboard_backspace),
//             onPressed: (){
//               Navigator.of(context).pop(null);
//               Navigator.of(context).push<dynamic>(MaterialPageRoute<dynamic>(builder:(BuildContext context){
//                 return const HomePageListViewSearch();
//               }));
//             },
//           ),
//         ),
//         body:
//
// GestureDetector(
// onTap:(){
// Future<void> future =  showModalBottomSheet(
// context: context,
// builder: (BuildContext context) {
// return BottomSheet(
// onClosing: () {
//
// },
// builder: (BuildContext context) {
// skuToUpdate = productSearchResult.productID;
// return ProductUpdateOptions();
// });
// });
// future.then((void value) => {
// setState(() {
// })
//
// });
// },
//           child: Column(
//               crossAxisAlignment: CrossAxisAlignment.center,
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//           Container(
//           margin: const EdgeInsets.all(8.0),
//           decoration: BoxDecoration(
//               borderRadius: const BorderRadius.all(Radius.circular(5.0)),
//               border: Border.all(color: Colors.blueGrey)),
//           height: 240,
//           child: Row(
//               children: <Widget>[
//               Expanded(
//               flex: 4,
//               child: Stack(
//                 children: <Widget>[
//                   Container(
//                     //margin: new EdgeInsets.only(left: 46.0),
//                     decoration: BoxDecoration(
//                       shape: BoxShape.rectangle,
//                       color: const Color(0xFFFFFFFF),
//                       borderRadius:
//                       BorderRadius.circular(8.0),
//                       image: DecorationImage(
//                         image: NetworkImage(
//                             newProductImageURL),
//                         fit: BoxFit.contain,
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//               ),
//       ]
//           )
//     ),
//                 SizedBox(
//                     width:MediaQuery.of(context).size.width,
//                     child:Text(newProductSKU.toString(),
//                         textAlign: TextAlign.center,
//                         style: const TextStyle(
//                           fontFamily: 'Montserrat',
//                           color: Colors.black,
//                           fontWeight: FontWeight.bold,
//                         ))
//                 ),
//                 SizedBox(
//                     width:MediaQuery.of(context).size.width,
//                     child:
//                     Text(nextBarCode,
//                         textAlign: TextAlign.center,
//                         maxLines: 3,
//                         style: const TextStyle(
//                             fontFamily: 'Montserrat',
//                             color: Colors.black,
//                             fontWeight: FontWeight.bold))
//                 ),
//
//                 SizedBox(
//                   width:MediaQuery.of(context).size.width,
//                   child: Text(
//                     newProductName,
//                     textAlign: TextAlign.center,
//                     style: const TextStyle(
//                         color: Colors.black,
//                         fontFamily: "Montserrat",
//                         fontWeight: FontWeight.bold,
//                         ),
//                   ),
//                 ),
//                 SizedBox(
//                   width:MediaQuery.of(context).size.width,
//                   child: Text(
//                     'Rs.$newProductPrice/-',
//                     textAlign: TextAlign.center,
//                     style: const TextStyle(
//                         color: Colors.black,
//                         fontFamily: "Montserrat",
//                         fontWeight: FontWeight.bold,
//                         ),
//                   ),
//                 ),
//                 SizedBox(
//                   width:MediaQuery.of(context).size.width,
//                   child: Text(
//                     selectedCategoryName,
//                     textAlign: TextAlign.center,
//                     style: const TextStyle(
//                       color: Colors.black,
//                       fontFamily: 'Montserrat',
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                 ),
//                 SizedBox(
//                   width:MediaQuery.of(context).size.width,
//                   child: Text(
//                     selectedBrandName,
//                     textAlign: TextAlign.center,
//                     style: const TextStyle(
//                       color: Colors.black,
//                       fontFamily: 'Montserrat',
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                 ),
//                 Align(
//                   alignment: Alignment.bottomCenter,
//                   child: SizedBox(
//                     width: MediaQuery.of(context).size.width,
//                     child: const Text(
//                       'PRODUCT ADDED SUCCESSFULLY',
//                       textAlign: TextAlign.center,
//                       style: TextStyle(
//                         color: Colors.black,
//                         fontFamily: 'Montserrat',
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                   ),
//                 ),
//                 Align(
//                   alignment: Alignment.bottomCenter,
//                   child: SizedBox(
//                     width: MediaQuery.of(context).size.width,
//                     child: const LinearProgressIndicator(),
//                     ),
//                   ),
//               ]),
//         ),
//     );
// }

}
