import 'dart:io';

import 'package:ansimart/point-of-sale-android-ver1.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:ansimart/add-product-select-image.dart';
import 'package:ansimart/add-product-with-barcode-upload-image.dart';
import 'package:ansimart/inventory-cleaner.dart';
import 'package:ansimart/inventory-manager.dart';
import 'package:ansimart/point-of-sale-2.dart';
import 'package:ansimart/product-update-category-brand.dart';
import 'package:ansimart/product-update-select-image.dart';
import 'package:ansimart/product-update-request-name.dart';
import 'package:ansimart/product-update-request-price.dart';
import 'package:ansimart/retrieve-and-show-stock-inward-for-date-standalone2.dart';
import 'package:ansimart/select-supplier-and-show-stock-inwards.dart';
import 'package:ansimart/show-daily-payments.dart';
import 'package:ansimart/show-product-details.dart';
import 'package:ansimart/show-stock-inward-invoices.dart';
import '../../main.dart';
import 'package:firebase_storage/firebase_storage.dart';

import 'package:ansimart/add-grn-step-1.dart';
import 'package:ansimart/add-payment.dart';
import 'package:ansimart/add-product-get-barcode.dart';
import 'add-product-request-barcode.dart';
import 'add-product-request-name-2.dart';
import 'add-product-request-name.dart';
import 'add-product-request-price.dart';
import 'add-product-select-product-brand-2.dart';
import 'add-product-select-product-category.dart';
import 'add-product-with-barcode-adding.dart';
import 'home-page-list-view-search.dart';
import 'inventory-manager-show-product-details.dart';

class AddNewProduct extends StatefulWidget {
  const AddNewProduct({super.key});

  @override
  _AddNewProductState createState() => _AddNewProductState();
}

class _AddNewProductState extends State<AddNewProduct> {
   // bool newProductSKUAvailable = false;
   final storageRef = FirebaseStorage.instance.ref();

   FocusNode addProductImageButtonFocusNode = new FocusNode();
   FocusNode getNameButtonFocusNode = new FocusNode();
   FocusNode getBarCodeButtonFocusNode = new FocusNode();
   FocusNode getPriceButtonFocusNode = new FocusNode();
   FocusNode getCategoryButtonFocusNode = new FocusNode();
   FocusNode getBrandButtonFocusNode = new FocusNode();
   FocusNode addProductButtonFocusNode = new FocusNode();

   final GlobalKey<ScaffoldState> _addProductWithBarCodeScaffoldStateKey = GlobalKey();

   GlobalKey barCodeButtonGlobalKey = GlobalKey();
   GlobalKey imageButtonGlobalKey = GlobalKey();
   GlobalKey nameButtonGlobalKey = GlobalKey();
   GlobalKey priceButtonGlobalKey = GlobalKey();
   GlobalKey categoryButtonGlobalKey = GlobalKey();
   GlobalKey brandButtonGlobalKey = GlobalKey();
   GlobalKey addProductButtonGlobalKey = GlobalKey();

   // PlatformFile? file;
   // Future<void> picksinglefile() async {
   //   FilePickerResult? result = await FilePicker.platform.pickFiles(type: FileType.image);
   //   if (result != null) {
   //     file = result.files.first;
   //     // file == null ? false : OpenFile.open(file!.path.toString());
   //     if (file != null) {
   //       print('Preparing to upload image.');
   //       selectedUploadImagePath = file!.path.toString();
   //       selectedUploadImageName = file!.name.toString();
   //      Navigator.of(context).push<dynamic>(MaterialPageRoute(builder: (BuildContext context){
   //        return AddProductWithBarcodeUploadImage();
   //      })).then((value) {
   //        print('Add Product With BarCode: Returned Image URL:' + value.toString());
   //        setState(() {
   //          newProductImageURL = value.toString();
   //        });
   //      });
   //     }
   //   }
   // }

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

  void focusAndShowButton(GlobalKey _globalKey ) async{
    await Future.delayed(const Duration(milliseconds: 500));
    Scrollable.ensureVisible(_globalKey.currentContext!, duration: const Duration(milliseconds: 500));
  }


