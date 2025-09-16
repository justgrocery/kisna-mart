import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:ansimart/point-of-sale.dart';
import 'package:ansimart/product-update-overwrite-price.dart';
import 'package:ansimart/request-and-get-string.dart';
import 'package:ansimart/single-product-stock-inward.dart';
import 'package:ansimart/update-product-select-product-brand.dart';
import 'package:ansimart/update-product-select-product-category.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';
import 'package:firebase_database/firebase_database.dart';
import 'category-product-update-request-name.dart';
import 'inventory-manager-show-product-stock-position.dart';
import 'main.dart';
import 'package:intl/intl.dart';

class TextBasedProductLookup extends StatefulWidget {
  final String title = "KIRANAWALA";

  const TextBasedProductLookup({super.key});

  @override
  _TextBasedProductLookupState createState() => _TextBasedProductLookupState();
}

class _TextBasedProductLookupState extends State<TextBasedProductLookup> {
  _TextBasedProductLookupState() : super();

  final GlobalKey<ScaffoldState> _key = GlobalKey();

  late AppBar appBar;

  final ItemScrollController textSearchResultScrollController = ItemScrollController();
  final ScrollOffsetController textSearchResultScrollOffsetController = ScrollOffsetController();
  final ItemPositionsListener textSearchResultPositionsListener = ItemPositionsListener.create();

  FocusNode textBasedSearchFormFieldFocusNode = FocusNode();
  FocusNode textBasedSearchResultListFocusNode = FocusNode();
  FocusNode searchTextInputFocusNode = FocusNode();
  // TextEditingController searchTextInputTextEditingController = TextEditingController();

  // String searchTextInput = '';
  // List<stockPositionProductDetails> imageLookupList = [];
  // List<stockPositionProductDetails> stockPositionTextSearchResultList = [];

  double newPrice = 0.0;

  @override
  void initState() {
    WidgetsFlutterBinding.ensureInitialized();
    super.initState();
    // inventoryManagerSearchMode = true;

    // searchTextInputTextEditingController.text = searchTextInput;
    // stockPositionTextSearchResultList = [];
    // stockPositionSKUToProductDetailsMap.forEach((key, value) {
    //   stockPositionTextSearchResultList.add(value);
    // });

    if(kIsWeb) {
      WidgetsBinding.instance?.addPostFrameCallback((_) {
        // print("Build Completed");
        if(pointOfSaleSearchMode || inventoryManagerSearchMode) {
          FocusScope.of(context).requestFocus(searchTextInputFocusNode);
        }
        else
          {
            FocusScope.of(context).requestFocus(textBasedSearchResultListFocusNode);
            scrollToItem(highlightedPOSTextBasedSearchResultItemIndex);
          }
      });
    }

  }

  @override
  void dispose() {
    // ServicesBinding.instance.keyboard.removeHandler(_onKey);
    super.dispose();
  }

  Future scrollToItem(int index) async {
    textSearchResultScrollController.scrollTo(index: index, duration: Duration(seconds: 1));
    // productBarcodeInputFocusNode.requestFocus();
  }



  Future<void> _onEventKey(RawKeyEvent event) async {
    return;
  }

  OverwritePrice()
  {
    print('ProductUpdateOptions:OverwritePrice');
    print('ProductUpdateOptions:OverwritePrice:New Price' + newPrice.toString());
    FirebaseDatabase.instance
        .ref()
        .child('stores')
        .child('KIRANAWALA_STORE_11')
        .child('products')
        .child(stockPositionProductSearchResult.productSKU.toString())
        .update(<String, dynamic>{
      'price': num.parse(newPrice.toString()),
    }).then((value) {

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

      stockPositionProductDetails l_stockPositionProductDetails = stockPositionProductDetails
        (
          stockPositionProductSearchResult
              .productName.toUpperCase(),
          double.parse(newPrice.toString()),
          int.parse(
              stockPositionProductSearchResult.productSKU.toString()),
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
              .productStatus.toUpperCase()
      );
      stockPositionBarCodeSearchResultsMap[
      int.parse(
          stockPositionProductSearchResult.productSKU.toString())] =
          l_stockPositionProductDetails;

      FirebaseDatabase.instance
          .ref()
          .child('stores')
          .child('KIRANAWALA_STORE_11')
          .child('stockPosition')
          .child(stockPositionProductSearchResult.productSKU.toString())
          .child('PriceUpdateLog')
          .child(DateFormat('yyyymmddHHmmssSSS').format(DateTime.now()).toString())
          .set({
        'PreviousPrice': stockPositionProductSearchResult.productPrice,
        'NewPrice': newPrice,
        'UpdateTimeStamp': DateFormat('dd-MMM-yyyy HH:mm:ss.SSS').format(DateTime.now()).toString(),
        'UpdateTimeStampAsMSE':DateTime.now().millisecondsSinceEpoch,
      }).then((value) {
        print('stockPosition Node udpated successfully with New Price.');
      });

      FirebaseDatabase.instance
          .ref()
          .child('Stores')
          .child('KisnaMart')
          .child('Inventory')
          .child('ProductBasicDetails')
          .child(stockPositionProductSearchResult.productSKU.toString())
          .update(
          {
            'Price': newPrice,
            'Availability':'IN-STOCK',
            'Status':'Active',
            'Name;':  stockPositionProductSearchResult.productName,
            'SKU':stockPositionProductSearchResult.productSKU,
            'BarCode': stockPositionProductSearchResult.productBarCode,
            'ImageURL':stockPositionProductSearchResult.productImageURL,
            'Category':stockPositionProductSearchResult.productCategory,
            'Brand':stockPositionProductSearchResult.productBrand,
          }
      )
          .then((value) {
        print('Basic Product Details Node udpated Successfully with New Price.');
      });

      FirebaseDatabase.instance
          .ref()
          .child('stores')
          .child('KIRANAWALA_STORE_11')
          .child('stockPosition')
          .child(stockPositionProductSearchResult.productSKU.toString())
          .update({
        'productPrice': double.parse(newPrice.toString()),
        'RecentPriceUpdateTimeStamp': DateFormat('dd-MMM-yyyy HH:mm:ss.SSS')
            .format(DateTime.now())
            .toString(),
      })
          .then((value) {
        print(
            'stockPosition Node udpated successfully with New Price.');
        imProductBasicDetails l_imProductBasicDetails = new imProductBasicDetails(
          imProductSearchResult
              .productName.toUpperCase(),
          double.parse(newPrice.toString()),
          stockPositionProductSearchResult.productSKU,
          imProductSearchResult
              .productBarCode,
          imProductSearchResult
              .productImageURL,
          imProductSearchResult
              .productCategory.toString(),
          imProductSearchResult
              .productBrand,
          'ACTIVE',
          'ACTIVE',
          imProductSearchResult
              .productParentStore,
          imProductSearchResult
              .productCreationTimeStamp,
          'NA',
          'NA',
          'NA',
          'NA',
          imProductSearchResult.productRecentAccessTimeStamp
        );


        print(
            'ProductUpdateOverwritePrice -> imProductCodeToProductBasicDetailsMap -> Size ->' +
                imProductCodeToProductBasicDetailsMap
                    .length.toString());
        imProductCodeToProductBasicDetailsMap
            .remove(stockPositionProductSearchResult.productSKU);
        print(
            'ProductUpdateOverwritePrice -> imProductCodeToProductBasicDetailsMap -> Size ->' +
                imProductCodeToProductBasicDetailsMap
                    .length.toString());
        imProductCodeToProductBasicDetailsMap[stockPositionProductSearchResult.productSKU] =
            l_imProductBasicDetails;
        print(
            'ProductUpdateOverwritePrice -> imProductCodeToProductBasicDetailsMap -> Size ->' +
                imProductCodeToProductBasicDetailsMap
                    .length.toString());

        imBarCodeSearchResultsMap[stockPositionProductSearchResult.productSKU] =
            l_imProductBasicDetails;

        imBarCodeSearchResults = [];
        imBarCodeSearchResultsMap.forEach((key,
            value) {
          imBarCodeSearchResults.add(value);
        });

        imProductSearchResult =
            l_imProductBasicDetails;

        print(l_imProductBasicDetails);
        print(imProductSearchResult);

        imProductCodeToProductBasicDetailsMap
            .remove(stockPositionProductSearchResult.productSKU);
        imProductCodeToProductBasicDetailsMap[stockPositionProductSearchResult.productSKU] =
            l_imProductBasicDetails;

        imProductBasicDetailsList.clear();
        imProductCodeToProductBasicDetailsMap
            .forEach((key, value) {
          imProductBasicDetailsList.add(value);
        });

        textBasedSearchResultMap[imSKUToUpdate]
            ?.productCategory =
            selectedCategory.toString();
        textBasedSearchResultList.clear();
        textBasedSearchResultMap.forEach((key,
            value) {
          textBasedSearchResultList.add(value);
        });

        print(
            'Product Update Options -> stockPositionProductSearchResult -> Category ->' +
                stockPositionProductSearchResult
                    .productPrice.toString());
        print(
            'Product Update Options -> Change Category ->' +
                newProductPrice.toString());
        stockPositionProductSearchResult
            .productPrice =
            num.parse(newPrice.toString());
        print(
            'Product Update Options -> Change Category ->' +
                stockPositionProductSearchResult
                    .productPrice.toString());
        // stockPositionProductSearchResult  = l_stockPositionProductDetails;
        print(stockPositionProductSearchResult);

        stockPositionSKUToProductDetailsMap.remove(stockPositionProductSearchResult.productSKU);
        stockPositionSKUToProductDetailsMap[stockPositionProductSearchResult.productSKU] = stockPositionProductSearchResult;
        stockPositionProductDetailsList.clear();

        stockPositionSKUToProductDetailsMap.forEach((key, value) {
          stockPositionProductDetailsList.add(value);
        });

        // playAddToCartSound();
        setState(() {
          singleProductInfoUpdateInProgress = false;
        });

      });
      // });
    });
  }

