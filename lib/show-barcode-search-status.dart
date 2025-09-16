import 'package:ansimart/point-of-sale-4.dart';
import 'package:ansimart/point-of-sale/pos-request-qty.dart';
import 'package:ansimart/request-number.dart';
import 'package:ansimart/show-barcode-duplicates.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'main.dart';
import 'package:intl/intl.dart';

class ShowBarCodeSearchStatus extends StatefulWidget {
  const ShowBarCodeSearchStatus({super.key});

  @override
  _ShowBarCodeSearchStatusState createState() => _ShowBarCodeSearchStatusState();
}

class _ShowBarCodeSearchStatusState extends State<ShowBarCodeSearchStatus> {

  void getProductDetailsFromFirebase() {

    print('ShowBarCodeSearchStatus: getProductDetailsFromFirebase:productBarCodeInput' + productBarCodeInput);
    stockPositionBarCodeSearchResultsMap.clear();
    stockPositionBarCodeSearchResultsList.clear();

    FirebaseDatabase.instance
        .ref()
        .child('stores')
        .child('KIRANAWALA_STORE_11')
        .child('products')
        .orderByChild('barcode')
        .equalTo(productBarCodeInput.toLowerCase())
        .once()
        .then((databaseEvent) {
      if (databaseEvent.snapshot.value != null) {

        Map<dynamic, dynamic> productSnapshotList =
        databaseEvent.snapshot.value as Map;
        productSnapshotList.forEach((dynamic key, dynamic value) {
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
          String recentStockPositionResetTimeStamp = 'N/A';
          num recentStockInwardQty = 0;
          num recentStockOutwardQty = 0;

          stockPositionBarCodeSearchResultsMap[int.parse(key)] =
              stockPositionProductDetails
                (
                  value['title'],
                  value['price'],
                  int.parse(value['productcode'].toString()),
                  value['barcode'].toString(),
                  value['imageurl'],
                  value['category'],
                  value['brand'],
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
                  'N/A',
                  'N/A'
              );

          barCodeToProductDetailsMap2[value['barcode'].toString()] =
              stockPositionProductDetails
                (
                value['title'],
                value['price'],
                int.parse(value['productcode'].toString()),
                value['barcode'].toString(),
                value['imageurl'],
                value['category'],
                value['brand'],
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
                'N/A',
                'N/A',
              );
          // if (kDebugMode) {
          //   print(barCodeSearchResultsMap);
          // }
          // if (kDebugMode) {
          //   print(barCodeSearchResultsMap.length);
          // }
        });

        stockPositionBarCodeSearchResultsMap.forEach((key, value) {
          stockPositionBarCodeSearchResultsList.add(value);
        });

        if(posInitialized) {
          if (stockPositionBarCodeSearchResultsMap.isEmpty) {
            playWarningSoundFromCache();
            // requestNumberMessage = 'PRICE';
            requestNumberMessage = productBarCodeInput;
            Navigator.of(context).push<dynamic>(
                MaterialPageRoute(
                    builder: (BuildContext context) {
                      return RequestNumber();
                    })).then((inputPrice) {
              if (inputPrice != null) {
                // print('Returned Price:' + inputPrice.toString());
                if (double.parse(inputPrice.toString()) > 0) {
                  String timeStamp = DateFormat(
                      'yyyymmddHHmmssSSS').format(
                      DateTime.now().add(const Duration(days: 0)));
                  double noBarCodePOSProductPrice = double.parse(
                      inputPrice.toString());
                  String noBarCodePOSProductCode = timeStamp;
                  String noBarCodePOSProductBarCode = timeStamp;
                  String noBarCodePOSProductName = timeStamp;
                  String noBarCodePOSProductCategory = 'NOCATEGORY';
                  String noBarCodePOSProductBrand = 'NOBRAND';
                  String noBarCodePOSProductProductImageURL = 'https://firebasestorage.googleapis.com/v0/b/oshop-21421.appspot.com/o/organization%2Fkiranawala.jpg?alt=media&token=07614d66-6dbc-4e09-a2c5-7db7bf4efdad';

                  CartProduct cartProduct;
                  {
                    cartProductCount = cartProductCount + 1;
                    cartItemQty = cartItemQty + 1;
                    cartProduct = CartProduct(
                        noBarCodePOSProductName,
                        noBarCodePOSProductCode,
                        noBarCodePOSProductBarCode,
                        noBarCodePOSProductPrice,
                        noBarCodePOSProductProductImageURL,
                        1,
                        int.parse(
                            DateFormat('yyyyMMddHHmmssSSS').format(
                                DateTime.now())),
                        noBarCodePOSProductCategory,
                        noBarCodePOSProductBrand
                    );
                    cartTotal =
                        cartTotal + cartProduct.productPrice * 1;
                    cartProductMap[noBarCodePOSProductCode] =
                        cartProduct;
                  }
                  cartProducts.clear();
                  for (int i = 0; i < cartProductMap.length; i++) {
                    cartProducts.add(
                        cartProductMap.values.elementAt(i));
                  }
                  cartProducts.sort((dynamic a, dynamic b) {
                    return a.timeStamp.compareTo(b.timeStamp);
                  });
                  // Navigator.of(context).pop();
                  playUpdateCartItemSoundFromCache();
                }
                else {
                  // playRemoveFromCartSoundFromCache();
                  playUpdateCartItemSoundFromCache();
                  FocusScope.of(context).requestFocus(
                      productBarcodeInputFocusNode);
                }
              }
              else {
                // playRemoveFromCartSoundFromCache();
                playUpdateCartItemSoundFromCache();
                FocusScope.of(context).requestFocus(
                    productBarcodeInputFocusNode);
              }

              setState(() {
                searchingBarCode = false;
              });
            });
          }
          else if (stockPositionBarCodeSearchResultsMap.length == 1) {
            stockPositionBarCodeSearchResultsMap.forEach((key, value) {
              // if (kDebugMode) {
              //   print(value.productCategory);
              // }
              productSearchResult2 = value;

              if (value.productCategory == 'NON-LEAFY VEG' ||
                  value.productCategory == 'LOOSE GROCERY' ||
                  value.productCategory == 'LOOSE KIRANA' ||
                  value.productCategory == 'LEAFY VEG') {
                // if (kDebugMode) {
                //   print('Requesting Product Quantity');
                // }
                selectedCartProductName = value.productName;
                selectedCartProductImage = value.productImageURL;
                selectedCartProductPrice = value.productPrice.toDouble();
                selectedCartProductQty = 1.0;
                playWarningSoundFromCache();
                Navigator.of(context).push<dynamic>(
                    MaterialPageRoute(builder: (BuildContext context) {
                      return POSRequestQty();
                    })).then((inputQty) {
                  print('Returned Qty:' + inputQty.toString());
                  if (double.parse(inputQty.toString()) > 0) {
                    requiredQty =
                        double.parse(inputQty.toString());
                    CartProduct cartProduct;
                    if (cartProductMap.containsKey(
                        value.productSKU.toString())) {
                      cartProduct =
                      cartProductMap[value.productSKU
                          .toString()]!;
                      cartProduct.qtyInCart =
                          cartProduct.qtyInCart + requiredQty;
                      cartItemQty = cartItemQty + requiredQty;
                      cartProduct.timeStamp = int.parse(
                          DateFormat('yyyyMMddHHmmssSSS').format(
                              DateTime.now()));
                      cartTotal = cartTotal +
                          (cartProduct.productPrice * requiredQty);
                      cartProductMap[value.productSKU
                          .toString()] = cartProduct;
                    }
                    else {
                      cartProductCount = cartProductCount + 1;
                      cartItemQty = cartItemQty + requiredQty;
                      cartProduct = CartProduct(
                          stockPositionBarCodeSearchResultsMap[value
                              .productSKU]!.productName
                              .toString(),
                          stockPositionBarCodeSearchResultsMap[value
                              .productSKU]!.productSKU
                              .toString(),
                          stockPositionBarCodeSearchResultsMap[value
                              .productSKU]!.productBarCode
                              .toString(),
                          stockPositionBarCodeSearchResultsMap[value
                              .productSKU]!.productPrice,
                          stockPositionBarCodeSearchResultsMap[value
                              .productSKU]!.productImageURL,
                          requiredQty,
                          int.parse(DateFormat('yyyyMMddHHmmssSSS').format(
                              DateTime.now())),
                          stockPositionBarCodeSearchResultsMap[value.productSKU]!
                              .productCategory,
                          stockPositionBarCodeSearchResultsMap[value.productSKU]!
                              .productBrand
                      );
                      cartTotal = cartTotal +
                          cartProduct.productPrice *
                              requiredQty;
                      cartProductMap[value.productSKU
                          .toString()] = cartProduct;
                    }
                    cartProducts.clear();
                    for (int i = 0; i <
                        cartProductMap.length; i++) {
                      cartProducts.add(
                          cartProductMap.values.elementAt(i));
                    }
                    cartProducts.sort((dynamic a, dynamic b) {
                      return a.timeStamp.compareTo(b.timeStamp);
                    });
                    playUpdateCartItemSoundFromCache();
                  }
                  else {
                  }
                });
              }
              else {
                requiredQty = 1;
                CartProduct cartProduct;
                if (cartProductMap.containsKey(value.productSKU.toString())) {
                  cartProduct = cartProductMap[value.productSKU.toString()]!;
                  cartProduct.qtyInCart = cartProduct.qtyInCart + 1;
                  cartProduct.timeStamp = int.parse(
                      DateFormat('yyyyMMddHHmmssSSS').format(DateTime.now()));
                  cartItemQty = cartItemQty + requiredQty;
                  cartTotal =
                      cartTotal + cartProduct.productPrice * requiredQty;
                  cartProductMap[value.productSKU.toString()] = cartProduct;
                }
                else {
                  cartProductCount = cartProductCount + 1;
                  cartItemQty = cartItemQty + requiredQty;
                  cartProduct = CartProduct(
                      stockPositionBarCodeSearchResultsMap[value.productSKU]!
                          .productName
                          .toString(),
                      stockPositionBarCodeSearchResultsMap[value.productSKU]!
                          .productSKU
                          .toString(),
                      stockPositionBarCodeSearchResultsMap[value.productSKU]!
                          .productBarCode
                          .toString(),
                      stockPositionBarCodeSearchResultsMap[value.productSKU]!
                          .productPrice,
                      stockPositionBarCodeSearchResultsMap[value.productSKU]!
                          .productImageURL,
                      requiredQty,
                      int.parse(DateFormat('yyyyMMddHHmmssSSS')
                          .format(DateTime.now())),
                      stockPositionBarCodeSearchResultsMap[value.productSKU]!
                          .productCategory,
                      stockPositionBarCodeSearchResultsMap[value.productSKU]!
                          .productBrand
                  );
                  cartTotal =
                      cartTotal + cartProduct.productPrice * requiredQty;
                  cartProductMap[value.productSKU.toString()] = cartProduct;
                }
                cartProducts.clear();
                for (int i = 0; i < cartProductMap.length; i++) {
                  cartProducts.add(cartProductMap.values.elementAt(i));
                }
                cartProducts.sort((dynamic a, dynamic b) {
                  return a.timeStamp.compareTo(b.timeStamp);
                });

              }
            });
          }
          else if (stockPositionBarCodeSearchResultsMap.length > 1) {
            print('getProductDetailsFromFirebase:productBarCodeInput ' +
                productBarCodeInput + ': Duplicates Found');

            playWarningSoundFromCache();
            Navigator.of(context).push<dynamic>(
                MaterialPageRoute(builder: (BuildContext context) {
                  return ShowBarCodeDuplicates();
                })).then((value) {
              print('ShowBarCodeDuplicates -> Value Returned');
              print(value);
              if (value != null) {
                requiredQty = 1;
                CartProduct cartProduct;
                if (cartProductMap.containsKey(value.productSKU.toString())) {
                  cartProduct = cartProductMap[value.productSKU.toString()]!;
                  cartProduct.qtyInCart = cartProduct.qtyInCart + 1;
                  cartProduct.timeStamp = int.parse(
                      DateFormat('yyyyMMddHHmmssSSS').format(DateTime.now()));
                  cartItemQty = cartItemQty + requiredQty;
                  cartTotal =
                      cartTotal + cartProduct.productPrice * requiredQty;
                  cartProductMap[value.productSKU.toString()] = cartProduct;
                } else {
                  cartProductCount = cartProductCount + 1;
                  cartItemQty = cartItemQty + requiredQty;
                  cartProduct = CartProduct(
                    stockPositionBarCodeSearchResultsMap[value.productSKU]!
                        .productName
                        .toString(),
                    stockPositionBarCodeSearchResultsMap[value.productSKU]!
                        .productSKU
                        .toString(),
                    stockPositionBarCodeSearchResultsMap[value.productSKU]!
                        .productBarCode
                        .toString(),
                    stockPositionBarCodeSearchResultsMap[value.productSKU]!
                        .productPrice,
                    stockPositionBarCodeSearchResultsMap[value.productSKU]!
                        .productImageURL,
                    requiredQty,
                    int.parse(DateFormat('yyyyMMddHHmmssSSS')
                        .format(DateTime.now())
                    ),
                    stockPositionBarCodeSearchResultsMap[value.productSKU]!
                        .productCategory,
                    stockPositionBarCodeSearchResultsMap[value.productSKU]!
                        .productBrand,

                  );
                  cartTotal =
                      cartTotal + cartProduct.productPrice * requiredQty;
                  cartProductMap[value.productSKU.toString()] = cartProduct;
                }
                cartProducts.clear();
                for (int i = 0; i < cartProductMap.length; i++) {
                  cartProducts.add(cartProductMap.values.elementAt(i));
                }
                cartProducts.sort((dynamic a, dynamic b) {
                  return a.timeStamp.compareTo(b.timeStamp);
                });
                playAddToCartSoundFromCache();
                setState(() {
                  searchingBarCode = false;
                  stockPositionBarCodeSearchResultsMap = {};
                  stockPositionBarCodeSearchResultsList = [];
                  productBarCodeInput = '';
                  productBarCodeTextEditingController.clear();
                  FocusScope.of(context).requestFocus(
                      productBarcodeInputFocusNode);

                });
              }
              else {
                FocusScope.of(context).requestFocus(
                    productBarcodeInputFocusNode);
                setState(() {
                  searchingBarCode = false;
                });
              }
            });
          }
          else {
            setState(() {
              searchingBarCode = false;
            });
            if (kDebugMode) {
              print('barCodeSearchResultsMap is not Empty.');
              print('Barcode Search Returned nothing!!');
            }
            playWarningSoundFromCache();
            requestNumberMessage = productBarCodeInput;
            Navigator.of(context).push<dynamic>(
                MaterialPageRoute(
                    builder: (BuildContext context) {
                      return RequestNumber();
                    })).then((inputPrice) {
              // print('Returned Price:' + inputPrice.toString());
              if (inputPrice != null) {
                if (double.parse(inputPrice.toString()) > 0) {
                  String timeStamp = DateFormat(
                      'yyyymmddHHmmssSSS').format(
                      DateTime.now().add(const Duration(days: 0)));
                  double noBarCodePOSProductPrice = double.parse(
                      inputPrice.toString());
                  String noBarCodePOSProductCode = timeStamp;
                  String noBarCodePOSProductBarCode = timeStamp;
                  String noBarCodePOSProductName = timeStamp;
                  String noBarCodePOSProductCategory = 'NOCATEGORY';
                  String noBarCodePOSProductBrand = 'NOBRAND';
                  String noBarCodePOSProductProductImageURL = 'https://firebasestorage.googleapis.com/v0/b/oshop-21421.appspot.com/o/organization%2Fkiranawala.jpg?alt=media&token=07614d66-6dbc-4e09-a2c5-7db7bf4efdad';

                  CartProduct cartProduct;
                  {
                    cartProductCount = cartProductCount + 1;
                    cartItemQty = cartItemQty + 1;
                    cartProduct = CartProduct(
                        noBarCodePOSProductName,
                        noBarCodePOSProductCode,
                        noBarCodePOSProductBarCode,
                        noBarCodePOSProductPrice,
                        noBarCodePOSProductProductImageURL,
                        1,
                        int.parse(
                            DateFormat('yyyyMMddHHmmssSSS').format(
                                DateTime.now())),
                        noBarCodePOSProductCategory,
                        noBarCodePOSProductBrand
                    );
                    cartTotal =
                        cartTotal + cartProduct.productPrice * 1;
                    cartProductMap[noBarCodePOSProductCode] =
                        cartProduct;
                  }
                  cartProducts.clear();
                  for (int i = 0; i < cartProductMap.length; i++) {
                    cartProducts.add(
                        cartProductMap.values.elementAt(i));
                  }
                  cartProducts.sort((dynamic a, dynamic b) {
                    return a.timeStamp.compareTo(b.timeStamp);
                  });
                  // Navigator.of(context).pop();
                  playUpdateCartItemSoundFromCache();
                }
                else {
                  // playRemoveFromCartSoundFromCache();
                  playUpdateCartItemSoundFromCache();
                }
              }
              else {
                // playRemoveFromCartSoundFromCache();
                playUpdateCartItemSoundFromCache();
              }
            });
          }
        }

        print('getProductDetailsFromFirebase -> Search Result List Size ->' + stockPositionBarCodeSearchResultsMap.length.toString() );
        searchingBarCode = false;
        Navigator.of(context).pop();
        Navigator.of(context).push<dynamic>(
            MaterialPageRoute(builder: (BuildContext context){
              return PointOfSale4();
            })
        );
      }
      else
        {
          searchingBarCode = false;
          stockPositionBarCodeSearchResultsMap.clear();
          stockPositionBarCodeSearchResultsList.clear();
          Navigator.of(context).pop(null);
          Navigator.of(context).push<dynamic>(
            MaterialPageRoute(builder: (BuildContext context){
              return PointOfSale4();
            })
          );
        }
    });
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getProductDetailsFromFirebase();
  }


