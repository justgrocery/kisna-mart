import 'package:barcode_scan2/barcode_scan2.dart';
import 'package:flutter/foundation.dart';

import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:ansimart/main.dart';
// import 'package:ansimart/point-of-sale/show-product-lookup-results.dart';


class BarCodeScanner extends StatefulWidget {
  const BarCodeScanner({Key? key}) : super(key: key);
  @override
  State<BarCodeScanner> createState() => _BarCodeScannerState();
}

class _BarCodeScannerState extends State<BarCodeScanner> {
  ScanResult? scanResult;

  final _flashOnController = TextEditingController(text: 'Flash on');
  final _flashOffController = TextEditingController(text: 'Flash off');
  final _cancelController = TextEditingController(text: 'Cancel');

  var _aspectTolerance = 0.00;
  var _numberOfCameras = 0;
  var _selectedCamera = -1;
  var _useAutoFocus = true;
  var _autoEnableFlash = true;

  static final _possibleFormats = BarcodeFormat.values.toList()
    ..removeWhere((e) => e == BarcodeFormat.unknown);

  List<BarcodeFormat> selectedFormats = [..._possibleFormats];

  @override
  void initState() {
    super.initState();
    scan();

    Future.delayed(Duration.zero, () async {
      _numberOfCameras = await BarcodeScanner.numberOfCameras;
      setState(() {});
    });
  }