  @override
  Widget build(BuildContext context) {
    appBar = AppBar(
      automaticallyImplyLeading: false,
      centerTitle: true,
      leading:IconButton(
        icon:Icon(Icons.keyboard_backspace_rounded),
        onPressed: (){
          Navigator.of(context).pop();
        },
      ),
      title: Container(
        margin: const EdgeInsets.all(2.0),
        child: Text(
          'KIRANAWALA',
          style: const TextStyle(
            fontFamily: 'Montserrat',
            // color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 12.0,
          ),
        ),
      ),
    );
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
    return
      FocusScope(
      autofocus: true,
      child: Focus(
        autofocus: true,
        canRequestFocus: true,
        onKey: (data, event) {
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
            if(textBasedSearchResultListFocusNode.hasFocus)
            {
              print('FocusScope:_scrollablePositionedListFocusNode.hasFocus:' + textBasedSearchResultListFocusNode.hasFocus.toString());
              if (stockPositionTextSearchResultList.length > 0)
              {
                highlightedPOSTextBasedSearchResultItemIndex = highlightedPOSTextBasedSearchResultItemIndex + 1;
                if (highlightedPOSTextBasedSearchResultItemIndex == stockPositionTextSearchResultList.length) {
                  highlightedPOSTextBasedSearchResultItemIndex = 0;
                }
                setState(() {
                  scrollToItem(highlightedPOSTextBasedSearchResultItemIndex);
                });
              }
            }
            else
            {
              if (stockPositionTextSearchResultList.length > 0)
              {
                FocusScope.of(context).requestFocus(textBasedSearchResultListFocusNode);

                setState(() {
                  highlightedPOSTextBasedSearchResultItemIndex = 0;
                  scrollToItem(highlightedPOSTextBasedSearchResultItemIndex);
                });
              }
            }
            print('FocusScope -> Focus ->arrowDown:Handled');
            return KeyEventResult.handled;
          }
          if (event.isKeyPressed(LogicalKeyboardKey.arrowUp)) {
            print('FocusScope:Arrow Key Up Pressed.');
            if(textBasedSearchResultListFocusNode.hasFocus)
            {
              print('FocusScope:_scrollablePositionedListFocusNode.hasFocus:' + textBasedSearchResultListFocusNode.hasFocus.toString());
              if (stockPositionTextSearchResultList.length > 0)
              {
                highlightedPOSTextBasedSearchResultItemIndex = highlightedPOSTextBasedSearchResultItemIndex - 1;
                if (highlightedPOSTextBasedSearchResultItemIndex < 0) {
                  highlightedPOSTextBasedSearchResultItemIndex = stockPositionTextSearchResultList.length - 1;
                }
                setState(() {
                  scrollToItem(highlightedPOSTextBasedSearchResultItemIndex);
                });
              }
            }
            else
            {
              if (stockPositionTextSearchResultList.length > 0)
              {
                FocusScope.of(context).requestFocus(textBasedSearchResultListFocusNode);

                highlightedPOSTextBasedSearchResultItemIndex = highlightedPOSTextBasedSearchResultItemIndex - 1;
                if(highlightedPOSTextBasedSearchResultItemIndex < 0)
                  {
                    highlightedPOSTextBasedSearchResultItemIndex = stockPositionTextSearchResultList.length - 1;
                  }
                setState(() {
                  scrollToItem(highlightedPOSTextBasedSearchResultItemIndex);
                });
              }
            }

            print('FocusScope -> Focus ->arrowUp:Handled');
            return KeyEventResult.handled;
          }
          if (event.isKeyPressed(LogicalKeyboardKey.tab)) {
            print('FocusScope -> Focus ->Tab:Handled');
            return KeyEventResult.handled;
          }
          if (event.isKeyPressed(LogicalKeyboardKey.escape)) {
            print('FocusScope -> Focus ->Escape:Handled');
            print('FocusScope:t.textBasedSearchResultListFocusNode.hasFocus:' + textBasedSearchResultListFocusNode.hasFocus.toString());
            if(textBasedSearchResultListFocusNode.hasFocus) {
              print('FocusScope:textBasedSearchResultListFocusNode.hasFocus');
              // searchTextInput = '';
              // searchTextInputTextEditingController.text = '';

              FocusScope.of(context).requestFocus(searchTextInputFocusNode);

              if(stockPositionTextSearchResultList.length > 0) {
                highlightedPOSTextBasedSearchResultItemIndex = 0;

                setState(() {
                  scrollToItem(highlightedPOSTextBasedSearchResultItemIndex);
                });
              }

            }
            else if(searchTextInputFocusNode.hasFocus)
              {
                if(searchTextInput.length >0 )
                  {
                      searchTextInput = '';
                      searchTextInputTextEditingController.text = '';
                      stockPositionTextSearchResultList = [];

                    FocusScope.of(context).requestFocus(searchTextInputFocusNode);

                  }
                else
                  {
                    Navigator.of(context).pop(null);
                  }
              }
            return KeyEventResult.handled;
          }
          if (event.isKeyPressed(LogicalKeyboardKey.enter) || event.isKeyPressed(LogicalKeyboardKey.numpadEnter)) {
            print('FocusScope -> Focus ->Enter:Handled');
            if(textBasedSearchResultListFocusNode.hasFocus)
            {
              print('FocusScope:_scrollablePositionedListFocusNode.hasFocus:' + textBasedSearchResultListFocusNode.hasFocus.toString());
              print('Highlighted Item Index:' + highlightedPOSTextBasedSearchResultItemIndex.toString());
              Navigator.of(context).pop(stockPositionTextSearchResultList[highlightedPOSTextBasedSearchResultItemIndex]);
            }
            else
              {
                FocusScope.of(context).requestFocus(searchTextInputFocusNode);
              }
            return KeyEventResult.handled;
          }
          return KeyEventResult.ignored;
        },
        child:

        Scaffold(
          appBar:appBar,
          body:
          SingleChildScrollView(
            child: Column(children: [
                SizedBox(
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
                            if (value != null && value
                                .toString()
                                .length > 3) {
                              // print(value);
                              searchTextInput = value.toString();
                              print('searchTextInput:' + searchTextInput);

                              stockPositionTextSearchResultList = [];
                              stockPositionSKUToProductDetailsMap.forEach((key,value) {
                              if(value.productName != null && value.productName.toString().toLowerCase().contains(searchTextInput.toLowerCase()))
                                {
                                  stockPositionTextSearchResultList.add(value);
                                }
                              });

                              print(stockPositionTextSearchResultList.length);
                              setState(() {

                              });
                            }
                            else {
                              print('Entered Text / Info is insufficient for search. Please enter more info.');
                              stockPositionTextSearchResultList = [];
                              stockPositionSKUToProductDetailsMap.forEach((key, value) {
                                stockPositionTextSearchResultList.add(value);
                              });
                              setState(() {

                              });
                              }

                            },
                          onFieldSubmitted: (value) {
                            FocusScope.of(context).requestFocus(searchTextInputFocusNode);
                          },
                      ),
                    )
                ),
                SizedBox(
                  width: MediaQuery.of(context).size.width,
                  height: appBar.preferredSize.height,
                  child: FittedBox(
                    fit: BoxFit.contain,
                    child: Text('Products Matched:' + stockPositionTextSearchResultList.length.toString(),
                      style: const TextStyle(
                        fontFamily: 'Montserrat',
                        color: Colors.red,
                        fontWeight: FontWeight.bold,
                      fontSize: 16.0,
                        backgroundColor: Colors.white,
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  height: MediaQuery.of(context).size.height - (appBar.preferredSize.height * 4),
                  child: RawKeyboardListener
                    (
                    focusNode: textBasedSearchResultListFocusNode,
                    onKey: _onEventKey,
                    child: ScrollablePositionedList.builder(
                        itemScrollController: textSearchResultScrollController,
                        itemPositionsListener: textSearchResultPositionsListener,
                        scrollOffsetController: textSearchResultScrollOffsetController,
                        reverse: false,
                        initialScrollIndex: 0,
                        scrollDirection: Axis.vertical,
                        itemCount: stockPositionTextSearchResultList.length,
                        itemBuilder: (BuildContext context, int index) {
                          return InkWell(
                              focusColor: Colors.blue,
                              hoverColor: Colors.blue,
                              onTap: (){
                                print('clicked item $index');
                                highlightedPOSTextBasedSearchResultItemIndex = index;
                                print('Inkwell -> onTap ->Enter:Handled');
                                Navigator.of(context).pop(stockPositionTextSearchResultList[highlightedPOSTextBasedSearchResultItemIndex]);
                              },
                              onDoubleTap: (){
                                print('clicked item $index');
                                highlightedPOSTextBasedSearchResultItemIndex = index;
                                print('Inkwell -> onDoubleTap ->Enter:Handled');
                                Navigator.of(context).pop(stockPositionTextSearchResultList[highlightedPOSTextBasedSearchResultItemIndex]);
                              },
                              child:
                              Container(
                                margin: const EdgeInsets.all(2.0),
                                decoration: BoxDecoration(
                                    color:(textBasedSearchResultListFocusNode.hasFocus && highlightedPOSTextBasedSearchResultItemIndex == index) ? Colors.blue:Colors.white,
                                    borderRadius:
                                    const BorderRadius.all(Radius.circular(5.0)),
                                    border: Border.all(color: Colors.blueGrey)),
                                child: Column(
                                  children: [
                                    SizedBox(
                                      height: appBar.preferredSize.height * 1,
                                      child:
                          Row(
                          children:[
                          Expanded(
                          flex:8,
                          child:
                                      ElevatedButton(
                                        style: ElevatedButton.styleFrom(
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.zero,
                                          ),
                                        ),
                                        onPressed:(){
                                          print('Product Name Button Pressed');
                                          singleProductInfoUpdateInProgress = true;
                                          stockPositionProductSearchResult = stockPositionTextSearchResultList[index];
                                          Navigator.of(context).push<dynamic>(
                                              MaterialPageRoute<dynamic>(
                                                  builder:(BuildContext context){
                                                    return RequestAndGetString();
                                                  }
                                              )
                                          ).then((dynamic value) {
                                            if (value != null &&
                                                value
                                                    .toString()
                                                    .length > 0) {
                                              String returnedNewName = value
                                                  .toString()
                                                  .toUpperCase();
                                              print(
                                                  'New Product Name:' +
                                                      returnedNewName);
                                              print(
                                                  'Old Product Name:' +
                                                      stockPositionTextSearchResultList[index]
                                                          .productName
                                                          .toUpperCase());
                                              FirebaseDatabase
                                                  .instance
                                                  .ref()
                                                  .child('stores')
                                                  .child(
                                                  'KIRANAWALA_STORE_11')
                                                  .child(
                                                  'products')
                                                  .child(
                                                  stockPositionProductSearchResult
                                                      .productSKU
                                                      .toString())
                                                  .child('title')
                                                  .set(
                                                  returnedNewName)
                                                  .then((value) {
                                                print(
                                                    'PRODUCT NAME UPDATE SUCCESSFUL :' +
                                                        stockPositionProductSearchResult
                                                            .productSKU
                                                            .toString());

                                                FirebaseDatabase
                                                    .instance
                                                    .ref()
                                                    .child(
                                                    'stores')
                                                    .child(
                                                    'KIRANAWALA_STORE_11')
                                                    .child(
                                                    'stockPosition')
                                                    .child(
                                                    stockPositionProductSearchResult
                                                        .productSKU
                                                        .toString())
                                                    .child(
                                                    'productName')
                                                    .set(
                                                    returnedNewName)
                                                    .then((
                                                    value) {
                                                  stockPositionProductSearchResult
                                                      .productName =
                                                      returnedNewName;

                                                  print(
                                                      'stockPositionBa ProductList Size :' +
                                                          stockPositionSKUToProductDetailsMap
                                                              .length
                                                              .toString());
                                                  // print('stockPositionCategoryProductSearchList Size :' + stockPositionCategoryProductsSearchResultList.length.toString());

                                                  print(
                                                      'Removing Product from stockPositionBarCodeSearchResultsList with SKU :' +
                                                          stockPositionProductSearchResult
                                                              .productSKU
                                                              .toString());

                                                  stockPositionSKUToProductDetailsMap
                                                      .remove(
                                                      int.parse(
                                                          stockPositionProductSearchResult
                                                              .productSKU
                                                              .toString()));

                                                  print(
                                                      'stockPositionBarCodeSearchResultsMap Size :' +
                                                          stockPositionBarCodeSearchResultsMap
                                                              .length
                                                              .toString());
                                                  print(
                                                      'stockPositionBarCodeSearchResultsMap Size :' +
                                                          stockPositionSKUToProductDetailsMap
                                                              .length
                                                              .toString());
                                                  // print('stockPositionCategoryProductSearchList Size :' + stockPositionCategoryProductsSearchResultList.length.toString());

                                                  stockPositionSKUToProductDetailsMap[int
                                                      .parse(
                                                      stockPositionProductSearchResult
                                                          .productSKU
                                                          .toString())] =
                                                      stockPositionProductSearchResult;

                                                  print(
                                                      'stockPositionCategoryProductMap Size :' +
                                                          stockPositionSKUToProductDetailsMap
                                                              .length
                                                              .toString());
                                                  print(
                                                      'stockPositionCategoryProductSearchResultsMap Size :' +
                                                          stockPositionSKUToProductDetailsMap
                                                              .length
                                                              .toString());
                                                  // print('stockPositionCategoryProductSearchMap Size :' + stockPositionCategoryProductsSearchResultList.length.toString());

                                                  stockPositionProductDetailsList =
                                                  [];

                                                  stockPositionSKUToProductDetailsMap
                                                      .forEach((
                                                      key,
                                                      value) {
                                                    stockPositionProductDetailsList
                                                        .add(
                                                        value);
                                                  });

                                                  print(
                                                      'stockPositionProductDetailsList Size :' +
                                                          stockPositionProductDetailsList
                                                              .length
                                                              .toString());

                                                  // playAddToCartSound();
                                                  setState(() {
                                                    singleProductInfoUpdateInProgress = false;
                                                  });
                                                });
                                              });
                                            }
                                          });
                                        },
                                        child: Text(
                                          stockPositionTextSearchResultList[index].productName.toUpperCase(),
                                          maxLines: 3,
                                          style: const TextStyle(
                                              color: Colors.black,
                                              fontSize: 16.0,
                                              fontWeight: FontWeight.bold,
                                              fontFamily: "Montserrat"),
                                        ),
                                      ),
                          )])
                                    ),
                                    SizedBox(
                                      height: appBar.preferredSize.height * 3,
                                      child:
                                      Row(
                                        children: <Widget>[
                                          Expanded(
                                            flex: 4,
                                            child:
                                              Stack(
                                                children: <Widget>[
                                                Padding(
                                                  padding: const EdgeInsets.all(8.0),
                                                  child: Container(
                                                    //margin: new EdgeInsets.only(left: 46.0),
                                                    decoration: new BoxDecoration(
                                                      shape: BoxShape.rectangle,
                                                      color: new Color(0xFFFFFFFF),
                                                      borderRadius:
                                                      new BorderRadius.circular(8.0),
                                                      image: DecorationImage(
                                                        image: NetworkImage(
                                                            stockPositionTextSearchResultList[index]
                                                                .productImageURL),
                                                        fit: BoxFit.contain,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                                Positioned(
                                                  right:0,
                                                  child: Container(
                                                    decoration: new BoxDecoration(
                                                      shape: BoxShape.rectangle,
                                                      borderRadius:
                                                      new BorderRadius.circular(8.0),
                                                    ),
                                                    child: ElevatedButton(
                                                      style:ButtonStyle(
                                                        backgroundColor:MaterialStatePropertyAll(Colors.yellow),
                                                      ),
                                                      onPressed: (){
                                                        singleProductInfoUpdateInProgress = true;
                                                        stockPositionProductSearchResult = stockPositionTextSearchResultList[index];

                                                        Navigator.of(context).push<dynamic>(
                                                            MaterialPageRoute<dynamic>(
                                                                builder:(BuildContext context){
                                                                  return ProductUpdateOverwritePrice();
                                                                }
                                                            )
                                                        ).then((dynamic value) {

                                                          print('Product Update Options -> New Price ->' +  newPrice.toString());

                                                          if (value != null &&
                                                              value.toString().length > 0) {

                                                            newPrice = double.parse(value.toString());
                                                            OverwritePrice();

                                                          }
                                                        });
                                                      },
                                                      child: Text(
                                                        "\u20B9" +
                                                            stockPositionTextSearchResultList[index]
                                                                .productPrice.toString(),
                                                        maxLines: 4,
                                                        style: TextStyle(
                                                            color: Colors.black,
                                                            fontSize: 18.0,
                                                            fontWeight: FontWeight.bold,
                                                            fontFamily: "Montserrat"),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                                Positioned(
                                                  right:0,
                                                  bottom:0,
                                                  child: Container(
                                                    decoration: new BoxDecoration(
                                                      shape: BoxShape.rectangle,
                                                      borderRadius:
                                                      new BorderRadius.circular(8.0),
                                                    ),
                                                    child: ElevatedButton(
                                                      style:ButtonStyle(
                                                        backgroundColor:MaterialStatePropertyAll(Colors.yellow),
                                                      ),
                                                      onPressed: (){
                                                        singleProductInfoUpdateInProgress = true;
                                                                            print('InventoryManagerTextBasedProductLookup:Product List -> Delete Icon Pressed');
                                                                            print('InventoryManagerTextBasedProductLookup:Product List -> Retrieving Stock Position');
                                                                            // imSKUToUpdate = stockPositionTextSearchResultList[index].productSKU;
                                                                            stockPositionProductSearchResult = stockPositionTextSearchResultList[index];
                                                                            String _productName = stockPositionTextSearchResultList[index].productName.toString();

                                                                            imRecentStockOutwardDate = 'N/A';
                                                                            imProductCreationTimeStamp = 'N/A';

                                                                            FirebaseDatabase.instance
                                                                                .ref()
                                                                                .child('stores')
                                                                                .child('KIRANAWALA_STORE_11')
                                                                                .child('stockPosition')
                                                                                .child(stockPositionProductSearchResult.productSKU.toString())
                                                                                .child('recentStockOutwardDate')
                                                                                .get()
                                                                                .then((DataSnapshot dataSnapshot)
                                                                            {
                                                                              print(_productName + '->  Recent Stock Outward Date -> ' + dataSnapshot.value.toString());
                                                                              print(_productName + '->  Product Creation Date -> ' + imProductCreationTimeStamp);
                                                                              if(dataSnapshot != null && dataSnapshot.value != null)
                                                                              {
                                                                                imRecentStockOutwardDate = dataSnapshot.value.toString();
                                                                              }

                                                                              confirmIMProductDeletion = false;
                                                                              Future<void> future =  showModalBottomSheet(
                                                                                  context: context,
                                                                                  builder: (BuildContext context) {
                                                                                    return BottomSheet(
                                                                                        onClosing: () {

                                                                                        },
                                                                                        builder: (BuildContext context) {
                                                                                          return InventoryManagerShowProductStockPosition();
                                                                                        });
                                                                                  });
                                                                              future.then((void value){
                                                                                print('PRODUCT DELETE CONFIRMATION:' + confirmIMProductDeletion.toString());
                                                                                if(confirmIMProductDeletion)
                                                                                {
                                                                                  FirebaseDatabase.instance
                                                                                      .ref()
                                                                                      .child('stores')
                                                                                      .child('KIRANAWALA_STORE_11')
                                                                                      .child(
                                                                                      'stockPosition')
                                                                                      .child(
                                                                                      stockPositionProductSearchResult
                                                                                          .productSKU
                                                                                          .toString())
                                                                                      .remove()
                                                                                      .then((value) {
                                                                                    if (kDebugMode) {
                                                                                      print('Product Removed Successfully!!');
                                                                                    }

                                                                                FirebaseDatabase.instance
                                                                                    .ref()
                                                                                    .child('stores')
                                                                                    .child('KIRANAWALA_STORE_11')
                                                                                    .child('products')
                                                                                    .child(stockPositionProductSearchResult.productSKU.toString())
                                                                                    .remove()
                                                                                    .then((value) {
                                                                                      print('StockPosition Entry removed successfully!!');
                                                                                });

                                                                                    print('Product Basic Details List Size (Before Deletion):'  + stockPositionProductDetailsList.length.toString());
                                                                                    stockPositionTextSearchResultList.removeAt(index);
                                                                                    stockPositionSKUToProductDetailsMap
                                                                                        .remove(
                                                                                        stockPositionProductSearchResult.productSKU.toString());
                                                                                    stockPositionProductDetailsList
                                                                                        .clear();
                                                                                    stockPositionSKUToProductDetailsMap
                                                                                        .forEach((key,
                                                                                        value) {
                                                                                      stockPositionProductDetailsList
                                                                                          .add(value);
                                                                                    });
                                                                                    setState(() {
                                                                                      confirmIMProductDeletion = false;
                                                                                      singleProductInfoUpdateInProgress = false;
                                                                                    });

                                                                                    print('Product Basic Details List Size (After Deletion):'  + stockPositionProductDetailsList.length.toString());

                                                                                  }).catchError((value){
                                                                                    if (kDebugMode) {
                                                                                      print('Product Could not be removed.');
                                                                                    }
                                                                                  });
                                                                                }
                                                                              });
                                                                            });



                                                      },
                                                      child: Icon(Icons.delete_forever_rounded, color:Colors.red)
                                                    ),
                                                  ),
                                                ),
                                                Positioned(
                                                  left:0,
                                                  bottom:0,
                                                  child: Container(
                                                    decoration: new BoxDecoration(
                                                      shape: BoxShape.rectangle,
                                                      borderRadius:
                                                      new BorderRadius.circular(8.0),
                                                    ),
                                                    child: ElevatedButton(
                                                        style:ButtonStyle(
                                                          backgroundColor:MaterialStatePropertyAll(Colors.yellow),
                                                        ),
                                                        onPressed: (){
                                                          singleProductInfoUpdateInProgress = true;
                                                          inventoryManagerSearchMode = true;
                                                          print('InventoryManagerTextBasedProductLookup:Product List -> Stock Inward Button Pressed');
                                                          print('InventoryManagerTextBasedProductLookup:Product List -> Retrieving Stock Position');
                                                          // imSKUToUpdate = stockPositionTextSearchResultList[index].productSKU;
                                                          stockPositionProductSearchResult = stockPositionTextSearchResultList[index];
                                                          Navigator.of(context).pop(null);
                                                          Navigator.of(context).push<dynamic>(MaterialPageRoute<dynamic>(builder:(BuildContext context){
                                                            return const SingleProductStockInward();
                                                          }));
                                                        },
                                                        child: Icon(Icons.arrow_upward_sharp, color:Colors.green)
                                                    ),
                                                  ),
                                                ),
                                    // Positioned(
                                    //   right:0,
                                    //   bottom:0,
                                    //   child:
                                        //   Container(
                                    //     child: (imageLookupList[index]
                                    //         .productStatus == 'ACTIVE')?Icon(Icons.check_circle,color:Colors.green):Icon(Icons.check_circle,color:Colors.red),
                                    //   ),
                                    // ),
                                  ],
                                ),
                                          ),
                                  Expanded(
                                    flex: 8,
                                    child:
                                    Column(
                                      children: <Widget>[
                              //         Expanded(
                              //           flex: 4,
                              //           child:
                              //           Row(
                              //           children:[
                              //             Expanded(
                              //               flex:8,
                              //           child:
                              //           ElevatedButton(
                              //               // style: ElevatedButton.styleFrom(
                              //               //   shape: RoundedRectangleBorder(
                              //               //     borderRadius: BorderRadius.zero,
                              //               //   ),
                              //               // ),
                              //             onPressed:(){
                              //               print('Product Name Button Pressed');
                              //               stockPositionProductSearchResult = stockPositionTextSearchResultList[index];
                              //               Navigator.of(context).push<dynamic>(
                              //                   MaterialPageRoute<dynamic>(
                              //                       builder:(BuildContext context){
                              //                         return RequestAndGetString();
                              //                       }
                              //                   )
                              //               ).then((dynamic value) {
                              //                 if (value != null &&
                              //                     value
                              //                         .toString()
                              //                         .length > 0) {
                              //                   String returnedNewName = value
                              //                       .toString()
                              //                       .toUpperCase();
                              //                   print(
                              //                       'New Product Name:' +
                              //                           returnedNewName);
                              //                   print(
                              //                       'Old Product Name:' +
                              //                           stockPositionTextSearchResultList[index]
                              //                               .productName
                              //                               .toUpperCase());
                              //                   FirebaseDatabase
                              //                       .instance
                              //                       .ref()
                              //                       .child('stores')
                              //                       .child(
                              //                       'KIRANAWALA_STORE_11')
                              //                       .child(
                              //                       'products')
                              //                       .child(
                              //                       stockPositionProductSearchResult
                              //                           .productSKU
                              //                           .toString())
                              //                       .child('title')
                              //                       .set(
                              //                       returnedNewName)
                              //                       .then((value) {
                              //                     print(
                              //                         'PRODUCT NAME UPDATE SUCCESSFUL :' +
                              //                             stockPositionProductSearchResult
                              //                                 .productSKU
                              //                                 .toString());
                              //
                              //                     FirebaseDatabase
                              //                         .instance
                              //                         .ref()
                              //                         .child(
                              //                         'stores')
                              //                         .child(
                              //                         'KIRANAWALA_STORE_11')
                              //                         .child(
                              //                         'stockPosition')
                              //                         .child(
                              //                         stockPositionProductSearchResult
                              //                             .productSKU
                              //                             .toString())
                              //                         .child(
                              //                         'productName')
                              //                         .set(
                              //                         returnedNewName)
                              //                         .then((
                              //                         value) {
                              //                       stockPositionProductSearchResult
                              //                           .productName =
                              //                           returnedNewName;
                              //
                              //                       print(
                              //                           'stockPositionBa ProductList Size :' +
                              //                               stockPositionSKUToProductDetailsMap
                              //                                   .length
                              //                                   .toString());
                              //                       // print('stockPositionCategoryProductSearchList Size :' + stockPositionCategoryProductsSearchResultList.length.toString());
                              //
                              //                       print(
                              //                           'Removing Product from stockPositionBarCodeSearchResultsList with SKU :' +
                              //                               stockPositionProductSearchResult
                              //                                   .productSKU
                              //                                   .toString());
                              //
                              //                       stockPositionSKUToProductDetailsMap
                              //                           .remove(
                              //                           int.parse(
                              //                               stockPositionProductSearchResult
                              //                                   .productSKU
                              //                                   .toString()));
                              //
                              //                       print(
                              //                           'stockPositionBarCodeSearchResultsMap Size :' +
                              //                               stockPositionBarCodeSearchResultsMap
                              //                                   .length
                              //                                   .toString());
                              //                       print(
                              //                           'stockPositionBarCodeSearchResultsMap Size :' +
                              //                               stockPositionSKUToProductDetailsMap
                              //                                   .length
                              //                                   .toString());
                              //                       // print('stockPositionCategoryProductSearchList Size :' + stockPositionCategoryProductsSearchResultList.length.toString());
                              //
                              //                       stockPositionSKUToProductDetailsMap[int
                              //                           .parse(
                              //                           stockPositionProductSearchResult
                              //                               .productSKU
                              //                               .toString())] =
                              //                           stockPositionProductSearchResult;
                              //
                              //                       print(
                              //                           'stockPositionCategoryProductMap Size :' +
                              //                               stockPositionSKUToProductDetailsMap
                              //                                   .length
                              //                                   .toString());
                              //                       print(
                              //                           'stockPositionCategoryProductSearchResultsMap Size :' +
                              //                               stockPositionSKUToProductDetailsMap
                              //                                   .length
                              //                                   .toString());
                              //                       // print('stockPositionCategoryProductSearchMap Size :' + stockPositionCategoryProductsSearchResultList.length.toString());
                              //
                              //                       stockPositionProductDetailsList =
                              //                       [];
                              //
                              //                       stockPositionSKUToProductDetailsMap
                              //                           .forEach((
                              //                           key,
                              //                           value) {
                              //                         stockPositionProductDetailsList
                              //                             .add(
                              //                             value);
                              //                       });
                              //
                              //                       print(
                              //                           'stockPositionProductDetailsList Size :' +
                              //                               stockPositionProductDetailsList
                              //                                   .length
                              //                                   .toString());
                              //
                              //                       playAddToCartSound();
                              //                       setState(() {
                              //
                              //                       });
                              //                     });
                              //                   });
                              //                 }
                              //               });
                              //             },
                              //             child: Text(
                              //               stockPositionTextSearchResultList[index].productName.toUpperCase(),
                              //               maxLines: 3,
                              //               style: const TextStyle(
                              //                   color: Colors.black,
                              //                   fontSize: 16.0,
                              //                   fontWeight: FontWeight.bold,
                              //                   fontFamily: "Montserrat"),
                              //             ),
                              //           )),
                              //           //       child: Center(
                              //           //         child: FittedBox(
                              //           //           fit: BoxFit.contain,
                              //           //           child: Text(
                              //           //             "\u20B9${stockPositionTextSearchResultList[index].productPrice}/-",
                              //           //             style: const TextStyle(
                              //           //               fontFamily:
                              //           //               'Montserrat',
                              //           //               color: Colors.black,
                              //           //               fontWeight:
                              //           //               FontWeight.bold,
                              //           //               fontSize: 24.0,
                              //           //             ),
                              //           //           ),
                              //           //         ),
                              //           //       ),
                              //           //     ),
                              //           //   ),
                              //           // ),
                              //           // Center(
                              //           //   child:Padding(
                              //           //     padding: EdgeInsets.all(8.0),
                              //           //   child:
                              //           //   Container(
                              //           //     child:
                              //           //
                              //           //   ),
                              //           // ),
                              //           //   ),),
                              //             Expanded(
                              //               flex:2,
                              //               child:
                              //               Center(
                              //                 child:
                                        //                 IconButton(
                              //                   icon:Icon(Icons.delete_outline),
                              //                   onPressed: (){
                              //                     print('InventoryManagerTextBasedProductLookup:Product List -> Delete Icon Pressed');
                              //                     print('InventoryManagerTextBasedProductLookup:Product List -> Retrieving Stock Position');
                              //                     imSKUToUpdate = stockPositionTextSearchResultList[index].productSKU;
                              //                     stockPositionProductSearchResult = stockPositionTextSearchResultList[index];
                              //                     String _productName = stockPositionTextSearchResultList[index].productName.toString();
                              //
                              //                     imRecentStockOutwardDate = 'N/A';
                              //                     imProductCreationTimeStamp = 'N/A';
                              //
                              //                     FirebaseDatabase.instance
                              //                         .ref()
                              //                         .child('stores')
                              //                         .child('KIRANAWALA_STORE_11')
                              //                         .child('stockPosition')
                              //                         .child(stockPositionProductSearchResult.productSKU.toString())
                              //                         .child('recentStockOutwardDate')
                              //                         .get()
                              //                         .then((DataSnapshot dataSnapshot)
                              //                     {
                              //                       print(_productName + '->  Recent Stock Outward Date -> ' + dataSnapshot.value.toString());
                              //                       print(_productName + '->  Product Creation Date -> ' + imProductCreationTimeStamp);
                              //                       if(dataSnapshot != null && dataSnapshot.value != null)
                              //                       {
                              //                         imRecentStockOutwardDate = dataSnapshot.value.toString();
                              //                       }
                              //
                              //                       confirmIMProductDeletion = false;
                              //                       Future<void> future =  showModalBottomSheet(
                              //                           context: context,
                              //                           builder: (BuildContext context) {
                              //                             return BottomSheet(
                              //                                 onClosing: () {
                              //
                              //                                 },
                              //                                 builder: (BuildContext context) {
                              //                                   return InventoryManagerShowProductStockPosition();
                              //                                 });
                              //                           });
                              //                       future.then((void value){
                              //                         print('PRODUCT DELETE CONFIRMATION:' + confirmIMProductDeletion.toString());
                              //                         if(confirmIMProductDeletion)
                              //                         {
                              //                           FirebaseDatabase.instance
                              //                               .ref()
                              //                               .child('stores')
                              //                               .child('KIRANAWALA_STORE_11')
                              //                               .child('products')
                              //                               .child(stockPositionProductSearchResult.productSKU.toString())
                              //                               .remove()
                              //                               .then((value) {
                              //                             if (kDebugMode) {
                              //                               print('Product Removed Successfully!!');
                              //                             }
                              //                             // {
                              //                             if (kDebugMode) {
                              //                               print('Product Removed Successfully');
                              //                             }
                              //
                              //                             print('Product Basic Details List Size (Before Deletion):'  + stockPositionProductDetailsList.length.toString());
                              //                             stockPositionTextSearchResultList.removeAt(index);
                              //                             stockPositionSKUToProductDetailsMap
                              //                                 .remove(
                              //                                 imSKUToUpdate);
                              //                             stockPositionProductDetailsList
                              //                                 .clear();
                              //                             stockPositionSKUToProductDetailsMap
                              //                                 .forEach((key,
                              //                                 value) {
                              //                               stockPositionProductDetailsList
                              //                                   .add(value);
                              //                             });
                              //                             setState(() {
                              //                               confirmIMProductDeletion = false;
                              //                             });
                              //
                              //                             print('Product Basic Details List Size (After Deletion):'  + stockPositionProductDetailsList.length.toString());
                              //
                              //                           }).catchError((value){
                              //                             if (kDebugMode) {
                              //                               print('Product Could not be removed.');
                              //                             }
                              //                           });
                              //                         }
                              //                       });
                              //                     });
                              //                   },
                              //                 ),
                              //               ),
                              //             )
                              // ]
                              //         ),
                              //         ),
                                        // Expanded(
                                        //   flex: 4,
                                        //   child:
                                        //   Row(
                                        //       children:[
                                        //         Expanded(
                                        //             flex:8,
                                        //             child:
                                        //             ElevatedButton(
                                        //               style: ElevatedButton.styleFrom(
                                        //                 shape: RoundedRectangleBorder(
                                        //                   borderRadius: BorderRadius.zero,
                                        //                 ),
                                        //               ),
                                        //               onPressed:(){
                                        //                 print('Cateogory Button Pressed');
                                        //                 stockPositionProductSearchResult = stockPositionTextSearchResultList[index];
                                        //                 Navigator.of(context).push<dynamic>(
                                        //                     MaterialPageRoute<dynamic>(
                                        //                         builder:(BuildContext context){
                                        //                           return RequestAndGetString();
                                        //                         }
                                        //                     )
                                        //                 ).then((dynamic value) {
                                        //                   if (value != null &&
                                        //                       value
                                        //                           .toString()
                                        //                           .length > 0) {
                                        //                     String returnedNewName = value
                                        //                         .toString()
                                        //                         .toUpperCase();
                                        //                     print(
                                        //                         'New Product Name:' +
                                        //                             returnedNewName);
                                        //                     print(
                                        //                         'Old Product Name:' +
                                        //                             stockPositionTextSearchResultList[index]
                                        //                                 .productName
                                        //                                 .toUpperCase());
                                        //                     FirebaseDatabase
                                        //                         .instance
                                        //                         .ref()
                                        //                         .child('stores')
                                        //                         .child(
                                        //                         'KIRANAWALA_STORE_11')
                                        //                         .child(
                                        //                         'products')
                                        //                         .child(
                                        //                         stockPositionProductSearchResult
                                        //                             .productSKU
                                        //                             .toString())
                                        //                         .child('title')
                                        //                         .set(
                                        //                         returnedNewName)
                                        //                         .then((value) {
                                        //                       print(
                                        //                           'PRODUCT NAME UPDATE SUCCESSFUL :' +
                                        //                               stockPositionProductSearchResult
                                        //                                   .productSKU
                                        //                                   .toString());
                                        //
                                        //                       FirebaseDatabase
                                        //                           .instance
                                        //                           .ref()
                                        //                           .child(
                                        //                           'stores')
                                        //                           .child(
                                        //                           'KIRANAWALA_STORE_11')
                                        //                           .child(
                                        //                           'stockPosition')
                                        //                           .child(
                                        //                           stockPositionProductSearchResult
                                        //                               .productSKU
                                        //                               .toString())
                                        //                           .child(
                                        //                           'productName')
                                        //                           .set(
                                        //                           returnedNewName)
                                        //                           .then((
                                        //                           value) {
                                        //                         stockPositionProductSearchResult
                                        //                             .productName =
                                        //                             returnedNewName;
                                        //
                                        //                         print(
                                        //                             'stockPositionBa ProductList Size :' +
                                        //                                 stockPositionSKUToProductDetailsMap
                                        //                                     .length
                                        //                                     .toString());
                                        //                         // print('stockPositionCategoryProductSearchList Size :' + stockPositionCategoryProductsSearchResultList.length.toString());
                                        //
                                        //                         print(
                                        //                             'Removing Product from stockPositionBarCodeSearchResultsList with SKU :' +
                                        //                                 stockPositionProductSearchResult
                                        //                                     .productSKU
                                        //                                     .toString());
                                        //
                                        //                         stockPositionSKUToProductDetailsMap
                                        //                             .remove(
                                        //                             int.parse(
                                        //                                 stockPositionProductSearchResult
                                        //                                     .productSKU
                                        //                                     .toString()));
                                        //
                                        //                         print(
                                        //                             'stockPositionBarCodeSearchResultsMap Size :' +
                                        //                                 stockPositionBarCodeSearchResultsMap
                                        //                                     .length
                                        //                                     .toString());
                                        //                         print(
                                        //                             'stockPositionBarCodeSearchResultsMap Size :' +
                                        //                                 stockPositionSKUToProductDetailsMap
                                        //                                     .length
                                        //                                     .toString());
                                        //                         // print('stockPositionCategoryProductSearchList Size :' + stockPositionCategoryProductsSearchResultList.length.toString());
                                        //
                                        //                         stockPositionSKUToProductDetailsMap[int
                                        //                             .parse(
                                        //                             stockPositionProductSearchResult
                                        //                                 .productSKU
                                        //                                 .toString())] =
                                        //                             stockPositionProductSearchResult;
                                        //
                                        //                         print(
                                        //                             'stockPositionCategoryProductMap Size :' +
                                        //                                 stockPositionSKUToProductDetailsMap
                                        //                                     .length
                                        //                                     .toString());
                                        //                         print(
                                        //                             'stockPositionCategoryProductSearchResultsMap Size :' +
                                        //                                 stockPositionSKUToProductDetailsMap
                                        //                                     .length
                                        //                                     .toString());
                                        //                         // print('stockPositionCategoryProductSearchMap Size :' + stockPositionCategoryProductsSearchResultList.length.toString());
                                        //
                                        //                         stockPositionProductDetailsList =
                                        //                         [];
                                        //
                                        //                         stockPositionSKUToProductDetailsMap
                                        //                             .forEach((
                                        //                             key,
                                        //                             value) {
                                        //                           stockPositionProductDetailsList
                                        //                               .add(
                                        //                               value);
                                        //                         });
                                        //
                                        //                         print(
                                        //                             'stockPositionProductDetailsList Size :' +
                                        //                                 stockPositionProductDetailsList
                                        //                                     .length
                                        //                                     .toString());
                                        //
                                        //                         playAddToCartSound();
                                        //                         setState(() {
                                        //
                                        //                         });
                                        //                       });
                                        //                     });
                                        //                   }
                                        //                 });
                                        //               },
                                        //               child: Text(
                                        //                 stockPositionTextSearchResultList[index].productName.toUpperCase(),
                                        //                 maxLines: 3,
                                        //                 style: const TextStyle(
                                        //                     color: Colors.black,
                                        //                     fontSize: 16.0,
                                        //                     fontWeight: FontWeight.bold,
                                        //                     fontFamily: "Montserrat"),
                                        //               ),
                                        //             )),
                                        //       ]
                                        //   ),
                                        // ),
                                        Expanded(
                                          flex: 4,
                                          child:
                                          Row(
                                              children:[
                                                Expanded(
                                                    flex:8,
                                                    child:
                                                    ElevatedButton(
                                                      style: ElevatedButton.styleFrom(
                                                        shape: RoundedRectangleBorder(
                                                          borderRadius: BorderRadius.zero,
                                                        ),
                                                      ),
                                                      onPressed:(){
                                                        print('Cateogory Button Pressed');
                                                        singleProductInfoUpdateInProgress = true;
                                                        stockPositionProductSearchResult = stockPositionTextSearchResultList[index];
                                                        Navigator.of(context).push<dynamic>(
                                                            MaterialPageRoute<dynamic>(
                                                                builder:(BuildContext context){
                                                                  return UpdateProductSelectProductCategory();
                                                                }
                                                            )
                                                        ).then((dynamic value) {
                                                          if (value != null &&
                                                              value
                                                                  .toString()
                                                                  .length > 0) {
                                                            String returnedNewCategory = value
                                                                .toString()
                                                                .toUpperCase();
                                                            print(
                                                                'New Product Categorry:' +
                                                                    returnedNewCategory);
                                                            print(
                                                                'Old Product Category:' +
                                                                    stockPositionTextSearchResultList[index]
                                                                        .productCategory
                                                                        .toUpperCase());
                                                            FirebaseDatabase
                                                                .instance
                                                                .ref()
                                                                .child('stores')
                                                                .child(
                                                                'KIRANAWALA_STORE_11')
                                                                .child(
                                                                'products')
                                                                .child(
                                                                stockPositionProductSearchResult
                                                                    .productSKU
                                                                    .toString())
                                                                .child('category')
                                                                .set(
                                                                returnedNewCategory)
                                                                .then((value) {
                                                              print(
                                                                  'PRODUCT CATEGORY UPDATE SUCCESSFUL :' +
                                                                      stockPositionProductSearchResult
                                                                          .productSKU
                                                                          .toString());

                                                              FirebaseDatabase
                                                                  .instance
                                                                  .ref()
                                                                  .child(
                                                                  'stores')
                                                                  .child(
                                                                  'KIRANAWALA_STORE_11')
                                                                  .child(
                                                                  'stockPosition')
                                                                  .child(
                                                                  stockPositionProductSearchResult
                                                                      .productSKU
                                                                      .toString())
                                                                  .child(
                                                                  'productCategory')
                                                                  .set(
                                                                  returnedNewCategory)
                                                                  .then((
                                                                  value) {
                                                                stockPositionProductSearchResult
                                                                    .productCategory =
                                                                    returnedNewCategory;
                                                                print(
                                                                    'stockPositionBa ProductList Size :' +
                                                                        stockPositionSKUToProductDetailsMap
                                                                            .length
                                                                            .toString());
                                                                // print('stockPositionCategoryProductSearchList Size :' + stockPositionCategoryProductsSearchResultList.length.toString());

                                                                print(
                                                                    'Removing Product from stockPositionBarCodeSearchResultsList with SKU :' +
                                                                        stockPositionProductSearchResult
                                                                            .productSKU
                                                                            .toString());

                                                                stockPositionSKUToProductDetailsMap
                                                                    .remove(
                                                                    int.parse(
                                                                        stockPositionProductSearchResult
                                                                            .productSKU
                                                                            .toString()));

                                                                print(
                                                                    'stockPositionBarCodeSearchResultsMap Size :' +
                                                                        stockPositionBarCodeSearchResultsMap
                                                                            .length
                                                                            .toString());
                                                                print(
                                                                    'stockPositionBarCodeSearchResultsMap Size :' +
                                                                        stockPositionSKUToProductDetailsMap
                                                                            .length
                                                                            .toString());
                                                                // print('stockPositionCategoryProductSearchList Size :' + stockPositionCategoryProductsSearchResultList.length.toString());

                                                                stockPositionSKUToProductDetailsMap[int
                                                                    .parse(
                                                                    stockPositionProductSearchResult
                                                                        .productSKU
                                                                        .toString())] =
                                                                    stockPositionProductSearchResult;

                                                                print(
                                                                    'stockPositionCategoryProductMap Size :' +
                                                                        stockPositionSKUToProductDetailsMap
                                                                            .length
                                                                            .toString());
                                                                print(
                                                                    'stockPositionCategoryProductSearchResultsMap Size :' +
                                                                        stockPositionSKUToProductDetailsMap
                                                                            .length
                                                                            .toString());
                                                                // print('stockPositionCategoryProductSearchMap Size :' + stockPositionCategoryProductsSearchResultList.length.toString());

                                                                stockPositionProductDetailsList =
                                                                [];

                                                                stockPositionSKUToProductDetailsMap
                                                                    .forEach((
                                                                    key,
                                                                    value) {
                                                                  stockPositionProductDetailsList
                                                                      .add(
                                                                      value);
                                                                });

                                                                print(
                                                                    'stockPositionProductDetailsList Size :' +
                                                                        stockPositionProductDetailsList
                                                                            .length
                                                                            .toString());

                                                                // playAddToCartSound();
                                                                setState(() {
                                                                  singleProductInfoUpdateInProgress = false;
                                                                });
                                                              });
                                                            });
                                                          }
                                                        });
                                                      },
                                                      child: Text(
                                                        stockPositionTextSearchResultList[index].productCategory.toUpperCase(),
                                                        maxLines: 3,
                                                        style: const TextStyle(
                                                            color: Colors.black,
                                                            fontSize: 16.0,
                                                            fontWeight: FontWeight.bold,
                                                            fontFamily: "Montserrat"),
                                                      ),
                                                    )),
                                              ]
                                          ),
                                        ),
                                        Expanded(
                                          flex: 4,
                                          child:
                                          Row(
                                              children:[
                                                Expanded(
                                                    flex:8,
                                                    child:
                                                    ElevatedButton(
                                                      style: ElevatedButton.styleFrom(
                                                        shape: RoundedRectangleBorder(
                                                          borderRadius: BorderRadius.zero,
                                                        ),
                                                      ),
                                                      onPressed:(){
                                                        print('Brand Button Pressed');
                                                        singleProductInfoUpdateInProgress = true;
                                                        stockPositionProductSearchResult = stockPositionTextSearchResultList[index];
                                                        Navigator.of(context).push<dynamic>(
                                                            MaterialPageRoute<dynamic>(
                                                                builder:(BuildContext context){
                                                                  return UpdateProductSelectProductBrand();
                                                                }
                                                            )
                                                        ).then((dynamic value) {
                                                          if (value != null &&
                                                              value
                                                                  .toString()
                                                                  .length > 0) {
                                                            String returnedNewBrand = value
                                                                .toString()
                                                                .toUpperCase();
                                                            print(
                                                                'New Product Brand:' +
                                                                    returnedNewBrand);
                                                            print(
                                                                'Old Product Brand:' +
                                                                    stockPositionTextSearchResultList[index]
                                                                        .productCategory
                                                                        .toUpperCase());
                                                            FirebaseDatabase
                                                                .instance
                                                                .ref()
                                                                .child('stores')
                                                                .child(
                                                                'KIRANAWALA_STORE_11')
                                                                .child(
                                                                'products')
                                                                .child(
                                                                stockPositionProductSearchResult
                                                                    .productSKU
                                                                    .toString())
                                                                .child('brand')
                                                                .set(
                                                                returnedNewBrand)
                                                                .then((value) {
                                                              print(
                                                                  'PRODUCT CATEGORY UPDATE SUCCESSFUL :' +
                                                                      stockPositionProductSearchResult
                                                                          .productSKU
                                                                          .toString());

                                                              FirebaseDatabase
                                                                  .instance
                                                                  .ref()
                                                                  .child(
                                                                  'stores')
                                                                  .child(
                                                                  'KIRANAWALA_STORE_11')
                                                                  .child(
                                                                  'stockPosition')
                                                                  .child(
                                                                  stockPositionProductSearchResult
                                                                      .productSKU
                                                                      .toString())
                                                                  .child(
                                                                  'productBrand')
                                                                  .set(
                                                                  returnedNewBrand)
                                                                  .then((
                                                                  value) {
                                                                stockPositionProductSearchResult
                                                                    .productBrand =
                                                                    returnedNewBrand;
                                                                print(
                                                                    'stockPositionBa ProductList Size :' +
                                                                        stockPositionSKUToProductDetailsMap
                                                                            .length
                                                                            .toString());
                                                                // print('stockPositionCategoryProductSearchList Size :' + stockPositionCategoryProductsSearchResultList.length.toString());

                                                                print(
                                                                    'Removing Product from stockPositionBarCodeSearchResultsList with SKU :' +
                                                                        stockPositionProductSearchResult
                                                                            .productSKU
                                                                            .toString());

                                                                stockPositionSKUToProductDetailsMap
                                                                    .remove(
                                                                    int.parse(
                                                                        stockPositionProductSearchResult
                                                                            .productSKU
                                                                            .toString()));

                                                                print(
                                                                    'stockPositionBarCodeSearchResultsMap Size :' +
                                                                        stockPositionBarCodeSearchResultsMap
                                                                            .length
                                                                            .toString());
                                                                print(
                                                                    'stockPositionBarCodeSearchResultsMap Size :' +
                                                                        stockPositionSKUToProductDetailsMap
                                                                            .length
                                                                            .toString());
                                                                // print('stockPositionCategoryProductSearchList Size :' + stockPositionCategoryProductsSearchResultList.length.toString());

                                                                stockPositionSKUToProductDetailsMap[int
                                                                    .parse(
                                                                    stockPositionProductSearchResult
                                                                        .productSKU
                                                                        .toString())] =
                                                                    stockPositionProductSearchResult;

                                                                print(
                                                                    'stockPositionCategoryProductMap Size :' +
                                                                        stockPositionSKUToProductDetailsMap
                                                                            .length
                                                                            .toString());
                                                                print(
                                                                    'stockPositionCategoryProductSearchResultsMap Size :' +
                                                                        stockPositionSKUToProductDetailsMap
                                                                            .length
                                                                            .toString());
                                                                // print('stockPositionCategoryProductSearchMap Size :' + stockPositionCategoryProductsSearchResultList.length.toString());

                                                                stockPositionProductDetailsList =
                                                                [];

                                                                stockPositionSKUToProductDetailsMap
                                                                    .forEach((
                                                                    key,
                                                                    value) {
                                                                  stockPositionProductDetailsList
                                                                      .add(
                                                                      value);
                                                                });

                                                                print(
                                                                    'stockPositionProductDetailsList Size :' +
                                                                        stockPositionProductDetailsList
                                                                            .length
                                                                            .toString());

                                                                // playAddToCartSound();
                                                                setState(() {
                                                                  singleProductInfoUpdateInProgress = false;
                                                                });
                                                              });
                                                            });
                                                          }
                                                        });
                                                      },
                                                      child: Text(
                                                        stockPositionTextSearchResultList[index].productBrand.toUpperCase(),
                                                        maxLines: 3,
                                                        style: const TextStyle(
                                                            color: Colors.black,
                                                            fontSize: 16.0,
                                                            fontWeight: FontWeight.bold,
                                                            fontFamily: "Montserrat"),
                                                      ),
                                                    )),
                                              ]
                                          ),
                                        ),
                                        // Expanded(
                                        //   flex: 4,
                                        //   child:
                                        //   ElevatedButton(
                                        //     style: ElevatedButton.styleFrom(
                                        //       shape: RoundedRectangleBorder(
                                        //         borderRadius: BorderRadius.zero,
                                        //       ),
                                        //     ),
                                        //     onPressed:(){
                                        //       print('Product Brand Button Pressed');
                                        //       stockPositionProductSearchResult = stockPositionTextSearchResultList[index];
                                        //     },
                                        //     child: Text(
                                        //       stockPositionTextSearchResultList[index].productBrand.toUpperCase(),
                                        //       maxLines: 3,
                                        //       style: const TextStyle(
                                        //           color: Colors.black,
                                        //           fontSize: 16.0,
                                        //           fontWeight: FontWeight.bold,
                                        //           fontFamily: "Montserrat"),
                                        //     ),
                                        //   ),
                                        // ),
                                      Expanded(
                                        flex: 4,
                                        child:
                                        Row(
                                          children: [
                                            Expanded(
                                                flex: 2,
                                                child:
                                                ElevatedButton(
                                                  style: ElevatedButton.styleFrom(
                                                    shape: RoundedRectangleBorder(
                                                      borderRadius: BorderRadius.zero,
                                                    ),
                                                  ),
                                                  onPressed:(){
                                                    print('Product Brand Button Pressed');
                                                    stockPositionProductSearchResult = stockPositionTextSearchResultList[index];
                                                  },
                                                  child: Text(
                                                    stockPositionTextSearchResultList[index].productSKU.toString().toUpperCase(),
                                                    maxLines: 3,
                                                    style: const TextStyle(
                                                        color: Colors.black,
                                                        fontSize: 12.0,
                                                        fontWeight: FontWeight.bold,
                                                        fontFamily: "Montserrat"),
                                                  ),
                                                ),),
                                            Expanded(
                                                flex: 2,
                                                child:
                                                ElevatedButton(
                                                  style: ElevatedButton.styleFrom(
                                                    shape: RoundedRectangleBorder(
                                                      borderRadius: BorderRadius.zero,
                                                    ),
                                                  ),
                                                  onPressed:(){
                                                    print('Product Brand Button Pressed');
                                                    stockPositionProductSearchResult = stockPositionTextSearchResultList[index];
                                                  },
                                                  child: Text(
                                                    stockPositionTextSearchResultList[index].productBarCode.toString().toUpperCase(),
                                                    maxLines: 3,
                                                    style: const TextStyle(
                                                        color: Colors.black,
                                                        fontSize: 12.0,
                                                        fontWeight: FontWeight.bold,
                                                        fontFamily: "Montserrat"),
                                                  ),
                                                ),),
                                          ],
                                        )
                                      ),
                                        Expanded(
                                            flex: 4,
                                            child:
                                            Row(
                                              children: [
                                                Expanded(
                                                  flex: 2,
                                                  child:
                                                  ElevatedButton(
                                                    style: ElevatedButton.styleFrom(
                                                      shape: RoundedRectangleBorder(
                                                        borderRadius: BorderRadius.zero,
                                                      ),
                                                    ),
                                                    onPressed:(){
                                                      print('Product Status Button Pressed');
                                                      stockPositionProductSearchResult = stockPositionTextSearchResultList[index];
                                                      singleProductInfoUpdateInProgress = true;
                                                      String newStatus = stockPositionProductSearchResult.productStatus.toString().toUpperCase();
                                                          if(newStatus == 'ACTIVE')
                                                            {
                                                              newStatus = 'INACTIVE';
                                                            }
                                                          else
                                                            {
                                                              newStatus = 'ACTIVE';
                                                            }


                                                          FirebaseDatabase
                                                              .instance
                                                              .ref()
                                                              .child('stores')
                                                              .child(
                                                              'KIRANAWALA_STORE_11')
                                                              .child(
                                                              'products')
                                                              .child(
                                                              stockPositionProductSearchResult
                                                                  .productSKU
                                                                  .toString())
                                                              .child('status')
                                                              .set(
                                                              newStatus)
                                                              .then((value) {
                                                            print(
                                                                'PRODUCT CATEGORY UPDATE SUCCESSFUL :' +
                                                                    stockPositionProductSearchResult
                                                                        .productSKU
                                                                        .toString());

                                                              stockPositionProductSearchResult
                                                                  .productStatus = newStatus;
                                                              print(
                                                                  'stockPositionBa ProductList Size :' +
                                                                      stockPositionSKUToProductDetailsMap
                                                                          .length
                                                                          .toString());
                                                              // print('stockPositionCategoryProductSearchList Size :' + stockPositionCategoryProductsSearchResultList.length.toString());

                                                              print(
                                                                  'Removing Product from stockPositionBarCodeSearchResultsList with SKU :' +
                                                                      stockPositionProductSearchResult
                                                                          .productSKU
                                                                          .toString());

                                                              stockPositionSKUToProductDetailsMap
                                                                  .remove(
                                                                  int.parse(
                                                                      stockPositionProductSearchResult
                                                                          .productSKU
                                                                          .toString()));

                                                              print(
                                                                  'stockPositionBarCodeSearchResultsMap Size :' +
                                                                      stockPositionBarCodeSearchResultsMap
                                                                          .length
                                                                          .toString());
                                                              print(
                                                                  'stockPositionBarCodeSearchResultsMap Size :' +
                                                                      stockPositionSKUToProductDetailsMap
                                                                          .length
                                                                          .toString());
                                                              // print('stockPositionCategoryProductSearchList Size :' + stockPositionCategoryProductsSearchResultList.length.toString());

                                                              stockPositionSKUToProductDetailsMap[int
                                                                  .parse(
                                                                  stockPositionProductSearchResult
                                                                      .productSKU
                                                                      .toString())] =
                                                                  stockPositionProductSearchResult;

                                                              print(
                                                                  'stockPositionCategoryProductMap Size :' +
                                                                      stockPositionSKUToProductDetailsMap
                                                                          .length
                                                                          .toString());
                                                              print(
                                                                  'stockPositionCategoryProductSearchResultsMap Size :' +
                                                                      stockPositionSKUToProductDetailsMap
                                                                          .length
                                                                          .toString());
                                                              // print('stockPositionCategoryProductSearchMap Size :' + stockPositionCategoryProductsSearchResultList.length.toString());

                                                              stockPositionProductDetailsList =
                                                              [];

                                                              stockPositionSKUToProductDetailsMap
                                                                  .forEach((
                                                                  key,
                                                                  value) {
                                                                stockPositionProductDetailsList
                                                                    .add(
                                                                    value);
                                                              });

                                                              print(
                                                                  'stockPositionProductDetailsList Size :' +
                                                                      stockPositionProductDetailsList
                                                                          .length
                                                                          .toString());

                                                              // playAddToCartSound();
                                                              setState(() {
                                                                singleProductInfoUpdateInProgress = false;
                                                              });
                                                          });
                                                    },
                                                    child: Text(
                                                      stockPositionTextSearchResultList[index].productStatus.toString().toUpperCase(),
                                                      maxLines: 3,
                                                      style: const TextStyle(
                                                          color: Colors.black,
                                                          fontSize: 12.0,
                                                          fontWeight: FontWeight.bold,
                                                          fontFamily: "Montserrat"),
                                                    ),
                                                  ),),
                                                Expanded(
                                                  flex: 2,
                                                  child:
                                                  ElevatedButton(
                                                    style: ElevatedButton.styleFrom(
                                                      shape: RoundedRectangleBorder(
                                                        borderRadius: BorderRadius.zero,
                                                      ),
                                                    ),
                                                    onPressed:(){
                                                      print('Product Online Status Button Pressed');
                                                      stockPositionProductSearchResult = stockPositionTextSearchResultList[index];
                                                    },
                                                    child: Text(
                                                      stockPositionTextSearchResultList[index].productOnlineStatus.toString().toUpperCase(),
                                                      maxLines: 3,
                                                      style: const TextStyle(
                                                          color: Colors.black,
                                                          fontSize: 12.0,
                                                          fontWeight: FontWeight.bold,
                                                          fontFamily: "Montserrat"),
                                                    ),
                                                  ),),
                                              ],
                                            )
                                        ),
                                    ],
                                  ),
                                  )
                                            ]
                                        ),
                                    ),
                                  ],
                                ),
                              ));
                        }),
                  ),
                ),
              ]),
          ),
        ),
      ),
    );
  }
}