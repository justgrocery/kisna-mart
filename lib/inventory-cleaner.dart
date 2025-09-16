import 'package:ansimart/point-of-sale-android-ver1.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/widgets.dart';
import 'package:ansimart/add-product-with-barcode.dart';
import 'package:ansimart/inventory-manager.dart';
import 'package:ansimart/point-of-sale-2.dart';
import 'package:ansimart/point-of-sale/barcode-scanner.dart';
import 'package:ansimart/product-basic-details-select-product-brand.dart';
import 'package:ansimart/product-basic-details-select-product-category.dart';
import 'package:ansimart/product-basic-details-update-request-name.dart';
import 'package:ansimart/product-basic-details-update-request-price.dart';
import 'package:ansimart/product-update-options.dart';
import 'package:ansimart/retrieve-and-show-stock-inward-for-date-standalone2.dart';
import 'package:ansimart/select-supplier-and-show-stock-inwards.dart';
import 'package:ansimart/show-daily-payments.dart';
import 'package:ansimart/show-stock-inward-invoices.dart';
import 'package:ansimart/store-admin.dart';
import 'package:ansimart/store-selection.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';
import 'dart:async';

import 'package:ansimart/add-grn-step-1.dart';
import 'package:ansimart/add-payment.dart';
import 'package:ansimart/online-store-home.dart';
import 'package:ansimart/product-basic-details-update-options.dart';
import 'package:ansimart/confirm-inventory-item-update.dart';
import 'home-page-list-view-search.dart';
import 'main.dart';
import 'dart:io' show Platform;

class InventoryCleaner extends StatefulWidget {
  const InventoryCleaner({super.key});

  @override
  _InventoryCleanerState createState() => _InventoryCleanerState();
}

class _InventoryCleanerState extends State<InventoryCleaner> {

  final GlobalKey<ScaffoldState> InventoryCleanerGlobalScaffoldKey = GlobalKey();
  List<GlobalKey> ICProductBasicDetailsDisplayListItemKeys = [];

  FocusNode textBasedSearchFormFieldFocusNode = new FocusNode();
  FocusNode textBasedSearchResultListFocusNode = new FocusNode();
  TextEditingController searchTextInputTextEditingController = TextEditingController();
  FocusNode searchTextInputFocusNode = new FocusNode();

  final ItemScrollController textSearchResultItemScrollController =
  ItemScrollController();
  final ScrollOffsetController textSearchResultScrollOffsetController =
  ScrollOffsetController();
  final ItemPositionsListener textSearchResultItemPositionsListener =
  ItemPositionsListener.create();

  int highlightedPOSTextBasedSearchResultItemIndex = 0;
  bool ICProductBasicDetailsAddNewProductEnabled = false;

 @override
  void initState() {

   WidgetsFlutterBinding.ensureInitialized();
   super.initState();

   if(kIsWeb ) {
     WidgetsBinding.instance?.addPostFrameCallback((_) {
       FocusScope.of(context).requestFocus(searchTextInputFocusNode);
     });
   }
  }

  Future scrollToTextSearchResultListItem(int index) async {
    textSearchResultItemScrollController.scrollTo(
        index: index, duration: Duration(seconds: 1));
    // productBarcodeInputFocusNode.requestFocus();
  }