  @override
  void initState() {
    WidgetsFlutterBinding.ensureInitialized();

    super.initState();
    // newProductBarCode = imBarCodeToSearch;
    // newProductBarCodeAvailable = true;

    if(!newProductSKUAvailable)
    {
      getNextProductSKU();
    }

    print('focusProductPriceButton:' + focusProductPriceButton.toString());
    print('focusProductNameButton:' + focusProductNameButton.toString());
    print('focusProductCategoryButton:' + focusProductCategoryButton.toString());
    print('focusProductBrandButton:' + focusProductBrandButton.toString());
    print('focusAddProductButton:' + focusAddProductButton.toString());


    if(focusProductBarCodeButton) {
      WidgetsBinding.instance?.addPostFrameCallback((_) {
        // do something
        print("Build Completed");
        FocusScope.of(context).requestFocus(getBarCodeButtonFocusNode);
        focusAndShowButton(barCodeButtonGlobalKey);
      });
    }

    if(focusProductPriceButton) {
      WidgetsBinding.instance?.addPostFrameCallback((_) {
        // do something
        print("Build Completed");
        FocusScope.of(context).requestFocus(getPriceButtonFocusNode);
        focusAndShowButton(priceButtonGlobalKey);
      });
    }
    if(focusProductNameButton) {
      WidgetsBinding.instance?.addPostFrameCallback((_) {
        // do something
        print("Build Completed");
        FocusScope.of(context).requestFocus(getNameButtonFocusNode);
        focusAndShowButton(nameButtonGlobalKey);
      });
    }
    if(focusProductCategoryButton) {
      WidgetsBinding.instance?.addPostFrameCallback((_) {
        // do something
        print("Build Completed");
        FocusScope.of(context).requestFocus(getCategoryButtonFocusNode);
        focusAndShowButton(categoryButtonGlobalKey);
      });
    }
    if(focusProductBrandButton) {
      WidgetsBinding.instance?.addPostFrameCallback((_) {
        // do something
        print("Build Completed");
        FocusScope.of(context).requestFocus(getBrandButtonFocusNode);
        focusAndShowButton(brandButtonGlobalKey);
      });
    }
    if(focusAddProductButton) {
      WidgetsBinding.instance?.addPostFrameCallback((_) {
        // do something
        print("Build Completed");
        FocusScope.of(context).requestFocus(addProductButtonFocusNode);
        focusAndShowButton(addProductButtonGlobalKey);
      });
    }
    if(focusAddProductImageButton) {
      WidgetsBinding.instance?.addPostFrameCallback((_) {
        // do something
        print("Build Completed");
        FocusScope.of(context).requestFocus(addProductImageButtonFocusNode);
        focusAndShowButton(imageButtonGlobalKey);
      });
    }
  }