  // void getProductDetailsFromCache() {
  //   print('PointOfSale:getProductDetailsFromCache');
  //   print('BarCode To Search:' + productBarCodeInput);
  //
  //   String trimmedBarCode = '';
  //   if(int.tryParse(productBarCodeInput.toLowerCase()) != null)
  //   {
  //     trimmedBarCode = int.parse(productBarCodeInput.toLowerCase()).toString();
  //   }
  //   else
  //   {
  //     trimmedBarCode = productBarCodeInput.toLowerCase();
  //   }
  //   print ('Trimmed BarCode:' + trimmedBarCode);
  //
  //   setState(() {
  //     searchingBarCode = true;
  //     barCodeSearchResults = <ProductBasicDetails>[];
  //     barCodeSearchResultsMap = <int, ProductBasicDetails>{};
  //   });
  //
  //   if (productBasicDetailsList.isNotEmpty)
  //   {
  //     if (
  //     productBasicDetailsList
  //         .where((element) => element.productBarCode.toString().toLowerCase() ==
  //         trimmedBarCode.toLowerCase()).isNotEmpty) {
  //       print('Product Found!!');
  //
  //       productBasicDetailsList
  //           .where((element) =>
  //       element.productBarCode.toString()
  //           .toLowerCase() == trimmedBarCode.toLowerCase()).forEach((
  //           element) {
  //         // print(element);
  //         barCodeSearchResults.add(element);
  //         barCodeSearchResultsMap[element.productID] = element;
  //       });
  //
  //       // if (kDebugMode) {
  //       //   print(barCodeSearchResultsMap);
  //       //   print(barCodeSearchResults);
  //       //   print(barCodeSearchResultsMap.length);
  //       //   print(barCodeSearchResults);
  //       // }
  //
  //       if (barCodeSearchResultsMap.length == 1) {
  //         barCodeSearchResultsMap.forEach((key, value) {
  //           // if (kDebugMode) {
  //           //   print(value.productCategory);
  //           // }
  //           productSearchResult = value;
  //           print('PointOfSale:getProductDetailsFromCache:productSearchResult:');
  //           print(productSearchResult);
  //           print('PointOfSale:getProductDetailsFromCache:productSearchResult:productID:' + productSearchResult.productID.toString());
  //           print('PointOfSale:getProductDetailsFromCache:productSearchResult:productBarCode:' + productSearchResult.productBarCode.toString());
  //           print('PointOfSale:getProductDetailsFromCache:productSearchResult:productName:' + productSearchResult.productName.toString());
  //           print('PointOfSale:getProductDetailsFromCache:productSearchResult:productPrice:' + productSearchResult.productPrice.toString());
  //
  //           if (value.productCategory == 'NON-LEAFY VEG' ||
  //               value.productCategory == 'LOOSE GROCERY' ||
  //               value.productCategory == 'LEAFY VEG') {
  //             // if (kDebugMode) {
  //             //   print('Requesting Product Quantity');
  //             // }
  //             selectedCartProductName = value.productName;
  //             selectedCartProductImage = value.productImageURL;
  //             selectedCartProductPrice = value.productPrice.toDouble();
  //             selectedCartProductQty = 1.0;
  //             playWarningSound();
  //             Navigator.of(context).push<dynamic>(
  //                 MaterialPageRoute(builder: (BuildContext context) {
  //                   return POSRequestQty();
  //                 })).then((inputQty) {
  //               // print('Returned Qty:' + inputQty.toString());
  //               if(inputQty != null && double.parse(inputQty.toString()) > 0) {
  //                 requiredQty =
  //                     double.parse(inputQty.toString());
  //                 CartProduct cartProduct;
  //                 if (cartProductMap.containsKey(
  //                     value.productID.toString())) {
  //                   cartProduct =
  //                   cartProductMap[value.productID
  //                       .toString()]!;
  //                   cartProduct.qtyInCart =
  //                       cartProduct.qtyInCart + requiredQty;
  //                   cartItemQty = cartItemQty + requiredQty;
  //                   cartProduct.timeStamp = int.parse(
  //                       DateFormat('yyyyMMddHHmmssSSS').format(DateTime.now()));
  //                   cartTotal = cartTotal +
  //                       (cartProduct.productPrice * requiredQty);
  //                   cartProductMap[value.productID
  //                       .toString()] = cartProduct;
  //                 }
  //                 else {
  //                   cartProductCount = cartProductCount + 1;
  //                   cartItemQty = cartItemQty + requiredQty;
  //                   cartProduct = CartProduct(
  //                       barCodeSearchResultsMap[value
  //                           .productID]!.productName
  //                           .toString(),
  //                       barCodeSearchResultsMap[value
  //                           .productID]!.productID
  //                           .toString(),
  //                       barCodeSearchResultsMap[value
  //                           .productID]!.productBarCode
  //                           .toString(),
  //                       barCodeSearchResultsMap[value
  //                           .productID]!.productPrice,
  //                       barCodeSearchResultsMap[value
  //                           .productID]!.productImageURL,
  //                       requiredQty,
  //                       int.parse(DateFormat('yyyyMMddHHmmssSSS').format(
  //                           DateTime.now())),
  //                       barCodeSearchResultsMap[value.productID]!
  //                           .productCategory,
  //                       barCodeSearchResultsMap[value.productID]!.productBrand
  //                   );
  //                   cartTotal = cartTotal +
  //                       cartProduct.productPrice *
  //                           requiredQty;
  //                   cartProductMap[value.productID
  //                       .toString()] = cartProduct;
  //                 }
  //                 cartProducts.clear();
  //                 for (int i = 0; i <
  //                     cartProductMap.length; i++) {
  //                   cartProducts.add(
  //                       cartProductMap.values.elementAt(i));
  //                 }
  //                 cartProducts.sort((dynamic a, dynamic b) {
  //                   return a.timeStamp.compareTo(b.timeStamp);
  //                 });
  //                 playUpdateCartItemSound();
  //                 setState(() {
  //                   searchingBarCode = false;
  //                   barCodeSearchResultsMap = {};
  //                   barCodeSearchResults = [];
  //                   productBarCodeInput = '';
  //                   productBarCodeTextEditingController
  //                       .clear();
  //                   FocusScope.of(context).requestFocus(
  //                       productBarcodeInputFocusNode);
  //                   if (cartProducts.length > 1) {
  //                     scrollToCartProductListViewItem(0);
  //                   }
  //                 });
  //               }
  //               else {
  //                 playSound();
  //                 setState(() {
  //                   searchingBarCode = false;
  //                   barCodeSearchResultsMap = {};
  //                   barCodeSearchResults = [];
  //                   productBarCodeInput = '';
  //                   productBarCodeTextEditingController
  //                       .clear();
  //                   productBarCodeTextEditingController.clear();
  //                   FocusScope.of(context).requestFocus(
  //                       productBarcodeInputFocusNode);
  //                   if (cartProducts.length > 1) {
  //                     highlightedCartProductListViewItemIndex = 0;
  //                     scrollToCartProductListViewItem(highlightedCartProductListViewItemIndex);
  //                   }
  //                 });
  //               }
  //             });
  //           }
  //           else {
  //             requiredQty = 1;
  //             CartProduct cartProduct;
  //             if (cartProductMap.containsKey(value.productID.toString())) {
  //               cartProduct = cartProductMap[value.productID.toString()]!;
  //               cartProduct.qtyInCart = cartProduct.qtyInCart + 1;
  //               cartProduct.timeStamp = int.parse(
  //                   DateFormat('yyyyMMddHHmmssSSS').format(DateTime.now()));
  //               cartItemQty = cartItemQty + requiredQty;
  //               cartTotal = cartTotal + cartProduct.productPrice * requiredQty;
  //               cartProductMap[value.productID.toString()] = cartProduct;
  //             } else {
  //               cartProductCount = cartProductCount + 1;
  //               cartItemQty = cartItemQty + requiredQty;
  //               cartProduct = CartProduct(
  //                   barCodeSearchResultsMap[value.productID]!
  //                       .productName
  //                       .toString(),
  //                   barCodeSearchResultsMap[value.productID]!
  //                       .productID
  //                       .toString(),
  //                   barCodeSearchResultsMap[value.productID]!
  //                       .productBarCode
  //                       .toString(),
  //                   barCodeSearchResultsMap[value.productID]!.productPrice,
  //                   barCodeSearchResultsMap[value.productID]!.productImageURL,
  //                   requiredQty,
  //                   int.parse(DateFormat('yyyyMMddHHmmssSSS')
  //                       .format(DateTime.now())),
  //                   barCodeSearchResultsMap[value.productID]!.productCategory,
  //                   barCodeSearchResultsMap[value.productID]!.productBrand
  //               );
  //               cartTotal = cartTotal + cartProduct.productPrice * requiredQty;
  //               cartProductMap[value.productID.toString()] = cartProduct;
  //             }
  //             cartProducts.clear();
  //             for (int i = 0; i < cartProductMap.length; i++) {
  //               cartProducts.add(cartProductMap.values.elementAt(i));
  //             }
  //             cartProducts.sort((dynamic a, dynamic b) {
  //               return a.timeStamp.compareTo(b.timeStamp);
  //             });
  //             playAddToCartSound();
  //             setState(() {
  //               searchingBarCode = false;
  //               barCodeSearchResultsMap = {};
  //               barCodeSearchResults = [];
  //               productBarCodeInput = '';
  //               productBarCodeTextEditingController.clear();
  //               FocusScope.of(context).requestFocus(
  //                   productBarcodeInputFocusNode);
  //
  //               // highlightedListViewItemIndex = 0;
  //               if (cartProducts.length > 1) {
  //                 highlightedCartProductListViewItemIndex = 0;
  //                 scrollToCartProductListViewItem(highlightedCartProductListViewItemIndex);
  //               }
  //
  //               // playSound();
  //               // if (kDebugMode) {
  //               //   print(cartProducts);
  //               // }
  //             });
  //           }
  //         });
  //       }
  //       else if (barCodeSearchResultsMap.length > 1) {
  //         playWarningSound();
  //         Navigator.of(context).push<dynamic>(
  //             MaterialPageRoute(builder: (BuildContext context) {
  //               return ShowBarCodeDuplicates();
  //             })).then((value) {
  //           if (value != null) {
  //             requiredQty = 1;
  //             CartProduct cartProduct;
  //             if (cartProductMap.containsKey(value.productID.toString())) {
  //               cartProduct = cartProductMap[value.productID.toString()]!;
  //               cartProduct.qtyInCart = cartProduct.qtyInCart + 1;
  //               cartProduct.timeStamp = int.parse(
  //                   DateFormat('yyyyMMddHHmmssSSS').format(DateTime.now()));
  //               cartItemQty = cartItemQty + requiredQty;
  //               cartTotal = cartTotal + cartProduct.productPrice * requiredQty;
  //               cartProductMap[value.productID.toString()] = cartProduct;
  //             } else {
  //               cartProductCount = cartProductCount + 1;
  //               cartItemQty = cartItemQty + requiredQty;
  //               cartProduct = CartProduct(
  //                 barCodeSearchResultsMap[value.productID]!
  //                     .productName
  //                     .toString(),
  //                 barCodeSearchResultsMap[value.productID]!
  //                     .productID
  //                     .toString(),
  //                 barCodeSearchResultsMap[value.productID]!
  //                     .productBarCode
  //                     .toString(),
  //                 barCodeSearchResultsMap[value.productID]!.productPrice,
  //                 barCodeSearchResultsMap[value.productID]!.productImageURL,
  //                 requiredQty,
  //                 int.parse(DateFormat('yyyyMMddHHmmssSSS')
  //                     .format(DateTime.now())
  //                 ),
  //                 barCodeSearchResultsMap[value.productID]!.productCategory,
  //                 barCodeSearchResultsMap[value.productID]!.productBrand,
  //
  //               );
  //               cartTotal = cartTotal + cartProduct.productPrice * requiredQty;
  //               cartProductMap[value.productID.toString()] = cartProduct;
  //             }
  //             cartProducts.clear();
  //             for (int i = 0; i < cartProductMap.length; i++) {
  //               cartProducts.add(cartProductMap.values.elementAt(i));
  //             }
  //             cartProducts.sort((dynamic a, dynamic b) {
  //               return a.timeStamp.compareTo(b.timeStamp);
  //             });
  //             playAddToCartSound();
  //             setState(() {
  //               searchingBarCode = false;
  //               barCodeSearchResultsMap = {};
  //               barCodeSearchResults = [];
  //               productBarCodeInput = '';
  //               productBarCodeTextEditingController.clear();
  //               FocusScope.of(context).requestFocus(
  //                   productBarcodeInputFocusNode);
  //
  //               // highlightedListViewItemIndex = 0;
  //               if (cartProducts.length > 1) {
  //                 highlightedCartProductListViewItemIndex = 0;
  //                 scrollToCartProductListViewItem(highlightedCartProductListViewItemIndex);
  //               }
  //
  //               // playSound();
  //               // if (kDebugMode) {
  //               //   print(cartProducts);
  //               // }
  //             });
  //           }
  //           else {
  //             FocusScope.of(context).requestFocus(productBarcodeInputFocusNode);
  //             setState(() {
  //               searchingBarCode = false;
  //             });
  //           }
  //         });
  //       }
  //     }
  //     else
  //     {
  //       if (kDebugMode) {
  //         print('Product Not Found!!');
  //       }
  //       playWarningSound();
  //       // requestNumberMessage = 'PRICE';
  //       requestNumberMessage = 'PRICE';
  //       Navigator.of(context).push<dynamic>(
  //           MaterialPageRoute(
  //               builder: (BuildContext context) {
  //                 return RequestNumber();
  //               })).then((inputPrice) {
  //         if (inputPrice != null) {
  //           // print('Returned Price:' + inputPrice.toString());
  //           if (double.parse(inputPrice.toString()) > 0) {
  //             String timeStamp = DateFormat(
  //                 'yyyymmddHHmmssSSS').format(
  //                 DateTime.now().add(const Duration(days: 0)));
  //             double noBarCodePOSProductPrice = double.parse(
  //                 inputPrice.toString());
  //             String noBarCodePOSProductCode = timeStamp;
  //             String noBarCodePOSProductBarCode = timeStamp;
  //             String noBarCodePOSProductName = timeStamp;
  //             String noBarCodePOSProductCategory = 'NOCATEGORY';
  //             String noBarCodePOSProductBrand = 'NOBRAND';
  //             String noBarCodePOSProductProductImageURL = 'https://firebasestorage.googleapis.com/v0/b/oshop-21421.appspot.com/o/organization%2Fkiranawala.jpg?alt=media&token=07614d66-6dbc-4e09-a2c5-7db7bf4efdad';
  //
  //             CartProduct cartProduct;
  //             {
  //               cartProductCount = cartProductCount + 1;
  //               cartItemQty = cartItemQty + 1;
  //               cartProduct = CartProduct(
  //                   noBarCodePOSProductName,
  //                   noBarCodePOSProductCode,
  //                   noBarCodePOSProductBarCode,
  //                   noBarCodePOSProductPrice,
  //                   noBarCodePOSProductProductImageURL,
  //                   1,
  //                   int.parse(
  //                       DateFormat('yyyyMMddHHmmssSSS').format(
  //                           DateTime.now())),
  //                   noBarCodePOSProductCategory,
  //                   noBarCodePOSProductBrand
  //               );
  //               cartTotal =
  //                   cartTotal + cartProduct.productPrice * 1;
  //               cartProductMap[noBarCodePOSProductCode] =
  //                   cartProduct;
  //             }
  //             cartProducts.clear();
  //             for (int i = 0; i < cartProductMap.length; i++) {
  //               cartProducts.add(
  //                   cartProductMap.values.elementAt(i));
  //             }
  //             cartProducts.sort((dynamic a, dynamic b) {
  //               return a.timeStamp.compareTo(b.timeStamp);
  //             });
  //             // Navigator.of(context).pop();
  //             playUpdateCartItemSound();
  //             setState(() {
  //               searchingBarCode = false;
  //               barCodeSearchResultsMap = {};
  //               barCodeSearchResults = [];
  //               productBarCodeInput = '';
  //               productBarCodeTextEditingController.clear();
  //               FocusScope.of(context).requestFocus(
  //                   productBarcodeInputFocusNode);
  //
  //               if (cartProducts.length > 1) {
  //                 scrollToCartProductListViewItem(0);
  //               }
  //
  //               // highlightedListViewItemIndex = 0;
  //               // if(cartProducts.length > 1)
  //               // {
  //               //   scrollToItem(highlightedListViewItemIndex);
  //               // }
  //               // itemScrollController.scrollTo(index:highlightedListViewItemIndex, duration: Duration(seconds: 1));
  //             });
  //           }
  //           else {
  //             // playRemoveFromCartSound();
  //             playUpdateCartItemSound();
  //             FocusScope.of(context).requestFocus(
  //                 productBarcodeInputFocusNode);
  //           }
  //         }
  //         else {
  //           // playRemoveFromCartSound();
  //           playUpdateCartItemSound();
  //           FocusScope.of(context).requestFocus(productBarcodeInputFocusNode);
  //         }
  //
  //         setState(() {
  //           searchingBarCode = false;
  //         });
  //       });
  //     }
  //   }
  //   else
  //   {
  //     // print('Product List is Empty!!');
  //     playWarningSound();
  //     requestNumberMessage = 'PRICE';
  //     Navigator.of(context).push<dynamic>(
  //         MaterialPageRoute(
  //             builder: (BuildContext context) {
  //               return RequestNumber();
  //             })).then((inputPrice) {
  //       // print('Returned Price:' + inputPrice.toString());
  //       if(inputPrice != null)
  //       {
  //         if (double.parse(inputPrice.toString()) > 0) {
  //           String timeStamp = DateFormat(
  //               'yyyymmddHHmmssSSS').format(
  //               DateTime.now().add(const Duration(days: 0)));
  //           double noBarCodePOSProductPrice = double.parse(
  //               inputPrice.toString());
  //           String noSKUProductCode = timeStamp;
  //           String noSKUProductBarCode = productBarCodeInput;
  //           String noSKUProductName = timeStamp;
  //           String noSKUProductCategory = 'NOCATEGORY';
  //           String noSKUProductBrand = 'NOBRAND';
  //           String noSKUProductProductImageURL = 'https://firebasestorage.googleapis.com/v0/b/oshop-21421.appspot.com/o/organization%2Fkiranawala.jpg?alt=media&token=07614d66-6dbc-4e09-a2c5-7db7bf4efdad';
  //
  //           CartProduct cartProduct;
  //           {
  //             cartProductCount = cartProductCount + 1;
  //             cartItemQty = cartItemQty + 1;
  //             cartProduct = CartProduct(
  //                 noSKUProductName,
  //                 noSKUProductCode,
  //                 noSKUProductBarCode,
  //                 noBarCodePOSProductPrice,
  //                 noSKUProductProductImageURL,
  //                 1,
  //                 int.parse(
  //                     DateFormat('yyyyMMddHHmmssSSS').format(
  //                         DateTime.now())),
  //                 noSKUProductCategory,
  //                 noSKUProductBrand
  //             );
  //             cartTotal =
  //                 cartTotal + cartProduct.productPrice * 1;
  //             cartProductMap[noSKUProductCode] =
  //                 cartProduct;
  //           }
  //           cartProducts.clear();
  //           for (int i = 0; i < cartProductMap.length; i++) {
  //             cartProducts.add(
  //                 cartProductMap.values.elementAt(i));
  //           }
  //           cartProducts.sort((dynamic a, dynamic b) {
  //             return a.timeStamp.compareTo(b.timeStamp);
  //           });
  //           // Navigator.of(context).pop();
  //           playUpdateCartItemSound();
  //           setState(() {
  //             searchingBarCode = false;
  //             barCodeSearchResultsMap = {};
  //             barCodeSearchResults = [];
  //             productBarCodeInput = '';
  //             productBarCodeTextEditingController.clear();
  //             FocusScope.of(context).requestFocus(
  //                 productBarcodeInputFocusNode);
  //
  //             if (cartProducts.length > 1) {
  //               highlightedCartProductListViewItemIndex = 0;
  //               scrollToCartProductListViewItem(highlightedCartProductListViewItemIndex);
  //             }
  //
  //             // highlightedListViewItemIndex = 0;
  //             // if(cartProducts.length > 1)
  //             // {
  //             //   scrollToItem(highlightedListViewItemIndex);
  //             // }
  //             // itemScrollController.scrollTo(index:highlightedListViewItemIndex, duration: Duration(seconds: 1));
  //           });
  //         }
  //         else {
  //           // playRemoveFromCartSound();
  //           playUpdateCartItemSound();
  //           FocusScope.of(context).requestFocus(productBarcodeInputFocusNode);
  //           if (cartProducts.length > 1) {
  //             highlightedCartProductListViewItemIndex = 0;
  //             scrollToCartProductListViewItem(highlightedCartProductListViewItemIndex);
  //           }
  //         }
  //       }
  //       else
  //       {
  //         // playRemoveFromCartSound();
  //         playUpdateCartItemSound();
  //         FocusScope.of(context).requestFocus(productBarcodeInputFocusNode);
  //         if (cartProducts.length > 1) {
  //           highlightedCartProductListViewItemIndex = 0;
  //           scrollToCartProductListViewItem(highlightedCartProductListViewItemIndex);
  //         }
  //       }
  //
  //       setState(() {
  //         searchingBarCode = false;
  //       });
  //     });
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    final scanResult = this.scanResult;
    return
      FocusScope(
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
        print('FocusScope -> Focus ->F5:Handled');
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
        print('FocusScope -> Focus ->arrowDown:Handled');
        return KeyEventResult.handled;
      }
      if (event.isKeyPressed(LogicalKeyboardKey.arrowUp)) {
        print('FocusScope:Arrow Key Up Pressed.');
        print('FocusScope -> Focus ->arrowUp:Handled');
        return KeyEventResult.handled;
      }
      if (event.isKeyPressed(LogicalKeyboardKey.tab)) {
        print('FocusScope -> Focus -> Tab -> Captured');
        print('FocusScope -> Focus ->Tab -> Handled');
        return KeyEventResult.handled;
      }
      if (event.isKeyPressed(LogicalKeyboardKey.escape)) {
        print('FocusScope -> Focus ->Escape:Handled');
        // print('FocusScope:_scrollablePositionedListFocusNode.hasFocus:' + duplicateBarCodeProductListFocusNode.hasFocus.toString());
        Navigator.of(context).pop(null);
        return KeyEventResult.handled;
      }
      if (event.isShiftPressed && event.isKeyPressed(LogicalKeyboardKey.tab)) {
        print('FocusScope -> Focus -> Shift : Captured');
        return KeyEventResult.handled;
      }
      if (event.isKeyPressed(LogicalKeyboardKey.enter) || event.isKeyPressed(LogicalKeyboardKey.numpadEnter)) {
        print('FocusScope -> Focus ->Enter:Handled');
        return KeyEventResult.handled;
      }
      if(event.isKeyPressed(LogicalKeyboardKey.numpad3))
      {
        print('FocusScope -> Focus ->Digit 3 :Captured');
        print('FocusScope -> Focus ->Digit 3 :Handled');
        return KeyEventResult.handled;
      }
      return KeyEventResult.ignored;
    },
    child:
    MaterialApp(
      home:WillPopScope(
        onWillPop: () async {
      Navigator.of(context).pop(null);
      return true;
    },
        child: Scaffold(
          appBar: AppBar(
            automaticallyImplyLeading: false,
            leading: IconButton(
              icon: Icon(Icons.keyboard_backspace_rounded),
              onPressed: (){
                Navigator
                    .of(context).pop(null);
            }
            ),
            title: const Text('Barcode Scanner Example'),
            actions: [
              IconButton(
                icon: const Icon(Icons.camera),
                tooltip: 'Scan',
                onPressed: scan,
              )
            ],
          ),
          body: Center(
            child:
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children:[
                const Text('SCAN RESULT:'),
                if(scanResult != null)
                  Text(scanResult.rawContent),

                ElevatedButton(
                    onPressed: (){
                      FirebaseDatabase.instance
                          .ref()
                          .child('stores')
                          .child('KIRANAWALA_STORE_11')
                          .child('products')
                          .orderByChild('barcode')
                          .equalTo(barCodeToSearch.toLowerCase())
                          .once()
                          .then((DatabaseEvent databaseEvent) {
                        if (databaseEvent.snapshot.value != null) {
                          Map<dynamic, dynamic> productDetailsMap = databaseEvent.snapshot.value as Map;
                          if (productDetailsMap.isNotEmpty) {
                            if (kDebugMode) {
                              print(productDetailsMap.length);
                            }
                            productDetailsMap.forEach((dynamic code, dynamic product) {
                              if (kDebugMode) {
                                print(product);
                              }
                              if (product['status'] == null) {
                                barCodeSearchResultsMap[int.parse(
                                    product['productcode'].toString())] =
                                    ProductBasicDetails(
                                        product['title'].toString(),
                                        double.parse(product['price'].toString()),
                                        int.parse(product['productcode'].toString()),
                                        product['barcode'].toString(),
                                        product['imageurl'].toString(),
                                        product['category'].toString(),
                                        product['brand'].toString(),
                                        'ACTIVE',
                                        'N/A',
                                        'N/A',
                                      'ACTIVE',
                                    );
                              }
                              else {
                                if (product['status'].toString().toUpperCase() == 'ACTIVE') {
                                  barCodeSearchResultsMap[int.parse(
                                      product['productcode'].toString())] =
                                      ProductBasicDetails(
                                          product['title'].toString(),
                                          double.parse(product['price'].toString()),
                                          int.parse(product['productcode'].toString()),
                                          product['barcode'].toString(),
                                          product['imageurl'].toString(),
                                          product['category'].toString(),
                                          product['brand'].toString(),
                                          'ACTIVE',
                                          'N/A',
                                          'N/A',
                                        'ACTIVE',
                                      );
                                }
                              }
                            });
                          }
                          if (kDebugMode) {
                            print('BarCode Search Results:');
                          }
                          if (kDebugMode) {
                            print(barCodeSearchResultsMap);
                          }
                          retrievingProductDetails = false;

                          Navigator.of(context).pop(null);
                          // Navigator.push<dynamic>(context,
                          //     MaterialPageRoute<dynamic>(builder: (BuildContext context) {
                          //       return const ShowProductLookupResults();
                          //     }));
                        } else {
                          setState(() {
                            retrievingProductDetails = false;
                            Navigator.of(context).pop(null);
                          });
                        }
                      });
                    },
                    child: const Text('GET PRODUCT DETAILS')),
                ElevatedButton(onPressed: scan, child: const Text('SCAN AGAIN'))
              ],
            ),
          ),
        ),
      ),
      )
        )
    );
  }

  Future<void> scan() async {
    try {
      final result = await BarcodeScanner.scan(
        options: ScanOptions(
          strings: {
            'cancel': _cancelController.text,
            // 'flash_on': _flashOnController.text,
            // 'flash_off': _flashOffController.text,
          },
          restrictFormat: selectedFormats,
          // useCamera: _selectedCamera,
          useCamera: -1,
          autoEnableFlash: _autoEnableFlash,
          android: AndroidOptions(
            aspectTolerance: _aspectTolerance,
            useAutoFocus: _useAutoFocus,
          ),
        ),
      );
      scanResult = result;
      print(scanResult);
      print(scanResult?.rawContent);
      Navigator.of(context).pop(scanResult?.rawContent);
    } on PlatformException catch (e) {
      print('Platform Exception: Something wrong with user input!!');
      setState(() {
        scanResult = ScanResult(
          type: ResultType.Error,
          rawContent: e.code == BarcodeScanner.cameraAccessDenied
              ? 'The user did not grant the camera permission!'
              : 'Unknown error: $e',
        );
        Navigator.of(context).pop(null);
      });
    }
  }
}