  @override
  Widget build(BuildContext context) {
    AppBar appBar = AppBar(
      automaticallyImplyLeading: false,
      backgroundColor: Colors.blueAccent,
      // leading: IconButton(
      //   icon: Icon(Icons.arrow_back,color: Colors.white,),
      //   onPressed: () {
      //     Navigator.of(context).pop();
      //   },
      // ),
      actions: [
        IconButton(
          icon:Icon(Icons.refresh_outlined,),
          color:Colors.white,
          onPressed: (){
          },
        )
      ],
      centerTitle: true,
      title: Container(
        margin: const EdgeInsets.all(2.0),
        // decoration: BoxDecoration(
        // borderRadius: const BorderRadius.all(Radius.circular(10.0)),
        // border: Border.all(color: Colors.red)),

        child:
        Text(
          'STOCK POSITION',
          style: const TextStyle(
            fontFamily: 'Montserrat',
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 24.0,
          ),
        ),
      ),
    );
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
    return
      Scaffold(
          appBar: appBar,
          body:
          Column(children: [
            SizedBox(
              width: MediaQuery
                  .of(context)
                  .size
                  .width,
              height: appBar.preferredSize.height * 1,
              child: LinearProgressIndicator(),
            ),
            SizedBox(
              width: MediaQuery
                  .of(context)
                  .size
                  .width,
              height: appBar.preferredSize.height * 1,
              child: Text(
                'Retrieving Product Details....'
              ),
            ),
          ]));
  }

