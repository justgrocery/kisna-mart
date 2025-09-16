// import 'package:barcode_scan/barcode_scan.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:ansimart/point-of-sale/barcode-scanner.dart';
import 'package:intl/intl.dart';


import '../../main.dart';
import 'add-product-request-barcode.dart';
import 'package:barcode_scan2/barcode_scan2.dart';

import 'add-product-with-barcode.dart';
import 'dart:io' show Platform;



bool searchingBarCode = true;
String productLookupStore = '';
double salePositionForRequestedProduct = 0.0;
double stockInwardForRequestedProduct = 0.0;
double stockPositionForRequestedProduct = 0.0;

class AddProductGetBarCode extends StatefulWidget {
  const AddProductGetBarCode({super.key});

  @override
  _AddProductGetBarCodeState createState() => _AddProductGetBarCodeState();
}

class _AddProductGetBarCodeState extends State<AddProductGetBarCode> {

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

//   Future scan() async {
//     setState(() {
//       searchingBarCode = true;
//       barCodeSearchResults = List<ProductBasicDetails>();
//       barCodeSearchResultsMap = Map<int, ProductBasicDetails>();
//     });
//
//     try {
//       barCodeToSearch = (await BarcodeScanner.scan()).toString().toLowerCase();
//       print('Scanned BarCode:' + barCodeToSearch);
//
//       print(barCodeToSearch);
//       if (barCodeToSearch.length > 0) {
//         Navigator.of(context).pop(barCodeToSearch);
//       }
//       else
//       {
//         Navigator.of(context).pop('');
//       }
//     } on PlatformException catch (e) {
//       print('Platform Exception');
//       if (e.code == BarcodeScanner.CameraAccessDenied) {
//         print('Camera Access Denied');
//         setState(() {
//           searchingBarCode = false;
//           Navigator.of(context).pop('');
// //          Navigator.of(context).push<dynamic>(MaterialPageRoute<dynamic>(
// //              builder:(BuildContext context){
// //                return ProductLookUp();
// //              }));
//         });
//       } else {
//         print('Scan Error. Not Camera Access Error');
//         setState(() {
//           searchingBarCode = false;
//           Navigator.of(context).pop('');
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
//         Navigator.of(context).pop('');
// //        Navigator.of(context).push<dynamic>(MaterialPageRoute<dynamic>(
// //            builder:(BuildContext context){
// //              return ProductLookUp();
// //            }));
//       });
//     } catch (e) {
//       print('Error Caught in Catch Statement');
//       setState(() {
//         searchingBarCode = false;
//         Navigator.of(context).pop('');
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