  void addProductWithBarCode()
  {
    if (kDebugMode) {
      print(newProductSKU.toString());
      print(newProductBarCode.toString());
      print(newProductName);
      print(newProductPrice);
      print(newProductCategory);
      print(newProductBrand);
      print(newProductImageURL);
    }

    if (newProductBarCodeAvailable && newProductPriceAvailable && newProductNameAvailable) {
      if (newProductPrice > 0) {
        if (kDebugMode) {
          print(newProductSKU.toString());
          print(newProductBarCode.toString());
          print(newProductName);
          print(newProductPrice);
          print(newProductCategory);
          print(newProductBrand);
          print(newProductImageURL);
        }
        // FirebaseFirestore.instance.collection('stores').doc('KIRANAWALA_STORE_11')
        //     .collection('PRODUCTS').doc(newProductSKU.toString())
        //     .set(<String, dynamic>{
        //   'name': newProductName,
        //   'price': num.parse(newProductPrice.toString()),
        //   'barcode': newProductBarCode.toString(),
        //   'productcode': newProductSKU,
        //   'category': selectedCategoryName.toUpperCase(),
        //   'brand': selectedBrandName.toUpperCase(),
        //   'imageurl': newProductImageURL,
        // });

        FirebaseDatabase.instance
            .ref()
            .child('Stores')
            .child('KisnaMart')
            .child('Inventory')
            .child('ProductBasicDetails')
            .child(newProductSKU.toString())
            .set(<String, dynamic>
            {
              'BarCode': newProductBarCode,
              'SKU': int.parse(newProductSKU.toString()),
              'Name': newProductName.toUpperCase(),
              'Price': num.parse(newProductPrice.toString()),
              'Category': newProductCategory,
              'Brand': newProductBrand,
              'ImageURL': newProductImageURL,
              'Availability':'IN-STOCK'
            }).then((value) {
              if (kDebugMode) {
                print('Product Basic Details Added Successfully.');
                ICProductBasicDetails icProductBasicDetails = ICProductBasicDetails(
                    newProductName.toString().toUpperCase(),
                    num.parse(newProductPrice.toString()),
                    newProductBarCode,
                    int.parse(newProductSKU.toString()),
                    newProductCategory,
                    newProductBrand,
                    newProductImageURL,
                    'IN-STOCK');
                ICProductSKUToProductBasicDetailsMap[int.parse(newProductSKU.toString())] = icProductBasicDetails;
                ICProductBasicDetailsList = [];
                ICProductSKUToProductBasicDetailsMap.forEach((key, value) {
                  ICProductBasicDetailsList.add(value);
                });
              }
            });
        FirebaseDatabase.instance
            .ref()
        .child('stores')
        .child('KIRANAWALA_STORE_11')
            .child('products')
            .child(newProductSKU.toString())
            .update(<String, dynamic>
        {
          'barcode': newProductBarCode,
          'productcode': newProductSKU,
          'title': newProductName.toUpperCase(),
          'price': num.parse(newProductPrice.toString()),
          'category': newProductCategory,
          'brand': newProductBrand,
          'imageurl': newProductImageURL,
          'stockposition': 0,
          'productStatus': 'ACTIVE',
          'creationTimeStamp': DateFormat('dd-MMM-yyyy HHmmss')
              .format(
              DateTime.now())
              .toString(),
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
          String recentStockInwardTimeAsMilliSecondsSinceEpoch = 'N/A';
          String recentStockPositionResetDate = 'N/A';
          String recentStockPositionResetTime = 'N/A';
          String recentStockPositionResetTimeStamp = 'N/A';
          num recentStockInwardQty = 0;
          num recentStockOutwardQty = 0;

               FirebaseDatabase.instance
                .ref()
               .child('stores')
               .child('KIRANAWALA_STORE_11')
                .child('stockPosition')
                .child(newProductSKU
                .toString())
                .set({
              'creationTimeStamp': DateFormat('dd-MMM-yyyy HH:mm:ss').format(DateTime.now()).toString(),
              'milliSecondsSinceEpoch': recentStockOutwardTimeAsMilliSecondsSinceEpoch,
              'productBarCode': newProductBarCode.toString(),
              'productBrand': newProductBrand.toString(),
              'productCategory': newProductCategory.toString(),
              'productImageURL': newProductImageURL,
              'productName': newProductName.toUpperCase(),
              'productPrice': double.parse(
                  newProductPrice.toString()),
              'productSKU': newProductSKU,
              'recentStockInwardDate': recentStockInwardDate,
              'recentStockInwardQty': recentStockInwardQty,
              'recentStockInwardTime': recentStockInwardTime,
              'recentStockInwardTimeAsMilliSecondsSinceEpoch': recentStockInwardTimeAsMilliSecondsSinceEpoch,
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
              'stockOutwardTillDate':stockOutwardTillDate
            })
                .then((value) {
              print(
                  'stockPosition Node udpated successfully with New Price.');

              stockPositionProductDetails l_stockPositionProductDetails = stockPositionProductDetails
                (
                  newProductName.toUpperCase(),
                  newProductPrice,
                  newProductSKU,
                  newProductBarCode,
                  newProductImageURL,
                  newProductCategory,
                  newProductBrand,
                  newProductRecentStockOutwardDate,
                  newProductRecentStockOutwardTime,
                  newProductRecentStockOutwardTimeStamp,
                  newProductRecentStockOutwardTimeAsMilliSecondsSinceEpoch,
                  newProductStockInwardTillDate,
                  newProductStockOutwardTillDate,
                  newProductRecentStockInwardDate,
                  newProductRecentStockInwardTime,
                  newProductRecentStockPositionResetDate,
                  newProductRecentStockPositionResetTime,
                  newProductRecentStockInwardQty,
                0,
                'N/A',
                  'N/A',
                  'ACTIVE',
                  'ACTIVE'
              );

              stockPositionSKUToProductDetailsMap[int.parse(
                  newProductSKU.toString())] =
                  l_stockPositionProductDetails;

              stockPositionProductDetailsList = [];
              stockPositionSKUToProductDetailsMap.forEach((key,
                  value) {
                stockPositionProductDetailsList.add(value);
              });

              stockPositionProductSearchResult =
                  l_stockPositionProductDetails;
              print(stockPositionProductSearchResult);
              print('Showing new Product:' + newProductBarCode);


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



              focusProductBarCodeButton = false;
              focusProductPriceButton = false;
              focusProductNameButton = false;
              focusProductCategoryButton = false;
              focusProductBrandButton = false;
              focusAddProductButton = false;

              newProductSKUAvailable = false;

              imProductFound = true;
              Navigator.of(context).pop(null);
              Navigator.of(context).push<dynamic>(
                  MaterialPageRoute<dynamic>(
                      builder: (BuildContext context) {
                        return InventoryManagerShowProductDetails();
                      }
                  )
              );
            }).catchError((onError) {
                 newProductSKUAvailable = false;
              print(
                  'Product Addition Failed. Please try again later');
            });
          });
      }
    }
  }