  @override
  Widget build(BuildContext context) {
    ICProductBasicDetailsDisplayListItemKeys =
        List.generate(ICProductBasicDetailsSearchResultDisplayList.length, (index) => GlobalKey());
       AppBar appBar = AppBar(
         automaticallyImplyLeading: false,
         title: Text('INVENTORY CLEANER'),
         centerTitle: true,
         actions: [
           InkWell(
             onTap: (){
               InventoryCleanerGlobalScaffoldKey.currentState!.openDrawer();
             },
             child: const Icon(
               Icons.menu,
             ),
           ),
         ],
       );
       return FocusScope(
           autofocus: true,
           child:
           Focus(
           autofocus: true,
           canRequestFocus: true,
           onKey: (data, event) {
         print(data);
         print(event);
         if (event.isKeyPressed(LogicalKeyboardKey.f1)) {
           return KeyEventResult.handled;
         }
         if (event.isKeyPressed(LogicalKeyboardKey.f2)) {
           return KeyEventResult.handled;
         }
         if (event.isKeyPressed(LogicalKeyboardKey.f3)) {
           // print('FocusScope -> Focus ->F3:Handled');
           return KeyEventResult.handled;
         }
         if (event.isKeyPressed(LogicalKeyboardKey.f4)) {
           // print('FocusScope -> Focus ->F4:Handled');
           return KeyEventResult.handled;
         }
         if (event.isKeyPressed(LogicalKeyboardKey.f5)) {
           return KeyEventResult.handled;
         }
         if(event.isKeyPressed(LogicalKeyboardKey.numpad3))
         {
           print('POS Home Page: digit 3 captured');
           print('POS Home Page: digit 3 captured & ignored!!');
           return KeyEventResult.ignored;
         }
         if (event.isKeyPressed(LogicalKeyboardKey.f6)) {
           return KeyEventResult.handled;
         }
         if (event.isKeyPressed(LogicalKeyboardKey.f7)) {
           return KeyEventResult.handled;
         }
         if (event.isKeyPressed(LogicalKeyboardKey.f8)) {
           // print('PointOfSale -> Barcode Input Field Has Focsus -> ' + te.hasFocus.toString());
           // if(productBarcodeInputFocusNode.hasFocus)
           // {
           //   Navigator.of(context).push<dynamic>(MaterialPageRoute(builder:(BuildContext context){
           //     return ShowStockOutwardInvoicesPOS();
           //   }
           //   ));
           // }
           return KeyEventResult.handled;
         }
         if (event.isKeyPressed(LogicalKeyboardKey.f9)) {
           // Navigator.of(context).push<dynamic>(MaterialPageRoute(builder:(BuildContext context){
           //   return ShowCustomers();
           // }
           // ));
           return KeyEventResult.handled;
         }
         if (event.isKeyPressed(LogicalKeyboardKey.f10)) {
           return KeyEventResult.handled;
         }
         if(event.isKeyPressed(LogicalKeyboardKey.f11)){
           print('PointOfSale -> F11 Captured');

           return KeyEventResult.handled;
         }
         if (event.isKeyPressed(LogicalKeyboardKey.f12)) {
           return KeyEventResult.handled;
         }
         if (event.isKeyPressed(LogicalKeyboardKey.arrowDown)) {

           if(searchTextInputFocusNode.hasFocus)
           {
             if (ICProductBasicDetailsSearchResultDisplayList.length > 0)
             {
               FocusScope.of(context).requestFocus(textBasedSearchResultListFocusNode);
               highlightedPOSTextBasedSearchResultItemIndex = 0;
               setState(() {
                 scrollToTextSearchResultListItem(highlightedPOSTextBasedSearchResultItemIndex);
               });
             }
           }

           if(textBasedSearchResultListFocusNode.hasFocus)
           {
             print('FocusScope:_scrollablePositionedListFocusNode.hasFocus:' + textBasedSearchResultListFocusNode.hasFocus.toString());

             if (ICProductBasicDetailsSearchResultDisplayList.length > 0)
             {
               highlightedPOSTextBasedSearchResultItemIndex = highlightedPOSTextBasedSearchResultItemIndex + 1;
               if (highlightedPOSTextBasedSearchResultItemIndex == ICProductBasicDetailsSearchResultDisplayList.length) {
                 highlightedPOSTextBasedSearchResultItemIndex = 0;
               }
               setState(() {
                 scrollToTextSearchResultListItem(highlightedPOSTextBasedSearchResultItemIndex);
               });
             }
           }

           // if(productBarcodeInputFocusNode.hasFocus)
           // {
           //   setState(() {
           //     FocusScope.of(context).requestFocus(addProductWithBarCodeButtonFocusNode);
           //   });
           // }
           // if(addProductWithBarCodeButtonFocusNode.hasFocus)
           // {
           //   setState(() {
           //     FocusScope.of(context).requestFocus(addProductWithoutBarCodeButtonFocusNode);
           //   });
           // }
           // if(addProductWithoutBarCodeButtonFocusNode.hasFocus)
           // {
           //   setState(() {
           //     FocusScope.of(context).requestFocus(productBarcodeInputFocusNode);
           //   });
           // }
           return KeyEventResult.handled;
         }
         if (event.isKeyPressed(LogicalKeyboardKey.arrowUp)) {
           if(searchTextInputFocusNode.hasFocus)
           {
             if (ICProductBasicDetailsSearchResultDisplayList.length > 0)
             {
               FocusScope.of(context).requestFocus(textBasedSearchResultListFocusNode);
               highlightedPOSTextBasedSearchResultItemIndex = ICProductBasicDetailsSearchResultDisplayList.length - 1;
               setState(() {
                 scrollToTextSearchResultListItem(highlightedPOSTextBasedSearchResultItemIndex);
               });
             }
           }

           if(textBasedSearchResultListFocusNode.hasFocus)
           {
             print('FocusScope:_scrollablePositionedListFocusNode.hasFocus:' + textBasedSearchResultListFocusNode.hasFocus.toString());

             if (ICProductBasicDetailsSearchResultDisplayList.length > 0)
             {
               highlightedPOSTextBasedSearchResultItemIndex = highlightedPOSTextBasedSearchResultItemIndex - 1;
               if (highlightedPOSTextBasedSearchResultItemIndex < 0) {
                 highlightedPOSTextBasedSearchResultItemIndex = ICProductBasicDetailsSearchResultDisplayList.length - 1;
               }
               setState(() {
                 scrollToTextSearchResultListItem(highlightedPOSTextBasedSearchResultItemIndex);
               });
             }
           }
           // if(productBarcodeInputFocusNode.hasFocus)
           // {
           //   setState(() {
           //     FocusScope.of(context).requestFocus(addProductWithoutBarCodeButtonFocusNode);
           //   });
           // }
           // if(addProductWithoutBarCodeButtonFocusNode.hasFocus)
           // {
           //   setState(() {
           //     FocusScope.of(context).requestFocus(addProductWithBarCodeButtonFocusNode);
           //   });
           // }
           // if(addProductWithBarCodeButtonFocusNode.hasFocus)
           // {
           //   setState(() {
           //     FocusScope.of(context).requestFocus(productBarcodeInputFocusNode);
           //   });
           // }
           return KeyEventResult.handled;
         }
         if (event.isKeyPressed(LogicalKeyboardKey.tab)) {
           {
             // if(productBarcodeInputFocusNode.hasFocus)
             // {
             //   showSearchDialog();
             // }
             // if(addProductWithBarCodeButtonFocusNode.hasFocus)
             // {
             //   setState(() {
             //     FocusScope.of(context).requestFocus(addProductWithoutBarCodeButtonFocusNode);
             //     FocusScope.of(context).requestFocus(addProductWithoutBarCodeButtonFocusNode);
             //   });
             // }
             // if(addProductWithoutBarCodeButtonFocusNode.hasFocus)
             // {
             //   setState(() {
             //     FocusScope.of(context).requestFocus(productBarcodeInputFocusNode);
             //   });
             // }

             print('FocusScope -> Focus ->Tab:Handled');
             return KeyEventResult.handled;
           }
         }
         if (event.isKeyPressed(LogicalKeyboardKey.escape)) {
           // print('FocusScope -> Focus ->Escape:Handled');
           if(textBasedSearchResultListFocusNode.hasFocus)
             {
               if(ICProductBasicDetailsSearchResultDisplayList.length > 0)
                 {
                   if(highlightedPOSTextBasedSearchResultItemIndex == 0)
                     {
                       FocusScope.of(context).requestFocus(searchTextInputFocusNode);
                     }
                   else
                     {
                       highlightedPOSTextBasedSearchResultItemIndex = 0;
                       scrollToTextSearchResultListItem(highlightedPOSTextBasedSearchResultItemIndex);
                     }
                   setState(() {

                   });
                 }
             }
           return KeyEventResult.handled;
         }
         if (event.isKeyPressed(LogicalKeyboardKey.enter) ||
             event.isKeyPressed(LogicalKeyboardKey.numpadEnter)) {
           print('Enter Captured');
           // if (addProductWithBarCodeButtonFocusNode.hasFocus) {
           //   nextBarCode = imBarCodeToSearch;
           //   nextBarCodeAvailable = true;
           //
           //   newProductBarCodeAvailable = false;
           //   newProductBarCode = 'BARCODE';
           //   newProductNameAvailable = false;
           //   newProductPriceAvailable = false;
           //   Navigator.of(context).pop();
           //   Navigator.of(context).push<dynamic>(
           //       MaterialPageRoute<dynamic>(
           //           builder: (BuildContext context) {
           //             return AddProductWithBarcode();
           //           }));
           // }
           //
           // if (addProductWithoutBarCodeButtonFocusNode.hasFocus) {
           //   nextBarCode = imBarCodeToSearch;
           //   nextBarCodeAvailable = true;
           //
           //   newProductBarCodeAvailable = false;
           //   newProductBarCode = 'BARCODE';
           //   newProductNameAvailable = false;
           //   newProductPriceAvailable = false;
           //
           //   focusProductBarCodeButton = true;
           //   Navigator.of(context).pop();
           //   Navigator.of(context).push<dynamic>(
           //       MaterialPageRoute<dynamic>(
           //           builder: (BuildContext context) {
           //             return AddProductWithBarcode();
           //           }));
           // }

           return KeyEventResult.handled;
         }

         return KeyEventResult.ignored;
       },
    child:
    WillPopScope(
    onWillPop: () async {
    return false;
   },

          child:
          Scaffold(
            key:InventoryCleanerGlobalScaffoldKey,
            appBar:appBar,
            body:
            SingleChildScrollView(
              child: Column(children: [
                Row(
                  children: [
                    Expanded(
                      child: SizedBox(
                          width: MediaQuery.of(context).size.width,
                          height: appBar.preferredSize.height,
                          child:
                          RawKeyboardListener(
                            onKey:(key){
                            },
                            focusNode: textBasedSearchFormFieldFocusNode,
                            child: TextFormField(
                              focusNode: searchTextInputFocusNode,
                              controller: searchTextInputTextEditingController,
                              textCapitalization: TextCapitalization.characters,
                              keyboardType: TextInputType.text,
                              style: TextStyle(
                                fontFamily: 'Montserrat',
                                fontWeight: FontWeight.bold,
                                fontSize: 12.0,
                                color: Colors.black,
                              ),
                              autofocus: true,
                              textAlign: TextAlign.center,
                              cursorColor: Colors.black,
                              cursorWidth: 8.0,
                              decoration: InputDecoration(
                                  hintStyle: TextStyle(
                                      fontFamily: 'Montserrat',
                                      fontSize: 12.0,
                                      fontWeight: FontWeight.bold)),
                              onChanged: (value) {
                                setState(() {
                                  ICProductBasicDetailsAddNewProductEnabled = false;
                                });

                                if (value != null && value
                                    .toString()
                                    .length > 3) {
                                  // print(value);
                                  searchTextInput = value.toString();
                                  print('searchTextInput:' + searchTextInput);

                                  ICProductBasicDetailsSearchResultDisplayList = [];
                                  ICProductBasicDetailsSearchResultList = [];

                                  ICProductBasicDetailsSearchResultsInStockCount = 0;
                                  ICProductBasicDetailsSearchResultsOutOfStockCount = 0;

                                  ICProductBasicDetailsSearchResultInStockList = [];
                                  ICProductBasicDetailsSearchResultOutOfStockList = [];

                                  ICProductSKUToProductBasicDetailsMap.forEach((key,value) {
                                    if(
                                    value.productName != null && value.productName.toString().toLowerCase().contains(searchTextInput.toLowerCase())
                                        || value.productCategory != null && value.productCategory.toString().toLowerCase().contains(searchTextInput.toLowerCase())
                                        || value.productBrand != null && value.productBrand.toString().toLowerCase().contains(searchTextInput.toLowerCase())
                                        || value.productAvailability != null && value.productAvailability.toString().toLowerCase().contains(searchTextInput.toLowerCase())
                                        || value.productSKU != null && value.productSKU.toString().toLowerCase().contains(searchTextInput.toLowerCase())
                                        || value.productBarCode != null && value.productBarCode.toString().toLowerCase().contains(searchTextInput.toLowerCase())
                                    )
                                    {
                                      ICProductBasicDetailsSearchResultList.add(value);

                                      if(value.productAvailability == 'IN-STOCK')
                                      {
                                        ICProductBasicDetailsSearchResultsInStockCount = ICProductBasicDetailsSearchResultsInStockCount + 1;
                                        ICProductBasicDetailsSearchResultInStockList.add(value);
                                      }
                                      if(value.productAvailability == 'OUT-OF-STOCK')
                                      {
                                        ICProductBasicDetailsSearchResultsOutOfStockCount = ICProductBasicDetailsSearchResultsOutOfStockCount + 1;
                                        ICProductBasicDetailsSearchResultOutOfStockList.add(value);
                                      }
                                    }
                                  });


                                  ICProductBasicDetailsSearchResultDisplayList = ICProductBasicDetailsSearchResultList;
                                  ICProductBasicDetailsSearchResultsStockCount = ICProductBasicDetailsSearchResultList.length;
                                  print(ICProductBasicDetailsSearchResultList.length);

                                  ICProductBasicDetailsSearchResultsShowAll = true;
                                  ICProductBasicDetailsSearchResultsShowInStock = false;
                                  ICProductBasicDetailsSearchResultsShowOutOfStock = false;

                                  highlightedPOSTextBasedSearchResultItemIndex = 0;


                                  // searchTextInput = '';
                                  // searchTextInputTextEditingController
                                  //     .clear();
                                  // FocusScope.of(context)
                                  //     .requestFocus(
                                  //     searchTextInputFocusNode);
                                  //
                                  // if (ICProductBasicDetailsSearchResultDisplayList.length > 1) {
                                  //   highlightedPOSTextBasedSearchResultItemIndex = 0;
                                  //   scrollToTextSearchResultListItem(highlightedPOSTextBasedSearchResultItemIndex);
                                  // }

                                  print('InventoryCleaner -> Search Result -> Total Stock Count :' + ICProductBasicDetailsStockCount.toString());
                                  print('InventoryCleaner -> Search Result -> In-Stock Count ->' + ICProductBasicDetailsInStockCount.toString());
                                  print('InventoryCleaner -> Search Result -> Out-Of-Stock Count :' + ICProductBasicDetailsOutOfStockCount.toString());
                                  print('InventoryCleaner -> Search Result -> Search Results Total Stock Count :' + ICProductBasicDetailsSearchResultsStockCount.toString());
                                  print('InventoryCleaner -> Search Result -> Search Results In-Stock Count :' + ICProductBasicDetailsSearchResultsInStockCount.toString());
                                  print('InventoryCleaner -> Search Result -> Search Results Out-Of-Stock Count :' + ICProductBasicDetailsSearchResultsOutOfStockCount.toString());

                                  if(ICProductBasicDetailsSearchResultDisplayList.isEmpty)
                                    {
                                      ICProductBasicDetailsAddNewProductEnabled = true;
                                    }

                                    setState(() {
                                    });
                                }
                                else {

                                  print('Entered Text / Info is insufficient for search. Please enter more info.');

                                  ICProductBasicDetailsSearchResultList = ICProductBasicDetailsList;
                                  ICProductBasicDetailsSearchResultDisplayList = ICProductBasicDetailsSearchResultList;

                                  ICProductBasicDetailsSearchResultsStockCount = ICProductBasicDetailsStockCount;
                                  ICProductBasicDetailsSearchResultsInStockCount = ICProductBasicDetailsInStockCount;
                                  ICProductBasicDetailsSearchResultsOutOfStockCount = ICProductBasicDetailsOutOfStockCount;

                                  // searchTextInput = '';
                                  // searchTextInputTextEditingController
                                  //     .clear();
                                  // FocusScope.of(context)
                                  //     .requestFocus(
                                  //     searchTextInputFocusNode);
                                  //
                                  // if (ICProductBasicDetailsSearchResultDisplayList.length > 1) {
                                  //   highlightedPOSTextBasedSearchResultItemIndex = 0;
                                  //   scrollToTextSearchResultListItem(highlightedPOSTextBasedSearchResultItemIndex);
                                  // }

                                  ICProductBasicDetailsAddNewProductEnabled = true;
                                  setState(() {
                                  });
                                }
                              },
                              onFieldSubmitted: (value) {
                                if (value != null && value
                                    .toString()
                                    .length > 3) {
                                  // print(value);
                                  searchTextInput = value.toString();
                                  print('searchTextInput:' + searchTextInput);

                                  ICProductBasicDetailsSearchResultDisplayList = [];
                                  ICProductBasicDetailsSearchResultList = [];

                                  ICProductBasicDetailsSearchResultsInStockCount = 0;
                                  ICProductBasicDetailsSearchResultsOutOfStockCount = 0;

                                  ICProductBasicDetailsSearchResultInStockList = [];
                                  ICProductBasicDetailsSearchResultOutOfStockList = [];

                                  ICProductSKUToProductBasicDetailsMap.forEach((key,value) {
                                    if(
                                    value.productName != null && value.productName.toString().toLowerCase().contains(searchTextInput.toLowerCase())
                                        || value.productCategory != null && value.productCategory.toString().toLowerCase().contains(searchTextInput.toLowerCase())
                                        || value.productBrand != null && value.productBrand.toString().toLowerCase().contains(searchTextInput.toLowerCase())
                                        || value.productAvailability != null && value.productAvailability.toString().toLowerCase().contains(searchTextInput.toLowerCase())
                                        || value.productSKU != null && value.productSKU.toString().toLowerCase().contains(searchTextInput.toLowerCase())
                                        || value.productBarCode != null && value.productBarCode.toString().toLowerCase().contains(searchTextInput.toLowerCase())
                                    )
                                    {
                                      ICProductBasicDetailsSearchResultList.add(value);

                                      if(value.productAvailability == 'IN-STOCK')
                                      {
                                        ICProductBasicDetailsSearchResultsInStockCount = ICProductBasicDetailsSearchResultsInStockCount + 1;
                                        ICProductBasicDetailsSearchResultInStockList.add(value);
                                      }
                                      if(value.productAvailability == 'OUT-OF-STOCK')
                                      {
                                        ICProductBasicDetailsSearchResultsOutOfStockCount = ICProductBasicDetailsSearchResultsOutOfStockCount + 1;
                                        ICProductBasicDetailsSearchResultOutOfStockList.add(value);
                                      }
                                    }
                                  });


                                  ICProductBasicDetailsSearchResultDisplayList = ICProductBasicDetailsSearchResultList;
                                  ICProductBasicDetailsSearchResultsStockCount = ICProductBasicDetailsSearchResultList.length;
                                  print(ICProductBasicDetailsSearchResultList.length);

                                  ICProductBasicDetailsSearchResultsShowAll = true;
                                  ICProductBasicDetailsSearchResultsShowInStock = false;
                                  ICProductBasicDetailsSearchResultsShowOutOfStock = false;

                                  highlightedPOSTextBasedSearchResultItemIndex = 0;


                                  // searchTextInput = '';
                                  // searchTextInputTextEditingController
                                  //     .clear();
                                  // FocusScope.of(context)
                                  //     .requestFocus(
                                  //     searchTextInputFocusNode);
                                  //
                                  // if (ICProductBasicDetailsSearchResultDisplayList.length > 1) {
                                  //   highlightedPOSTextBasedSearchResultItemIndex = 0;
                                  //   scrollToTextSearchResultListItem(highlightedPOSTextBasedSearchResultItemIndex);
                                  // }

                                  print('InventoryCleaner -> Search Result -> Total Stock Count :' + ICProductBasicDetailsStockCount.toString());
                                  print('InventoryCleaner -> Search Result -> In-Stock Count ->' + ICProductBasicDetailsInStockCount.toString());
                                  print('InventoryCleaner -> Search Result -> Out-Of-Stock Count :' + ICProductBasicDetailsOutOfStockCount.toString());
                                  print('InventoryCleaner -> Search Result -> Search Results Total Stock Count :' + ICProductBasicDetailsSearchResultsStockCount.toString());
                                  print('InventoryCleaner -> Search Result -> Search Results In-Stock Count :' + ICProductBasicDetailsSearchResultsInStockCount.toString());
                                  print('InventoryCleaner -> Search Result -> Search Results Out-Of-Stock Count :' + ICProductBasicDetailsSearchResultsOutOfStockCount.toString());

                                  if(ICProductBasicDetailsSearchResultDisplayList.isEmpty)
                                  {
                                    ICProductBasicDetailsAddNewProductEnabled = true;
                                  }

                                  setState(() {
                                  });
                                }
                                else {

                                  print('Entered Text / Info is insufficient for search. Please enter more info.');

                                  ICProductBasicDetailsSearchResultList = ICProductBasicDetailsList;
                                  ICProductBasicDetailsSearchResultDisplayList = ICProductBasicDetailsSearchResultList;

                                  ICProductBasicDetailsSearchResultsStockCount = ICProductBasicDetailsStockCount;
                                  ICProductBasicDetailsSearchResultsInStockCount = ICProductBasicDetailsInStockCount;
                                  ICProductBasicDetailsSearchResultsOutOfStockCount = ICProductBasicDetailsOutOfStockCount;

                                  // searchTextInput = '';
                                  // searchTextInputTextEditingController
                                  //     .clear();
                                  // FocusScope.of(context)
                                  //     .requestFocus(
                                  //     searchTextInputFocusNode);
                                  //
                                  // if (ICProductBasicDetailsSearchResultDisplayList.length > 1) {
                                  //   highlightedPOSTextBasedSearchResultItemIndex = 0;
                                  //   scrollToTextSearchResultListItem(highlightedPOSTextBasedSearchResultItemIndex);
                                  // }

                                  ICProductBasicDetailsAddNewProductEnabled = true;
                                  setState(() {
                                  });
                                }
                              },
                            ),
                          )
                      ),
                    ),
                    if(!kIsWeb)
                      Expanded(
                      child:Padding(
                        padding: EdgeInsets.all(8.0),
                        child:
                        Container(
                            child:
                            Row(
                              children: [
                            IconButton(
                            icon:Icon(Icons.photo_camera_rounded),
                          onPressed: (){
                            Navigator.of(context).push<dynamic>(
                                MaterialPageRoute<dynamic>(
                                    builder: (BuildContext context) {
                                      return const BarCodeScanner();
                                    })).then((dynamic value) {
                              if (kDebugMode) {
                                print(value);
                              }
                              if (value != null && value
                                  .toString()
                                  .length > 3) {
                                // print(value);
                                searchTextInput = value.toString();
                                print('searchTextInput:' + searchTextInput);

                                ICProductBasicDetailsSearchResultDisplayList = [];
                                ICProductBasicDetailsSearchResultList = [];

                                ICProductBasicDetailsSearchResultsInStockCount = 0;
                                ICProductBasicDetailsSearchResultsOutOfStockCount = 0;

                                ICProductBasicDetailsSearchResultInStockList = [];
                                ICProductBasicDetailsSearchResultOutOfStockList = [];

                                ICProductSKUToProductBasicDetailsMap.forEach((key,value) {
                                  if(
                                  value.productName != null && value.productName.toString().toLowerCase().contains(searchTextInput.toLowerCase())
                                      || value.productCategory != null && value.productCategory.toString().toLowerCase().contains(searchTextInput.toLowerCase())
                                      || value.productBrand != null && value.productBrand.toString().toLowerCase().contains(searchTextInput.toLowerCase())
                                      || value.productAvailability != null && value.productAvailability.toString().toLowerCase().contains(searchTextInput.toLowerCase())
                                      || value.productSKU != null && value.productSKU.toString().toLowerCase().contains(searchTextInput.toLowerCase())
                                      || value.productBarCode != null && value.productBarCode.toString().toLowerCase().contains(searchTextInput.toLowerCase())
                                  )
                                  {
                                    ICProductBasicDetailsSearchResultList.add(value);

                                    if(value.productAvailability == 'IN-STOCK')
                                    {
                                      ICProductBasicDetailsSearchResultsInStockCount = ICProductBasicDetailsSearchResultsInStockCount + 1;
                                      ICProductBasicDetailsSearchResultInStockList.add(value);
                                    }
                                    if(value.productAvailability == 'OUT-OF-STOCK')
                                    {
                                      ICProductBasicDetailsSearchResultsOutOfStockCount = ICProductBasicDetailsSearchResultsOutOfStockCount + 1;
                                      ICProductBasicDetailsSearchResultOutOfStockList.add(value);
                                    }
                                  }
                                });

                                if(ICProductBasicDetailsSearchResultList.isNotEmpty) {
                                  ICProductBasicDetailsSearchResultDisplayList =
                                      ICProductBasicDetailsSearchResultList;

                                  ICProductBasicDetailsSearchResultsStockCount =
                                      ICProductBasicDetailsSearchResultList.length;
                                  print(
                                      ICProductBasicDetailsSearchResultList.length);

                                  ICProductBasicDetailsSearchResultsShowAll = true;
                                  ICProductBasicDetailsSearchResultsShowInStock =
                                  false;
                                  ICProductBasicDetailsSearchResultsShowOutOfStock =
                                  false;

                                  highlightedPOSTextBasedSearchResultItemIndex = 0;


                                  // searchTextInput = '';
                                  // searchTextInputTextEditingController
                                  //     .clear();
                                  // FocusScope.of(context)
                                  //     .requestFocus(
                                  //     searchTextInputFocusNode);
                                  //
                                  // if (ICProductBasicDetailsSearchResultDisplayList.length > 1) {
                                  //   highlightedPOSTextBasedSearchResultItemIndex = 0;
                                  //   scrollToTextSearchResultListItem(highlightedPOSTextBasedSearchResultItemIndex);
                                  // }

                                  print(
                                      'InventoryCleaner -> Search Result -> Total Stock Count :' +
                                          ICProductBasicDetailsStockCount
                                              .toString());
                                  print(
                                      'InventoryCleaner -> Search Result -> In-Stock Count ->' +
                                          ICProductBasicDetailsInStockCount
                                              .toString());
                                  print(
                                      'InventoryCleaner -> Search Result -> Out-Of-Stock Count :' +
                                          ICProductBasicDetailsOutOfStockCount
                                              .toString());
                                  print(
                                      'InventoryCleaner -> Search Result -> Search Results Total Stock Count :' +
                                          ICProductBasicDetailsSearchResultsStockCount
                                              .toString());
                                  print(
                                      'InventoryCleaner -> Search Result -> Search Results In-Stock Count :' +
                                          ICProductBasicDetailsSearchResultsInStockCount
                                              .toString());
                                  print(
                                      'InventoryCleaner -> Search Result -> Search Results Out-Of-Stock Count :' +
                                          ICProductBasicDetailsSearchResultsOutOfStockCount
                                              .toString());

                                  setState(() {});
                                }
                                else
                                {
                                  ICProductBasicDetailsAddNewProductEnabled = true;
                                  setState(() {

                                  });
                                }
                              }
                              else {

                                print('Entered Text / Info is insufficient for search. Please enter more info.');

                                ICProductBasicDetailsSearchResultList = ICProductBasicDetailsList;
                                ICProductBasicDetailsSearchResultDisplayList = ICProductBasicDetailsSearchResultList;

                                ICProductBasicDetailsSearchResultsStockCount = ICProductBasicDetailsStockCount;
                                ICProductBasicDetailsSearchResultsInStockCount = ICProductBasicDetailsInStockCount;
                                ICProductBasicDetailsSearchResultsOutOfStockCount = ICProductBasicDetailsOutOfStockCount;


                                ICProductBasicDetailsAddNewProductEnabled = true;
                                setState(() {

                                });

                                setState(() {
                                });
                              }
                            });
                          },
                        ),
                            IconButton(
                              icon:Icon(Icons.add_business_outlined),
                              onPressed: (){
                                Navigator.of(context).pop();
                                Navigator.of(context).push<dynamic>(
                                    MaterialPageRoute<dynamic>(
                                        builder: (BuildContext context) {
                                          return AddNewProduct();
                                        }));
                              },
                            )
                          ],
                            )

                            ),
                          ),
                        ),
                  ],
                ),
                SizedBox(
                  width: MediaQuery.of(context).size.width,
                  height: appBar.preferredSize.height / 2,
                  child: Row(
                    children: [
                      Expanded(
                        child: InkWell(
                          onTap:(){
                            if(kDebugMode)
                              {
                                print('show ALL products');
                              }
                            setState(() {
                              ICProductBasicDetailsSearchResultDisplayList = ICProductBasicDetailsSearchResultList;
                              ICProductBasicDetailsSearchResultsShowInStock = false;
                              ICProductBasicDetailsSearchResultsShowOutOfStock = false;
                              ICProductBasicDetailsSearchResultsShowAll = true;
                            });

                          },
                          child: Container(
                            margin: const EdgeInsets.all(2.0),
                            decoration: BoxDecoration(
                                color:(ICProductBasicDetailsSearchResultsShowAll?Colors.blue:Colors.white),
                                borderRadius:
                                const BorderRadius.all(Radius.circular(5.0)),
                                border: Border.all(color: Colors.blueGrey)),
                            child:Row(
                            children: [
                                Expanded(child: Icon(Icons.battery_full_sharp,color:Colors.red)),
                                Expanded(
                                  // child: Text(ICProductBasicDetailsSearchResultsStockCount.toString(),
                                  child: Text(ICProductBasicDetailsSearchResultsStockCount.toString(),
                                    style: const TextStyle(
                                    fontFamily: 'Montserrat',
                                    color: Colors.red,
                                    fontWeight: FontWeight.bold,
                                    backgroundColor: Colors.white,
                                  ),),
                                ),
                                  ]
                                ),
                          ),
                        ),
                      ),
                      Expanded(
                  child: InkWell(
                    onTap:(){
                      if(kDebugMode)
                      {
                        print('Showing IN-STOCK products');
                      }
                      setState(() {
                        ICProductBasicDetailsSearchResultDisplayList = ICProductBasicDetailsSearchResultInStockList;
                        ICProductBasicDetailsSearchResultsShowInStock = true;
                        ICProductBasicDetailsSearchResultsShowOutOfStock = false;
                        ICProductBasicDetailsSearchResultsShowAll = false;
                      });
                    },
                    child: Container(
                        margin: const EdgeInsets.all(2.0),
                        decoration: BoxDecoration(
                            color:(ICProductBasicDetailsSearchResultsShowInStock?Colors.blue:Colors.white),
                            border: Border.all(color: Colors.blueGrey)),
                        child:Row(
                          children: [
                          Expanded(child: Icon(Icons.check_box_outlined,color:Colors.red)),
                          Expanded(
                            // child: Text(ICProductBasicDetailsSearchResultsInStockCount.toString(),  style: const TextStyle(
                              child: Text(ICProductBasicDetailsSearchResultsInStockCount.toString(),  style: const TextStyle(
                              fontFamily: 'Montserrat',
                              color: Colors.red,
                              fontWeight: FontWeight.bold,
                              backgroundColor: Colors.white,
                            ),),
                          ),
                          ])),
                  ),
                  ),
                      Expanded(
                        child: InkWell(
                          onTap:(){
                            if(kDebugMode)
                              {
                                print('Show OUT-OF-STOCK products');
                              }
                            setState(() {
                              ICProductBasicDetailsSearchResultDisplayList = ICProductBasicDetailsSearchResultOutOfStockList;
                              ICProductBasicDetailsSearchResultsShowInStock = false;
                              ICProductBasicDetailsSearchResultsShowOutOfStock = true;
                              ICProductBasicDetailsSearchResultsShowAll = false;
                            });
                          },
                          child: Container(
                              margin: const EdgeInsets.all(2.0),
                              decoration: BoxDecoration(
                                  color:(ICProductBasicDetailsSearchResultsShowOutOfStock?Colors.blue:Colors.white),
                                  borderRadius:
                                  const BorderRadius.all(Radius.circular(5.0)),
                                  border: Border.all(color: Colors.blueGrey)),
                              child:Row(
                                children: [
                                Expanded(child: Icon(Icons.close,color:Colors.red)),
                                Expanded(
                                  // child: Text(ICProductBasicDetailsSearchResultsOutOfStockCount.toString(),  style: const TextStyle(
                                  child: Text(ICProductBasicDetailsSearchResultsOutOfStockCount.toString(),  style: const TextStyle(
                                    fontFamily: 'Montserrat',
                                    color: Colors.red,
                                    fontWeight: FontWeight.bold,
                                    backgroundColor: Colors.white,
                                  ),),
                                )
                              ])),
                        ),
                      ),
                    ],
                  ),
                ),
                if(!ICProductBasicDetailsAddNewProductEnabled)
                SizedBox(
                  height: MediaQuery.of(context).size.height - (appBar.preferredSize.height * 4),
                  child: RawKeyboardListener
                    (
                    focusNode: textBasedSearchResultListFocusNode,
                    onKey: null,
                    child: ScrollablePositionedList.builder(
                        itemScrollController: textSearchResultItemScrollController,
                        itemPositionsListener: textSearchResultItemPositionsListener,
                        scrollOffsetController: textSearchResultScrollOffsetController,
                        reverse: false,
                        initialScrollIndex: 0,
                        scrollDirection: Axis.vertical,
                        itemCount: ICProductBasicDetailsSearchResultDisplayList.length,
                        itemBuilder: (BuildContext context, int index) {
                          return
                            // InkWell(
                            //   focusColor: Colors.blue,
                            //   hoverColor: Colors.blue,
                            //   onTap: (){
                            //     highlightedPOSTextBasedSearchResultItemIndex = index;
                            //     if(kDebugMode) {
                            //       print('clicked item $index');
                            //       print('Inkwell -> onTap ->Enter:Handled');
                            //     }
                            //   },
                            //   onDoubleTap: (){
                            //     highlightedPOSTextBasedSearchResultItemIndex = index;
                            //     if(kDebugMode) {
                            //       print('clicked item $index');
                            //       print('Inkwell -> onDoubleTap ->Enter:Handled');
                            //     }
                            //
                            //           Future<void> future = showModalBottomSheet(
                            //               context: context,
                            //               builder: (BuildContext context) {
                            //                 return BottomSheet(
                            //                     onClosing: () {
                            //
                            //                     },
                            //                     builder: (BuildContext context) {
                            //                       return ProductBasicDetailsUpdateRequestName();
                            //                     });
                            //               });
                            //           future.then((dynamic value) {
                            //             print(
                            //                 'Inventory Item Update Modal Bottom Sheet Returned:' +
                            //                     value
                            //                         .toString());
                            //                     FirebaseDatabase
                            //                       .instance
                            //                       .ref()
                            //                       .child('Stores/KisnaMart/Inventory/ProductBasicDetails')
                            //                       .child(ICProductBasicDetailsSearchResultDisplayList[index].productSKU.toString())
                            //                       .update(<String, String>{
                            //                   'Name':value.toString().toUpperCase()
                            //                   }).then((dynamic firebaseUpdateResult) {
                            //                     ICProductBasicDetailsSearchResultDisplayList[index].productName = value.toString().toUpperCase();
                            //                     print(
                            //                         'PRODUCT NAME UPDATE SUCCESSFUL :' +
                            //                             ICProductBasicDetailsSearchResultDisplayList[index].productSKU.toString());
                            //                     setState(() {
                            //
                            //                     });
                            //             });
                            //           });
                            //   },
                            //   child:
                              ElevatedButton(
                                onPressed:(){
                                  print('Outer Container Button Pressed');
                                },
                                child: Container(
                                  key: ICProductBasicDetailsDisplayListItemKeys[index],
                                  margin: const EdgeInsets.all(2.0),
                                  decoration: BoxDecoration(
                                      color: (highlightedPOSTextBasedSearchResultItemIndex == index && textBasedSearchResultListFocusNode.hasFocus)
                                          ? Colors.lightGreen:((highlightedPOSTextBasedSearchResultItemIndex == index && searchTextInputFocusNode.hasFocus)?Colors.blue:Colors.white),
                                      // color:(textBasedSearchResultListFocusNode.hasFocus && highlightedPOSTextBasedSearchResultItemIndex == index) ? Colors.green:Colors.blue,
                                      borderRadius:
                                      const BorderRadius.all(Radius.circular(5.0)),
                                      border: Border.all(color: Colors.blueGrey)),
                                  child: Column(
                                    children: [
                                      SizedBox(
                                        height: appBar.preferredSize.height * 3,
                                        child: Row(
                                            children: <Widget>[
                                              Expanded(
                                                flex: 4,
                                                child:
                                                Stack(
                                                  children: <Widget>[
                                                    Padding(
                                                      padding: const EdgeInsets.all(8.0),
                                                      child: InkWell(
                                                        onDoubleTap: (){

                                                        },

                                                        child: Container(
                                                          //margin: new EdgeInsets.only(left: 46.0),
                                                          decoration: BoxDecoration(
                                                            shape: BoxShape.rectangle,
                                                            color: new Color(0xFFFFFFFF),
                                                            borderRadius:
                                                            BorderRadius.circular(8.0),
                                                            image: DecorationImage(
                                                              image: NetworkImage(
                                                                  ICProductBasicDetailsSearchResultDisplayList[index]
                                                                      .productImageURL),
                                                              fit: BoxFit.contain,
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                    Positioned(
                                                      right:0,
                                                      child: Container(
                                                        color:Colors.yellow,
                                                        child: Text(
                                                          "\u20B9${ICProductBasicDetailsSearchResultDisplayList[index]
                                                              .productPrice}",
                                                          maxLines: 4,
                                                          style: const TextStyle(
                                                              color: Colors.black,
                                                              fontSize: 18.0,
                                                              fontWeight: FontWeight.bold,
                                                              fontFamily: "Montserrat"),
                                                        ),
                                                      ),
                                                    ),
                                                    Positioned(
                                                      right:0,
                                                      bottom:0,
                                                      child: Container(
                                                        color:Colors.yellow,
                                                        child: (ICProductBasicDetailsSearchResultDisplayList[index].productAvailability == 'IN-STOCK')?
                                                                                  Icon(Icons.check_circle,color:Colors.green):
                                                                                  Icon(Icons.close,color:Colors.red),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              // Expanded(
                                              //   flex: 4,
                                              //   child: Padding(
                                              //     padding: const EdgeInsets.all(8.0),
                                              //     child: Container(
                                              //       //margin: new EdgeInsets.only(left: 46.0),
                                              //       decoration: BoxDecoration(
                                              //         shape: BoxShape.rectangle,
                                              //         borderRadius:
                                              //         BorderRadius.circular(8.0),
                                              //         image: DecorationImage(
                                              //           image: NetworkImage(ICProductBasicDetailsSearchResultList[index].productImageURL),
                                              //           fit: BoxFit.contain,
                                              //         ),
                                              //       ),
                                              //     ),
                                              //   ),
                                              // ),
                                              Expanded(
                                                flex: 8,
                                                child: Column(children: <Widget>[
                                                  Expanded(
                                                    flex: 4,

                                                    child:
                                                    Row(
                                                        children:[
                                                          Expanded(
                                                            flex:8,
                                                            child: Padding(
                                                            padding:
                                                              const EdgeInsets.all(2.0),
                                                              child:
                                                              Container(
                                                              width: MediaQuery.of(context).size.width,
                                                              child: ElevatedButton(
                                                              onPressed:(){
                                                                print('Name Buttong Clicked!!');

                                                              },
                                                              child: Text(
                                                                ICProductBasicDetailsSearchResultDisplayList[index].productName.toUpperCase(),
                                                                maxLines: 3,
                                                                style: const TextStyle(
                                                                    color: Colors.black,
                                                                    fontSize: 12.0,
                                                                    fontWeight: FontWeight.bold,
                                                                    fontFamily: "Montserrat"),
                                                              ),
                                                            ),
                                                          ),
                                                            )
                                                          ),
                                                          Expanded(
                                                            flex:2,
                                                            child:
                                                            Center(
                                                              child: IconButton(
                                                                icon:Icon(Icons.delete_outline),
                                                                onPressed: (){
                                                                  showDialog(
                                                                    context: context,
                                                                    barrierDismissible: false,
                                                                    builder: (BuildContext context) {
                                                                      return AlertDialog(
                                                                        title: Text(ICProductBasicDetailsSearchResultDisplayList[index].productName),
                                                                        content: Text('DELETE FOREVER?'),
                                                                        actions: <Widget>[
                                                                          ElevatedButton(
                                                                              child: const Text('YES'),
                                                                              onPressed: () {
                                                                                FirebaseDatabase
                                                                                    .instance
                                                                                    .ref()
                                                                                    .child('Stores/KisnaMart/Inventory/ProductBasicDetails')
                                                                                    .child(ICProductBasicDetailsSearchResultDisplayList[index].productSKU.toString())
                                                                                    .remove()
                                                                                    .then((value) {

                                                                                      ICProductBasicDetails icProductBasicDetails = ICProductBasicDetailsSearchResultDisplayList[index];
                                                                                      ICProductBasicDetailsSearchResultDisplayList.removeAt(index);

                                                                                  ICProductSKUToProductBasicDetailsMap.remove(icProductBasicDetails.productSKU);
                                                                                  ICProductSKUToProductBasicDetailsMap.forEach((key, value) {
                                                                                    ICProductBasicDetailsList.add(value);
                                                                                  });

                                                                                  ICProductBasicDetailsInStockCount = ICProductBasicDetailsInStockCount - 1;
                                                                                  ICProductBasicDetailsOutOfStockCount = ICProductBasicDetailsOutOfStockCount - 1;

                                                                                  if(icProductBasicDetails.productAvailability == 'IN-STOCK')
                                                                                    {
                                                                                      ICProductBasicDetailsSearchResultsInStockCount = ICProductBasicDetailsSearchResultsInStockCount - 1;
                                                                                    }

                                                                                    if(icProductBasicDetails.productAvailability == 'OUT-OF-STOCK')
                                                                                    {
                                                                                      ICProductBasicDetailsSearchResultsOutOfStockCount = ICProductBasicDetailsSearchResultsOutOfStockCount - 1;
                                                                                    }

                                                                                    ICProductBasicDetailsSearchResultsStockCount = ICProductBasicDetailsSearchResultsStockCount - 1;

                                                                                  setState(() {

                                                                                  });
                                                                                  Navigator.of(context).pop();

                                                                                });
                                                                              }
                                                                          ),
                                                                          ElevatedButton(
                                                                              child: const Text('NO'),
                                                                              onPressed: () {
                                                                                Navigator.of(context).pop();
                                                                              }),
                                                                        ],
                                                                      );
                                                                    },
                                                                  );
                                                                },
                                                              ),
                                                            ),
                                                          )
                                                        ]
                                                    ),
                                                  ),
                                                  Expanded(
                                                    flex: 2,
                                                    child: SizedBox(
                                                      height: appBar.preferredSize.height,
                                                      child: Padding(
                                                          padding:
                                                          const EdgeInsets.all(2.0),
                                                          child:
                                                          Container(
                                                            width: MediaQuery.of(context).size.width,
                                                            child: ElevatedButton(
                                                              onPressed: (){
                                                                highlightedPOSTextBasedSearchResultItemIndex = index;
                                                                print('UPDATE CATEGORY BUTTON CLICKED');
                                                                print('SHOWING AVAILABLE CATEGORIES');
                                                                Future<void> future = showModalBottomSheet(
                                                                    context: context,
                                                                    builder: (BuildContext context) {
                                                                      return BottomSheet(
                                                                          onClosing: () {

                                                                          },
                                                                          builder: (BuildContext context) {
                                                                            return ProductBasicDetailsRequestPrice();
                                                                          });
                                                                    });
                                                                future.then((dynamic value) {
                                                                  print('Bottom Sheet Returned.');
                                                                  print('Selected Category From Bottom Sheet.');
                                                                  print(value.toString());
                                                                  print('Updating product with new Category');
                                                                  print('SKU being updated:' + ICProductBasicDetailsSearchResultDisplayList[index].productSKU.toString());
                                                                  FirebaseDatabase
                                                                      .instance
                                                                      .ref()
                                                                      .child(
                                                                      'Stores/KisnaMart/Inventory/ProductBasicDetails')
                                                                      .child(
                                                                      ICProductBasicDetailsSearchResultDisplayList[index]
                                                                          .productSKU
                                                                          .toString())
                                                                      .child(
                                                                      'Price')
                                                                      .set(
                                                                      value.toString().toUpperCase())
                                                                      .then((
                                                                      firebaseEventResult) {
                                                                    ICProductBasicDetailsSearchResultDisplayList[index]
                                                                        .productPrice = num.parse(value.toString());

                                                                    ICProductBasicDetails icProductBasicDetails = ICProductBasicDetailsSearchResultDisplayList[index];
                                                                    icProductBasicDetails.productPrice = num.parse(value.toString());

                                                                    ICProductSKUToProductBasicDetailsMap
                                                                        .remove(
                                                                        icProductBasicDetails
                                                                            .productSKU);
                                                                    ICProductSKUToProductBasicDetailsMap[icProductBasicDetails
                                                                        .productSKU] =
                                                                        icProductBasicDetails;

                                                                    ICProductBasicDetailsList = [];

                                                                    ICProductSKUToProductBasicDetailsMap
                                                                        .forEach((
                                                                        key,
                                                                        value) {
                                                                      ICProductBasicDetailsList
                                                                          .add(
                                                                          value);
                                                                    });

                                                                    FocusScope.of(context).requestFocus(textBasedSearchResultListFocusNode);
                                                                    scrollToTextSearchResultListItem(index);

                                                                    setState(() {
                                                                    });
                                                                  });
                                                                });
                                                              },
                                                              child: Text(
                                                                "${ICProductBasicDetailsSearchResultDisplayList[index].productPrice}",
                                                                style: const TextStyle(
                                                                  fontFamily:
                                                                  'Montserrat',
                                                                  color: Colors.black,
                                                                  fontWeight:
                                                                  FontWeight.bold,
                                                                  fontSize: 12.0,
                                                                ),
                                                              ),
                                                            ),
                                                          )),
                                                    ),
                                                  ),
                                                  Expanded(
                                                      flex: 2,
                                                      child:
                                                      Row(
                                                        children: [
                                                          Expanded(
                                                              flex: 2,
                                                              child: SizedBox(
                                                                height: appBar.preferredSize.height,
                                                                child: Padding(
                                                                  padding:
                                                                  const EdgeInsets.all(2.0),
                                                                  child: Container(
                                                                    decoration: BoxDecoration(
                                                                        shape: BoxShape.rectangle,
                                                                        borderRadius:
                                                                        BorderRadius.circular(
                                                                            4.0),
                                                                        border: Border.all(
                                                                            color: Colors.black),
                                                                        color: Colors.grey),
                                                                    child: Center(
                                                                      child: FittedBox(
                                                                        fit: BoxFit.contain,
                                                                        child: Text(
                                                                          "${ICProductBasicDetailsSearchResultDisplayList[index].productSKU}",
                                                                          style: const TextStyle(
                                                                            fontFamily:
                                                                            'Montserrat',
                                                                            color: Colors.black,
                                                                            fontWeight:
                                                                            FontWeight.bold,
                                                                            fontSize: 12.0,
                                                                          ),
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ),
                                                              )),
                                                          Expanded(
                                                              flex: 2,
                                                              child: SizedBox(
                                                                height: appBar.preferredSize.height,
                                                                child: Padding(
                                                                  padding:
                                                                  const EdgeInsets.all(2.0),
                                                                  child: Container(
                                                                    decoration: BoxDecoration(
                                                                        shape: BoxShape.rectangle,
                                                                        borderRadius:
                                                                        BorderRadius.circular(
                                                                            4.0),
                                                                        border: Border.all(
                                                                            color: Colors.black),
                                                                        color: Colors.grey),
                                                                    child: Center(
                                                                      child: FittedBox(
                                                                        fit: BoxFit.contain,
                                                                        child: Text(
                                                                          "${ICProductBasicDetailsSearchResultDisplayList[index].productBarCode}",
                                                                          style: const TextStyle(
                                                                            fontFamily:
                                                                            'Montserrat',
                                                                            color: Colors.black,
                                                                            fontWeight:
                                                                            FontWeight.bold,
                                                                            fontSize: 12.0,
                                                                          ),
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ),
                                                              )),
                                                        ],
                                                      )
                                                  ),
                                                  Expanded(
                                                      flex: 2,
                                                      child: SizedBox(
                                                        height: appBar.preferredSize.height,
                                                        child: Padding(
                                                          padding:
                                                          const EdgeInsets.all(2.0),
                                                          child:
                                                          Container(
                                                            width: MediaQuery.of(context).size.width,
                                                            child: ElevatedButton(
                                                              onPressed: (){
                                                                highlightedPOSTextBasedSearchResultItemIndex = index;
                                                                print('UPDATE CATEGORY BUTTON CLICKED');
                                                                print('SHOWING AVAILABLE CATEGORIES');
                                                                Future<void> future = showModalBottomSheet(
                                                                context: context,
                                                                builder: (BuildContext context) {
                                                                return BottomSheet(
                                                                onClosing: () {

                                                                },
                                                                builder: (BuildContext context) {
                                                                return ProductBasicDetailsSelectProductCategory();
                                                                });
                                                                });
                                                                future.then((dynamic value) {
                                                                  print('Bottom Sheet Returned.');
                                                                  print('Selected Category From Bottom Sheet.');
                                                                  print(value.toString());
                                                                  print('Updating product with new Category');
                                                                  print('SKU being updated:' + ICProductBasicDetailsSearchResultDisplayList[index].productSKU.toString());
                                                                  FirebaseDatabase
                                                                      .instance
                                                                      .ref()
                                                                      .child(
                                                                  'Stores/KisnaMart/Inventory/ProductBasicDetails')
                                                                      .child(
                                                                  ICProductBasicDetailsSearchResultDisplayList[index]
                                                                      .productSKU
                                                                      .toString())
                                                                      .child(
                                                                  'Category')
                                                                      .set(
                                                                  value.toString().toUpperCase())
                                                                      .then((
                                                                  firebaseEventResult) {
                                                                  ICProductBasicDetailsSearchResultDisplayList[index]
                                                                      .productCategory = value.toString().toUpperCase();

                                                                  ICProductBasicDetails icProductBasicDetails = ICProductBasicDetailsSearchResultDisplayList[index];
                                                                  icProductBasicDetails.productCategory = value.toString().toUpperCase();

                                                                  ICProductSKUToProductBasicDetailsMap
                                                                      .remove(
                                                                  icProductBasicDetails
                                                                      .productSKU);
                                                                  ICProductSKUToProductBasicDetailsMap[icProductBasicDetails
                                                                      .productSKU] =
                                                                  icProductBasicDetails;

                                                                  ICProductBasicDetailsList = [];

                                                                  ICProductSKUToProductBasicDetailsMap
                                                                      .forEach((
                                                                  key,
                                                                  value) {
                                                                  ICProductBasicDetailsList
                                                                      .add(
                                                                  value);
                                                                  });

                                                                  FocusScope.of(context).requestFocus(textBasedSearchResultListFocusNode);
                                                                  scrollToTextSearchResultListItem(index);

                                                                  setState(() {
                                                                  });
                                                                  });
                                                                  });
                                                                },
                                                              child: Text(
                                                                "${ICProductBasicDetailsSearchResultDisplayList[index].productCategory}",
                                                                style: const TextStyle(
                                                                  fontFamily:
                                                                  'Montserrat',
                                                                  color: Colors.black,
                                                                  fontWeight:
                                                                  FontWeight.bold,
                                                                  fontSize: 12.0,
                                                                ),
                                                              ),
                                                            ),
                                                          )),
                                                        ),
                                                      ),
                                                  Expanded(
                                                    flex: 2,
                                                    child: SizedBox(
                                                      height: appBar.preferredSize.height,
                                                      child: Padding(
                                                          padding:
                                                          const EdgeInsets.all(2.0),
                                                          child:
                                                          Container(
                                                            width: MediaQuery.of(context).size.width,
                                                            child: ElevatedButton(
                                                              onPressed: (){
                                                                highlightedPOSTextBasedSearchResultItemIndex = index;
                                                                print('UPDATE PRODUCT BUTTON CLICKED');
                                                                print('SHOWING AVAILABLE BRANDS');
                                                                Future<void> future = showModalBottomSheet(
                                                                    context: context,
                                                                    builder: (BuildContext context) {
                                                                      return BottomSheet(
                                                                          onClosing: () {

                                                                          },
                                                                          builder: (BuildContext context) {
                                                                            return ProductBasicDetailsSelectProductBrand();
                                                                          });
                                                                    });
                                                                future.then((dynamic value) {
                                                                  print('Bottom Sheet Returned.');
                                                                  print('Selected Brand From Bottom Sheet.');
                                                                  print(value.toString());
                                                                  print('Updating product with new Brand');
                                                                  print('SKU being updated:' + ICProductBasicDetailsSearchResultDisplayList[index].productSKU.toString());
                                                                  FirebaseDatabase
                                                                      .instance
                                                                      .ref()
                                                                      .child(
                                                                      'Stores/KisnaMart/Inventory/ProductBasicDetails')
                                                                      .child(
                                                                      ICProductBasicDetailsSearchResultDisplayList[index]
                                                                          .productSKU
                                                                          .toString())
                                                                      .child(
                                                                      'Brand')
                                                                      .set(
                                                                      value.toString().toUpperCase())
                                                                      .then((
                                                                      firebaseEventResult) {
                                                                    ICProductBasicDetailsSearchResultDisplayList[index]
                                                                        .productBrand = value.toString().toUpperCase();

                                                                    ICProductBasicDetails icProductBasicDetails = ICProductBasicDetailsSearchResultDisplayList[index];
                                                                    icProductBasicDetails.productBrand = value.toString().toUpperCase();

                                                                    ICProductSKUToProductBasicDetailsMap
                                                                        .remove(
                                                                        icProductBasicDetails
                                                                            .productSKU);
                                                                    ICProductSKUToProductBasicDetailsMap[icProductBasicDetails
                                                                        .productSKU] =
                                                                        icProductBasicDetails;

                                                                    ICProductBasicDetailsList = [];

                                                                    ICProductSKUToProductBasicDetailsMap
                                                                        .forEach((
                                                                        key,
                                                                        value) {
                                                                      ICProductBasicDetailsList
                                                                          .add(
                                                                          value);
                                                                    });

                                                                    FocusScope.of(context).requestFocus(textBasedSearchResultListFocusNode);
                                                                    scrollToTextSearchResultListItem(index);

                                                                    setState(() {
                                                                    });
                                                                  });
                                                                });
                                                              },
                                                              child: Text(
                                                                "${ICProductBasicDetailsSearchResultDisplayList[index].productBrand}",
                                                                style: const TextStyle(
                                                                  fontFamily:
                                                                  'Montserrat',
                                                                  color: Colors.black,
                                                                  fontWeight:
                                                                  FontWeight.bold,
                                                                  fontSize: 12.0,
                                                                ),
                                                              ),
                                                            ),
                                                          )),
                                                    ),
                                                  ),
                                                  Expanded(
                                                      flex: 2,
                                                      child: SizedBox(
                                                        height: appBar.preferredSize.height,
                                                        child: Padding(
                                                          padding:
                                                          const EdgeInsets.all(2.0),
                                                          child: Container(
                                                            decoration: BoxDecoration(
                                                                shape: BoxShape.rectangle,
                                                                borderRadius:
                                                                BorderRadius.circular(
                                                                    4.0),
                                                                border: Border.all(
                                                                    color: Colors.black),
                                                                color: Colors.grey),
                                                            child: Center(
                                                              child: FittedBox(
                                                                fit: BoxFit.contain,
                                                                child: Text(
                                                                  "${ICProductBasicDetailsSearchResultDisplayList[index].productAvailability}",
                                                                  style: const TextStyle(
                                                                    fontFamily:
                                                                    'Montserrat',
                                                                    color: Colors.black,
                                                                    fontWeight:
                                                                    FontWeight.bold,
                                                                    fontSize: 12.0,
                                                                  ),
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                      )),
                                                  if(ICProductBasicDetailsSearchResultDisplayList[index].productAvailability == 'IN-STOCK')
                                                    Expanded(
                                                        flex: 2,
                                                        child:
                                                        Container(
                                                          width: MediaQuery.of(context).size.width,
                                                          child: ElevatedButton(
                                                            onPressed: (){
                                                              print('BUTTON CLICKED: REMOVE FROM WATCHLIST?');
                                                              // showDialog(
                                                              //   context: context,
                                                              //   barrierDismissible: false,
                                                              //   builder: (BuildContext context) {
                                                              //     return AlertDialog(
                                                              //       title: Text(ICProductBasicDetailsSearchResultDisplayList[index].productName),
                                                              //       content: Text('REMOVE FROM WATCHLIST?'),
                                                              //       actions: <Widget>[
                                                              //         ElevatedButton(
                                                              //             child: const Text('YES'),
                                                              //             onPressed: () {
                                                              //               FirebaseDatabase
                                                              //                   .instance
                                                              //                   .ref()
                                                              //                   .child('Stores/KisnaMart/Inventory/ProductBasicDetails')
                                                              //                   .child(ICProductBasicDetailsSearchResultDisplayList[index].productSKU.toString())
                                                              //                   .child('Availability')
                                                              //                   .set('OUT-OF-STOCK')
                                                              //                   .then((value) {
                                                              //                     ICProductBasicDetailsSearchResultDisplayList[index]
                                                              //                                 .productAvailability =
                                                              //                             'OUT-OF-STOCK';
                                                              //
                                                              //                             ICProductBasicDetails icProductBasicDetails = ICProductBasicDetailsSearchResultList[index];
                                                              //                             icProductBasicDetails.productAvailability = 'OUT-OF-STOCK';
                                                              //
                                                              //                             ICProductSKUToProductBasicDetailsMap.remove(icProductBasicDetails.productSKU);
                                                              //                             ICProductSKUToProductBasicDetailsMap[icProductBasicDetails.productSKU] = icProductBasicDetails;
                                                              //                             ICProductSKUToProductBasicDetailsMap.forEach((key, value) {
                                                              //                             ICProductBasicDetailsList.add(value);
                                                              //                             });
                                                              //
                                                              //                             ICProductBasicDetailsInStockCount = ICProductBasicDetailsInStockCount - 1;
                                                              //                             ICProductBasicDetailsOutOfStockCount = ICProductBasicDetailsOutOfStockCount + 1;
                                                              //
                                                              //                             ICProductBasicDetailsSearchResultsInStockCount = ICProductBasicDetailsSearchResultsInStockCount - 1;
                                                              //                             ICProductBasicDetailsSearchResultsOutOfStockCount = ICProductBasicDetailsSearchResultsOutOfStockCount + 1;
                                                              //
                                                              //                         });
                                                              //                     Navigator.of(context).pop();
                                                              //                 },
                                                              //         ),
                                                              //         ElevatedButton(
                                                              //             child: const Text('NO'),
                                                              //             onPressed: () {
                                                              //               Navigator.of(context).pop();
                                                              //             }),
                                                              //       ],
                                                              //     );
                                                              //   },
                                                              // );

                                                              Future<void> future = showModalBottomSheet(
                                                                  context: context,
                                                                  builder: (BuildContext context) {
                                                                    return BottomSheet(
                                                                        onClosing: () {

                                                                        },
                                                                        builder: (BuildContext context) {
                                                                          return ConfirmInventoryItemUpdate();
                                                                        });
                                                                  });
                                                              future.then((dynamic value) {
                                                                print(
                                                                'Inventory Item Update Modal Bottom Sheet Returned:' +
                                                                value
                                                                    .toString());
                                                                bool clearCartEnabled = value;
                                                                if (clearCartEnabled) {
                                                                  print(
                                                                  'Clearing Cart');
                                                                  // playAddToCartSound();
                                                                  FirebaseDatabase
                                                                      .instance
                                                                      .ref()
                                                                      .child('Stores/KisnaMart/Inventory/ProductBasicDetails')
                                                                      .child(ICProductBasicDetailsSearchResultDisplayList[index].productSKU.toString())
                                                                      .child('Availability')
                                                                      .set('OUT-OF-STOCK')
                                                                      .then((value) {
                                                                        ICProductBasicDetailsSearchResultDisplayList[index]
                                                                            .productAvailability =
                                                                        'OUT-OF-STOCK';

                                                                        ICProductBasicDetails icProductBasicDetails = ICProductBasicDetailsSearchResultList[index];
                                                                        icProductBasicDetails.productAvailability = 'OUT-OF-STOCK';

                                                                        ICProductSKUToProductBasicDetailsMap.remove(icProductBasicDetails.productSKU);
                                                                        ICProductSKUToProductBasicDetailsMap[icProductBasicDetails.productSKU] = icProductBasicDetails;
                                                                        ICProductSKUToProductBasicDetailsMap.forEach((key, value) {
                                                                        ICProductBasicDetailsList.add(value);
                                                                        });

                                                                        ICProductBasicDetailsInStockCount = ICProductBasicDetailsInStockCount - 1;
                                                                        ICProductBasicDetailsOutOfStockCount = ICProductBasicDetailsOutOfStockCount + 1;

                                                                        ICProductBasicDetailsSearchResultsInStockCount = ICProductBasicDetailsSearchResultsInStockCount - 1;
                                                                        ICProductBasicDetailsSearchResultsOutOfStockCount = ICProductBasicDetailsSearchResultsOutOfStockCount + 1;
                                                                        FocusScope.of(context).requestFocus(searchTextInputFocusNode);
                                                                        setState(() {
                                                                        });
                                                                      });
                                                                }
                                                              });
                                                            },
                                                            child: Text(
                                                              "REMOVE FROM WATCHLIST?",
                                                              style: const TextStyle(
                                                                fontFamily:
                                                                'Montserrat',
                                                                color: Colors.black,
                                                                fontWeight:
                                                                FontWeight.bold,
                                                                fontSize: 12.0,
                                                              ),
                                                            ),
                                                          ),
                                                        )),
                                                  if(ICProductBasicDetailsSearchResultDisplayList[index].productAvailability == 'OUT-OF-STOCK')
                                                    Expanded(
                                                        flex: 2,
                                                       child:Container(
                                                            width: MediaQuery.of(context).size.width,
                                                            child: ElevatedButton(
                                                          onPressed: (){
                                                            print('BUTTON CLICKED: ADD TO WATCHLIST');
                                                            // showDialog(
                                                            //   context: context,
                                                            //   barrierDismissible: false,
                                                            //   builder: (BuildContext context) {
                                                            //     return AlertDialog(
                                                            //       title: Text(ICProductBasicDetailsSearchResultDisplayList[index].productName),
                                                            //       content: Text('ADD TO WATCHLIST?'),
                                                            //       actions: <Widget>[
                                                            //         ElevatedButton(
                                                            //             child: const Text('YES'),
                                                            //             onPressed: () {
                                                            //                   FirebaseDatabase
                                                            //                       .instance
                                                            //                       .ref()
                                                            //                       .child('Stores/KisnaMart/Inventory/ProductBasicDetails')
                                                            //                       .child(ICProductBasicDetailsSearchResultDisplayList[index].productSKU.toString())
                                                            //                       .child('Availability')
                                                            //                       .set('IN-STOCK')
                                                            //                       .then((value) {
                                                            //
                                                            //                     ICProductBasicDetailsSearchResultDisplayList[index]
                                                            //                               .productAvailability =
                                                            //                           'IN-STOCK';
                                                            //
                                                            //                           ICProductBasicDetails icProductBasicDetails = ICProductBasicDetailsSearchResultDisplayList[index];
                                                            //                           icProductBasicDetails.productAvailability = 'IN-STOCK';
                                                            //
                                                            //                           ICProductSKUToProductBasicDetailsMap.remove(icProductBasicDetails.productSKU);
                                                            //                           ICProductSKUToProductBasicDetailsMap[icProductBasicDetails.productSKU] = icProductBasicDetails;
                                                            //
                                                            //                           ICProductBasicDetailsInStockList = [];
                                                            //                           ICProductBasicDetailsOutOfStockList = [];
                                                            //
                                                            //                           ICProductSKUToProductBasicDetailsMap.forEach((key, value) {
                                                            //                               ICProductBasicDetailsList.add(value);
                                                            //
                                                            //                               if(value.productAvailability == 'IN-STOCK')
                                                            //                               {
                                                            //                                 ICProductBasicDetailsInStockList.add(icProductBasicDetails);
                                                            //                               }
                                                            //                               if(value.productAvailability == 'OUT-OF-STOCK')
                                                            //                               {
                                                            //                                 ICProductBasicDetailsOutOfStockList.add(icProductBasicDetails);
                                                            //                               }
                                                            //                           });
                                                            //
                                                            //                           ICProductBasicDetailsInStockCount = ICProductBasicDetailsInStockList.length;
                                                            //                           ICProductBasicDetailsOutOfStockCount = ICProductBasicDetailsOutOfStockList.length;
                                                            //
                                                            //                           ICProductBasicDetailsSearchResultsInStockCount = ICProductBasicDetailsSearchResultsInStockCount + 1;
                                                            //                           ICProductBasicDetailsSearchResultsOutOfStockCount = ICProductBasicDetailsSearchResultsOutOfStockCount - 1;
                                                            //
                                                            //                           setState(() {
                                                            //                             FocusScope.of(context).requestFocus(searchTextInputFocusNode);
                                                            //                           });
                                                            //                           Navigator.of(context).pop();
                                                            //
                                                            //                     });
                                                            //                   }
                                                            //             ),
                                                            //         ElevatedButton(
                                                            //             child: const Text('NO'),
                                                            //             onPressed: () {
                                                            //               Navigator.of(context).pop();
                                                            //             }),
                                                            //       ],
                                                            //     );
                                                            //   },
                                                            // );

                                                            Future<void> future = showModalBottomSheet(
                                                                context: context,
                                                                builder: (BuildContext context) {
                                                                  return BottomSheet(
                                                                      onClosing: () {

                                                                      },
                                                                      builder: (BuildContext context) {
                                                                        return ConfirmInventoryItemUpdate();
                                                                      });
                                                                });
                                                            future.then((dynamic value) {
                                                              print(
                                                                  'Inventory Item Update Modal Bottom Sheet Returned:' +
                                                                      value
                                                                          .toString());
                                                              bool clearCartEnabled = value;
                                                              if (clearCartEnabled) {
                                                                print(
                                                                    'Clearing Cart');
                                                                // playAddToCartSound();
                                                                FirebaseDatabase
                                                                    .instance
                                                                    .ref()
                                                                    .child(
                                                                    'Stores/KisnaMart/Inventory/ProductBasicDetails')
                                                                    .child(
                                                                    ICProductBasicDetailsSearchResultDisplayList[index]
                                                                        .productSKU
                                                                        .toString())
                                                                    .child(
                                                                    'Availability')
                                                                    .set(
                                                                    'IN-STOCK')
                                                                    .then((
                                                                    value) {
                                                                  ICProductBasicDetailsSearchResultDisplayList[index]
                                                                      .productAvailability =
                                                                  'IN-STOCK';

                                                                  ICProductBasicDetails icProductBasicDetails = ICProductBasicDetailsSearchResultDisplayList[index];
                                                                  icProductBasicDetails
                                                                      .productAvailability =
                                                                  'IN-STOCK';

                                                                  ICProductSKUToProductBasicDetailsMap
                                                                      .remove(
                                                                      icProductBasicDetails
                                                                          .productSKU);
                                                                  ICProductSKUToProductBasicDetailsMap[icProductBasicDetails
                                                                      .productSKU] =
                                                                      icProductBasicDetails;

                                                                  ICProductBasicDetailsInStockList =
                                                                  [];
                                                                  ICProductBasicDetailsOutOfStockList =
                                                                  [];

                                                                  ICProductSKUToProductBasicDetailsMap
                                                                      .forEach((
                                                                      key,
                                                                      value) {
                                                                    ICProductBasicDetailsList
                                                                        .add(
                                                                        value);

                                                                    if (value
                                                                        .productAvailability ==
                                                                        'IN-STOCK') {
                                                                      ICProductBasicDetailsInStockList
                                                                          .add(
                                                                          icProductBasicDetails);
                                                                    }
                                                                    if (value
                                                                        .productAvailability ==
                                                                        'OUT-OF-STOCK') {
                                                                      ICProductBasicDetailsOutOfStockList
                                                                          .add(
                                                                          icProductBasicDetails);
                                                                    }
                                                                  });

                                                                  ICProductBasicDetailsInStockCount =
                                                                      ICProductBasicDetailsInStockList
                                                                          .length;
                                                                  ICProductBasicDetailsOutOfStockCount =
                                                                      ICProductBasicDetailsOutOfStockList
                                                                          .length;

                                                                  ICProductBasicDetailsSearchResultsInStockCount =
                                                                      ICProductBasicDetailsSearchResultsInStockCount +
                                                                          1;
                                                                  ICProductBasicDetailsSearchResultsOutOfStockCount =
                                                                      ICProductBasicDetailsSearchResultsOutOfStockCount -
                                                                          1;

                                                                  FocusScope.of(context).requestFocus(searchTextInputFocusNode);
                                                                  setState(() {
                                                                  });
                                                                });
                                                              }
                                                            });
                                                          },
                                                            child: Text(
                                                              "ADD TO WATCHLIST",
                                                              style: const TextStyle(
                                                                fontFamily:
                                                                'Montserrat',
                                                                color: Colors.black,
                                                                fontWeight:
                                                                FontWeight.bold,
                                                                fontSize: 12.0,
                                                              ),
                                                            ),
                                                          ),
                                                        )),
                                                ],
                                                ),
                                              ),
                                            ]
                                        ),
                                      ),
                                    ],
                                  ),
                                // )
                          ),
                              );
                        }),
                  ),
                ),
                if(ICProductBasicDetailsAddNewProductEnabled)
                  SizedBox(
                    height: MediaQuery.of(context).size.height - (appBar.preferredSize.height * 4),
                    child:
                    Column(

    children: [
    Center(
    child: Text(
    searchTextInput,
    style: TextStyle(
    fontFamily: 'Montserrat',
    fontWeight: FontWeight.bold,
    ),
    ),
    ),
    Center(
    child: Text(
    'NO PRODUCT(S) IN SYSTEM',
    style: TextStyle(
    fontFamily: 'Montserrat',
    fontWeight: FontWeight.bold,
    ),
    textAlign: TextAlign.center,
    ),
    ),
    RawKeyboardListener(
    focusNode:addProductWithBarCodeButtonFocusNode,
    onKey: null,
    child: Container(
    padding: EdgeInsets.all(8.0),
    decoration: BoxDecoration(
    color: ((addProductWithBarCodeButtonFocusNode
        .hasFocus)
    ? Colors.blueGrey
        : Colors.white)),
    width: MediaQuery.of(context).size.width,
    child: ElevatedButton(
    // color: Colors.blue,
    // elevation: 4.0,
    onPressed: () {

    Navigator.of(context).pop();
    imProductFound = false;
    Navigator.of(context).push<dynamic>(
        MaterialPageRoute<dynamic>(
            builder:(BuildContext context){
              return InventoryManager();
            }
        )
    )  ;
    },
    child: Text(
    'ADD NEW PRODUCT',
    style: TextStyle(
    color: Colors.black,
    fontWeight: FontWeight.bold,
    fontFamily: 'Montserrat'),
    ),
    ),
    ),
    ),
    ],
    )

                  ),
              ]),
            ),
          ),
        )));
      }


}