    imBarCodeToSearch = await Navigator.of(context).push<dynamic>(
        MaterialPageRoute<dynamic>(builder: (BuildContext context) {
          return AddProductRequestBarCode();
        }));
    print(imBarCodeToSearch);
    if (imBarCodeToSearch != null && imBarCodeToSearch.length > 0) {
      Navigator.of(context).pop(imBarCodeToSearch);
    }
    else
    {
      Navigator.of(context).pop('');
    }
  }

  String generateBarCode(String code) {
    int checkSum = this.checkSum(code);
    return code + '' + checkSum.toString();
  }

  int checkSum(String productCode) {
    int sum = 0;

    int N1 = int.parse(productCode.substring(0, 1));
    int N2 = int.parse(productCode.substring(1, 2));
    int N3 = int.parse(productCode.substring(2, 3));
    int N4 = int.parse(productCode.substring(3, 4));
    int N5 = int.parse(productCode.substring(4, 5));
    int N6 = int.parse(productCode.substring(5, 6));
    int N7 = int.parse(productCode.substring(6, 7));
    int N8 = int.parse(productCode.substring(7, 8));
    int N9 = int.parse(productCode.substring(8, 9));
    int N10 = int.parse(productCode.substring(9, 10));
    int N11 = int.parse(productCode.substring(10, 11));
    int N12 = int.parse(productCode.substring(11, 12));

    sum = N1 +
        N2 * 3 +
        N3 +
        N4 * 3 +
        N5 +
        N6 * 3 +
        N7 +
        N8 * 3 +
        N9 +
        N10 * 3 +
        N11 +
        N12 * 3;

    double div = (sum * 1.0) / 10;
    int ceilDiv = div.ceil();
    int checkSum = (ceilDiv * 10) - sum;
    return checkSum;
  }


  @override
  Widget build(BuildContext context) {
    {

          return
            WillPopScope(
              onWillPop: () async {
                newProductBarCode = 'BARCODE';
                newProductName = 'PRODUCT NAME';
                newProductPrice = 1.0;
                newProductImageURL =
                'https://firebasestorage.googleapis.com/v0/b/oshop-21421.appspot.com/o/organization%2Fkiranawala.jpg?alt=media&token=07614d66-6dbc-4e09-a2c5-7db7bf4efdad';
                newProductBrand = 'NO BRAND';
                newProductCategory = 'NO CATEGORY'; newProductBarCode = 'BARCODE';
                newProductName = 'PRODUCT NAME';
                newProductPrice = 1.0;
                newProductImageURL =
                'https://firebasestorage.googleapis.com/v0/b/oshop-21421.appspot.com/o/organization%2Fkiranawala.jpg?alt=media&token=07614d66-6dbc-4e09-a2c5-7db7bf4efdad';
                newProductBrand = 'NO BRAND';
                newProductCategory = 'NO CATEGORY';
                newProductRecentStockOutwardDate = 'N/A';
                newProductRecentStockOutwardTime = 'N/A';
                newProductRecentStockOutwardTimeStamp = 'N/A';
                newProductRecentStockOutwardTimeAsMilliSecondsSinceEpoch =
                0;
                newProductStockInwardTillDate = 0;
                newProductStockOutwardTillDate = 0;
                newProductRecentStockInwardDate = 'N/A';
                newProductRecentStockInwardTime = 'N/A';
                newProductRecentStockPositionResetDate = 'N/A';
                newProductRecentStockPositionResetTime = 'N/A';
                newProductRecentStockInwardQty = 0;

                newProductBarCodeAvailable = false;
                focusProductBarCodeButton = true;
                focusProductPriceButton = false;
                focusProductNameButton = false;
                focusProductCategoryButton = false;
                focusProductBrandButton = false;
                focusAddProductButton = false;

                newProductSKUAvailable = false;
                Navigator.of(context).pop(null);
                Navigator.of(context).push<dynamic>(
                    MaterialPageRoute(
                        builder: (BuildContext context) {
                          return AddNewProduct();
                        })
                );
                return false;
              },
              child: Scaffold(
                  appBar: AppBar(
                    centerTitle: true,
                    automaticallyImplyLeading: false,
                    title: const Text(
                      'NEW PRODUCT',
                      style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontFamily: 'Montserrat'),
                    ),
                    leading: IconButton(icon:Icon(Icons.keyboard_backspace),
                        onPressed: (){
                          newProductBarCode = 'BARCODE';
                          newProductName = 'PRODUCT NAME';
                          newProductPrice = 1.0;
                          newProductImageURL =
                          'https://firebasestorage.googleapis.com/v0/b/oshop-21421.appspot.com/o/organization%2Fkiranawala.jpg?alt=media&token=07614d66-6dbc-4e09-a2c5-7db7bf4efdad';
                          newProductBrand = 'NO BRAND';
                          newProductCategory = 'NO CATEGORY'; newProductBarCode = 'BARCODE';
                          newProductName = 'PRODUCT NAME';
                          newProductPrice = 1.0;
                          newProductImageURL =
                          'https://firebasestorage.googleapis.com/v0/b/oshop-21421.appspot.com/o/organization%2Fkiranawala.jpg?alt=media&token=07614d66-6dbc-4e09-a2c5-7db7bf4efdad';
                          newProductBrand = 'NO BRAND';
                          newProductCategory = 'NO CATEGORY';
                          newProductRecentStockOutwardDate = 'N/A';
                          newProductRecentStockOutwardTime = 'N/A';
                          newProductRecentStockOutwardTimeStamp = 'N/A';
                          newProductRecentStockOutwardTimeAsMilliSecondsSinceEpoch =
                          0;
                          newProductStockInwardTillDate = 0;
                          newProductStockOutwardTillDate = 0;
                          newProductRecentStockInwardDate = 'N/A';
                          newProductRecentStockInwardTime = 'N/A';
                          newProductRecentStockPositionResetDate = 'N/A';
                          newProductRecentStockPositionResetTime = 'N/A';
                          newProductRecentStockInwardQty = 0;

                          newProductBarCodeAvailable = false;
                          focusProductBarCodeButton = true;
                          focusProductPriceButton = false;
                          focusProductNameButton = false;
                          focusProductCategoryButton = false;
                          focusProductBrandButton = false;
                          focusAddProductButton = false;

                          newProductSKUAvailable = false;
                          Navigator.of(context).pop(null);
                          Navigator.of(context).push<dynamic>(
                              MaterialPageRoute(
                                  builder: (BuildContext context) {
                                    return AddNewProduct();
                                  })
                          );
                        }),

                  ),
                  body: Container(
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: <Widget>[
                        if(!kIsWeb)
                          Padding(
                          padding: EdgeInsets.all(8.0),
                          child:
                          Container(
                            width: MediaQuery
                                .of(context)
                                .size
                                .width,
                            child: ElevatedButton(
                              // color: Colors.blue,
                              // elevation: 4.0,
                              // onPressed: scan,
                              onPressed: (){

                                  Navigator.of(context).push<dynamic>(
                                      MaterialPageRoute<dynamic>(
                                          builder: (BuildContext context) {
                                            return const BarCodeScanner();
                                          })).then((dynamic value) {
                                    if (kDebugMode) {
                                      print(value);
                                    }
                                    if (value != null ) {
                                      if(value.toString().length > 0) {
                                        // barCodeToSearch = value.toString().toLowerCase();
                                        newProductBarCodeAvailable = true;
                                        newProductBarCode =
                                            value.toString().trim();
                                      }
                                    }
                                    else {
                                      newProductBarCodeAvailable = false;
                                      newProductSKUAvailable = false;
                                    }

                                    focusProductBarCodeButton = false;
                                    focusProductNameButton = true;
                                    focusProductPriceButton = false;
                                    focusProductCategoryButton = false;
                                    focusProductBrandButton = false;
                                    focusAddProductButton = false;

                                    Navigator.of(context).pop(null);
                                    Navigator.of(context).push<dynamic>(
                                        MaterialPageRoute(
                                            builder: (BuildContext context) {
                                              return AddNewProduct();
                                            })
                                    );
                                  });
                              },
                              child: const Text('SCAN BARCODE',
                                style: TextStyle(
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold,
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
                                  getBarCode();
                                },
                                child: const Text('ENTER BARCODE',
                                  style: TextStyle(
                                      color: Colors.black,
                                      fontWeight: FontWeight.bold,
                                      fontFamily: 'Montserrat'
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ]),
                  )
              ),
            );
    }
  }
}