   void getNextProductSKU() async {
     newProductSKU = int.parse(DateFormat('yyMMddHHmmss').format(DateTime.now()));
     newProductBarCode = generateBarCode(newProductSKU.toString());
     setState(() {
       newProductSKUAvailable = true;
       newProductBarCodeAvailable = true;
     });
   }

  @override
  Widget build(BuildContext context) {
    AppBar appBar = AppBar(
      title: const Text(
          'ADD NEW PRODUCT(WITH BARCODE)',
          style: TextStyle(
            fontFamily: 'Montserrat',
            color: Colors.black,
            fontWeight: FontWeight.bold,
          )
      ),
      automaticallyImplyLeading: false,
      actions: [
        IconButton(
            icon:Icon(Icons.list),
            onPressed:(){
              _addProductWithBarCodeScaffoldStateKey.currentState?.openDrawer();
            }
        ),
      ],
      leading:IconButton(
        icon:Icon(Icons.keyboard_backspace),
        onPressed:(){
          newProductSKUAvailable = false;
          imProductFound = false;
          Navigator.of(context).pop();
          Navigator.of(context).push<dynamic>(
              MaterialPageRoute<dynamic>(
                  builder:(BuildContext context){
                    return InventoryManager();
                  }
              )
          );
        },
      ),
    );
    if (newProductSKUAvailable && !uploadingImage) {
        return FocusScope(
            autofocus: true,
            child: Focus(
            autofocus: true,
            canRequestFocus: true,
            onKey: (data, event) {
              print('addProductWithBarCode:data');
              print(data);
              print('addProductWithBarCode:event');
              print(event);
              // if (event.runtimeType.toString() == 'RawKeyDownEvent') {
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
                print('FocusScope -> Focus -> F5 -> Captured');
                print('FocusScope -> Focus -> F5 -> Handled');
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
                if (addProductImageButtonFocusNode.hasFocus) {
                  print(
                      'ShowProductOptions -> changeCategoryButtonFocusNode.hasFocus - > ' +
                          getBarCodeButtonFocusNode.hasFocus.toString());
                  print(
                      'Switching Focus To: showStockInwardHistoryButtonFocusNode');
                  FocusScope.of(context).requestFocus(
                      getBarCodeButtonFocusNode);
                  setState(() {

                  });
                }


                if (getBarCodeButtonFocusNode.hasFocus) {
                  print(
                      'ShowProductOptions -> changeCategoryButtonFocusNode.hasFocus - > ' +
                          getBarCodeButtonFocusNode.hasFocus.toString());
                  print(
                      'Switching Focus To: showStockInwardHistoryButtonFocusNode');
                  FocusScope.of(context).requestFocus(getNameButtonFocusNode);
                  setState(() {

                  });
                }

                if (getNameButtonFocusNode.hasFocus) {
                  print(
                      'ShowProductOptions -> getNameButtonFocusNode.hasFocus - > ' +
                          getNameButtonFocusNode.hasFocus.toString());
                  print('Switching Focus To: getPriceButtonFocusNode');
                  FocusScope.of(context).requestFocus(getPriceButtonFocusNode);
                  setState(() {

                  });
                }
                if (getPriceButtonFocusNode.hasFocus) {
                  print(
                      'ShowProductOptions -> getPriceButtonFocusNode.hasFocus - > ' +
                          getPriceButtonFocusNode.hasFocus.toString());
                  print('Switching Focus To: createDuplicateButtonFocusNode');
                  FocusScope.of(context).requestFocus(
                      getCategoryButtonFocusNode);
                  setState(() {

                  });
                }
                if (getCategoryButtonFocusNode.hasFocus) {
                  print(
                      'ShowProductOptions -> getCategoryButtonFocusNode.hasFocus - > ' +
                          getCategoryButtonFocusNode.hasFocus.toString());
                  print('Switching Focus To: changeImageButtonFocusNode');
                  FocusScope.of(context).requestFocus(getBrandButtonFocusNode);
                  setState(() {

                  });
                }
                if (getBrandButtonFocusNode.hasFocus) {
                  print(
                      'ShowProductOptions -> changeImageButtonFocusNode.hasFocus - > ' +
                          getBrandButtonFocusNode.hasFocus.toString());
                  print('Switching Focus To: changeCategoryButtonFocusNode');
                  FocusScope.of(context).requestFocus(
                      addProductButtonFocusNode);
                  setState(() {

                  });
                }
                if (addProductButtonFocusNode.hasFocus) {
                  print(
                      'ShowProductOptions -> changeNameButtonFocusNode.hasFocus - > ' +
                          addProductButtonFocusNode.hasFocus.toString());
                  print('Switching Focus To: changeBrandButtonFocusNode');
                  FocusScope.of(context).requestFocus(addProductImageButtonFocusNode);
                  setState(() {

                  });
                }

                print('FocusScope -> Focus ->arrowDown:Handled');
                return KeyEventResult.handled;
              }
              if (event.isKeyPressed(LogicalKeyboardKey.arrowUp)) {
                print('FocusScope:Arrow Key UP Pressed.');
                if (addProductImageButtonFocusNode.hasFocus) {
                  print(
                      'ShowProductOptions -> getImageButtonFocusNode.hasFocus - > ' +
                          getBarCodeButtonFocusNode.hasFocus.toString());
                  print('Switching Focus To: stockInwardButtonFocusNode');
                  FocusScope.of(context).requestFocus(
                      addProductButtonFocusNode);
                  setState(() {

                  });
                }

                if (getBarCodeButtonFocusNode.hasFocus) {
                  print(
                      'ShowProductOptions -> getBarCodeButtonFocusNode.hasFocus - > ' +
                          getBarCodeButtonFocusNode.hasFocus.toString());
                  print('Switching Focus To: stockInwardButtonFocusNode');
                  FocusScope.of(context).requestFocus(addProductImageButtonFocusNode);
                  setState(() {

                  });
                }
                if (getNameButtonFocusNode.hasFocus) {
                  print(
                      'ShowProductOptions -> getNameButtonFocusNode.hasFocus - > ' +
                          getNameButtonFocusNode.hasFocus.toString());
                  print('Switching Focus To: changeNameButtonFocusNode');
                  FocusScope.of(context).requestFocus(
                      getBarCodeButtonFocusNode);
                  setState(() {

                  });
                }
                if (getPriceButtonFocusNode.hasFocus) {
                  print(
                      'ShowProductOptions -> getPriceButtonFocusNode.hasFocus - > ' +
                          getPriceButtonFocusNode.hasFocus.toString());
                  print('Switching Focus To: changePriceButtonFocusNode');
                  FocusScope.of(context).requestFocus(getNameButtonFocusNode);
                  setState(() {

                  });
                }
                if (getCategoryButtonFocusNode.hasFocus) {
                  print(
                      'ShowProductOptions -> changeImageButtonFocusNode.hasFocus - > ' +
                          getCategoryButtonFocusNode.hasFocus.toString());
                  print('Switching Focus To: createDuplicateButtonFocusNode');
                  FocusScope.of(context).requestFocus(getPriceButtonFocusNode);
                  setState(() {

                  });
                }
                if (getBrandButtonFocusNode.hasFocus) {
                  print(
                      'ShowProductOptions -> changeNameButtonFocusNode.hasFocus - > ' +
                          getBrandButtonFocusNode.hasFocus.toString());
                  print('Switching Focus To: changeImageButtonFocusNode');
                  FocusScope.of(context).requestFocus(
                      getCategoryButtonFocusNode);
                  setState(() {

                  });
                }
                if (addProductButtonFocusNode.hasFocus) {
                  print(
                      'ShowProductOptions -> changeCategoryButtonFocusNode.hasFocus - > ' +
                          addProductButtonFocusNode.hasFocus.toString());
                  print('Switching Focus To: changeCategoryButtonFocusNode');
                  FocusScope.of(context).requestFocus(getBrandButtonFocusNode);
                  setState(() {

                  });
                }

                print('FocusScope -> Focus ->arrowDown:Handled');
                return KeyEventResult.handled;
              }

              if (event.isKeyPressed(LogicalKeyboardKey.tab)) {
                print('FocusScope -> Focus ->Tab:Handled');

                return KeyEventResult.handled;
              }
              if (event.isKeyPressed(LogicalKeyboardKey.escape)) {
                imProductFound = false;
                Navigator.of(context).pop();
                Navigator.of(context).push<dynamic>(
                    MaterialPageRoute<dynamic>(
                        builder:(BuildContext context){
                          return InventoryManager();
                        }
                    )
                );
                return KeyEventResult.handled;
              }
              if (event.isKeyPressed(LogicalKeyboardKey.enter) ||
                  event.isKeyPressed(LogicalKeyboardKey.numpadEnter)) {
                print('FocusScope -> Focus ->Enter:Pressed');
                if (getBarCodeButtonFocusNode.hasFocus) {
                  print(
                      'ShowProductOptions -> getBarCodeButtonFocusNode.hasFocus - > ' +
                          getBarCodeButtonFocusNode.hasFocus.toString());
                    Navigator.of(context).push<dynamic>(
                        MaterialPageRoute<dynamic>(
                            builder: (BuildContext context) {
                              return const AddProductRequestBarCode();
                            })).then((dynamic value) {
                      if (value != null) {
                        setState(() {
                          newProductBarCode =
                              value.toString().toLowerCase();
                        });
                      }
                    });
                  // }
                }

                if (getNameButtonFocusNode.hasFocus) {
                  print(
                      'ShowProductOptions -> getNameButtonFocusNode.hasFocus - > ' +
                          getNameButtonFocusNode.hasFocus.toString());
                  Navigator.of(context).pop(null);
                  Navigator.of(context).push<dynamic>(
                      MaterialPageRoute<dynamic>(
                          builder: (BuildContext context) {
                            return const AddProductRequestName2();
                          }));
                }
                if (getPriceButtonFocusNode.hasFocus) {
                  print(
                      'ShowProductOptions -> getPriceButtonFocusNode.hasFocus - > ' +
                          getPriceButtonFocusNode.hasFocus.toString());
                  Navigator.of(context).pop(null);
                  Navigator.of(context).push<dynamic>(
                      MaterialPageRoute<dynamic>(
                          builder: (BuildContext context) {
                            return const AddProductRequestPrice();
                          }));
                }
                if (getCategoryButtonFocusNode.hasFocus) {
                  print(
                      'ShowProductOptions -> getCategoryButtonFocusNode.hasFocus - > ' +
                          getCategoryButtonFocusNode.hasFocus.toString());
                  Navigator.of(context).pop(null);
                  Navigator.of(context).push<dynamic>(
                      MaterialPageRoute<dynamic>(
                          builder: (BuildContext context) {
                            return const AddProductSelectProductCategory();
                          }));
                }
                if (getBrandButtonFocusNode.hasFocus) {
                  print(
                      'ShowProductOptions -> getBrandButtonFocusNode.hasFocus - > ' +
                          getBrandButtonFocusNode.hasFocus.toString());

                  Navigator.of(context).pop(null);
                  Navigator.of(context).push<dynamic>(
                      MaterialPageRoute<dynamic>(
                          builder: (BuildContext context) {
                            return const AddProductSelectProductBrand();
                          }));

                  // Navigator.of(context).push<dynamic>(
                  //     MaterialPageRoute<dynamic>(
                  //         builder:(BuildContext context){
                  //           return AddProductSelectProductBrand();
                  //         }
                  //     )
                  // );
                }
                if (addProductImageButtonFocusNode.hasFocus) {
                  print(
                      'ShowProductOptions -> getImageButtonFocusNode.hasFocus - > ' +
                          addProductImageButtonFocusNode.hasFocus.toString());
                  print('Switching Focus To: getImageButtonFocusNode');

                  Navigator.of(context).pop(null);
                  Navigator.of(context).push<dynamic>(
                      MaterialPageRoute<dynamic>(
                          builder: (BuildContext context) {
                            return AddProductSelectImage();
                          }
                      )
                  );
                }
                if (addProductButtonFocusNode.hasFocus) {
                  print(
                      'ShowProductOptions -> addProductButtonFocusNode.hasFocus - > ' +
                          addProductButtonFocusNode.hasFocus.toString());
                  print('Switching Focus To: changeCategoryButtonFocusNode');
                  if(newProductBarCodeAvailable && newProductNameAvailable && newProductPriceAvailable) {
                    addProductWithBarCode();
                  }
                  else
                    {
                      if(kDebugMode)
                        {
                          print('Product Data incomplete');
                        }
                    }

                  return KeyEventResult.handled;
                }
              }
              return KeyEventResult.ignored;

            },
          child:
          Scaffold(
              key: _addProductWithBarCodeScaffoldStateKey,
              resizeToAvoidBottomInset: false,
              appBar: appBar,
              body:

              Container(
                height:MediaQuery.of(context).size.height - (appBar.preferredSize.height * 3),
                child: SingleChildScrollView(
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        RawKeyboardListener(
                          focusNode: addProductImageButtonFocusNode,
                          onKey: null,
                          child:
                          ElevatedButton(
                            key:imageButtonGlobalKey,
                            onPressed: (){
                              Navigator.of(context).pop(null);
                              Navigator.of(context).push<dynamic>(
                                  MaterialPageRoute<dynamic>(
                                      builder: (BuildContext context) {
                                        return AddProductSelectImage();
                                      }
                                  )
                              );
                            },
                            child: Container(
                              height: MediaQuery
                                  .of(context)
                                  .size
                                  .width,
                              width: MediaQuery
                                  .of(context)
                                  .size
                                  .width,
                              padding: EdgeInsets.all(8.0),
                              decoration: BoxDecoration(
                                color:(addProductImageButtonFocusNode.hasFocus?Colors.blueGrey:Colors.white),
                                shape: BoxShape.rectangle,

                                borderRadius:
                                BorderRadius.circular(8.0),
                                image: DecorationImage(
                                  image: NetworkImage(
                                      newProductImageURL),
                                  fit: BoxFit.contain,
                                ),
                              ),
                            ),
                          ),
                        ),
                        Container(
                            width: MediaQuery
                                .of(context)
                                .size
                                .width,
                            // ignore: deprecated_member_use
                            child: ElevatedButton(
                              // color: Colors.grey[300],
                              onPressed: () {},
                              child: Text(newProductSKU.toString(),
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    fontFamily: 'Montserrat',
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold,
                                  )),
                            )
                        ),
                        RawKeyboardListener(
                          focusNode: getBarCodeButtonFocusNode,
                          onKey: (key){
                            if(key.runtimeType == RawKeyUpEvent)
                            return null;
                          },
                          child: Container(
                              padding: EdgeInsets.all(8.0),
                              decoration: BoxDecoration(color:(getBarCodeButtonFocusNode.hasFocus?Colors.blueGrey:Colors.white)),
                              width:MediaQuery.of(context).size.width,
                              child:
                              // ignore: deprecated_member_use
                              ElevatedButton(
                                key:barCodeButtonGlobalKey,
                                onPressed: () {
                                  Navigator.pop(context);
                                  Navigator.of(context).push<dynamic>(
                                      MaterialPageRoute<dynamic>(
                                          builder: (BuildContext context) {
                                            return AddProductGetBarCode();
                                          }));
                                },
                                child: Text(newProductBarCode,
                                    textAlign: TextAlign.center,
                                    maxLines: 3,
                                    style: const TextStyle(
                                        fontFamily: 'Montserrat',
                                        color: Colors.black,
                                        fontWeight: FontWeight.bold)),
                              )
                          ),
                        ),
                        RawKeyboardListener(
                          focusNode:getNameButtonFocusNode,
                          onKey: (key){
                              if(key.runtimeType == RawKeyUpEvent)
                              return null;
                          },
                          child: Container(
                            padding: EdgeInsets.all(8.0),
                            decoration: BoxDecoration(color:(getNameButtonFocusNode.hasFocus?Colors.blueGrey:Colors.white)),
                            width:MediaQuery.of(context).size.width,
                            child: ElevatedButton(
                              key:nameButtonGlobalKey,
                              child: Text(
                                newProductName,
                                style: const TextStyle(
                                  color: Colors.black,
                                  fontFamily: "Montserrat",
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              onPressed: () {
                                Navigator.of(context).pop(null);
                                Navigator.of(context).push<dynamic>(
                                    MaterialPageRoute<dynamic>(
                                        builder: (BuildContext context) {
                                          return const AddProductRequestName2();
                                        }));
                                // .then((dynamic value) {
                                //   if (value != null) {
                                //     setState(() {
                                //       newProductName = value.toString();
                                //     });
                                //   }
                                // });
                              },
                            ),
                          ),
                        ),
                        RawKeyboardListener(
                          focusNode: getPriceButtonFocusNode,
                          onKey: null,
                          child: Container(
                            padding: EdgeInsets.all(8.0),
                            decoration: BoxDecoration(color:(getPriceButtonFocusNode.hasFocus?Colors.blueGrey:Colors.white)),
                            width:MediaQuery.of(context).size.width,
                            child: ElevatedButton(
                              key:priceButtonGlobalKey,
                              // color:Colors.grey[300],
                                child: Text(
                                  newProductPrice.toString(),
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontFamily: "Montserrat",
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                onPressed: () {
                                  Navigator.of(context).push<dynamic>(
                                      MaterialPageRoute<dynamic>(
                                          builder: (BuildContext context) {
                                            return AddProductRequestPrice();
                                          })).then((dynamic value) {
                                    if (value != null) {
                                      setState(() {
                                        newProductPrice =
                                            double.parse(value.toString());
                                      });
                                    }
                                  });
                                }
                            ),
                          ),
                        ),
                        RawKeyboardListener(
                          focusNode:getCategoryButtonFocusNode,
                          onKey: null,
                          child: Container(
                            padding: EdgeInsets.all(8.0),
                            decoration: BoxDecoration(color:(getCategoryButtonFocusNode.hasFocus?Colors.blueGrey:Colors.white)),
                            width:MediaQuery.of(context).size.width,
                            child: ElevatedButton(
                              key:categoryButtonGlobalKey,
                              child: Text(
                                newProductCategory,
                                style: TextStyle(
                                  color: Colors.black,
                                  fontFamily: 'Montserrat',
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              onPressed: () {
                                // Navigator.of(context).pop();
                                Navigator.of(context).push<dynamic>(
                                    MaterialPageRoute<dynamic>(
                                        builder: (BuildContext context) {
                                          return const AddProductSelectProductCategory();
                                        }));
                              },
                            ),
                          ),
                        ),
                        RawKeyboardListener(
                          onKey: null,
                          focusNode: getBrandButtonFocusNode,
                          child: Container(
                            padding: EdgeInsets.all(8.0),
                            decoration: BoxDecoration(color:(getBrandButtonFocusNode.hasFocus?Colors.blueGrey:Colors.white)),
                            width:MediaQuery.of(context).size.width,
                            child: ElevatedButton(
                              key:brandButtonGlobalKey,
                              child: Text(
                                newProductBrand,
                                style: TextStyle(
                                  color: Colors.black,
                                  fontFamily: 'Montserrat',
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              onPressed: () {
                                Navigator.of(context).push<dynamic>(
                                    MaterialPageRoute<dynamic>(
                                        builder: (BuildContext context) {
                                          return AddProductSelectProductBrand();
                                        })).then((dynamic value) {
                                  print(value.toString());
                                  if (value != null) {
                                    setState(() {
                                      newProductBrand = value.toString();
                                    });
                                  }
                                });
                              },
                            ),
                          ),
                        ),
                        RawKeyboardListener(
                          focusNode: addProductButtonFocusNode,
                          onKey: null,
                          child: Container(
                            padding: EdgeInsets.all(8.0),
                            decoration: BoxDecoration(color:(addProductButtonFocusNode.hasFocus?Colors.blueGrey:Colors.white)),
                            width:MediaQuery.of(context).size.width,
                            child: ElevatedButton(
                              key:addProductButtonGlobalKey,
                              child: const Text(
                                'ADD PRODUCT',
                                style: TextStyle(
                                  color: Colors.black,
                                  fontFamily: 'Montserrat',
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              onPressed: () {
                                if(newProductBarCodeAvailable && newProductNameAvailable && newProductPriceAvailable) {
                                  addProductWithBarCode();
                                }
                                else{
                                  if(kDebugMode)
                                    {
                                      print('Product Data incomplete!!');
                                    }
                                }
                              },
                            ),
                          ),
                        ),
                      ]),
                ),
              )),

            )
        );
    }
    else {
      return
        Scaffold(
            appBar: AppBar(
              title: Text('Add New Product'),
            ),
            body: Container(
              color: Colors.white,
              child: Dialog(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Expanded(flex: 2, child: new CircularProgressIndicator()),
                    SizedBox(width: 10.0),
                    Expanded(flex: 12, child: Text("Loading Details.......")),
                  ],
                ),
              ),
            ));
    }
  }
}