          // Scaffold(
          //   body:
          //   Column(children: [
          //     SizedBox(
          //       width: MediaQuery.of(context).size.width,
          //       height: appBar.preferredSize.height * 1,
          //       child: FittedBox(
          //         fit: BoxFit.contain,
          //         child: Text(
          //           stockPositionSearchTextResultCount.toStringAsFixed(0)
          //               // +
          //               // ' / ' +
          //               // stockPositionSearchTextResultQty.toStringAsFixed(2) +
          //               // ' @ ' +
          //               // '\u20B9${stockPositionSearchTextResultValue.toStringAsFixed(2)}/-'
          //           ,
          //           style: const TextStyle(
          //             fontFamily: 'Montserrat',
          //             color: Colors.red,
          //             fontWeight: FontWeight.bold,
          //             fontSize: 48.0,
          //             backgroundColor: Colors.white,
          //           ),
          //         ),
          //       ),
          //     ),
          //     SizedBox(
          //         width: MediaQuery.of(context).size.width,
          //         height: appBar.preferredSize.height,
          //         child: RawKeyboardListener(
          //             onKey: (key) {
          //               // print(key);
          //               // print(key.data);
          //               // print(key.runtimeType.toString());
          //               // print(key.logicalKey.keyId);
          //               // print(key.logicalKey.keyLabel);
          //               // if(key.runtimeType.toString() == 'RawKeyDownEvent'){
          //               //   if(key.logicalKey.keyLabel == 'Arrow Down')
          //               //   {
          //               //     print('Arrow Down Pressed');
          //               //   }
          //               //   if(key.logicalKey.keyLabel == 'Arrow Up')
          //               //   {
          //               //     print('Arrow Up Pressed');
          //               //   }
          //               // }
          //               //
          //             },
          //             focusNode: stockPositionSearchTextFormFieldFocusNode,
          //             child: TextFormField(
          //                 focusNode: stockPositionSearchTextInputFocusNode,
          //                 controller: stockPositionSearchTextEditingController,
          //                 textCapitalization: TextCapitalization.characters,
          //                 keyboardType: TextInputType.text,
          //                 style: TextStyle(
          //                   fontFamily: 'Montserrat',
          //                   fontWeight: FontWeight.bold,
          //                   fontSize: 24.0,
          //                   color: Colors.black,
          //                 ),
          //                 autofocus: true,
          //                 textAlign: TextAlign.center,
          //                 cursorColor: Colors.black,
          //                 cursorWidth: 8.0,
          //                 decoration: InputDecoration(
          //                     hintStyle: TextStyle(
          //                         fontFamily: 'Montserrat',
          //                         fontSize: 30.0,
          //                         fontWeight: FontWeight.bold)),
          //                 onChanged: (value) {
          //                   print(value);
          //
          //                   filteredStockPositionList = [];
          //                   if (value != null && value.toString().length > 3) {                              // print(value);
          //                     // print(stockPositionList.length);
          //                     // print(filteredStockPositionList.length);
          //                     stockPositionSearchTextInput = value.toString();
          //                     print('stockOutwardSearchTextInput:' + stockPositionSearchTextInput);
          //
          //                     stockPositionSearchTextResultCount = 0;
          //                     stockPositionSearchTextResultQty = 0;
          //                     stockPositionSearchTextResultValue = 0;
          //                     stockPositionList.forEach((element) {
          //                       // print(element['productName']);
          //                       if (element['productName'] != null &&
          //                           element['productName']
          //                               .toString()
          //                               .toLowerCase()
          //                               .contains(stockPositionSearchTextInput
          //                               .toLowerCase())) {
          //                         print('Product Found');
          //                         print(element);
          //                         filteredStockPositionList.add(element);
          //                         // stockPositionSearchTextResultCount = stockPositionSearchTextResultCount + 1;
          //                         // stockPositionSearchTextResultQty = stockPositionSearchTextResultQty + element['productBilledQty'];
          //                         // stockPositionSearchTextResultValue = stockPositionSearchTextResultValue + (element['productPrice'] * element['productBilledQty']);
          //                       }
          //                     });
          //
          //                     stockPositionSearchTextResultCount = filteredStockPositionList.length;
          //
          //                     // print(textBasedSearchResultList);
          //
          //                     // productBarCodeInput = value.toString();
          //                     // print('BarCode Input:' + productBarCodeInput);
          //                     // productBarCodeTextEditingController.text = '';
          //                     // getProductDetails();
          //                     print(filteredStockPositionList.length);
          //                     setState(() {});
          //                   } else {
          //                     print(
          //                         'Entered Text / Info is insufficient for search. Please enter more info.');
          //                     filteredStockPositionList = stockPositionList;
          //                     stockPositionSearchTextResultCount = filteredStockPositionList.length;
          //                     setState(() {});
          //                   }
          //                 }))),
          //     // if(showingProducts)
          //     SizedBox(
          //       height: appBar.preferredSize.height * 11,
          //       child: RawKeyboardListener(
          //         focusNode: stockPositionListFocusNode,
          //         onKey: _onEventKey,
          //         child: ScrollablePositionedList.builder(
          //             itemScrollController:
          //             stockOutwardListItemScrollController,
          //             itemPositionsListener:
          //             stockOutwardListItemPositionsListener,
          //             scrollOffsetController:
          //             stockOutwardListItemScrollOffsetController,
          //             reverse: false,
          //             initialScrollIndex: 0,
          //             scrollDirection: Axis.vertical,
          //             itemCount: filteredStockPositionList.length,
          //             itemBuilder: (BuildContext context, int index) {
          //               return InkWell(
          //                   focusColor: Colors.blue,
          //                   hoverColor: Colors.blue,
          //                   onTap: () {
          //                     // print('clicked item $index');
          //                     // highlightedStockOutwardListViewItemIndex = index;
          //                     // setState(() {});
          //                   },
          //                   child: Container(
          //                     margin: const EdgeInsets.all(2.0),
          //                     decoration: BoxDecoration(
          //                       // color: (highlightedListViewItemIndex == index)
          //                       //     ? listViewItemHighlightedColor
          //                       //     : Colors.grey,
          //                         color: (stockPositionListFocusNode.hasFocus &&
          //                             highlightedStockPositionListViewItemIndex ==
          //                                 index)
          //                             ? Colors.blue
          //                             : Colors.white,
          //                         borderRadius: const BorderRadius.all(
          //                             Radius.circular(5.0)),
          //                         border: Border.all(color: Colors.blueGrey)),
          //                     child: Column(
          //                       children: [
          //                         SizedBox(
          //                           height: 120,
          //                           child: Row(
          //                             children: <Widget>[
          //                               Expanded(
          //                                 flex: 4,
          //                                 child: Padding(
          //                                   padding: const EdgeInsets.all(8.0),
          //                                   child: Container(
          //                                     //margin: new EdgeInsets.only(left: 46.0),
          //                                     decoration: BoxDecoration(
          //                                       shape: BoxShape.rectangle,
          //                                       borderRadius:
          //                                       BorderRadius.circular(8.0),
          //                                       image: DecorationImage(
          //                                         image: NetworkImage(
          //                                             filteredStockPositionList[index]
          //                                             ['productImageURL']),
          //                                         fit: BoxFit.contain,
          //                                       ),
          //                                     ),
          //                                   ),
          //                                 ),
          //                               ),
          //                               Expanded(
          //                                 flex: 8,
          //                                 child: Column(children: <Widget>[
          //                                   Expanded(
          //                                     flex: 2,
          //                                     child: Center(
          //                                       child: Text(
          //                                         filteredStockPositionList[index]
          //                                         ['productName']
          //                                             .toUpperCase(),
          //                                         maxLines: 3,
          //                                         style: const TextStyle(
          //                                             color: Colors.black,
          //                                             fontSize: 16.0,
          //                                             fontWeight:
          //                                             FontWeight.bold,
          //                                             fontFamily: "Montserrat"),
          //                                       ),
          //                                     ),
          //                                   ),
          //                                   Expanded(
          //                                     flex: 2,
          //                                     child: SizedBox(
          //                                       height: 60,
          //                                       child: Row(
          //                                         children: [
          //                                           Expanded(
          //                                             flex: 2,
          //                                             child: Padding(
          //                                               padding:
          //                                               const EdgeInsets
          //                                                   .all(2.0),
          //                                               child: Container(
          //                                                 decoration: BoxDecoration(
          //                                                     shape: BoxShape
          //                                                         .rectangle,
          //                                                     borderRadius:
          //                                                     BorderRadius
          //                                                         .circular(
          //                                                         4.0),
          //                                                     border: Border.all(
          //                                                         color: Colors
          //                                                             .black),
          //                                                     color:
          //                                                     Colors.grey),
          //                                                 child: Center(
          //                                                   child: FittedBox(
          //                                                     fit: BoxFit
          //                                                         .contain,
          //                                                     child: Text(
          //                                                       "\u20B9${filteredStockPositionList[index]['productPrice'].toStringAsFixed(2)}/-",
          //                                                       style:
          //                                                       const TextStyle(
          //                                                         fontFamily:
          //                                                         'Montserrat',
          //                                                         color: Colors
          //                                                             .black,
          //                                                         fontWeight:
          //                                                         FontWeight
          //                                                             .bold,
          //                                                         fontSize:
          //                                                         36.0,
          //                                                       ),
          //                                                     ),
          //                                                   ),
          //                                                 ),
          //                                               ),
          //                                             ),
          //                                           ),
          //                                         ],
          //                                       ),
          //                                     ),
          //                                   ),
          //                                   Expanded(
          //                                     flex: 2,
          //                                     child: SizedBox(
          //                                       height: 60,
          //                                       child: Row(
          //                                         children: [
          //                                           if(filteredStockPositionList[index]['stockInwardTillDate'] != null)
          //                                           Expanded(
          //                                             flex: 2,
          //                                             child: Padding(
          //                                               padding:
          //                                               const EdgeInsets
          //                                                   .all(2.0),
          //                                               child: Container(
          //                                                 decoration: BoxDecoration(
          //                                                     shape: BoxShape
          //                                                         .rectangle,
          //                                                     borderRadius:
          //                                                     BorderRadius
          //                                                         .circular(
          //                                                         4.0),
          //                                                     border: Border.all(
          //                                                         color: Colors
          //                                                             .black),
          //                                                     color:
          //                                                     Colors.grey),
          //                                                 child:
          //                                                 Center(
          //                                                   child: FittedBox(
          //                                                     fit: BoxFit
          //                                                         .contain,
          //                                                     child: Text(
          //                                                       "${filteredStockPositionList[index]['stockInwardTillDate']}",
          //                                                       style:
          //                                                       const TextStyle(
          //                                                         fontFamily:
          //                                                         'Montserrat',
          //                                                         color: Colors
          //                                                             .black,
          //                                                         fontWeight:
          //                                                         FontWeight
          //                                                             .bold,
          //                                                         fontSize:
          //                                                         36.0,
          //                                                       ),
          //                                                     ),
          //                                                   ),
          //                                                 ),
          //                                               ),
          //                                             ),
          //                                           ),
          //                                           if(filteredStockPositionList[index]['stockInwardTillDate'] == null)
          //                                             Expanded(
          //                                               flex: 2,
          //                                               child: SizedBox(
          //                                                 height: 60,
          //                                                 child: Row(
          //                                                   children: [
          //                                                     Expanded(
          //                                                       flex: 2,
          //                                                       child: Padding(
          //                                                         padding:
          //                                                         const EdgeInsets
          //                                                             .all(2.0),
          //                                                         child: Container(
          //                                                           decoration: BoxDecoration(
          //                                                               shape: BoxShape
          //                                                                   .rectangle,
          //                                                               borderRadius:
          //                                                               BorderRadius
          //                                                                   .circular(
          //                                                                   4.0),
          //                                                               border: Border.all(
          //                                                                   color: Colors
          //                                                                       .black),
          //                                                               color:
          //                                                               Colors.grey),
          //                                                           child: Center(
          //                                                             child: FittedBox(
          //                                                               fit: BoxFit
          //                                                                   .contain,
          //                                                               child: Text(
          //                                                                 "0.00",
          //                                                                 style:
          //                                                                 const TextStyle(
          //                                                                   fontFamily:
          //                                                                   'Montserrat',
          //                                                                   color: Colors
          //                                                                       .black,
          //                                                                   fontWeight:
          //                                                                   FontWeight
          //                                                                       .bold,
          //                                                                   fontSize:
          //                                                                   36.0,
          //                                                                 ),
          //                                                               ),
          //                                                             ),
          //                                                           ),
          //                                                         ),
          //                                                       ),
          //                                                     ),
          //                                                   ],
          //                                                 ),
          //                                               ),
          //                                             ),
          //                                           if(filteredStockPositionList[index]['stockOutwardTillDate'] != null)
          //                                             Expanded(
          //                                               flex: 2,
          //                                               child: SizedBox(
          //                                                 height: 60,
          //                                                 child: Row(
          //                                                   children: [
          //                                                     Expanded(
          //                                                       flex: 2,
          //                                                       child: Padding(
          //                                                         padding:
          //                                                         const EdgeInsets
          //                                                             .all(2.0),
          //                                                         child: Container(
          //                                                           decoration: BoxDecoration(
          //                                                               shape: BoxShape
          //                                                                   .rectangle,
          //                                                               borderRadius:
          //                                                               BorderRadius
          //                                                                   .circular(
          //                                                                   4.0),
          //                                                               border: Border.all(
          //                                                                   color: Colors
          //                                                                       .black),
          //                                                               color:
          //                                                               Colors.grey),
          //                                                           child: Center(
          //                                                             child: FittedBox(
          //                                                               fit: BoxFit
          //                                                                   .contain,
          //                                                               child: Text(
          //                                                                 "${filteredStockPositionList[index]['stockOutwardTillDate']}",
          //                                                                 style:
          //                                                                 const TextStyle(
          //                                                                   fontFamily:
          //                                                                   'Montserrat',
          //                                                                   color: Colors
          //                                                                       .black,
          //                                                                   fontWeight:
          //                                                                   FontWeight
          //                                                                       .bold,
          //                                                                   fontSize:
          //                                                                   36.0,
          //                                                                 ),
          //                                                               ),
          //                                                             ),
          //                                                           ),
          //                                                         ),
          //                                                       ),
          //                                                     ),
          //                                                     // Expanded(
          //                                                     //   flex: 2,
          //                                                     //   child: Padding(
          //                                                     //     padding:
          //                                                     //     const EdgeInsets
          //                                                     //         .all(2.0),
          //                                                     //     child: Container(
          //                                                     //       decoration: BoxDecoration(
          //                                                     //           shape: BoxShape
          //                                                     //               .rectangle,
          //                                                     //           borderRadius:
          //                                                     //           BorderRadius
          //                                                     //               .circular(
          //                                                     //               4.0),
          //                                                     //           border: Border.all(
          //                                                     //               color: Colors
          //                                                     //                   .black),
          //                                                     //           color:
          //                                                     //           Colors.grey),
          //                                                     //       child: Center(
          //                                                     //         child: FittedBox(
          //                                                     //           fit: BoxFit
          //                                                     //               .contain,
          //                                                     //           child: Text(
          //                                                     //             "${filteredStockPositionList[index]['stockInwardTillDate']}",
          //                                                     //             style:
          //                                                     //             const TextStyle(
          //                                                     //               fontFamily:
          //                                                     //               'Montserrat',
          //                                                     //               color: Colors
          //                                                     //                   .black,
          //                                                     //               fontWeight:
          //                                                     //               FontWeight
          //                                                     //                   .bold,
          //                                                     //               fontSize:
          //                                                     //               36.0,
          //                                                     //             ),
          //                                                     //           ),
          //                                                     //         ),
          //                                                     //       ),
          //                                                     //     ),
          //                                                     //   ),
          //                                                     // ),
          //                                                   ],
          //                                                 ),
          //                                               ),
          //                                             ),
          //                                           if(filteredStockPositionList[index]['stockOutwardTillDate'] == null)
          //                                             Expanded(
          //                                               flex: 2,
          //                                               child: SizedBox(
          //                                                 height: 60,
          //                                                 child: Row(
          //                                                   children: [
          //                                                     Expanded(
          //                                                       flex: 2,
          //                                                       child: Padding(
          //                                                         padding:
          //                                                         const EdgeInsets
          //                                                             .all(2.0),
          //                                                         child: Container(
          //                                                           decoration: BoxDecoration(
          //                                                               shape: BoxShape
          //                                                                   .rectangle,
          //                                                               borderRadius:
          //                                                               BorderRadius
          //                                                                   .circular(
          //                                                                   4.0),
          //                                                               border: Border.all(
          //                                                                   color: Colors
          //                                                                       .black),
          //                                                               color:
          //                                                               Colors.grey),
          //                                                           child: Center(
          //                                                             child: FittedBox(
          //                                                               fit: BoxFit
          //                                                                   .contain,
          //                                                               child: Text(
          //                                                                 "${filteredStockPositionList[index]['stockOutwardTillDate']}",
          //                                                                 style:
          //                                                                 const TextStyle(
          //                                                                   fontFamily:
          //                                                                   'Montserrat',
          //                                                                   color: Colors
          //                                                                       .black,
          //                                                                   fontWeight:
          //                                                                   FontWeight
          //                                                                       .bold,
          //                                                                   fontSize:
          //                                                                   36.0,
          //                                                                 ),
          //                                                               ),
          //                                                             ),
          //                                                           ),
          //                                                         ),
          //                                                       ),
          //                                                     ),
          //                                                     Expanded(
          //                                                       flex: 2,
          //                                                       child: Padding(
          //                                                         padding:
          //                                                         const EdgeInsets
          //                                                             .all(2.0),
          //                                                         child: Container(
          //                                                           decoration: BoxDecoration(
          //                                                               shape: BoxShape
          //                                                                   .rectangle,
          //                                                               borderRadius:
          //                                                               BorderRadius
          //                                                                   .circular(
          //                                                                   4.0),
          //                                                               border: Border.all(
          //                                                                   color: Colors
          //                                                                       .black),
          //                                                               color:
          //                                                               Colors.grey),
          //                                                           child: Center(
          //                                                             child: FittedBox(
          //                                                               fit: BoxFit
          //                                                                   .contain,
          //                                                               child: Text(
          //                                                                 "0.00",
          //                                                                 style:
          //                                                                 const TextStyle(
          //                                                                   fontFamily:
          //                                                                   'Montserrat',
          //                                                                   color: Colors
          //                                                                       .black,
          //                                                                   fontWeight:
          //                                                                   FontWeight
          //                                                                       .bold,
          //                                                                   fontSize:
          //                                                                   36.0,
          //                                                                 ),
          //                                                               ),
          //                                                             ),
          //                                                           ),
          //                                                         ),
          //                                                       ),
          //                                                     ),
          //                                                   ],
          //                                                 ),
          //                                               ),
          //                                             ),
          //                                         ],
          //                                       ),
          //                                     ),
          //                                   ),
          //                                 ]),
          //                               ),
          //                             ],
          //                           ),
          //                         ),
          //                         // SizedBox(
          //                         //   height:60,
          //                         //   child: Row(
          //                         //     children: [
          //                         //       Expanded(
          //                         //         flex:2,
          //                         //       child: Padding(
          //                         //         padding: const EdgeInsets.all(2.0),
          //                         //         child: Container(
          //                         //           decoration: BoxDecoration(
          //                         //             shape: BoxShape.rectangle,
          //                         //             borderRadius:
          //                         //             BorderRadius.circular(4.0),
          //                         //             border: Border.all(color: Colors.black),
          //                         //               color:Colors.grey
          //                         //           ),
          //                         //         child:Center(
          //                         //         child:
          //                         //         FittedBox(
          //                         //           fit: BoxFit.contain,
          //                         //           child: Text("\u20B9${cartProducts[cartProducts.length -  index - 1].productPrice}/-",
          //                         //             style: const TextStyle(
          //                         //               fontFamily: 'Montserrat',
          //                         //               color: Colors.white,
          //                         //               fontWeight: FontWeight.bold,
          //                         //               fontSize: 36.0,
          //                         //             ),
          //                         //           ),
          //                         //         ),
          //                         //
          //                         //         ),
          //                         //         ),
          //                         //       ),
          //                         //       ),
          //                         //       Expanded(
          //                         //         flex:4,
          //                         //         child:  Padding(
          //                         //           padding: const EdgeInsets.all(2.0),
          //                         //           child: Container(
          //                         //             //margin: new EdgeInsets.only(left: 46.0),
          //                         //             decoration: BoxDecoration(
          //                         //               shape: BoxShape.rectangle,
          //                         //               borderRadius:
          //                         //               BorderRadius.circular(4.0),
          //                         //               border: Border.all(color: Colors.black),
          //                         //               color:Colors.grey
          //                         //             ),
          //                         //             child: Center(
          //                         //               child:
          //                         //               FittedBox(
          //                         //                 fit: BoxFit.contain,
          //                         //                 child: Text('${cartProducts[cartProducts
          //                         //                     .length -
          //                         //                     index - 1]
          //                         //                     .qtyInCart}',
          //                         //                   style: const TextStyle(
          //                         //                     fontFamily: 'Montserrat',
          //                         //                     color: Colors.white,
          //                         //                     fontWeight: FontWeight.bold,
          //                         //                     fontSize: 36.0,
          //                         //                   ),
          //                         //                 ),
          //                         //               ),
          //                         //             ),
          //                         //           ),
          //                         //         ),
          //                         //       ),
          //                         //       Expanded(
          //                         //         flex:6,
          //                         //         child:
          //                         //         Padding(
          //                         //           padding: const EdgeInsets.all(2.0),
          //                         //           child: Container(
          //                         //           //margin: new EdgeInsets.only(left: 46.0),
          //                         //           decoration: BoxDecoration(
          //                         //             shape: BoxShape.rectangle,
          //                         //             borderRadius:
          //                         //             BorderRadius.circular(8.0),
          //                         //             border: Border.all(color: Colors.black),
          //                         //             color:Colors.grey
          //                         //           ),
          //                         //           child:Center(
          //                         //             child:
          //                         //
          //                         //             FittedBox(
          //                         //               fit: BoxFit.contain,
          //                         //               child:
          //                         //                 Text("\u20B9${cartProducts[cartProducts
          //                         //                     .length -
          //                         //                     index - 1]
          //                         //                     .productPrice *
          //                         //                     cartProducts[cartProducts
          //                         //                         .length -
          //                         //                         index - 1]
          //                         //                         .qtyInCart}/-",
          //                         //                 style: const TextStyle(
          //                         //                   fontFamily: 'Montserrat',
          //                         //                   color: Colors.white,
          //                         //                   fontWeight: FontWeight.bold,
          //                         //                   fontSize: 36.0,
          //                         //                   // backgroundColor: Colors.white,
          //                         //                 ),
          //                         //               ),
          //                         //             ),
          //                         //
          //                         //             // Text(
          //                         //             //   "\u20B9${cartProducts[cartProducts
          //                         //             //       .length -
          //                         //             //       index - 1]
          //                         //             //       .productPrice *
          //                         //             //       cartProducts[cartProducts
          //                         //             //           .length -
          //                         //             //           index - 1]
          //                         //             //           .qtyInCart}/-",
          //                         //             //   style: const TextStyle(
          //                         //             //       color: Colors
          //                         //             //           .black,
          //                         //             //       fontSize: 24.0,
          //                         //             //       fontWeight: FontWeight
          //                         //             //           .bold,
          //                         //             //       fontFamily: "Montserrat"),),
          //                         //           ),
          //                         //           ),
          //                         //         )
          //                         //       ),
          //                         //     ],
          //                         //   ),
          //                         // ),
          //                       ],
          //                     ),
          //                   ));
          //             }),
          //       ),
          //     )
          //     // else
          //     //     SizedBox(
          //     //           height: appBar.preferredSize.height * 11,
          //     //           child: RawKeyboardListener(
          //     //             focusNode: stockOutwardInvoiceListFocusNode,
          //     //             onKey: _onEventKey,
          //     //             child: Listener(
          //     //                 onPointerSignal: (pointerSignal){
          //     //                   if(pointerSignal is PointerScrollEvent){
          //     //                     // do something when scrolled
          //     //                     print('Scrolled');
          //     //                   }
          //     //                 },
          //     //               child: ScrollablePositionedList.builder(
          //     //                   itemScrollController:
          //     //                       stockOutwardInvoiceListItemScrollController,
          //     //                   itemPositionsListener:
          //     //                       stockOutwardInvoiceListItemPositionsListener,
          //     //                   scrollOffsetController:
          //     //                       stockOutwardInvoiceListItemScrollOffsetController,
          //     //                   reverse: false,
          //     //                   initialScrollIndex: 0,
          //     //                   scrollDirection: Axis.vertical,
          //     //                   itemCount: stockOutwardInvoiceList.length,
          //     //                   itemBuilder: (BuildContext context, int index) {
          //     //                     return InkWell(
          //     //                         focusColor: Colors.blue,
          //     //                         hoverColor: Colors.blue,
          //     //                         onDoubleTap: (){
          //     //                           print('StockOutwardInvoiceList:Double Tap on Index:' + index.toString());
          //     //                           print(stockOutwardInvoiceList[index]['billedProducts']);
          //     //                         },
          //     //                         onTap: () {
          //     //                           print('StockOutwardInvoiceList:Clicked item $index');
          //     //                           // highlightedStockOutwardInvoiceListViewItemIndex = index;
          //     //                           // setState(() {
          //     //                           //
          //     //                           // });
          //     //
          //     //                         },
          //     //                         child:
          //     //                         Container(
          //     //                           key: stockOutwardInvoiceListItemKeys[index],
          //     //                           margin: const EdgeInsets.all(2.0),
          //     //                           decoration: BoxDecoration(
          //     //                               // color: (highlightedListViewItemIndex == index)
          //     //                               //     ? listViewItemHighlightedColor
          //     //                               //     : Colors.grey,
          //     //                               color: (stockOutwardInvoiceListFocusNode.hasFocus &&
          //     //                                   highlightedStockOutwardInvoiceListViewItemIndex ==
          //     //                                           index)
          //     //                                   ? Colors.blue
          //     //                                   : Colors.white,
          //     //                               borderRadius: const BorderRadius.all(
          //     //                                   Radius.circular(5.0)),
          //     //                               border: Border.all(color: Colors.blueGrey)),
          //     //                           child: Column(
          //     //                             children: [
          //     //                               SizedBox(
          //     //                                 height: 60,
          //     //                                 child: Row(
          //     //                                   children: <Widget>[
          //     //                                     Expanded(
          //     //                                       flex: 8,
          //     //                                       child: Column(children: <Widget>[
          //     //                                         // Expanded(
          //     //                                         //   flex: 2,
          //     //                                         //   child: Center(
          //     //                                         //     child: Text(
          //     //                                         //       stockOutwardInvoiceList[index]
          //     //                                         //               ['invoiceId']
          //     //                                         //           .toUpperCase(),
          //     //                                         //       maxLines: 3,
          //     //                                         //       style: const TextStyle(
          //     //                                         //           color: Colors.black,
          //     //                                         //           fontSize: 16.0,
          //     //                                         //           fontWeight:
          //     //                                         //               FontWeight.bold,
          //     //                                         //           fontFamily: "Montserrat"),
          //     //                                         //     ),
          //     //                                         //   ),
          //     //                                         // ),
          //     //                                         Expanded(
          //     //                                           flex: 2,
          //     //                                           child: SizedBox(
          //     //                                             height: 60,
          //     //                                             child: Row(
          //     //                                               children: [
          //     //                                                 Expanded(
          //     //                                                   flex: 2,
          //     //                                                   child: Padding(
          //     //                                                     padding:
          //     //                                                     const EdgeInsets
          //     //                                                         .all(2.0),
          //     //                                                     child: Container(
          //     //                                                       decoration: BoxDecoration(
          //     //                                                           shape: BoxShape
          //     //                                                               .rectangle,
          //     //                                                           borderRadius:
          //     //                                                           BorderRadius
          //     //                                                               .circular(
          //     //                                                               4.0),
          //     //                                                           border: Border.all(
          //     //                                                               color: Colors
          //     //                                                                   .black),
          //     //                                                           color:
          //     //                                                           (stockOutwardInvoiceListFocusNode.hasFocus &&
          //     //                                                               highlightedStockOutwardInvoiceListViewItemIndex ==
          //     //                                                                   index)
          //     //                                                               ? Colors.green
          //     //                                                               : Colors.grey),
          //     //                                                       child: Center(
          //     //                                                         child: FittedBox(
          //     //                                                           fit: BoxFit
          //     //                                                               .contain,
          //     //                                                           child: Text(
          //     //                                                             "${stockOutwardInvoiceList[index]['invoiceTime']}",
          //     //                                                             style:
          //     //                                                             const TextStyle(
          //     //                                                               fontFamily:
          //     //                                                               'Montserrat',
          //     //                                                               color: Colors
          //     //                                                                   .black,
          //     //                                                               fontWeight:
          //     //                                                               FontWeight
          //     //                                                                   .bold,
          //     //                                                               fontSize:
          //     //                                                               36.0,
          //     //                                                             ),
          //     //                                                           ),
          //     //                                                         ),
          //     //                                                       ),
          //     //                                                     ),
          //     //                                                   ),
          //     //                                                 ),
          //     //                                                 Expanded(
          //     //                                                   flex: 2,
          //     //                                                   child: Padding(
          //     //                                                     padding:
          //     //                                                     const EdgeInsets
          //     //                                                         .all(2.0),
          //     //                                                     child: Container(
          //     //                                                       decoration: BoxDecoration(
          //     //                                                           shape: BoxShape
          //     //                                                               .rectangle,
          //     //                                                           borderRadius:
          //     //                                                           BorderRadius
          //     //                                                               .circular(
          //     //                                                               4.0),
          //     //                                                           border: Border.all(
          //     //                                                               color: Colors
          //     //                                                                   .black),
          //     //                                                           color:
          //     //                                                           (stockOutwardInvoiceListFocusNode.hasFocus &&
          //     //                                                               highlightedStockOutwardInvoiceListViewItemIndex ==
          //     //                                                                   index)
          //     //                                                               ? Colors.green
          //     //                                                               : Colors.grey),
          //     //                                                       child: Center(
          //     //                                                         child: FittedBox(
          //     //                                                           fit: BoxFit
          //     //                                                               .contain,
          //     //                                                           child: Text(
          //     //                                                             "${stockOutwardInvoiceList[index]['stockOutwardValue'].toStringAsFixed(2)}",
          //     //                                                             style:
          //     //                                                             const TextStyle(
          //     //                                                               fontFamily:
          //     //                                                               'Montserrat',
          //     //                                                               color: Colors
          //     //                                                                   .black,
          //     //                                                               fontWeight:
          //     //                                                               FontWeight
          //     //                                                                   .bold,
          //     //                                                               fontSize:
          //     //                                                               36.0,
          //     //                                                             ),
          //     //                                                           ),
          //     //                                                         ),
          //     //                                                       ),
          //     //                                                     ),
          //     //                                                   ),
          //     //                                                 ),
          //     //                                                 Expanded(
          //     //                                                   flex: 2,
          //     //                                                   child: Padding(
          //     //                                                     padding:
          //     //                                                     const EdgeInsets
          //     //                                                         .all(2.0),
          //     //                                                     child: Container(
          //     //                                                       decoration: BoxDecoration(
          //     //                                                           shape: BoxShape
          //     //                                                               .rectangle,
          //     //                                                           borderRadius:
          //     //                                                           BorderRadius
          //     //                                                               .circular(
          //     //                                                               4.0),
          //     //                                                           border: Border.all(
          //     //                                                               color: Colors.black),
          //     //                                                           color:
          //     //                                                           (stockOutwardInvoiceListFocusNode.hasFocus &&
          //     //                                                               highlightedStockOutwardInvoiceListViewItemIndex ==
          //     //                                                                   index)
          //     //                                                               ? Colors.green
          //     //                                                               : Colors.grey),
          //     //                                                       child: Center(
          //     //                                                         child: FittedBox(
          //     //                                                           fit: BoxFit
          //     //                                                               .contain,
          //     //                                                           child: Text(
          //     //                                                             "${stockOutwardInvoiceList[index]['productCount']}",
          //     //                                                             style:
          //     //                                                             const TextStyle(
          //     //                                                               fontFamily:
          //     //                                                               'Montserrat',
          //     //                                                               color: Colors
          //     //                                                                   .black,
          //     //                                                               fontWeight:
          //     //                                                               FontWeight
          //     //                                                                   .bold,
          //     //                                                               fontSize:
          //     //                                                               36.0,
          //     //                                                             ),
          //     //                                                           ),
          //     //                                                         ),
          //     //                                                       ),
          //     //                                                     ),
          //     //                                                   ),
          //     //                                                 ),
          //     //                                                 Expanded(
          //     //                                                   flex: 2,
          //     //                                                   child: Padding(
          //     //                                                     padding:
          //     //                                                     const EdgeInsets
          //     //                                                         .all(2.0),
          //     //                                                     child: Container(
          //     //                                                       decoration: BoxDecoration(
          //     //                                                           shape: BoxShape
          //     //                                                               .rectangle,
          //     //                                                           borderRadius:
          //     //                                                           BorderRadius
          //     //                                                               .circular(
          //     //                                                               4.0),
          //     //                                                           border: Border.all(
          //     //                                                               color: Colors
          //     //                                                                   .black),
          //     //                                                           color:
          //     //                                                           (stockOutwardInvoiceListFocusNode.hasFocus &&
          //     //                                                               highlightedStockOutwardInvoiceListViewItemIndex ==
          //     //                                                                   index)
          //     //                                                               ? Colors.green
          //     //                                                               : Colors.grey),
          //     //                                                       child: Center(
          //     //                                                         child: FittedBox(
          //     //                                                           fit: BoxFit
          //     //                                                               .contain,
          //     //                                                           child: Text(
          //     //                                                             "${stockOutwardInvoiceList[index]['productBilledQty'].toStringAsFixed(2)}",
          //     //                                                             style:
          //     //                                                             const TextStyle(
          //     //                                                               fontFamily:
          //     //                                                               'Montserrat',
          //     //                                                               color: Colors
          //     //                                                                   .black,
          //     //                                                               fontWeight:
          //     //                                                               FontWeight
          //     //                                                                   .bold,
          //     //                                                               fontSize:
          //     //                                                               36.0,
          //     //                                                             ),
          //     //                                                           ),
          //     //                                                         ),
          //     //                                                       ),
          //     //                                                     ),
          //     //                                                   ),
          //     //                                                 ),
          //     //                                                 Expanded(
          //     //                                                   flex: 2,
          //     //                                                   child: Padding(
          //     //                                                     padding:
          //     //                                                     const EdgeInsets
          //     //                                                         .all(2.0),
          //     //                                                     child: Container(
          //     //                                                       decoration: BoxDecoration(
          //     //                                                           shape: BoxShape
          //     //                                                               .rectangle,
          //     //                                                           borderRadius:
          //     //                                                           BorderRadius
          //     //                                                               .circular(
          //     //                                                               4.0),
          //     //                                                           border: Border.all(
          //     //                                                               color: Colors
          //     //                                                                   .black),
          //     //                                                           color:
          //     //                                                           (stockOutwardInvoiceListFocusNode.hasFocus &&
          //     //                                                               highlightedStockOutwardInvoiceListViewItemIndex ==
          //     //                                                                   index)
          //     //                                                               ? Colors.green
          //     //                                                               : Colors.grey),
          //     //                                                       child: Center(
          //     //                                                         child: FittedBox(
          //     //                                                           fit: BoxFit
          //     //                                                               .contain,
          //     //                                                           child: Text(
          //     //                                                             "${stockOutwardInvoiceList[index]['paymentMode']}",
          //     //                                                             style:
          //     //                                                             const TextStyle(
          //     //                                                               fontFamily:
          //     //                                                               'Montserrat',
          //     //                                                               color: Colors
          //     //                                                                   .black,
          //     //                                                               fontWeight:
          //     //                                                               FontWeight
          //     //                                                                   .bold,
          //     //                                                               fontSize:
          //     //                                                               36.0,
          //     //                                                             ),
          //     //                                                           ),
          //     //                                                         ),
          //     //                                                       ),
          //     //                                                     ),
          //     //                                                   ),
          //     //                                                 ),
          //     //                                               ],
          //     //                                             ),
          //     //                                           ),
          //     //                                         ),
          //     //                                       ]),
          //     //                                     ),
          //     //                                   ],
          //     //                                 ),
          //     //                               ),
          //     //                               // SizedBox(
          //     //                               //   height:60,
          //     //                               //   child: Row(
          //     //                               //     children: [
          //     //                               //       Expanded(
          //     //                               //         flex:2,
          //     //                               //       child: Padding(
          //     //                               //         padding: const EdgeInsets.all(2.0),
          //     //                               //         child: Container(
          //     //                               //           decoration: BoxDecoration(
          //     //                               //             shape: BoxShape.rectangle,
          //     //                               //             borderRadius:
          //     //                               //             BorderRadius.circular(4.0),
          //     //                               //             border: Border.all(color: Colors.black),
          //     //                               //               color:Colors.grey
          //     //                               //           ),
          //     //                               //         child:Center(
          //     //                               //         child:
          //     //                               //         FittedBox(
          //     //                               //           fit: BoxFit.contain,
          //     //                               //           child: Text("\u20B9${cartProducts[cartProducts.length -  index - 1].productPrice}/-",
          //     //                               //             style: const TextStyle(
          //     //                               //               fontFamily: 'Montserrat',
          //     //                               //               color: Colors.white,
          //     //                               //               fontWeight: FontWeight.bold,
          //     //                               //               fontSize: 36.0,
          //     //                               //             ),
          //     //                               //           ),
          //     //                               //         ),
          //     //                               //
          //     //                               //         ),
          //     //                               //         ),
          //     //                               //       ),
          //     //                               //       ),
          //     //                               //       Expanded(
          //     //                               //         flex:4,
          //     //                               //         child:  Padding(
          //     //                               //           padding: const EdgeInsets.all(2.0),
          //     //                               //           child: Container(
          //     //                               //             //margin: new EdgeInsets.only(left: 46.0),
          //     //                               //             decoration: BoxDecoration(
          //     //                               //               shape: BoxShape.rectangle,
          //     //                               //               borderRadius:
          //     //                               //               BorderRadius.circular(4.0),
          //     //                               //               border: Border.all(color: Colors.black),
          //     //                               //               color:Colors.grey
          //     //                               //             ),
          //     //                               //             child: Center(
          //     //                               //               child:
          //     //                               //               FittedBox(
          //     //                               //                 fit: BoxFit.contain,
          //     //                               //                 child: Text('${cartProducts[cartProducts
          //     //                               //                     .length -
          //     //                               //                     index - 1]
          //     //                               //                     .qtyInCart}',
          //     //                               //                   style: const TextStyle(
          //     //                               //                     fontFamily: 'Montserrat',
          //     //                               //                     color: Colors.white,
          //     //                               //                     fontWeight: FontWeight.bold,
          //     //                               //                     fontSize: 36.0,
          //     //                               //                   ),
          //     //                               //                 ),
          //     //                               //               ),
          //     //                               //             ),
          //     //                               //           ),
          //     //                               //         ),
          //     //                               //       ),
          //     //                               //       Expanded(
          //     //                               //         flex:6,
          //     //                               //         child:
          //     //                               //         Padding(
          //     //                               //           padding: const EdgeInsets.all(2.0),
          //     //                               //           child: Container(
          //     //                               //           //margin: new EdgeInsets.only(left: 46.0),
          //     //                               //           decoration: BoxDecoration(
          //     //                               //             shape: BoxShape.rectangle,
          //     //                               //             borderRadius:
          //     //                               //             BorderRadius.circular(8.0),
          //     //                               //             border: Border.all(color: Colors.black),
          //     //                               //             color:Colors.grey
          //     //                               //           ),
          //     //                               //           child:Center(
          //     //                               //             child:
          //     //                               //
          //     //                               //             FittedBox(
          //     //                               //               fit: BoxFit.contain,
          //     //                               //               child:
          //     //                               //                 Text("\u20B9${cartProducts[cartProducts
          //     //                               //                     .length -
          //     //                               //                     index - 1]
          //     //                               //                     .productPrice *
          //     //                               //                     cartProducts[cartProducts
          //     //                               //                         .length -
          //     //                               //                         index - 1]
          //     //                               //                         .qtyInCart}/-",
          //     //                               //                 style: const TextStyle(
          //     //                               //                   fontFamily: 'Montserrat',
          //     //                               //                   color: Colors.white,
          //     //                               //                   fontWeight: FontWeight.bold,
          //     //                               //                   fontSize: 36.0,
          //     //                               //                   // backgroundColor: Colors.white,
          //     //                               //                 ),
          //     //                               //               ),
          //     //                               //             ),
          //     //                               //
          //     //                               //             // Text(
          //     //                               //             //   "\u20B9${cartProducts[cartProducts
          //     //                               //             //       .length -
          //     //                               //             //       index - 1]
          //     //                               //             //       .productPrice *
          //     //                               //             //       cartProducts[cartProducts
          //     //                               //             //           .length -
          //     //                               //             //           index - 1]
          //     //                               //             //           .qtyInCart}/-",
          //     //                               //             //   style: const TextStyle(
          //     //                               //             //       color: Colors
          //     //                               //             //           .black,
          //     //                               //             //       fontSize: 24.0,
          //     //                               //             //       fontWeight: FontWeight
          //     //                               //             //           .bold,
          //     //                               //             //       fontFamily: "Montserrat"),),
          //     //                               //           ),
          //     //                               //           ),
          //     //                               //         )
          //     //                               //       ),
          //     //                               //     ],
          //     //                               //   ),
          //     //                               // ),
          //     //                             ],
          //     //                           ),
          //     //                         ));
          //     //                   }),
          //     //             ),
          //     //           ),
          //     //         ),
          //   ]),
          // ),
        // ));
  }

  // @override
  // Widget build(BuildContext context) {
  //   AppBar appBar = AppBar(
  //     centerTitle: true,
  //     title: const Text(
  //       'STOCK INWARD',
  //       style: TextStyle(
  //         fontFamily: 'Montserrat',
  //         fontSize: 18.0,
  //         fontWeight: FontWeight.bold,
  //         color: Colors.white,
  //       ),
  //     ),
  //     automaticallyImplyLeading: false,
  //   );
  //
  //   return Scaffold(
  //     appBar: appBar,
  //     body: SingleChildScrollView(
  //       child: Column(children: <Widget>[
  //         SizedBox(
  //           height: appBar.preferredSize.height,
  //           child: Center(
  //             child: TextField(
  //               autofocus: false,
  //               decoration: const InputDecoration(
  //                   hintText: 'Search Here...',
  //                   hintStyle: TextStyle(
  //                       fontFamily: 'Montserrat',
  //                       fontSize: 24.0,
  //                       fontWeight: FontWeight.bold,
  //                       color: Colors.black)),
  //               onChanged: (value) {
  //                 if (kDebugMode) {
  //                   print(value);
  //                 }
  //                 if (value.isNotEmpty) {
  //                   filteredStockPositionList = [];
  //                   for (var x in stockPositionList) {
  //                     if (x['productName']
  //                         .toLowerCase()
  //                         .contains(value.toLowerCase())) {
  //                       filteredStockPositionList.add(x);
  //                     }
  //                   }
  //                 } else {
  //                   filteredStockPositionList = [];
  //                 }
  //                 setState(() {});
  //               },
  //             ),
  //           ),
  //         ),
  //         SizedBox(
  //             height: appBar.preferredSize.height * 11,
  //             child: RawKeyboardListener(
  //               focusNode: scrollablePositionedListFocusNode,
  //               onKey: onEventKey,
  //               child: ScrollablePositionedList.builder(
  //                   itemScrollController: inwardItemsScrollController,
  //                   itemPositionsListener: inwardItemsPositionsListener,
  //                   scrollOffsetController: inwardItemsScrollOffsetController,
  //                   reverse: false,
  //                   initialScrollIndex: 0,
  //                   scrollDirection: Axis.vertical,
  //                   itemCount: filteredStockPositionList.length,
  //                   itemBuilder: (BuildContext context, int index) {
  //                     return InkWell(
  //                       focusColor: Colors.blue,
  //                       hoverColor: Colors.blue,
  //                       onTap: () {
  //                         print('clicked item $index');
  //                         highlightedStockInwardListViewItemIndex = index;
  //                         setState(() {});
  //                       },
  //                       child: Container(
  //                         margin: const EdgeInsets.all(2.0),
  //                         decoration: BoxDecoration(
  //                             color: (highlightedStockInwardListViewItemIndex ==
  //                                         index &&
  //                                     scrollablePositionedListFocusNode
  //                                         .hasFocus)
  //                                 ? Colors.lightGreen
  //                                 : ((highlightedStockInwardListViewItemIndex ==
  //                                         index)
  //                                     ? Colors.blue
  //                                     : Colors.white),
  //                             // color:(_scrollablePositionedListFocusNode.hasFocus && highlightedListViewItemIndex == index) ? Colors.blue:Colors.white,
  //                             borderRadius:
  //                                 const BorderRadius.all(Radius.circular(5.0)),
  //                             border: Border.all(color: Colors.blueGrey)),
  //                         child: Column(
  //                           children: [
  //                             SizedBox(
  //                               height: 120,
  //                               child: Row(children: <Widget>[
  //                                 Expanded(
  //                                   flex: 4,
  //                                   child: Padding(
  //                                     padding: const EdgeInsets.all(8.0),
  //                                     child: Container(
  //                                       //margin: new EdgeInsets.only(left: 46.0),
  //                                       decoration: BoxDecoration(
  //                                         shape: BoxShape.rectangle,
  //                                         borderRadius:
  //                                             BorderRadius.circular(8.0),
  //                                         image: DecorationImage(
  //                                           image: NetworkImage(
  //                                               filteredStockPositionList[
  //                                                   filteredStockPositionList
  //                                                           .length -
  //                                                       index -
  //                                                       1]['productImageURL']),
  //                                           fit: BoxFit.contain,
  //                                         ),
  //                                       ),
  //                                     ),
  //                                   ),
  //                                 ),
  //                                 Expanded(
  //                                   flex: 8,
  //                                   child: Column(children: <Widget>[
  //                                     Expanded(
  //                                       flex: 2,
  //                                       child: Center(
  //                                         child: Text(
  //                                           filteredStockPositionList[
  //                                                   filteredStockPositionList
  //                                                           .length -
  //                                                       index -
  //                                                       1]['productName']
  //                                               .toUpperCase(),
  //                                           maxLines: 3,
  //                                           style: const TextStyle(
  //                                               color: Colors.black,
  //                                               fontSize: 16.0,
  //                                               fontWeight: FontWeight.bold,
  //                                               fontFamily: "Montserrat"),
  //                                         ),
  //                                       ),
  //                                     ),
  //                                     Expanded(
  //                                       flex: 2,
  //                                       child: Row(
  //                                         children: [
  //                                           if(filteredStockPositionList[filteredStockPositionList.length - index -1]['stockOutwardTillDate'] != null)
  //                                           Expanded(
  //                                             flex: 2,
  //                                             child: Text(
  //                                               'OUTWARD:' + filteredStockPositionList[
  //                                                           filteredStockPositionList
  //                                                                   .length -
  //                                                               index -
  //                                                               1]
  //                                                       ['stockOutwardTillDate']
  //                                                   .toUpperCase(),
  //                                               maxLines: 3,
  //                                               style: const TextStyle(
  //                                                   color: Colors.black,
  //                                                   fontSize: 16.0,
  //                                                   fontWeight: FontWeight.bold,
  //                                                   fontFamily: "Montserrat"),
  //                                             ),
  //                                           ),
  //                                           if(filteredStockPositionList[filteredStockPositionList.length - index -1]['stockOutwardTillDate'] == null)
  //                                             Expanded(
  //                                               flex: 2,
  //                                               child: Text(
  //                                                 'OUTWARD:' + 'N/A',
  //                                                 maxLines: 3,
  //                                                 style: const TextStyle(
  //                                                     color: Colors.black,
  //                                                     fontSize: 16.0,
  //                                                     fontWeight: FontWeight.bold,
  //                                                     fontFamily: "Montserrat"),
  //                                               ),
  //                                             ),
  //                                         if(filteredStockPositionList[filteredStockPositionList.length - index -1]['stockInwardTillDate'] != null)
  //                                           Expanded(
  //                                             flex: 2,
  //                                             child: Center(
  //                                               child:
  //                                               Text(
  //                                                 'INWARD:' + filteredStockPositionList[
  //                                                             filteredStockPositionList
  //                                                                     .length -
  //                                                                 index -
  //                                                                 1][
  //                                                         'stockInwardTillDate']
  //                                                     .toUpperCase(),
  //                                                 maxLines: 1,
  //                                                 style: const TextStyle(
  //                                                     color: Colors.black,
  //                                                     fontSize: 16.0,
  //                                                     fontWeight:
  //                                                         FontWeight.bold,
  //                                                     fontFamily: "Montserrat"),
  //                                               ),
  //                                             ),
  //                                           ),
  //                                           if(filteredStockPositionList[filteredStockPositionList.length - index -1]['stockInwardTillDate'] == null)
  //                                             Expanded(
  //                                               flex: 2,
  //                                               child: Center(
  //                                                 child:
  //                                                 Text(
  //                                                   'INWARD:' + 'N/A',
  //                                                   maxLines: 1,
  //                                                   style: const TextStyle(
  //                                                       color: Colors.black,
  //                                                       fontSize: 16.0,
  //                                                       fontWeight:
  //                                                       FontWeight.bold,
  //                                                       fontFamily: "Montserrat"),
  //                                                 ),
  //                                               ),
  //                                             ),
  //                                         ],
  //                                       ),
  //                                     ),
  //                                   ]),
  //                                 ),
  //                               ]),
  //                             ),
  //                           ],
  //                         ),
  //                       ),
  //                     );
  //                   }),
  //             ))
  //       ]),
  //     ),
  //   );
  // }
// }
