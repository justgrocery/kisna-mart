import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/services.dart';
import 'package:ansimart/confirm-product-status-update.dart';
import 'package:ansimart/inventory-manager.dart';
import 'package:ansimart/online-store-show-cart.dart';
import 'package:ansimart/product-update-options.dart';
import 'package:ansimart/show-product-details.dart';
import 'package:ansimart/store-admin.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';
import '../main.dart';
import 'confirm-cart-delete.dart';
import 'home-page-list-view-search.dart';
import 'inventory-manager-show-product-stock-position.dart';
import 'package:intl/intl.dart';

import 'online-store-home.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';

// class CartProduct {
//   String productName;
//   String productSKU;
//   String productBarCode;
//   num productPrice;
//   String productImageURL;
//   num qtyInCart;
//   int timeStamp;
//   String productCategory;
//   String productBrand;
//
//   CartProduct(this.productName, this.productSKU, this.productBarCode,
//       this.productPrice, this.productImageURL, this.qtyInCart,this.timeStamp,this.productCategory, this.productBrand);
// }



dynamic globalContext;
Map<int, GlobalKey> cardKeys = new Map();
bool qtyupdated = true;

// List<imProductBasicDetails> categoryProducts =
//     categoryProductListMap[categorySelected]!;

class OnlineStoreShowSelectedCategoryProducts extends StatefulWidget {

    @override
  _OnlineStoreShowSelectedCategoryProductsState createState() =>
      _OnlineStoreShowSelectedCategoryProductsState();
}

  class _OnlineStoreShowSelectedCategoryProductsState
    extends State<OnlineStoreShowSelectedCategoryProducts  > {

    late AppBar appBar;

  FocusNode categoryProductListFocusNode = new FocusNode();
  FocusNode categoryProductSearchTextFormFieldFocusNode = new FocusNode();
  FocusNode categoryProductSearchTextInputFocusNode = new FocusNode();

  TextEditingController categoryProductSearchTextEditingController = new TextEditingController();


  final ItemScrollController categoryProductSearchResultItemScrollController = ItemScrollController();
  final ItemPositionsListener categoryProductSearchResultItemPositionsListener = ItemPositionsListener.create();
  final ScrollOffsetController categoryProductSearchResultScrollOffsetController = ScrollOffsetController();

  Future scrollToItem(int index) async {
    categoryProductSearchResultItemScrollController.scrollTo(index: index, duration: Duration(seconds: 1));
    // productBarcodeInputFocusNode.requestFocus();
  }

  @override
  void initState() {
    WidgetsFlutterBinding.ensureInitialized();
    super.initState();

    categoryProductsSearchResults = categoryProducts;

    categoryProductsSearchResults.sort((dynamic a, dynamic b) {
      return a.productName .compareTo(b.productName);
    });

    WidgetsBinding.instance?.addPostFrameCallback((_) {
      if(categoryProducts.length > 0) {
        FocusScope.of(context).requestFocus(categoryProductListFocusNode);
        scrollToItem(highlightedCategoryProductsListItemIndex);
      }
    });


  }

  @override
  void dispose() {
    // ServicesBinding.instance.keyboard.removeHandler(_onKey);
    super.dispose();
  }

  Widget onTapImage(BuildContext context, String imageUrl) {
    return Center(child: Image.network(imageUrl));
  }

  Future<Null> updated(StateSetter updateState) async {
    updateState(() {
      setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    appBar = AppBar(
      automaticallyImplyLeading: false,
      centerTitle: true,
      title: Container(
        margin: const EdgeInsets.all(2.0),
        decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: const BorderRadius.all(Radius.circular(10.0)),
            border: Border.all(color: Colors.red)),
        child: Text(
          'KIRANAWALA',
          style: const TextStyle(
            fontFamily: 'Montserrat',
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 30.0,
          ),
        ),
      ),
    );
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
    return FocusScope(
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
        if(categoryProductListFocusNode.hasFocus)
        {
          print('FocusScope:_scrollablePositionedListFocusNode.hasFocus:' + categoryProductListFocusNode.hasFocus.toString());
          if (categoryProducts.length > 0)
          {
            highlightedCategoryProductsListItemIndex = highlightedCategoryProductsListItemIndex + 1;
            if (highlightedCategoryProductsListItemIndex == categoryProducts.length) {
              highlightedCategoryProductsListItemIndex = 0;
            }
            setState(() {
              scrollToItem(highlightedCategoryProductsListItemIndex);
            });
          }
        }
        else
        {
          if (categoryProducts.length > 0)
          {
            FocusScope.of(context).requestFocus(categoryProductListFocusNode);

            setState(() {
              highlightedCategoryProductsListItemIndex = 0;
              scrollToItem(highlightedCategoryProductsListItemIndex);
            });
          }
        }
        print('FocusScope -> Focus ->arrowDown:Handled');
        return KeyEventResult.handled;
      }
      if (event.isKeyPressed(LogicalKeyboardKey.arrowUp)) {
        print('FocusScope:Arrow Key Up Pressed.');
        if(categoryProductListFocusNode.hasFocus)
        {
          print('FocusScope:_scrollablePositionedListFocusNode.hasFocus:' + categoryProductListFocusNode.hasFocus.toString());
          if (categoryProducts.length > 0)
          {
            highlightedCategoryProductsListItemIndex = highlightedCategoryProductsListItemIndex - 1;
            if (highlightedCategoryProductsListItemIndex < 0) {
              highlightedCategoryProductsListItemIndex = textBasedSearchResultList.length - 1;
            }
            setState(() {
              scrollToItem(highlightedCategoryProductsListItemIndex);
            });
          }
        }
        else
        {
          if (categoryProducts.length > 0)
          {
            FocusScope.of(context).requestFocus(categoryProductListFocusNode);

            highlightedCategoryProductsListItemIndex = highlightedCategoryProductsListItemIndex - 1;
            if(highlightedCategoryProductsListItemIndex < 0)
            {
              highlightedCategoryProductsListItemIndex = categoryProducts.length - 1;
            }
            setState(() {
              scrollToItem(highlightedCategoryProductsListItemIndex);
            });
          }
        }

        print('FocusScope -> Focus ->arrowUp:Handled');
        return KeyEventResult.handled;
      }
      if (event.isKeyPressed(LogicalKeyboardKey.tab)) {
        // if(!productSnapshotListLoading && productSnapshotListAvailable)
        // {
        //   print('Navigating to Text Search Page.');
        // }
        // else
        // {
        //   print('Either raw data is being downloaded or something went wrong. Please wait.');
        // }

        print('FocusScope -> Focus ->Tab:Handled');
        // _refreshIndicatorKey.currentState!.show();
        return KeyEventResult.handled;
      }
      if (event.isKeyPressed(LogicalKeyboardKey.escape)) {
        print('InventoryManagerTextBasedProductLookUp -> FocusScope -> Focus ->Escape: Captured');
        print('InventoryManagerTextBasedProdu > FocusScope -> Focus -> Escape -> textBasedSearchResultListFocusNode.hasFocus:' + categoryProductListFocusNode.hasFocus.toString());
        print('InventoryManagerTextBasedProdu > FocusScope -> Focus -> Escape -> searchTextInputFocusNode.hasFocus:' + categoryProductSearchTextInputFocusNode.hasFocus.toString());
        if(categoryProductListFocusNode.hasFocus) {
          print('FocusScope:textBasedSearchResultListFocusNode.hasFocus');
          // searchTextInput = '';
          // searchTextInputTextEditingController.text = '';



          if(highlightedCategoryProductsListItemIndex > 0) {
            highlightedCategoryProductsListItemIndex = 0;

            setState(() {
              scrollToItem(highlightedCategoryProductsListItemIndex);
            });
          }
          else
          {
            FocusScope.of(context).requestFocus(categoryProductSearchTextInputFocusNode);
          }

        }
        else if(categoryProductSearchTextInputFocusNode.hasFocus)
        {
          if(searchTextInput.length > 0 )
          {
            print('InventoryManagerTextBasedProductLookup -> Escape -> searchTextInputFocusNode -> textBasedSearchResultList' + categoryProducts.length.toString() );
            print('InventoryManagerTextBasedProductLookup -> Escape -> searchTextInputFocusNode -> imProductBasicDetailsList' + categoryProducts.length.toString() );
            searchTextInput = '';
            categoryProductSearchTextEditingController.text = '';
            // textBasedSearchResultList = imProductBasicDetailsList;

            imProductBasicDetailsList.clear();
            textBasedSearchResultList.clear();
            stockPositionSKUToProductDetailsMap.forEach((key, value) {
              stockPositionProductDetailsList.add(value);
              textBasedSearchResultList.add(value);
            });
            // textBasedSearchResultList =
            //     imProductBasicDetailsList;
            setState(() {

            });

            FocusScope.of(context).requestFocus(categoryProductSearchTextInputFocusNode);
            setState(() {

            });
          }
          else
          {
            print('InventoryManagerTextBasedProductLookup -> Escape -> searchTextInputFocusNode -> textBasedSearchResultList' + categoryProducts.length.toString() );
            print('InventoryManagerTextBasedProductLookup -> Escape -> searchTextInputFocusNode -> imProductBasicDetailsList' + imProductBasicDetailsList.length.toString() );

            categoryProducts.clear();
            categoryProductCodeToProductDetailsMap.clear();

            Navigator.of(context).pop();
            Navigator.of(context).push<dynamic>(
                MaterialPageRoute(builder:(BuildContext context){
                  return HomePageListViewSearch();
                })
            );
          }

        }
        return KeyEventResult.handled;
      }
      if (event.isKeyPressed(LogicalKeyboardKey.enter) || event.isKeyPressed(LogicalKeyboardKey.numpadEnter)) {
        print('FocusScope -> Focus ->Enter:Handled');
        // if(categoryProductListFocusNode.hasFocus)
        // {
        //   print('FocusScope:_scrollablePositionedListFocusNode.hasFocus:' + categoryProductListFocusNode.hasFocus.toString());
        //   print('Highlighted Item Index:' + highlightedCategoryProductsListItemIndex.toString());
        //   // print(textBasedSearchResultList[highlightedTextBasedSearchResultItemIndex]['title']);
        //   // print(textBasedSearchResultList[highlightedTextBasedSearchResultItemIndex]['barcode']);
        //   // print(textBasedSearchResultList[highlightedTextBasedSearchResultItemIndex]['productcode']);
        //   // print(textBasedSearchResultList[highlightedTextBasedSearchResultItemIndex]['price']);
        //   // print(textBasedSearchResultList[highlightedTextBasedSearchResultItemIndex]['category']);
        //   // print(textBasedSearchResultList[highlightedTextBasedSearchResultItemIndex]['brand']);
        //   // print(textBasedSearchResultList[highlightedTextBasedSearchResultItemIndex]['imageurl']);
        //   imProductBasicDetails productBasicDetails = categoryProductsSearchResults[highlightedCategoryProductsListItemIndex];
        //   // imProductBasicDetails(
        //   //     textBasedSearchResultList[highlightedTextBasedSearchResultItemIndex]['title'],
        //   //     textBasedSearchResultList[highlightedTextBasedSearchResultItemIndex]['price'],
        //   //     textBasedSearchResultList[highlightedTextBasedSearchResultItemIndex]['productcode'],
        //   //     textBasedSearchResultList[highlightedTextBasedSearchResultItemIndex]['barcode'],
        //   //     textBasedSearchResultList[highlightedTextBasedSearchResultItemIndex]['imageurl'],
        //   //     textBasedSearchResultList[highlightedTextBasedSearchResultItemIndex]['category'],
        //   //     textBasedSearchResultList[highlightedTextBasedSearchResultItemIndex]['brand'],
        //   //     'ACTIVE',
        //   //     'KIRANAWALA_STORE_11',
        //   //     'NA'
        //   //     );
        //   // print(productBasicDetails);
        //
        //   // Navigator.of(context).pop();
        //
        //   imProductFound = true;
        //   imSKUToUpdate =
        //       productBasicDetails
        //           .productID;
        //   imProductSearchResult =
        //       productBasicDetails;
        //
        //   imBarCodeSearchResultsMap.clear();
        //   imBarCodeSearchResultsMap[imSKUToUpdate] = imProductSearchResult;
        //
        //   imBarCodeSearchResults.clear();
        //   imBarCodeSearchResultsMap.forEach((key, value) {
        //     imBarCodeSearchResults.add(value);
        //   });
        //
        //   print('Length of List:' + imBarCodeSearchResults.length.toString());
        //
        //   Navigator.of(context).pop();
        //
        //   Navigator.of(context).push<dynamic>(
        //       MaterialPageRoute<dynamic>(
        //           builder: (BuildContext context) {
        //             return ProductUpdateOptions();
        //           }
        //       )
        //   );
        // }
        // else
        // {
        //   FocusScope.of(context).requestFocus(categoryProductSearchTextInputFocusNode);
        // }
        return KeyEventResult.handled;
      }
      return KeyEventResult.ignored;
    },
    child:  WillPopScope(
      onWillPop: () async{
        Navigator.of(context).pop(null);
        return true;
      },
      child: Scaffold(
        appBar: AppBar(
          actions: [
            IconButton(
              icon: Icon(Icons.home),
              onPressed: () {
                highlightedCategoryProductsListItemIndex = 0;
                Navigator.of(context).pop(null);
                Navigator.of(context).push<dynamic>(
                  MaterialPageRoute<dynamic>(builder:(BuildContext context){
                    return OnlineStoreHome();
                  })
                );
              },
            ),
            IconButton(
              icon: Icon(Icons.search_rounded),
              onPressed: () {
                highlightedCategoryProductsListItemIndex = 0;
                imRetrievingProductDetails = false;
                // getBarCode();

                Navigator.of(context).pop();
                Navigator.of(context).push<dynamic>(
                    MaterialPageRoute<dynamic>(builder: (BuildContext context) {
                      return const InventoryManager();
                    })
                );
              },
            ),
            IconButton(
              icon: Icon(Icons.shopping_cart_rounded),
              onPressed: () {
                highlightedCategoryProductsListItemIndex = 0;
                imRetrievingProductDetails = false;
                // getBarCode();

                Navigator.of(context).pop();
                Navigator.of(context).push<dynamic>(
                    MaterialPageRoute<dynamic>(builder: (BuildContext context) {
                      return OnlineStoreShowCart();
                    })
                );
              },
            )
          ],
          automaticallyImplyLeading: false,
          // leading: <Widget>[IconButton(
          //   icon: Icon(Icons.home),
          //   onPressed: () {
          //     highlightedCategoryProductsListItemIndex = 0;
          //     Navigator.of(context).pop();
          //     Navigator.push<dynamic>(context,
          //         MaterialPageRoute<dynamic>(builder: (BuildContext context) {
          //           return HomePageListViewSearch();
          //         }));
          //   },
          // ),]
          title: Center(
            child: Text(
              categorySelected,
              style: TextStyle(
                  color: Colors.black,
                  fontFamily: "Montserrat",
                  fontWeight: FontWeight.bold,
                  fontSize: 18.0),
            ),
          ),
          // actions: <Widget>[
          //   //Adding the search widget in AppBar
          //   IconButton(
          //     tooltip: 'Search',
          //     icon: const Icon(Icons.search),
          //     onPressed: () {
          //       Navigator.of(context).pop();
          //       Navigator.of(context).push<dynamic>(
          //           MaterialPageRoute<dynamic>(builder: (BuildContext context) {
          //             return const AlgoliaSearch(title: 'KIRANAWALA');
          //           }));
          //     },
          //   ),
          // ],
        ),
        body:
            // StreamBuilder(
        //   builder: (BuildContext context, AsyncSnapshot<dynamic> snapshot) {
        //     if (snapshot.hasData) {
        //       if (snapshot.data != null &&
        //           snapshot.data.snapshot.value != null) {
        //         Map<dynamic, dynamic> map = snapshot.data.snapshot.value;
        //         List<dynamic> productListFromEvent = map.values.toList();
        //         // Map<int,
        //         //     imProductBasicDetails> prodCodeProdDetailsMap = new Map();
        //         categoryProductCodeToProdDetailsMap.clear();
        //         categoryProducts = [];
        //         productListFromEvent.forEach((dynamic value) {
        //           if (value['title'] != null && value['imageurl'] != null ) {
        //             // print(value);
        //             imProductSnapshotList.add(value);
        //             imProductSnapshotMap[int.parse(value['productcode'].toString())] =
        //                 value;
        //             String recentStockOutwardDate = 'N/A';
        //             String recentStockOutwardTime = 'N/A';
        //             String recentStockOutwardTimeStamp = 'N/A';
        //             String recentStockOutwardTimeAsMilliSecondsSinceEpoch = 'N/A';
        //             String productStatus = 'N/A';
        //             String productParentStore = 'N/A';
        //             String productCreationTimeStamp = 'N/A';
        //
        //             if(value['recentStockOutwardDate'] != null)
        //               recentStockOutwardDate = value['recentStockOutwardDate'];
        //
        //             if(value['recentStockOutwardTime'] != null)
        //             {
        //               recentStockOutwardTime = value['recentStockOutwardTime'].toString();
        //             }
        //
        //             if(value['status'] != null) {
        //               productStatus =
        //                   value['status'].toString();
        //             }
        //
        //             if(value['parentStore'] != null) {
        //               productStatus =
        //                   value['parentStore'].toString();
        //             }
        //
        //             if(value['creationTimeStamp'] != null) {
        //               productCreationTimeStamp =
        //                   value['creationTimeStamp'].toString();
        //             }
        //
        //             if(value['recentStockOutwardTimeStamp'] != null) {
        //               recentStockOutwardTimeStamp =
        //                   value['recentStockOutwardTimeStamp'].toString();
        //             }
        //
        //             if(value['recentStockOutwardTimeAsMilliSecondsSinceEpoch'] != null) {
        //               recentStockOutwardTimeAsMilliSecondsSinceEpoch =
        //                   value['recentStockOutwardTimeAsMilliSecondsSinceEpoch'].toString();
        //             }
        //
        //             categoryProductCodeToProdDetailsMap[int.parse(
        //                 value['productcode'].toString())] =
        //                 imProductBasicDetails(
        //                     value['title'],
        //                     value['price'],
        //                     value['productcode'],
        //                     value['barcode'],
        //                     value['imageurl'],
        //                     value['category'],
        //                     value['brand'],
        //                     productStatus,
        //                     productParentStore,
        //                     productCreationTimeStamp,
        //                     recentStockOutwardDate,
        //                     recentStockOutwardTime,
        //                     recentStockOutwardTimeStamp,
        //                     recentStockOutwardTimeAsMilliSecondsSinceEpoch
        //                 );
        //
        //             categoryProducts.add(
        //                 imProductBasicDetails(
        //                     value['title'],
        //                     value['price'],
        //                     value['productcode'],
        //                     value['barcode'],
        //                     value['imageurl'],
        //                     value['category'],
        //                     value['brand'],
        //                     productStatus,
        //                     productParentStore,
        //                     productCreationTimeStamp,
        //                     recentStockOutwardDate,
        //                     recentStockOutwardTime,
        //                     recentStockOutwardTimeStamp,
        //                     recentStockOutwardTimeAsMilliSecondsSinceEpoch
        //                 ));
        //           }
        //         });
        //
        //         categoryProducts.sort((a, b) {
        //           return a.productName
        //               .toLowerCase()
        //               .compareTo(b.productName.toLowerCase());
        //         });
        //         return
        Column(children: [
            SizedBox(
            width: MediaQuery.of(context).size.width,
            height: appBar.preferredSize.height,
            child:
            RawKeyboardListener(
              onKey:(key){
                // print(key);
                // print(key.data);
                // print(key.runtimeType.toString());
                // print(key.logicalKey.keyId);
                // print(key.logicalKey.keyLabel);
                // if(key.runtimeType.toString() == 'RawKeyDownEvent'){
                //   if(key.logicalKey.keyLabel == 'Arrow Down')
                //   {
                //     print('Arrow Down Pressed');
                //   }
                //   if(key.logicalKey.keyLabel == 'Arrow Up')
                //   {
                //     print('Arrow Up Pressed');
                //   }
                // }
                //

              },
              focusNode: categoryProductSearchTextFormFieldFocusNode,
              child: TextFormField(
                focusNode: categoryProductSearchTextInputFocusNode  ,
                controller: categoryProductSearchTextEditingController,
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
                        fontSize: 30.0,
                        fontWeight: FontWeight.bold)),
                onChanged: (value) {
                  highlightedCategoryProductsListItemIndex = 0;
                  if (value != null) {
                    if (value
                        .toString()
                        .length > 3) {
                      // print(value);

                      searchTextInput = value.toString();
                      print('searchTextInput:' + searchTextInput);

                      List<dynamic> tempSearchResultList = [];

                      stockPositionCategoryProductMap.forEach((key,stockPositionCategoryProduct) {
                        if (stockPositionCategoryProduct.productName != null &&
                            stockPositionCategoryProduct.productName.toString()
                                .toLowerCase()
                                .contains(
                                searchTextInput.toLowerCase())) {
                          tempSearchResultList.add(stockPositionCategoryProduct);
                        }
                      });


                      stockPositionCategoryProductsSearchResultList.clear();
                      stockPositionCategoryProductsSearchResultsMap.clear();

                      tempSearchResultList.reversed.forEach((
                          element) {
                        stockPositionCategoryProductsSearchResultList.add(element);
                        stockPositionCategoryProductsSearchResultsMap[element.productSKU] =
                            element;
                      });

                      print('stockPositionCategoryProductsSearchResultList size:' +
                          stockPositionCategoryProductsSearchResultList.length
                              .toString());
                      print('stockPositionCategoryProductsSearchResultsMap size:' +
                          stockPositionCategoryProductsSearchResultsMap.length
                              .toString());
                      // print('imProductBasicDetailsMap size:' +
                      //     imProductCodeToProductBasicDetailsMap.length
                      //         .toString());


                      // print(textBasedSearchResultList);

                      // productBarCodeInput = value.toString();
                      // print('BarCode Input:' + productBarCodeInput);
                      // productBarCodeTextEditingController.text = '';
                      // getProductDetails();
                      // print(textBasedSearchResultList.length);
                      // print(textBasedSearchResultList);
                      setState(() {

                      });
                    }
                    else {
                      print(
                          'Entered Text / Info is insufficient for search. Please enter more info.');
                      stockPositionCategoryProductsSearchResultList.clear();
                      stockPositionCategoryProductsSearchResultsMap.clear();

                      stockPositionCategoryProductMap.forEach((key, stockPositionCategoryProduct) {
                        stockPositionCategoryProductsSearchResultList.add(stockPositionCategoryProduct);
                        stockPositionCategoryProductsSearchResultsMap[stockPositionCategoryProduct.productSKU] =
                            stockPositionCategoryProduct;
                      });
                      // textBasedSearchResultList =
                      //     imProductBasicDetailsList;
                      setState(() {

                      });
                    }
                  }

                },
                onFieldSubmitted: (value) {
                  FocusScope.of(context).requestFocus(categoryProductSearchTextInputFocusNode);
                },
              ),
            )
        ),
          SizedBox(
            width: MediaQuery.of(context).size.width,
            height: appBar.preferredSize.height,
            child: FittedBox(
              fit: BoxFit.contain,
              child: Text('Products Matched:' + stockPositionCategoryProductsSearchResultList.length.toString(),
                style: const TextStyle(
                  fontFamily: 'Montserrat',
                  color: Colors.red,
                  fontWeight: FontWeight.bold,
                  fontSize: 48.0,
                  backgroundColor: Colors.white,
                ),
              ),
            ),
          ),
                          SizedBox(
                            height: MediaQuery.of(context).size.height - (appBar.preferredSize.height * 4) ,
                            child: RawKeyboardListener
                              (
                              focusNode: categoryProductListFocusNode,
                              onKey: null,
                              child: ScrollablePositionedList.builder(
                                  itemScrollController: categoryProductSearchResultItemScrollController,
                                  itemPositionsListener: categoryProductSearchResultItemPositionsListener,
                                  scrollOffsetController: categoryProductSearchResultScrollOffsetController,
                                  reverse: false,
                                  initialScrollIndex: 0,
                                  scrollDirection: Axis.vertical,
                                  itemCount: stockPositionCategoryProductsSearchResultList.length,
                                  itemBuilder: (BuildContext context, int index) {
                                    print(stockPositionCategoryProductsSearchResultList[index].productSKU.toString());
                                    num productCartValue = 0;
                                    if(cartProductMap.containsKey(stockPositionCategoryProductsSearchResultList[index].productSKU.toString()))
                                      {
                                          CartProduct? cartProduct = cartProductMap[stockPositionCategoryProductsSearchResultList[index].productSKU.toString()];
                                          productCartValue = cartProduct!.productPrice * cartProduct.qtyInCart;
                                      }
                                    print(productCartValue.toString());
                                    return InkWell(
                                        focusColor: Colors.blue,
                                        hoverColor: Colors.blue,
                                        onTap: (){
                                          print('clicked item $index');
                                          highlightedCategoryProductsListItemIndex = index;
                                          print('FocusScope:_scrollablePositionedListFocusNode.hasFocus:' + categoryProductListFocusNode.hasFocus.toString());
                                          print('Highlighted Item Index:' + highlightedCategoryProductsListItemIndex.toString());
                                          setState(() {

                                          });
                                        },
                                        onDoubleTap: (){
                                          print('clicked item $index');
                                          highlightedCategoryProductsListItemIndex = index;
                                          print('FocusScope:_scrollablePositionedListFocusNode.hasFocus:' + categoryProductListFocusNode.hasFocus.toString());
                                          print('Highlighted Item Index:' + highlightedCategoryProductsListItemIndex.toString());

                                          stockPositionCategoryProductToUpdate = stockPositionCategoryProductsSearchResultList[highlightedCategoryProductsListItemIndex];
                                          stockPositionCategoryProductSKUToUpdate = stockPositionCategoryProductToUpdate.productSKU;
                                          // Navigator.of(context).pop();

                                          print(productMapForCategory.length.toString());
                                          imProductSearchResult = productMapForCategory[stockPositionCategoryProductToUpdate.productSKU]!;
                                          imSKUToUpdate = stockPositionCategoryProductToUpdate.productSKU;

                                          Navigator.of(context).pop();

                                          Navigator.of(context).push<dynamic>(
                                              MaterialPageRoute<dynamic>(
                                                  builder: (BuildContext context) {
                                                    return ProductUpdateOptions();
                                                  }
                                              )
                                          );

                                        },
                                        child:
                                        Container(
                                          margin: const EdgeInsets.all(2.0),
                                          decoration: BoxDecoration(
                                            // color: (highlightedListViewItemIndex == index)
                                            //     ? listViewItemHighlightedColor
                                            //     : Colors.grey,
                                              color:(highlightedCategoryProductsListItemIndex == index && categoryProductListFocusNode.hasFocus) ? Colors.lightGreen:
                                              ((highlightedCategoryProductsListItemIndex == index && categoryProductSearchTextInputFocusNode.hasFocus) ? Colors.blue:Colors.white),
                                              borderRadius:
                                              const BorderRadius.all(Radius.circular(5.0)),
                                              border: Border.all(color: Colors.blueGrey)),
                                          child: Column(
                                            children: [
                                              SizedBox(
                                                height: appBar.preferredSize.height * 4,
                                                child: Row(
                                                    children: <Widget>[
                                                      Expanded(
                                                        flex: 4,
                                                        child: Padding(
                                                          padding: const EdgeInsets.all(8.0),
                                                          child:
                                                          // Container(
                                                          //   //margin: new EdgeInsets.only(left: 46.0),
                                                          //   decoration: BoxDecoration(
                                                          //     shape: BoxShape.rectangle,
                                                          //     borderRadius:
                                                          //     BorderRadius.circular(8.0),
                                                          //     image: DecorationImage(
                                                          //       image: NetworkImage(stockPositionCategoryProductsSearchResultList[index]
                                                          //           .productImageURL),
                                                          //       fit: BoxFit.contain,
                                                          //     ),
                                                          //   ),
                                                          // ),
                                                          Column(
                                                            children: <Widget>[
                                                            //   Expanded(
                                                            // flex:1,
                                                            //     child:
                                                            //   Container(
                                                            //     height:appBar.preferredSize.height * 1,
                                                            //     decoration: new BoxDecoration(
                                                            //       shape: BoxShape.rectangle,
                                                            //       borderRadius:
                                                            //       new BorderRadius.circular(8.0),
                                                            //     ),
                                                            //     child: ElevatedButton(
                                                            //       style:ButtonStyle(
                                                            //         backgroundColor:MaterialStatePropertyAll(Colors.yellow),
                                                            //       ),
                                                            //       onPressed: (){
                                                            //       },
                                                            //       child: Text(
                                                            //         "\u20B9" +
                                                            //             stockPositionCategoryProductsSearchResultList[index]
                                                            //                 .productPrice.toString(),
                                                            //         maxLines: 4,
                                                            //         style: TextStyle(
                                                            //             color: Colors.black,
                                                            //             fontSize: 18.0,
                                                            //             fontWeight: FontWeight.bold,
                                                            //             fontFamily: "Montserrat"),
                                                            //       ),
                                                            //     ),
                                                            //   )),
                                                            //   Expanded(
                                                            //       flex:2,
                                                            //       child:
                                                            //       Container(
                                                            //         height:appBar.preferredSize.height * 1,
                                                            //         decoration: new BoxDecoration(
                                                            //           shape: BoxShape.rectangle,
                                                            //           borderRadius:
                                                            //           new BorderRadius.circular(8.0),
                                                            //         ),
                                                            //         child: ElevatedButton(
                                                            //           style:ButtonStyle(
                                                            //             backgroundColor:MaterialStatePropertyAll(Colors.yellow),
                                                            //           ),
                                                            //           onPressed: (){
                                                            //           },
                                                            //           child: Text(
                                                            //             "\u20B9" +
                                                            //                 stockPositionCategoryProductsSearchResultList[index]
                                                            //                     .productPrice.toString(),
                                                            //             maxLines: 4,
                                                            //             style: TextStyle(
                                                            //                 color: Colors.black,
                                                            //                 fontSize: 18.0,
                                                            //                 fontWeight: FontWeight.bold,
                                                            //                 fontFamily: "Montserrat"),
                                                            //           ),
                                                            //         ),
                                                            //       )),
                                                              Expanded(
                                                                  flex:1,
                                                                  child:
                                                                  Container(
                                                                    width: double.infinity,
                                                                    height:appBar.preferredSize.height * 1,
                                                                    decoration: new BoxDecoration(
                                                                      shape: BoxShape.rectangle,
                                                                      borderRadius:
                                                                      new BorderRadius.circular(8.0),
                                                                    ),
                                                                    child: Text(
                                                                      "\u20B9" +
                                                                          stockPositionCategoryProductsSearchResultList[index]
                                                                              .productPrice.toString(),
                                                                      maxLines: 4,
                                                                      style: TextStyle(
                                                                          color: Colors.black,
                                                                          fontSize: 18.0,
                                                                          fontWeight: FontWeight.bold,
                                                                          fontFamily: "Montserrat"),
                                                                    ),
                                                                  )),
                                                              Expanded(
                                                                flex:2,
                                                                child: Container(
                                                                  width: double.infinity,
                                                                  height:appBar.preferredSize.height * 2,
                                                                  decoration: new BoxDecoration(
                                                                    shape: BoxShape.rectangle,
                                                                    color: new Color(0xFFFFFFFF),
                                                                    borderRadius:
                                                                    new BorderRadius.circular(8.0),
                                                                    image: DecorationImage(
                                                                      image: NetworkImage(
                                                                          stockPositionCategoryProductsSearchResultList[index]
                                                                              .productImageURL),
                                                                      fit: BoxFit.contain,
                                                                    ),
                                                                  ),
                                                                ),
                                                              ),
                                                              Expanded(
                                                                  flex:1,
                                                                  child:
                                                                  Container(
                                                                    width:double.infinity,
                                                                    height:appBar.preferredSize.height * 1,
                                                                    decoration: new BoxDecoration(
                                                                      color:Colors.yellow,
                                                                      shape: BoxShape.rectangle,
                                                                      borderRadius:
                                                                      new BorderRadius.circular(0.0),
                                                                    ),
                                                                    child: FittedBox(
                                                                      fit:BoxFit.contain,
                                                                      child: Text(
                                                                        "\u20B9" +
                                                                            productCartValue.toString() + '/-',
                                                                        maxLines: 4,
                                                                        style: TextStyle(
                                                                            color: Colors.black,
                                                                            fontSize: 12.0,
                                                                            fontWeight: FontWeight.bold,
                                                                            fontFamily: "Montserrat"),
                                                                      ),
                                                                    ),
                                                                  )),
                                                              // Container(
                                                              //   height:appBar.preferredSize.height * 2,
                                                              //   decoration: new BoxDecoration(
                                                              //     shape: BoxShape.rectangle,
                                                              //     borderRadius:
                                                              //     new BorderRadius.circular(8.0),
                                                              //   ),
                                                              //   child: ElevatedButton(
                                                              //     style:ButtonStyle(
                                                              //       backgroundColor:MaterialStatePropertyAll(Colors.yellow),
                                                              //     ),
                                                              //     onPressed: (){
                                                              //       // singleProductInfoUpdateInProgress = true;
                                                              //       // stockPositionProductSearchResult = stockPositionTextSearchResultList[index];
                                                              //       //
                                                              //       // Navigator.of(context).push<dynamic>(
                                                              //       //     MaterialPageRoute<dynamic>(
                                                              //       //         builder:(BuildContext context){
                                                              //       //           return ProductUpdateOverwritePrice();
                                                              //       //         }
                                                              //       //     )
                                                              //       // ).then((dynamic value) {
                                                              //       //
                                                              //       //   print('Product Update Options -> New Price ->' +  newPrice.toString());
                                                              //       //
                                                              //       //   if (value != null &&
                                                              //       //       value.toString().length > 0) {
                                                              //       //
                                                              //       //     newPrice = double.parse(value.toString());
                                                              //       //     OverwritePrice();
                                                              //       //
                                                              //       //   }
                                                              //       // });
                                                              //     },
                                                              //     child: Text(
                                                              //       "\u20B9" +
                                                              //           stockPositionCategoryProductsSearchResultList[index]
                                                              //               .productPrice.toString(),
                                                              //       maxLines: 4,
                                                              //       style: TextStyle(
                                                              //           color: Colors.black,
                                                              //           fontSize: 18.0,
                                                              //           fontWeight: FontWeight.bold,
                                                              //           fontFamily: "Montserrat"),
                                                              //     ),
                                                              //   ),
                                                              // ),
                                                              // Container(
                                                              //   height:appBar.preferredSize.height * 1,
                                                              //   decoration: new BoxDecoration(
                                                              //     shape: BoxShape.rectangle,
                                                              //     borderRadius:
                                                              //     new BorderRadius.circular(8.0),
                                                              //   ),
                                                              //   child: ElevatedButton(
                                                              //     style:ButtonStyle(
                                                              //       backgroundColor:MaterialStatePropertyAll(Colors.yellow),
                                                              //     ),
                                                              //     onPressed: (){
                                                              //       // singleProductInfoUpdateInProgress = true;
                                                              //       // stockPositionProductSearchResult = stockPositionTextSearchResultList[index];
                                                              //       //
                                                              //       // Navigator.of(context).push<dynamic>(
                                                              //       //     MaterialPageRoute<dynamic>(
                                                              //       //         builder:(BuildContext context){
                                                              //       //           return ProductUpdateOverwritePrice();
                                                              //       //         }
                                                              //       //     )
                                                              //       // ).then((dynamic value) {
                                                              //       //
                                                              //       //   print('Product Update Options -> New Price ->' +  newPrice.toString());
                                                              //       //
                                                              //       //   if (value != null &&
                                                              //       //       value.toString().length > 0) {
                                                              //       //
                                                              //       //     newPrice = double.parse(value.toString());
                                                              //       //     OverwritePrice();
                                                              //       //
                                                              //       //   }
                                                              //       // });
                                                              //     },
                                                              //     child: Text(
                                                              //       "\u20B9" +
                                                              //           stockPositionCategoryProductsSearchResultList[index]
                                                              //               .productPrice.toString(),
                                                              //       maxLines: 4,
                                                              //       style: TextStyle(
                                                              //           color: Colors.black,
                                                              //           fontSize: 18.0,
                                                              //           fontWeight: FontWeight.bold,
                                                              //           fontFamily: "Montserrat"),
                                                              //     ),
                                                              //   ),
                                                              // ),
                                                              // Container(
                                                              //   height:appBar.preferredSize.height * 2,
                                                              //   decoration: new BoxDecoration(
                                                              //     shape: BoxShape.rectangle,
                                                              //     color: new Color(0xFFFFFFFF),
                                                              //     borderRadius:
                                                              //     new BorderRadius.circular(8.0),
                                                              //     image: DecorationImage(
                                                              //       image: NetworkImage(
                                                              //           stockPositionCategoryProductsSearchResultList[index]
                                                              //               .productImageURL),
                                                              //       fit: BoxFit.contain,
                                                              //     ),
                                                              //   ),
                                                              // ),


                                                                  // Container(
                                                                  //   height:appBar.preferredSize.height * 1,
                                                                  // decoration: BoxDecoration(
                                                                  // shape: BoxShape.rectangle,
                                                                  // border: Border.all(
                                                                  // color: Colors.black),
                                                                  // color: Colors.grey
                                                                  // ),
                                                                  // child: Center(
                                                                  // child: FittedBox(
                                                                  // fit: BoxFit.contain,
                                                                  //
                                                                  //                                   child: Text(
                                                                  //                                       '\u20B9' + productCartValue.toString() + '/-',
                                                                  //                                     style: const TextStyle(
                                                                  //                                       fontFamily:
                                                                  //                                       'Montserrat',
                                                                  //                                       color: Colors.black,
                                                                  //                                       fontWeight:
                                                                  //                                       FontWeight.bold,
                                                                  //                                       fontSize: 12.0,
                                                                  //                                     ),
                                                                  //                               ),
                                                                  //                             ),
                                                                  //                           ),
                                                                  // ),

                                                            ],
                                                          ),
                                                        ),
                                                      ),
                                                      Expanded(
                                                        flex: 8,
                                                        child: Column(
                                                        children: <Widget>[
                                                          Expanded(
                                                            flex: 4,
                                                            child: Row(
                                                              children: [
                                                                Expanded(
                                                                  flex:8,
                                                                  child:
                                                                  Center(
                                                                    child: Text(
                                                                      stockPositionCategoryProductsSearchResultList[index].productName.toUpperCase(),
                                                                      maxLines: 3,
                                                                      style: const TextStyle(
                                                                          color: Colors.black,
                                                                          fontSize: 16.0,
                                                                          fontWeight: FontWeight.bold,
                                                                          fontFamily: "Montserrat"),
                                                                    ),
                                                                  ),
                                                                ),
                                                                // Expanded(
                                                                //   flex:2,
                                                                //   child:
                                                                //   Center(
                                                                //     child: IconButton(
                                                                //       icon:Icon(Icons.delete_outline),
                                                                //       onPressed: (){
                                                                //         setState(() {
                                                                //           highlightedCategoryProductsListItemIndex = index;
                                                                //         });
                                                                //
                                                                //         print('InventoryManagerTextBasedProductLookup:Product List -> Delete Icon Pressed');
                                                                //         print('InventoryManagerTextBasedProductLookup:Product List -> Retrieving Stock Position');
                                                                //         imSKUToUpdate = stockPositionCategoryProductsSearchResultList[index].productSKU;
                                                                //         stockPositionProductSearchResult = stockPositionCategoryProductsSearchResultList[index];
                                                                //         String _productName = stockPositionCategoryProductsSearchResultList[index].productName.toString();
                                                                //
                                                                //         imRecentStockOutwardDate = 'N/A';
                                                                //         imProductCreationTimeStamp = 'N/A';
                                                                //
                                                                //         FirebaseDatabase.instance
                                                                //             .ref()
                                                                //             .child('stores')
                                                                //             .child('KIRANAWALA_STORE_11')
                                                                //             .child('stockPosition')
                                                                //             .child(imSKUToUpdate.toString())
                                                                //             .child('recentStockOutwardDate')
                                                                //             .get()
                                                                //             .then((DataSnapshot dataSnapshot)
                                                                //         {
                                                                //           print(_productName + '->  Recent Stock Outward Date -> ' + dataSnapshot.value.toString());
                                                                //           print(_productName + '->  Product Creation Date -> ' + imProductCreationTimeStamp);
                                                                //           if(dataSnapshot != null && dataSnapshot.value != null)
                                                                //           {
                                                                //             imRecentStockOutwardDate = dataSnapshot.value.toString();
                                                                //           }
                                                                //
                                                                //           confirmIMProductDeletion = false;
                                                                //           Future<void> future =  showModalBottomSheet(
                                                                //               context: context,
                                                                //               builder: (BuildContext context) {
                                                                //                 return BottomSheet(
                                                                //                     onClosing: () {
                                                                //
                                                                //                     },
                                                                //                     builder: (BuildContext context) {
                                                                //                       return InventoryManagerShowProductStockPosition();
                                                                //                     });
                                                                //               });
                                                                //           future.then((void value){
                                                                //             print('PRODUCT DELETE CONFIRMATION:' + confirmIMProductDeletion.toString());
                                                                //             if(confirmIMProductDeletion)
                                                                //             {
                                                                //               FirebaseDatabase.instance
                                                                //                   .ref()
                                                                //                   .child('stores')
                                                                //                   .child('KIRANAWALA_STORE_11')
                                                                //                   .child('products')
                                                                //                   .child(imSKUToUpdate.toString())
                                                                //                   .remove()
                                                                //                   .then((value) {
                                                                //                 if (kDebugMode) {
                                                                //                   print('Product Removed Successfully!!');
                                                                //                 }
                                                                //                 FirebaseFirestore.instance.collection('stores/KIRANAWALA_STORE_11/PRODUCTS').doc(imSKUToUpdate.toString()).delete().then((value)
                                                                //                 {
                                                                //                   if (kDebugMode) {
                                                                //                     print('Product Removed Successfully');
                                                                //                   }
                                                                //
                                                                //                   productMapForCategory.remove(imSKUToUpdate);
                                                                //                   categoryProducts.clear();
                                                                //                   productMapForCategory.forEach((key, value) {
                                                                //                     categoryProducts.add(value);
                                                                //                   });
                                                                //
                                                                //                   setState(() {
                                                                //                     FocusScope.of(context).requestFocus(categoryProductListFocusNode);
                                                                //                     scrollToItem(highlightedCategoryProductsListItemIndex);
                                                                //                   });
                                                                //                 }).catchError((value) {
                                                                //                   if (kDebugMode) {
                                                                //                     print('Product Could Not Be Removed. Please try again later!!');
                                                                //                   }
                                                                //                   setState(() {
                                                                //                   });
                                                                //                 });
                                                                //               }).catchError((value){
                                                                //                 if (kDebugMode) {
                                                                //                   print('Product Could not be removed.');
                                                                //                 }
                                                                //               });
                                                                //             }
                                                                //           });
                                                                //         });
                                                                //
                                                                //
                                                                //       },
                                                                //     ),
                                                                //   ),
                                                                // )
                                                              ],
                                                            ),
                                                          ),
                                                          Expanded(
                                                            flex:2,
                                                          child:
                                                          (cartProductMap.containsKey(stockPositionCategoryProductsSearchResultList[index].productSKU.toString()))?
                                                          SizedBox(
                                                            height: 60,
                                                            child: Padding(
                                                              padding:
                                                              const EdgeInsets.all(2.0),
                                                              child: Container(
                                                                decoration: BoxDecoration(
                                                                    shape: BoxShape.rectangle,
                                                                    border: Border.all(
                                                                        color: Colors.black),
                                                                    color: Colors.grey
                                                                ),
                                                                child:
                                                                Center(
                                                                  child: Row(
                                                                      children:[
                                                                        Expanded(
                                                                          child:
                                                                          Container(
                                                                            decoration: BoxDecoration(
                                                                                shape: BoxShape.rectangle,
                                                                                border: Border.all(
                                                                                    color: Colors.black),
                                                                                color: Colors.grey
                                                                            ),
                                                                            child: ElevatedButton(
                                                                              style: ElevatedButton.styleFrom(
                                                                                shape: RoundedRectangleBorder(
                                                                                  borderRadius: BorderRadius.zero,
                                                                                ),
                                                                              ),
                                                                              onPressed:(){},
                                                                              child: Center(
                                                                                child: FittedBox(
                                                                                    fit: BoxFit.contain,
                                                                                    child:
                                                                                    IconButton(
                                                                                      icon:Icon(Icons.remove),
                                                                                      onPressed: () {

                                                                                        CartProduct cartProduct = cartProductMap[stockPositionCategoryProductsSearchResultList[index]
                                                                                            .productSKU
                                                                                            .toString()]!;
                                                                                        if(cartProduct.qtyInCart > 0) {
                                                                                          cartItemQty = cartItemQty - 1;
                                                                                          cartProduct
                                                                                              .qtyInCart =
                                                                                              cartProduct
                                                                                                  .qtyInCart -
                                                                                                  1;
                                                                                          cartTotal =
                                                                                              cartTotal -
                                                                                                  cartProduct
                                                                                                      .productPrice *
                                                                                                      1;

                                                                                          if(cartProduct.qtyInCart == 0)
                                                                                            {
                                                                                              cartProductMap.remove(stockPositionCategoryProductsSearchResultList[index]
                                                                                                  .productSKU
                                                                                                  .toString());
                                                                                              cartProductCount = cartProductCount - 1;
                                                                                            }
                                                                                          else
                                                                                            {
                                                                                              cartProduct
                                                                                                  .timeStamp =
                                                                                                  int
                                                                                                      .parse(
                                                                                                      DateFormat(
                                                                                                          'yyyyMMddHHmmssSSS')
                                                                                                          .format(
                                                                                                          DateTime
                                                                                                              .now()));



                                                                                              cartProductMap[stockPositionCategoryProductsSearchResultList[index]
                                                                                                  .productSKU
                                                                                                  .toString()] =
                                                                                                  cartProduct;
                                                                                            }

                                                                                        }
                                                                                        else
                                                                                          {
                                                                                            cartItemQty = cartItemQty - 1;
                                                                                            cartProductCount = cartProductCount - 1;
                                                                                            cartTotal =
                                                                                                cartTotal -
                                                                                                    cartProduct
                                                                                                        .productPrice *
                                                                                                        1;
                                                                                            cartProductMap.remove(stockPositionCategoryProductsSearchResultList[index]
                                                                                                .productSKU
                                                                                                .toString());
                                                                                          }

                                                                                        cartProducts
                                                                                            .clear();
                                                                                        for (int i = 0; i <
                                                                                            cartProductMap
                                                                                                .length; i++) {
                                                                                          cartProducts
                                                                                              .add(
                                                                                              cartProductMap
                                                                                                  .values
                                                                                                  .elementAt(
                                                                                                  i));
                                                                                        }
                                                                                        cartProducts
                                                                                            .sort((
                                                                                            dynamic a,
                                                                                            dynamic b) {
                                                                                          return a
                                                                                              .timeStamp
                                                                                              .compareTo(
                                                                                              b
                                                                                                  .timeStamp);
                                                                                        });
                                                                                        cartProducts
                                                                                            .forEach((
                                                                                            element) {
                                                                                          print(
                                                                                              element
                                                                                                  .productName);
                                                                                          print(
                                                                                              element
                                                                                                  .qtyInCart);
                                                                                        });
                                                                                        setState(() {

                                                                                        });
                                                                                      },                                                                        )
                                                                                  // Text(
                                                                                  //   'ADD TO CART',
                                                                                  //   style: const TextStyle(
                                                                                  //     fontFamily:
                                                                                  //     'Montserrat',
                                                                                  //     color: Colors.black,
                                                                                  //     fontWeight:
                                                                                  //     FontWeight.bold,
                                                                                  //   ),
                                                                                  // ),
                                                                                ),
                                                                              ),
                                                                            ),
                                                                          ),
                                                                        ),
                                                                        Expanded(
                                                                          child: Container(
                                                                            decoration: BoxDecoration(
                                                                              shape: BoxShape.rectangle,
                                                                              border: Border.all(
                                                                                  color: Colors.black),
                                                                            ),
                                                                            child: Center(
                                                                                child: Text(
                                                                                  cartProductMap[stockPositionCategoryProductsSearchResultList[index].productSKU.toString()]!.qtyInCart.toString(),
                                                                                  style: const TextStyle(
                                                                                    fontFamily:
                                                                                    'Montserrat',
                                                                                    color: Colors.black,
                                                                                    fontWeight:
                                                                                    FontWeight.bold,
                                                                                    fontSize: 24.0,
                                                                                  ),
                                                                                )

                                                                            ),
                                                                          ),
                                                                        ),
                                                                        Expanded(
                                                                          child: Container(
                                                                            decoration: BoxDecoration(
                                                                                shape: BoxShape.rectangle,
                                                                                border: Border.all(
                                                                                    color: Colors.black),
                                                                                color: Colors.grey
                                                                            ),
                                                                            child: ElevatedButton(
                                                                              style: ElevatedButton.styleFrom(
                                                                                shape: RoundedRectangleBorder(
                                                                                  borderRadius: BorderRadius.zero,
                                                                                ),
                                                                              ),
                                                                              onPressed:(){},
                                                                              child: Center(
                                                                                child: FittedBox(
                                                                                    fit: BoxFit.contain,
                                                                                    child:
                                                                                    IconButton(
                                                                                      icon:Icon(Icons.add),
                                                                                      onPressed: () {

                                                                                        cartItemQty = cartItemQty + 1;

                                                                                        CartProduct cartProduct = cartProductMap[stockPositionCategoryProductsSearchResultList[index]
                                                                                            .productSKU
                                                                                            .toString()]!;

                                                                                          cartProduct
                                                                                              .qtyInCart =
                                                                                              cartProduct
                                                                                                  .qtyInCart +
                                                                                                  1;
                                                                                          cartProduct
                                                                                              .timeStamp =
                                                                                              int
                                                                                                  .parse(
                                                                                                  DateFormat(
                                                                                                      'yyyyMMddHHmmssSSS')
                                                                                                      .format(
                                                                                                      DateTime
                                                                                                          .now()));


                                                                                          cartTotal =
                                                                                              cartTotal +
                                                                                                  cartProduct
                                                                                                      .productPrice *
                                                                                                      1;
                                                                                          cartProductMap[stockPositionCategoryProductsSearchResultList[index]
                                                                                              .productSKU
                                                                                              .toString()] =
                                                                                              cartProduct;



                                                                                        cartProducts
                                                                                            .clear();
                                                                                        for (int i = 0; i <
                                                                                            cartProductMap
                                                                                                .length; i++) {
                                                                                          cartProducts
                                                                                              .add(
                                                                                              cartProductMap
                                                                                                  .values
                                                                                                  .elementAt(
                                                                                                  i));
                                                                                        }
                                                                                        cartProducts
                                                                                            .sort((
                                                                                            dynamic a,
                                                                                            dynamic b) {
                                                                                          return a
                                                                                              .timeStamp
                                                                                              .compareTo(
                                                                                              b
                                                                                                  .timeStamp);
                                                                                        });
                                                                                        cartProducts
                                                                                            .forEach((
                                                                                            element) {
                                                                                          print(
                                                                                              element
                                                                                                  .productName);
                                                                                          print(
                                                                                              element
                                                                                                  .qtyInCart);
                                                                                        });
                                                                                        setState(() {

                                                                                        });
                                                                                      },                                                                        )
                                                                                  // Text(
                                                                                  //   'ADD TO CART',
                                                                                  //   style: const TextStyle(
                                                                                  //     fontFamily:
                                                                                  //     'Montserrat',
                                                                                  //     color: Colors.black,
                                                                                  //     fontWeight:
                                                                                  //     FontWeight.bold,
                                                                                  //   ),
                                                                                  // ),
                                                                                ),
                                                                              ),
                                                                            ),
                                                                          ),
                                                                        ),
                                                                        // Expanded(
                                                                        //   child: Container(
                                                                        //     decoration: BoxDecoration(
                                                                        //         shape: BoxShape.rectangle,
                                                                        //         border: Border.all(
                                                                        //             color: Colors.black),
                                                                        //         color: Colors.grey
                                                                        //     ),
                                                                        //     child: ElevatedButton(
                                                                        //       style: ElevatedButton.styleFrom(
                                                                        //         shape: RoundedRectangleBorder(
                                                                        //           borderRadius: BorderRadius.zero,
                                                                        //         ),
                                                                        //       ),
                                                                        //       onPressed: () {
                                                                        //         if (cartProductMap
                                                                        //             .containsKey(
                                                                        //             stockPositionCategoryProductsSearchResultList[index]
                                                                        //                 .productSKU
                                                                        //                 .toString())) {
                                                                        //           CartProduct cartProduct = cartProductMap[stockPositionCategoryProductsSearchResultList[index]
                                                                        //               .productSKU
                                                                        //               .toString()]!;
                                                                        //           cartProduct
                                                                        //               .qtyInCart =
                                                                        //               cartProduct
                                                                        //                   .qtyInCart +
                                                                        //                   1;
                                                                        //           cartProduct
                                                                        //               .timeStamp =
                                                                        //               int
                                                                        //                   .parse(
                                                                        //                   DateFormat(
                                                                        //                       'yyyyMMddHHmmssSSS')
                                                                        //                       .format(
                                                                        //                       DateTime
                                                                        //                           .now()));
                                                                        //
                                                                        //
                                                                        //           cartTotal =
                                                                        //               cartTotal +
                                                                        //                   cartProduct
                                                                        //                       .productPrice *
                                                                        //                       requiredQty;
                                                                        //           cartProductMap[stockPositionCategoryProductsSearchResultList[index]
                                                                        //               .productSKU
                                                                        //               .toString()] =
                                                                        //               cartProduct;
                                                                        //
                                                                        //         }
                                                                        //         else {
                                                                        //           cartProductCount =
                                                                        //               cartProductCount +
                                                                        //                   1;
                                                                        //
                                                                        //           cartItemQty =
                                                                        //               cartItemQty +
                                                                        //                   1;
                                                                        //
                                                                        //           CartProduct cartProduct = CartProduct(
                                                                        //               stockPositionCategoryProductsSearchResultList[index]
                                                                        //                   .productName
                                                                        //                   .toString(),
                                                                        //               stockPositionCategoryProductsSearchResultList[index]
                                                                        //                   .productSKU
                                                                        //                   .toString(),
                                                                        //               stockPositionCategoryProductsSearchResultList[index]
                                                                        //                   .productBarCode,
                                                                        //               stockPositionCategoryProductsSearchResultList[index]
                                                                        //                   .productPrice,
                                                                        //               stockPositionCategoryProductsSearchResultList[index]
                                                                        //                   .productImageURL
                                                                        //                   .toString(),
                                                                        //               1,
                                                                        //               int
                                                                        //                   .parse(
                                                                        //                   DateFormat(
                                                                        //                       'yyyyMMddHHmmssSSS')
                                                                        //                       .format(
                                                                        //                       DateTime
                                                                        //                           .now())),
                                                                        //               stockPositionCategoryProductsSearchResultList[index]
                                                                        //                   .productCategory,
                                                                        //               stockPositionCategoryProductsSearchResultList[index]
                                                                        //                   .productBrand
                                                                        //           );
                                                                        //           cartTotal =
                                                                        //               cartTotal +
                                                                        //                   cartProduct
                                                                        //                       .productPrice *
                                                                        //                       requiredQty;
                                                                        //           cartProductMap[stockPositionCategoryProductsSearchResultList[index]
                                                                        //               .productSKU
                                                                        //               .toString()] =
                                                                        //               cartProduct;
                                                                        //
                                                                        //         }
                                                                        //
                                                                        //         cartProducts
                                                                        //             .clear();
                                                                        //         for (int i = 0; i <
                                                                        //             cartProductMap
                                                                        //                 .length; i++) {
                                                                        //           cartProducts
                                                                        //               .add(
                                                                        //               cartProductMap
                                                                        //                   .values
                                                                        //                   .elementAt(
                                                                        //                   i));
                                                                        //         }
                                                                        //         cartProducts
                                                                        //             .sort((
                                                                        //             dynamic a,
                                                                        //             dynamic b) {
                                                                        //           return a
                                                                        //               .timeStamp
                                                                        //               .compareTo(
                                                                        //               b
                                                                        //                   .timeStamp);
                                                                        //         });
                                                                        //         cartProducts
                                                                        //             .forEach((
                                                                        //             element) {
                                                                        //           print(
                                                                        //               element
                                                                        //                   .productName);
                                                                        //           print(
                                                                        //               element
                                                                        //                   .qtyInCart);
                                                                        //         });
                                                                        //       },
                                                                        //       child: IconButton(
                                                                        //           onPressed: () {
                                                                        //             if (cartProductMap
                                                                        //                 .containsKey(
                                                                        //                 stockPositionCategoryProductsSearchResultList[index]
                                                                        //                     .productSKU
                                                                        //                     .toString())) {
                                                                        //               CartProduct cartProduct = cartProductMap[stockPositionCategoryProductsSearchResultList[index]
                                                                        //                   .productSKU
                                                                        //                   .toString()]!;
                                                                        //               cartProduct
                                                                        //                   .qtyInCart =
                                                                        //                   cartProduct
                                                                        //                       .qtyInCart +
                                                                        //                       1;
                                                                        //               cartProduct
                                                                        //                   .timeStamp =
                                                                        //                   int
                                                                        //                       .parse(
                                                                        //                       DateFormat(
                                                                        //                           'yyyyMMddHHmmssSSS')
                                                                        //                           .format(
                                                                        //                           DateTime
                                                                        //                               .now()));
                                                                        //
                                                                        //
                                                                        //               cartTotal =
                                                                        //                   cartTotal +
                                                                        //                       cartProduct
                                                                        //                           .productPrice *
                                                                        //                           requiredQty;
                                                                        //               cartProductMap[stockPositionCategoryProductsSearchResultList[index]
                                                                        //                   .productSKU
                                                                        //                   .toString()] =
                                                                        //                   cartProduct;
                                                                        //
                                                                        //             }
                                                                        //             else {
                                                                        //               cartProductCount =
                                                                        //                   cartProductCount +
                                                                        //                       1;
                                                                        //
                                                                        //               cartItemQty =
                                                                        //                   cartItemQty +
                                                                        //                       1;
                                                                        //
                                                                        //               CartProduct cartProduct = CartProduct(
                                                                        //                   stockPositionCategoryProductsSearchResultList[index]
                                                                        //                       .productName
                                                                        //                       .toString(),
                                                                        //                   stockPositionCategoryProductsSearchResultList[index]
                                                                        //                       .productSKU
                                                                        //                       .toString(),
                                                                        //                   stockPositionCategoryProductsSearchResultList[index]
                                                                        //                       .productBarCode,
                                                                        //                   stockPositionCategoryProductsSearchResultList[index]
                                                                        //                       .productPrice,
                                                                        //                   stockPositionCategoryProductsSearchResultList[index]
                                                                        //                       .productImageURL
                                                                        //                       .toString(),
                                                                        //                   1,
                                                                        //                   int
                                                                        //                       .parse(
                                                                        //                       DateFormat(
                                                                        //                           'yyyyMMddHHmmssSSS')
                                                                        //                           .format(
                                                                        //                           DateTime
                                                                        //                               .now())),
                                                                        //                   stockPositionCategoryProductsSearchResultList[index]
                                                                        //                       .productCategory,
                                                                        //                   stockPositionCategoryProductsSearchResultList[index]
                                                                        //                       .productBrand
                                                                        //               );
                                                                        //               cartTotal =
                                                                        //                   cartTotal +
                                                                        //                       cartProduct
                                                                        //                           .productPrice *
                                                                        //                           requiredQty;
                                                                        //               cartProductMap[stockPositionCategoryProductsSearchResultList[index]
                                                                        //                   .productSKU
                                                                        //                   .toString()] =
                                                                        //                   cartProduct;
                                                                        //
                                                                        //             }
                                                                        //
                                                                        //             cartProducts
                                                                        //                 .clear();
                                                                        //             for (int i = 0; i <
                                                                        //                 cartProductMap
                                                                        //                     .length; i++) {
                                                                        //               cartProducts
                                                                        //                   .add(
                                                                        //                   cartProductMap
                                                                        //                       .values
                                                                        //                       .elementAt(
                                                                        //                       i));
                                                                        //             }
                                                                        //             cartProducts
                                                                        //                 .sort((
                                                                        //                 dynamic a,
                                                                        //                 dynamic b) {
                                                                        //               return a
                                                                        //                   .timeStamp
                                                                        //                   .compareTo(
                                                                        //                   b
                                                                        //                       .timeStamp);
                                                                        //             });
                                                                        //             cartProducts
                                                                        //                 .forEach((
                                                                        //                 element) {
                                                                        //               print(
                                                                        //                   element
                                                                        //                       .productName);
                                                                        //               print(
                                                                        //                   element
                                                                        //                       .qtyInCart);
                                                                        //             });
                                                                        //             setState(() {
                                                                        //
                                                                        //             });
                                                                        //           },
                                                                        //           icon:Icon(Icons.add)
                                                                        //         // child: FittedBox(
                                                                        //         //   fit: BoxFit.contain,
                                                                        //         //   child: Text(
                                                                        //         //     'ADD TO CART',
                                                                        //         //     style: const TextStyle(
                                                                        //         //       fontFamily:
                                                                        //         //       'Montserrat',
                                                                        //         //       color: Colors.black,
                                                                        //         //       fontWeight:
                                                                        //         //       FontWeight.bold,
                                                                        //         //     ),
                                                                        //         //   ),
                                                                        //         // ),
                                                                        //       ),
                                                                        //     ),
                                                                        //   ),
                                                                        // ),
                                                                      ]
                                                                  ),
                                                                ),
                                                              ),
                                                            ),
                                                          )
                                                          :
                                                          SizedBox(
                                                              height: 60,
                                                              child: Padding(
                                                              padding:
                                                              const EdgeInsets.all(2.0),
                                                        child: Container(
                                                          decoration: BoxDecoration(
                                                            shape: BoxShape.rectangle,
                                                            border: Border.all(
                                                                color: Colors.black),
                                                            // color: Colors.grey
                                                          ),
                                                          child:
                                                          ElevatedButton(
                                                            style: ElevatedButton.styleFrom(
                                                              shape: RoundedRectangleBorder(
                                                                borderRadius: BorderRadius.zero,
                                                              ),
                                                            ),
                                                            onPressed: () {
                                                                cartProductCount = cartProductCount + 1;
                                                                cartItemQty = cartItemQty + 1;
                                                                CartProduct cartProduct =        CartProduct(                                                                 //           CartProduct cartProduct = CartProduct(
                                                                              stockPositionCategoryProductsSearchResultList[index]
                                                                                  .productName
                                                                                  .toString(),
                                                                              stockPositionCategoryProductsSearchResultList[index]
                                                                                  .productSKU
                                                                                  .toString(),
                                                                              stockPositionCategoryProductsSearchResultList[index]
                                                                                  .productBarCode,
                                                                              stockPositionCategoryProductsSearchResultList[index]
                                                                                  .productPrice,
                                                                              stockPositionCategoryProductsSearchResultList[index]
                                                                                  .productImageURL
                                                                                  .toString(),
                                                                              1,
                                                                              int
                                                                                  .parse(
                                                                                  DateFormat(
                                                                                      'yyyyMMddHHmmssSSS')
                                                                                      .format(
                                                                                      DateTime
                                                                                          .now())),
                                                                              stockPositionCategoryProductsSearchResultList[index]
                                                                                  .productCategory,
                                                                              stockPositionCategoryProductsSearchResultList[index]
                                                                                  .productBrand
                                                                          );

                                                                cartTotal =
                                                                    cartTotal +
                                                                        cartProduct
                                                                            .productPrice *
                                                                            requiredQty;
                                                                cartProductMap[stockPositionCategoryProductsSearchResultList[index]
                                                                    .productSKU
                                                                    .toString()] =
                                                                    cartProduct;

                                                              cartProducts
                                                                  .clear();
                                                              for (int i = 0; i <
                                                                  cartProductMap
                                                                      .length; i++) {
                                                                cartProducts
                                                                    .add(
                                                                    cartProductMap
                                                                        .values
                                                                        .elementAt(
                                                                        i));
                                                              }
                                                              cartProducts
                                                                  .sort((
                                                                  dynamic a,
                                                                  dynamic b) {
                                                                return a
                                                                    .timeStamp
                                                                    .compareTo(
                                                                    b
                                                                        .timeStamp);
                                                              });
                                                              cartProducts
                                                                  .forEach((
                                                                  element) {
                                                                print(
                                                                    element
                                                                        .productName);
                                                                print(
                                                                    element
                                                                        .qtyInCart);
                                                              });
                                                              setState(() {

                                                              });
                                                            },

                                                            child: Center(
                                                              child: FittedBox(
                                                                fit: BoxFit.contain,
                                                                child: Text(
                                                                  'ADD TO CART',
                                                                  style: const TextStyle(
                                                                    fontFamily:
                                                                    'Montserrat',
                                                                    color: Colors.black,
                                                                    fontWeight:
                                                                    FontWeight.bold,
                                                                  ),
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                          )
                                                          )

                                                          // Expanded(
                                                          //     flex: 2,
                                                          //     child:
                                                          //     Row(
                                                          //       children: [
                                                          //         Expanded(
                                                          //             flex: 2,
                                                          //             child: SizedBox(
                                                          //               height: 60,
                                                          //               child: Padding(
                                                          //                 padding:
                                                          //                 const EdgeInsets.all(2.0),
                                                          //                 child: Container(
                                                          //                   decoration: BoxDecoration(
                                                          //                     shape: BoxShape.rectangle,
                                                          //                     borderRadius:
                                                          //                     BorderRadius.circular(
                                                          //                         4.0),
                                                          //                     border: Border.all(
                                                          //                         color: Colors.black),
                                                          //                     // color: Colors.grey
                                                          //                   ),
                                                          //                   child:
                                                          //                       ElevatedButton(
                                                          //                       style:ButtonStyle(
                                                          //                       backgroundColor:MaterialStatePropertyAll(Colors.yellow),
                                                          //                       ),
                                                          //                       onPressed: (){
                                                          //                                   Future<void> future =  showModalBottomSheet(
                                                          //                                       context: context,
                                                          //                                       builder: (BuildContext context) {
                                                          //                                         return BottomSheet(
                                                          //                                             onClosing: () {
                                                          //
                                                          //                                             },
                                                          //                                             builder: (BuildContext context) {
                                                          //                                               return ShowModalConfirmProductStatusUpdate();
                                                          //                                             });
                                                          //                                       });
                                                          //                                   future.then((dynamic value){
                                                          //                                     bool confirmProductStatusUpdate = value;
                                                          //                                     print(stockPositionCategoryProductsSearchResultList[index].productSKU.toString());
                                                          //                                     print(stockPositionCategoryProductsSearchResultList[index].productBarCode.toString());
                                                          //                                     print(stockPositionCategoryProductsSearchResultList[index].productName.toString());
                                                          //                                     print('PRODUCT STATUS UPDATE CONFIRMATION:' + confirmProductStatusUpdate.toString());
                                                          //                                     if(confirmProductStatusUpdate)
                                                          //                                       {
                                                          //                                         print('Product Status Before:' + stockPositionCategoryProductsSearchResultList[index].productStatus);
                                                          //                                         if(stockPositionCategoryProductsSearchResultList[index].productStatus == 'INACTIVE')
                                                          //                                           {
                                                          //                                             FirebaseDatabase.instance
                                                          //                                                 .ref()
                                                          //                                                 .child('stores')
                                                          //                                                 .child('KIRANAWALA_STORE_11')
                                                          //                                                 .child('stockPosition')
                                                          //                                                 .child(stockPositionCategoryProductsSearchResultList[index].productSKU.toString())
                                                          //                                                 .set({
                                                          //                                                       'milliSecondsSinceEpoch': stockPositionCategoryProductsSearchResultList[index].productRecentStockOutwardTimeAsMilliSecondsSinceEpoch,
                                                          //                                                       'productBarCode': stockPositionCategoryProductsSearchResultList[index].productBarCode.toString(),
                                                          //                                                       'productBrand': stockPositionCategoryProductsSearchResultList[index].productBrand.toString(),
                                                          //                                                       'productCategory': stockPositionCategoryProductsSearchResultList[index].productCategory.toString(),
                                                          //                                                       'productImageURL': stockPositionCategoryProductsSearchResultList[index].productImageURL.toString(),
                                                          //                                                       'productName': stockPositionCategoryProductsSearchResultList[index].productName.toUpperCase(),
                                                          //                                                       'productPrice': stockPositionCategoryProductsSearchResultList[index].productPrice,
                                                          //                                                       'productSKU': stockPositionCategoryProductsSearchResultList[index].productSKU ,
                                                          //                                                       'recentStockInwardDate': stockPositionCategoryProductsSearchResultList[index].productRecentStockInwardDate,
                                                          //                                                       'recentStockInwardQty': stockPositionCategoryProductsSearchResultList[index].productRecentStockInwardQty,
                                                          //                                                       'recentStockInwardTime': stockPositionCategoryProductsSearchResultList[index].productRecentStockInwardTime,
                                                          //                                                       'recentStockInwardTimeAsMilliSecondsSinceEpoch': stockPositionCategoryProductsSearchResultList[index].productRecentStockInwardTime,
                                                          //                                                       'recentStockInwardTimeStamp': stockPositionCategoryProductsSearchResultList[index].productRecentStockOutwardTimeAsMilliSecondsSinceEpoch,
                                                          //                                                       'recentStockOutwardDate': stockPositionCategoryProductsSearchResultList[index].productRecentStockOutwardDate,
                                                          //                                                       'recentStockOutwardQty': stockPositionCategoryProductsSearchResultList[index].productRecentStockOutwardQty,
                                                          //                                                       'recentStockOutwardTime': stockPositionCategoryProductsSearchResultList[index].productRecentStockOutwardTime,
                                                          //                                                       'recentStockOutwardTimeAsMilliSecondsSinceEpoch': stockPositionCategoryProductsSearchResultList[index].productRecentStockOutwardTimeAsMilliSecondsSinceEpoch,
                                                          //                                                       'recentStockOutwardTimeStamp': stockPositionCategoryProductsSearchResultList[index].productRecentStockOutwardTimeStamp,
                                                          //                                                       'recentStockPositionResetDate': stockPositionCategoryProductsSearchResultList[index].productRecentStockPositionResetDate,
                                                          //                                                       'recentStockPositionResetTime': stockPositionCategoryProductsSearchResultList[index].productRecentStockPositionResetTime,
                                                          //                                                       'recentStockPositionResetTimeStamp': stockPositionCategoryProductsSearchResultList[index].productRecentUpdateTimeStamp,
                                                          //                                                       'stockInwardTillDate': stockPositionCategoryProductsSearchResultList[index].productStockInwardTillDate,
                                                          //                                                       'stockOutwardTillDate': stockPositionCategoryProductsSearchResultList[index].productStockOutwardTillDate,
                                                          //                                                       'productStatus':'ACTIVE',
                                                          //                                                       'productOnlineStatus':stockPositionCategoryProductsSearchResultList[index].productOnlineStatus,
                                                          //                                                     })
                                                          //                                                 .then((value) {
                                                          //                                                     if (kDebugMode) {
                                                          //                                                       print(
                                                          //                                                           'Product Status Updated Successfully!!');
                                                          //                                                     }
                                                          //                                                     stockPositionCategoryProductsSearchResultList[index].productStatus = 'ACTIVE';
                                                          //                                                     print('Product Status After:' + stockPositionCategoryProductsSearchResultList[index].productStatus);
                                                          //                                                     setState(() {
                                                          //                                                     });
                                                          //                                                 });
                                                          //                                           }
                                                          //                                         else
                                                          //                                           {
                                                          //                                             FirebaseDatabase.instance
                                                          //                                                 .ref()
                                                          //                                                 .child('stores')
                                                          //                                                 .child('KIRANAWALA_STORE_11')
                                                          //                                                 .child('stockPosition')
                                                          //                                                 .child(stockPositionCategoryProductsSearchResultList[index].productSKU.toString())
                                                          //                                                 .set({
                                                          //                                                       'milliSecondsSinceEpoch': stockPositionCategoryProductsSearchResultList[index].productRecentStockOutwardTimeAsMilliSecondsSinceEpoch,
                                                          //                                                       'productBarCode': stockPositionCategoryProductsSearchResultList[index].productBarCode.toString(),
                                                          //                                                       'productBrand': stockPositionCategoryProductsSearchResultList[index].productBrand.toString(),
                                                          //                                                       'productCategory': stockPositionCategoryProductsSearchResultList[index].productCategory.toString(),
                                                          //                                                       'productImageURL': stockPositionCategoryProductsSearchResultList[index].productImageURL.toString(),
                                                          //                                                       'productName': stockPositionCategoryProductsSearchResultList[index].productName.toUpperCase(),
                                                          //                                                       'productPrice': stockPositionCategoryProductsSearchResultList[index].productPrice,
                                                          //                                                       'productSKU': stockPositionCategoryProductsSearchResultList[index].productSKU ,
                                                          //                                                       'recentStockInwardDate': stockPositionCategoryProductsSearchResultList[index].productRecentStockInwardDate,
                                                          //                                                       'recentStockInwardQty': stockPositionCategoryProductsSearchResultList[index].productRecentStockInwardQty,
                                                          //                                                       'recentStockInwardTime': stockPositionCategoryProductsSearchResultList[index].productRecentStockInwardTime,
                                                          //                                                       'recentStockInwardTimeAsMilliSecondsSinceEpoch': stockPositionCategoryProductsSearchResultList[index].productRecentStockInwardTime,
                                                          //                                                       'recentStockInwardTimeStamp': stockPositionCategoryProductsSearchResultList[index].productRecentStockOutwardTimeAsMilliSecondsSinceEpoch,
                                                          //                                                       'recentStockOutwardDate': stockPositionCategoryProductsSearchResultList[index].productRecentStockOutwardDate,
                                                          //                                                       'recentStockOutwardQty': stockPositionCategoryProductsSearchResultList[index].productRecentStockOutwardQty,
                                                          //                                                       'recentStockOutwardTime': stockPositionCategoryProductsSearchResultList[index].productRecentStockOutwardTime,
                                                          //                                                       'recentStockOutwardTimeAsMilliSecondsSinceEpoch': stockPositionCategoryProductsSearchResultList[index].productRecentStockOutwardTimeAsMilliSecondsSinceEpoch,
                                                          //                                                       'recentStockOutwardTimeStamp': stockPositionCategoryProductsSearchResultList[index].productRecentStockOutwardTimeStamp,
                                                          //                                                       'recentStockPositionResetDate': stockPositionCategoryProductsSearchResultList[index].productRecentStockPositionResetDate,
                                                          //                                                       'recentStockPositionResetTime': stockPositionCategoryProductsSearchResultList[index].productRecentStockPositionResetTime,
                                                          //                                                       'recentStockPositionResetTimeStamp': stockPositionCategoryProductsSearchResultList[index].productRecentUpdateTimeStamp,
                                                          //                                                       'stockInwardTillDate': stockPositionCategoryProductsSearchResultList[index].productStockInwardTillDate,
                                                          //                                                       'stockOutwardTillDate': stockPositionCategoryProductsSearchResultList[index].productStockOutwardTillDate,
                                                          //                                                       'productStatus':'INACTIVE',
                                                          //                                                       'productOnlineStatus':stockPositionCategoryProductsSearchResultList[index].productOnlineStatus,
                                                          //                                                     })
                                                          //                                                 .then((value) {
                                                          //                                                   if (kDebugMode) {
                                                          //                                                     print(
                                                          //                                                         'Product Status Updated Successfully!!');
                                                          //                                                   }
                                                          //                                                   stockPositionCategoryProductsSearchResultList[index].productStatus = 'INACTIVE';
                                                          //                                                   print('Product Status After:' + stockPositionCategoryProductsSearchResultList[index].productStatus);
                                                          //                                                   setState(() {
                                                          //
                                                          //                                                   });
                                                          //                                                 });
                                                          //                                           }
                                                          //                                       }
                                                          //                         //             if(confirmIMProductDeletion)
                                                          //                         //             {
                                                          //                         //               FirebaseDatabase.instance
                                                          //                         //                   .ref()
                                                          //                         //                   .child('stores')
                                                          //                         //                   .child('KIRANAWALA_STORE_11')
                                                          //                         //                   .child('products')
                                                          //                         //                   .child(imSKUToUpdate.toString())
                                                          //                         //                   .remove()
                                                          //                         //                   .then((value) {
                                                          //                         //                 if (kDebugMode) {
                                                          //                         //                   print('Product Removed Successfully!!');
                                                          //                         //                 }
                                                          //                         //                 FirebaseFirestore.instance.collection('stores/KIRANAWALA_STORE_11/PRODUCTS').doc(imSKUToUpdate.toString()).delete().then((value)
                                                          //                         //                 {
                                                          //                         //                   if (kDebugMode) {
                                                          //                         //                     print('Product Removed Successfully');
                                                          //                         //                   }
                                                          //                         //
                                                          //                         //                   productMapForCategory.remove(imSKUToUpdate);
                                                          //                         //                   categoryProducts.clear();
                                                          //                         //                   productMapForCategory.forEach((key, value) {
                                                          //                         //                     categoryProducts.add(value);
                                                          //                         //                   });
                                                          //                         //
                                                          //                         //                   setState(() {
                                                          //                         //                     FocusScope.of(context).requestFocus(categoryProductListFocusNode);
                                                          //                         //                     scrollToItem(highlightedCategoryProductsListItemIndex);
                                                          //                         //                   });
                                                          //                         //                 }).catchError((value) {
                                                          //                         //                   if (kDebugMode) {
                                                          //                         //                     print('Product Could Not Be Removed. Please try again later!!');
                                                          //                         //                   }
                                                          //                         //                   setState(() {
                                                          //                         //                   });
                                                          //                         //                 });
                                                          //                         //               }).catchError((value){
                                                          //                         //                 if (kDebugMode) {
                                                          //                         //                   print('Product Could not be removed.');
                                                          //                         //                 }
                                                          //                         //               });
                                                          //                         //             }
                                                          //                         //           });
                                                          //                                 });
                                                          //                       },
                                                          //                       child: Center(
                                                          //                         child: FittedBox(
                                                          //                           fit: BoxFit.contain,
                                                          //                           child: Text(
                                                          //                             stockPositionCategoryProductsSearchResultList[index].productStatus,
                                                          //                             style: const TextStyle(
                                                          //                               fontFamily:
                                                          //                               'Montserrat',
                                                          //                               color: Colors.black,
                                                          //                               fontWeight:
                                                          //                               FontWeight.bold,
                                                          //                               fontSize: 36.0,
                                                          //                             ),
                                                          //                           ),
                                                          //                         ),
                                                          //                       ),
                                                          //                     ),
                                                          //                 ),
                                                          //               ),
                                                          //             )),
                                                          //         Expanded(
                                                          //             flex: 2,
                                                          //             child: SizedBox(
                                                          //               height: 60,
                                                          //               child: Padding(
                                                          //                 padding:
                                                          //                 const EdgeInsets.all(2.0),
                                                          //                 child: Container(
                                                          //                   decoration: BoxDecoration(
                                                          //                     shape: BoxShape.rectangle,
                                                          //                     borderRadius:
                                                          //                     BorderRadius.circular(
                                                          //                         4.0),
                                                          //                     border: Border.all(
                                                          //                         color: Colors.black),
                                                          //                     // color: Colors.grey
                                                          //                   ),
                                                          //                   child: Center(
                                                          //                     child: FittedBox(
                                                          //                       fit: BoxFit.contain,
                                                          //                       child: Text(
                                                          //                         stockPositionCategoryProductsSearchResultList[index].productOnlineStatus,
                                                          //                         style: const TextStyle(
                                                          //                           fontFamily:
                                                          //                           'Montserrat',
                                                          //                           color: Colors.black,
                                                          //                           fontWeight:
                                                          //                           FontWeight.bold,
                                                          //                           fontSize: 36.0,
                                                          //                         ),
                                                          //                       ),
                                                          //                     ),
                                                          //                   ),
                                                          //                 ),
                                                          //               ),
                                                          //             )),
                                                          //       ],
                                                          //     )
                                                          // ),
                                                          // Expanded(
                                                          //     flex: 2,
                                                          //     child:
                                                          //     Row(
                                                          //       children: [
                                                          //         Expanded(
                                                          //             flex: 2,
                                                          //             child: SizedBox(
                                                          //               height: 60,
                                                          //               child: Padding(
                                                          //                 padding:
                                                          //                 const EdgeInsets.all(2.0),
                                                          //                 child: Container(
                                                          //                   decoration: BoxDecoration(
                                                          //                       shape: BoxShape.rectangle,
                                                          //                       borderRadius:
                                                          //                       BorderRadius.circular(
                                                          //                           4.0),
                                                          //                       border: Border.all(
                                                          //                           color: Colors.black),
                                                          //                       // color: Colors.grey
                                                          //                   ),
                                                          //                   child: Center(
                                                          //                     child: FittedBox(
                                                          //                       fit: BoxFit.contain,
                                                          //                       child: Text(
                                                          //                         "${stockPositionCategoryProductsSearchResultList[index].productSKU}",
                                                          //                         style: const TextStyle(
                                                          //                           fontFamily:
                                                          //                           'Montserrat',
                                                          //                           color: Colors.black,
                                                          //                           fontWeight:
                                                          //                           FontWeight.bold,
                                                          //                           fontSize: 36.0,
                                                          //                         ),
                                                          //                       ),
                                                          //                     ),
                                                          //                   ),
                                                          //                 ),
                                                          //               ),
                                                          //             )),
                                                          //         Expanded(
                                                          //             flex: 2,
                                                          //             child: SizedBox(
                                                          //               height: 60,
                                                          //               child: Padding(
                                                          //                 padding:
                                                          //                 const EdgeInsets.all(2.0),
                                                          //                 child: Container(
                                                          //                   decoration: BoxDecoration(
                                                          //                       shape: BoxShape.rectangle,
                                                          //                       borderRadius:
                                                          //                       BorderRadius.circular(
                                                          //                           4.0),
                                                          //                       border: Border.all(
                                                          //                           color: Colors.black),
                                                          //                       // color: Colors.grey
                                                          //                   ),
                                                          //                   child: Center(
                                                          //                     child: FittedBox(
                                                          //                       fit: BoxFit.contain,
                                                          //                       child: Text(
                                                          //                         "${stockPositionCategoryProductsSearchResultList[index].productBarCode}",
                                                          //                         style: const TextStyle(
                                                          //                           fontFamily:
                                                          //                           'Montserrat',
                                                          //                           color: Colors.black,
                                                          //                           fontWeight:
                                                          //                           FontWeight.bold,
                                                          //                           fontSize: 36.0,
                                                          //                         ),
                                                          //                       ),
                                                          //                     ),
                                                          //                   ),
                                                          //                 ),
                                                          //               ),
                                                          //             )),
                                                          //       ],
                                                          //     )
                                                          // ),
                                                          // Expanded(
                                                          //     flex: 2,
                                                          //     child:
                                                          //     Row(
                                                          //       children: [
                                                          //         Expanded(
                                                          //             flex: 2,
                                                          //             child: SizedBox(
                                                          //               height: 60,
                                                          //               child: Padding(
                                                          //                 padding:
                                                          //                 const EdgeInsets.all(2.0),
                                                          //                 child: Container(
                                                          //                   decoration: BoxDecoration(
                                                          //                       shape: BoxShape.rectangle,
                                                          //                       borderRadius:
                                                          //                       BorderRadius.circular(
                                                          //                           4.0),
                                                          //                       border: Border.all(
                                                          //                           color: Colors.black),
                                                          //                       // color: Colors.grey
                                                          //                   ),
                                                          //                   child: Center(
                                                          //                     child: FittedBox(
                                                          //                       fit: BoxFit.contain,
                                                          //                       child: Text(
                                                          //                         "${stockPositionCategoryProductsSearchResultList[index].productCategory}",
                                                          //                         style: const TextStyle(
                                                          //                           fontFamily:
                                                          //                           'Montserrat',
                                                          //                           color: Colors.black,
                                                          //                           fontWeight:
                                                          //                           FontWeight.bold,
                                                          //                           fontSize: 36.0,
                                                          //                         ),
                                                          //                       ),
                                                          //                     ),
                                                          //                   ),
                                                          //                 ),
                                                          //               ),
                                                          //             )),
                                                          //         Expanded(
                                                          //             flex: 2,
                                                          //             child: SizedBox(
                                                          //               height: 60,
                                                          //               child: Padding(
                                                          //                 padding:
                                                          //                 const EdgeInsets.all(2.0),
                                                          //                 child: Container(
                                                          //                   decoration: BoxDecoration(
                                                          //                       shape: BoxShape.rectangle,
                                                          //                       borderRadius:
                                                          //                       BorderRadius.circular(
                                                          //                           4.0),
                                                          //                       border: Border.all(
                                                          //                           color: Colors.black),
                                                          //                       // color: Colors.grey
                                                          //                   ),
                                                          //                   child: Center(
                                                          //                     child: FittedBox(
                                                          //                       fit: BoxFit.contain,
                                                          //                       child: Text(
                                                          //                         "${stockPositionCategoryProductsSearchResultList[index].productBrand}",
                                                          //                         style: const TextStyle(
                                                          //                           fontFamily:
                                                          //                           'Montserrat',
                                                          //                           color: Colors.black,
                                                          //                           fontWeight:
                                                          //                           FontWeight.bold,
                                                          //                           fontSize: 36.0,
                                                          //                         ),
                                                          //                       ),
                                                          //                     ),
                                                          //                   ),
                                                          //                 ),
                                                          //               ),
                                                          //             )),
                                                          //       ],
                                                          //     )
                                                          // ),
                                                          // Expanded(
                                                          //     flex: 2,
                                                          //     child:
                                                          //     Row(
                                                          //       children: [
                                                          //         Expanded(
                                                          //             flex: 2,
                                                          //             child: SizedBox(
                                                          //               height: 60,
                                                          //               child: Padding(
                                                          //                 padding:
                                                          //                 const EdgeInsets.all(2.0),
                                                          //                 child: Container(
                                                          //                   decoration: BoxDecoration(
                                                          //                     shape: BoxShape.rectangle,
                                                          //                     borderRadius:
                                                          //                     BorderRadius.circular(
                                                          //                         4.0),
                                                          //                     border: Border.all(
                                                          //                         color: Colors.black),
                                                          //                     // color: Colors.grey
                                                          //                   ),
                                                          //                   child: Center(
                                                          //                     child: FittedBox(
                                                          //                       fit: BoxFit.contain,
                                                          //                       child: Text(
                                                          //                         "${stockPositionCategoryProductsSearchResultList[index].productStockInwardTillDate}",
                                                          //                         style: const TextStyle(
                                                          //                           fontFamily:
                                                          //                           'Montserrat',
                                                          //                           color: Colors.black,
                                                          //                           fontWeight:
                                                          //                           FontWeight.bold,
                                                          //                           fontSize: 36.0,
                                                          //                         ),
                                                          //                       ),
                                                          //                     ),
                                                          //                   ),
                                                          //                 ),
                                                          //               ),
                                                          //             )),
                                                          //         Expanded(
                                                          //             flex: 2,
                                                          //             child: SizedBox(
                                                          //               height: 60,
                                                          //               child: Padding(
                                                          //                 padding:
                                                          //                 const EdgeInsets.all(2.0),
                                                          //                 child: Container(
                                                          //                   decoration: BoxDecoration(
                                                          //                     shape: BoxShape.rectangle,
                                                          //                     borderRadius:
                                                          //                     BorderRadius.circular(
                                                          //                         4.0),
                                                          //                     border: Border.all(
                                                          //                         color: Colors.black),
                                                          //                     // color: Colors.grey
                                                          //                   ),
                                                          //                   child: Center(
                                                          //                     child: FittedBox(
                                                          //                       fit: BoxFit.contain,
                                                          //                       child: Text(
                                                          //                         "${stockPositionCategoryProductsSearchResultList[index].productStockOutwardTillDate }",
                                                          //                         style: const TextStyle(
                                                          //                           fontFamily:
                                                          //                           'Montserrat',
                                                          //                           color: Colors.black,
                                                          //                           fontWeight:
                                                          //                           FontWeight.bold,
                                                          //                           fontSize: 36.0,
                                                          //                         ),
                                                          //                       ),
                                                          //                     ),
                                                          //                   ),
                                                          //                 ),
                                                          //               ),
                                                          //             )),
                                                          //       ],
                                                          //     )
                                                          // ),
                                                          // Expanded(
                                                          //     flex: 2,
                                                          //     child:
                                                          //     Row(
                                                          //       children: [
                                                          //         Expanded(
                                                          //             flex: 2,
                                                          //             child: SizedBox(
                                                          //               height: 60,
                                                          //               child: Padding(
                                                          //                 padding:
                                                          //                 const EdgeInsets.all(2.0),
                                                          //                 child: Container(
                                                          //                   decoration: BoxDecoration(
                                                          //                     shape: BoxShape.rectangle,
                                                          //                     borderRadius:
                                                          //                     BorderRadius.circular(
                                                          //                         4.0),
                                                          //                     border: Border.all(
                                                          //                         color: Colors.black),
                                                          //                     // color: Colors.grey
                                                          //                   ),
                                                          //                   child: Center(
                                                          //                     child: FittedBox(
                                                          //                       fit: BoxFit.contain,
                                                          //                       child: Text(
                                                          //                         "${stockPositionCategoryProductsSearchResultList[index].productRecentStockPositionResetDate}",
                                                          //                         style: const TextStyle(
                                                          //                           fontFamily:
                                                          //                           'Montserrat',
                                                          //                           color: Colors.black,
                                                          //                           fontWeight:
                                                          //                           FontWeight.bold,
                                                          //                           fontSize: 36.0,
                                                          //                         ),
                                                          //                       ),
                                                          //                     ),
                                                          //                   ),
                                                          //                 ),
                                                          //               ),
                                                          //             )),
                                                          //         Expanded(
                                                          //             flex: 2,
                                                          //             child: SizedBox(
                                                          //               height: 60,
                                                          //               child: Padding(
                                                          //                 padding:
                                                          //                 const EdgeInsets.all(2.0),
                                                          //                 child: Container(
                                                          //                   decoration: BoxDecoration(
                                                          //                     shape: BoxShape.rectangle,
                                                          //                     borderRadius:
                                                          //                     BorderRadius.circular(
                                                          //                         4.0),
                                                          //                     border: Border.all(
                                                          //                         color: Colors.black),
                                                          //                     // color: Colors.grey
                                                          //                   ),
                                                          //                   child: Center(
                                                          //                     child: FittedBox(
                                                          //                       fit: BoxFit.contain,
                                                          //                       child: Text(
                                                          //                         "${stockPositionCategoryProductsSearchResultList[index].productRecentStockOutwardDate}",
                                                          //                         style: const TextStyle(
                                                          //                           fontFamily:
                                                          //                           'Montserrat',
                                                          //                           color: Colors.black,
                                                          //                           fontWeight:
                                                          //                           FontWeight.bold,
                                                          //                           fontSize: 36.0,
                                                          //                         ),
                                                          //                       ),
                                                          //                     ),
                                                          //                   ),
                                                          //                 ),
                                                          //               ),
                                                          //             )),
                                                          //       ],
                                                          //     )
                                                          // ),
                                                          // Expanded(
                                                          //     flex: 2,
                                                          //     child:
                                                          //     Row(
                                                          //       children: [
                                                          //         Expanded(
                                                          //             flex: 2,
                                                          //             child: SizedBox(
                                                          //               height: 60,
                                                          //               child: Padding(
                                                          //                 padding:
                                                          //                 const EdgeInsets.all(2.0),
                                                          //                 child: Container(
                                                          //                   decoration: BoxDecoration(
                                                          //                     shape: BoxShape.rectangle,
                                                          //                     borderRadius:
                                                          //                     BorderRadius.circular(
                                                          //                         4.0),
                                                          //                     border: Border.all(
                                                          //                         color: Colors.black),
                                                          //                     // color: Colors.grey
                                                          //                   ),
                                                          //                   child:
                                                          //                       ElevatedButton(
                                                          //                       style:ButtonStyle(
                                                          //                       backgroundColor:MaterialStatePropertyAll(Colors.yellow),
                                                          //                       ),
                                                          //                       onPressed: (){
                                                          //                                   Future<void> future =  showModalBottomSheet(
                                                          //                                       context: context,
                                                          //                                       builder: (BuildContext context) {
                                                          //                                         return BottomSheet(
                                                          //                                             onClosing: () {
                                                          //
                                                          //                                             },
                                                          //                                             builder: (BuildContext context) {
                                                          //                                               return ShowModalConfirmProductStatusUpdate();
                                                          //                                             });
                                                          //                                       });
                                                          //                                   future.then((dynamic value){
                                                          //                                     bool confirmProductStatusUpdate = value;
                                                          //                                     print(stockPositionCategoryProductsSearchResultList[index].productSKU.toString());
                                                          //                                     print(stockPositionCategoryProductsSearchResultList[index].productBarCode.toString());
                                                          //                                     print(stockPositionCategoryProductsSearchResultList[index].productName.toString());
                                                          //                                     print('PRODUCT STATUS UPDATE CONFIRMATION:' + confirmProductStatusUpdate.toString());
                                                          //                                     if(confirmProductStatusUpdate)
                                                          //                                       {
                                                          //                                         print('Product Status Before:' + stockPositionCategoryProductsSearchResultList[index].productStatus);
                                                          //                                         if(stockPositionCategoryProductsSearchResultList[index].productStatus == 'INACTIVE')
                                                          //                                           {
                                                          //                                             FirebaseDatabase.instance
                                                          //                                                 .ref()
                                                          //                                                 .child('stores')
                                                          //                                                 .child('KIRANAWALA_STORE_11')
                                                          //                                                 .child('stockPosition')
                                                          //                                                 .child(stockPositionCategoryProductsSearchResultList[index].productSKU.toString())
                                                          //                                                 .set({
                                                          //                                                       'milliSecondsSinceEpoch': stockPositionCategoryProductsSearchResultList[index].productRecentStockOutwardTimeAsMilliSecondsSinceEpoch,
                                                          //                                                       'productBarCode': stockPositionCategoryProductsSearchResultList[index].productBarCode.toString(),
                                                          //                                                       'productBrand': stockPositionCategoryProductsSearchResultList[index].productBrand.toString(),
                                                          //                                                       'productCategory': stockPositionCategoryProductsSearchResultList[index].productCategory.toString(),
                                                          //                                                       'productImageURL': stockPositionCategoryProductsSearchResultList[index].productImageURL.toString(),
                                                          //                                                       'productName': stockPositionCategoryProductsSearchResultList[index].productName.toUpperCase(),
                                                          //                                                       'productPrice': stockPositionCategoryProductsSearchResultList[index].productPrice,
                                                          //                                                       'productSKU': stockPositionCategoryProductsSearchResultList[index].productSKU ,
                                                          //                                                       'recentStockInwardDate': stockPositionCategoryProductsSearchResultList[index].productRecentStockInwardDate,
                                                          //                                                       'recentStockInwardQty': stockPositionCategoryProductsSearchResultList[index].productRecentStockInwardQty,
                                                          //                                                       'recentStockInwardTime': stockPositionCategoryProductsSearchResultList[index].productRecentStockInwardTime,
                                                          //                                                       'recentStockInwardTimeAsMilliSecondsSinceEpoch': stockPositionCategoryProductsSearchResultList[index].productRecentStockInwardTime,
                                                          //                                                       'recentStockInwardTimeStamp': stockPositionCategoryProductsSearchResultList[index].productRecentStockOutwardTimeAsMilliSecondsSinceEpoch,
                                                          //                                                       'recentStockOutwardDate': stockPositionCategoryProductsSearchResultList[index].productRecentStockOutwardDate,
                                                          //                                                       'recentStockOutwardQty': stockPositionCategoryProductsSearchResultList[index].productRecentStockOutwardQty,
                                                          //                                                       'recentStockOutwardTime': stockPositionCategoryProductsSearchResultList[index].productRecentStockOutwardTime,
                                                          //                                                       'recentStockOutwardTimeAsMilliSecondsSinceEpoch': stockPositionCategoryProductsSearchResultList[index].productRecentStockOutwardTimeAsMilliSecondsSinceEpoch,
                                                          //                                                       'recentStockOutwardTimeStamp': stockPositionCategoryProductsSearchResultList[index].productRecentStockOutwardTimeStamp,
                                                          //                                                       'recentStockPositionResetDate': stockPositionCategoryProductsSearchResultList[index].productRecentStockPositionResetDate,
                                                          //                                                       'recentStockPositionResetTime': stockPositionCategoryProductsSearchResultList[index].productRecentStockPositionResetTime,
                                                          //                                                       'recentStockPositionResetTimeStamp': stockPositionCategoryProductsSearchResultList[index].productRecentUpdateTimeStamp,
                                                          //                                                       'stockInwardTillDate': stockPositionCategoryProductsSearchResultList[index].productStockInwardTillDate,
                                                          //                                                       'stockOutwardTillDate': stockPositionCategoryProductsSearchResultList[index].productStockOutwardTillDate,
                                                          //                                                       'productStatus':'ACTIVE',
                                                          //                                                       'productOnlineStatus':stockPositionCategoryProductsSearchResultList[index].productOnlineStatus,
                                                          //                                                     })
                                                          //                                                 .then((value) {
                                                          //                                                     if (kDebugMode) {
                                                          //                                                       print(
                                                          //                                                           'Product Status Updated Successfully!!');
                                                          //                                                     }
                                                          //                                                     stockPositionCategoryProductsSearchResultList[index].productStatus = 'ACTIVE';
                                                          //                                                     print('Product Status After:' + stockPositionCategoryProductsSearchResultList[index].productStatus);
                                                          //                                                     setState(() {
                                                          //                                                     });
                                                          //                                                 });
                                                          //                                           }
                                                          //                                         else
                                                          //                                           {
                                                          //                                             FirebaseDatabase.instance
                                                          //                                                 .ref()
                                                          //                                                 .child('stores')
                                                          //                                                 .child('KIRANAWALA_STORE_11')
                                                          //                                                 .child('stockPosition')
                                                          //                                                 .child(stockPositionCategoryProductsSearchResultList[index].productSKU.toString())
                                                          //                                                 .set({
                                                          //                                                       'milliSecondsSinceEpoch': stockPositionCategoryProductsSearchResultList[index].productRecentStockOutwardTimeAsMilliSecondsSinceEpoch,
                                                          //                                                       'productBarCode': stockPositionCategoryProductsSearchResultList[index].productBarCode.toString(),
                                                          //                                                       'productBrand': stockPositionCategoryProductsSearchResultList[index].productBrand.toString(),
                                                          //                                                       'productCategory': stockPositionCategoryProductsSearchResultList[index].productCategory.toString(),
                                                          //                                                       'productImageURL': stockPositionCategoryProductsSearchResultList[index].productImageURL.toString(),
                                                          //                                                       'productName': stockPositionCategoryProductsSearchResultList[index].productName.toUpperCase(),
                                                          //                                                       'productPrice': stockPositionCategoryProductsSearchResultList[index].productPrice,
                                                          //                                                       'productSKU': stockPositionCategoryProductsSearchResultList[index].productSKU ,
                                                          //                                                       'recentStockInwardDate': stockPositionCategoryProductsSearchResultList[index].productRecentStockInwardDate,
                                                          //                                                       'recentStockInwardQty': stockPositionCategoryProductsSearchResultList[index].productRecentStockInwardQty,
                                                          //                                                       'recentStockInwardTime': stockPositionCategoryProductsSearchResultList[index].productRecentStockInwardTime,
                                                          //                                                       'recentStockInwardTimeAsMilliSecondsSinceEpoch': stockPositionCategoryProductsSearchResultList[index].productRecentStockInwardTime,
                                                          //                                                       'recentStockInwardTimeStamp': stockPositionCategoryProductsSearchResultList[index].productRecentStockOutwardTimeAsMilliSecondsSinceEpoch,
                                                          //                                                       'recentStockOutwardDate': stockPositionCategoryProductsSearchResultList[index].productRecentStockOutwardDate,
                                                          //                                                       'recentStockOutwardQty': stockPositionCategoryProductsSearchResultList[index].productRecentStockOutwardQty,
                                                          //                                                       'recentStockOutwardTime': stockPositionCategoryProductsSearchResultList[index].productRecentStockOutwardTime,
                                                          //                                                       'recentStockOutwardTimeAsMilliSecondsSinceEpoch': stockPositionCategoryProductsSearchResultList[index].productRecentStockOutwardTimeAsMilliSecondsSinceEpoch,
                                                          //                                                       'recentStockOutwardTimeStamp': stockPositionCategoryProductsSearchResultList[index].productRecentStockOutwardTimeStamp,
                                                          //                                                       'recentStockPositionResetDate': stockPositionCategoryProductsSearchResultList[index].productRecentStockPositionResetDate,
                                                          //                                                       'recentStockPositionResetTime': stockPositionCategoryProductsSearchResultList[index].productRecentStockPositionResetTime,
                                                          //                                                       'recentStockPositionResetTimeStamp': stockPositionCategoryProductsSearchResultList[index].productRecentUpdateTimeStamp,
                                                          //                                                       'stockInwardTillDate': stockPositionCategoryProductsSearchResultList[index].productStockInwardTillDate,
                                                          //                                                       'stockOutwardTillDate': stockPositionCategoryProductsSearchResultList[index].productStockOutwardTillDate,
                                                          //                                                       'productStatus':'INACTIVE',
                                                          //                                                       'productOnlineStatus':stockPositionCategoryProductsSearchResultList[index].productOnlineStatus,
                                                          //                                                     })
                                                          //                                                 .then((value) {
                                                          //                                                   if (kDebugMode) {
                                                          //                                                     print(
                                                          //                                                         'Product Status Updated Successfully!!');
                                                          //                                                   }
                                                          //                                                   stockPositionCategoryProductsSearchResultList[index].productStatus = 'INACTIVE';
                                                          //                                                   print('Product Status After:' + stockPositionCategoryProductsSearchResultList[index].productStatus);
                                                          //                                                   setState(() {
                                                          //
                                                          //                                                   });
                                                          //                                                 });
                                                          //                                           }
                                                          //                                       }
                                                          //                         //             if(confirmIMProductDeletion)
                                                          //                         //             {
                                                          //                         //               FirebaseDatabase.instance
                                                          //                         //                   .ref()
                                                          //                         //                   .child('stores')
                                                          //                         //                   .child('KIRANAWALA_STORE_11')
                                                          //                         //                   .child('products')
                                                          //                         //                   .child(imSKUToUpdate.toString())
                                                          //                         //                   .remove()
                                                          //                         //                   .then((value) {
                                                          //                         //                 if (kDebugMode) {
                                                          //                         //                   print('Product Removed Successfully!!');
                                                          //                         //                 }
                                                          //                         //                 FirebaseFirestore.instance.collection('stores/KIRANAWALA_STORE_11/PRODUCTS').doc(imSKUToUpdate.toString()).delete().then((value)
                                                          //                         //                 {
                                                          //                         //                   if (kDebugMode) {
                                                          //                         //                     print('Product Removed Successfully');
                                                          //                         //                   }
                                                          //                         //
                                                          //                         //                   productMapForCategory.remove(imSKUToUpdate);
                                                          //                         //                   categoryProducts.clear();
                                                          //                         //                   productMapForCategory.forEach((key, value) {
                                                          //                         //                     categoryProducts.add(value);
                                                          //                         //                   });
                                                          //                         //
                                                          //                         //                   setState(() {
                                                          //                         //                     FocusScope.of(context).requestFocus(categoryProductListFocusNode);
                                                          //                         //                     scrollToItem(highlightedCategoryProductsListItemIndex);
                                                          //                         //                   });
                                                          //                         //                 }).catchError((value) {
                                                          //                         //                   if (kDebugMode) {
                                                          //                         //                     print('Product Could Not Be Removed. Please try again later!!');
                                                          //                         //                   }
                                                          //                         //                   setState(() {
                                                          //                         //                   });
                                                          //                         //                 });
                                                          //                         //               }).catchError((value){
                                                          //                         //                 if (kDebugMode) {
                                                          //                         //                   print('Product Could not be removed.');
                                                          //                         //                 }
                                                          //                         //               });
                                                          //                         //             }
                                                          //                         //           });
                                                          //                                 });
                                                          //                       },
                                                          //                       child: Center(
                                                          //                         child: FittedBox(
                                                          //                           fit: BoxFit.contain,
                                                          //                           child: Text(
                                                          //                             stockPositionCategoryProductsSearchResultList[index].productStatus,
                                                          //                             style: const TextStyle(
                                                          //                               fontFamily:
                                                          //                               'Montserrat',
                                                          //                               color: Colors.black,
                                                          //                               fontWeight:
                                                          //                               FontWeight.bold,
                                                          //                               fontSize: 36.0,
                                                          //                             ),
                                                          //                           ),
                                                          //                         ),
                                                          //                       ),
                                                          //                     ),
                                                          //                 ),
                                                          //               ),
                                                          //             )),
                                                          //         Expanded(
                                                          //             flex: 2,
                                                          //             child: SizedBox(
                                                          //               height: 60,
                                                          //               child: Padding(
                                                          //                 padding:
                                                          //                 const EdgeInsets.all(2.0),
                                                          //                 child: Container(
                                                          //                   decoration: BoxDecoration(
                                                          //                     shape: BoxShape.rectangle,
                                                          //                     borderRadius:
                                                          //                     BorderRadius.circular(
                                                          //                         4.0),
                                                          //                     border: Border.all(
                                                          //                         color: Colors.black),
                                                          //                     // color: Colors.grey
                                                          //                   ),
                                                          //                   child: Center(
                                                          //                     child: FittedBox(
                                                          //                       fit: BoxFit.contain,
                                                          //                       child: Text(
                                                          //                         stockPositionCategoryProductsSearchResultList[index].productOnlineStatus,
                                                          //                         style: const TextStyle(
                                                          //                           fontFamily:
                                                          //                           'Montserrat',
                                                          //                           color: Colors.black,
                                                          //                           fontWeight:
                                                          //                           FontWeight.bold,
                                                          //                           fontSize: 36.0,
                                                          //                         ),
                                                          //                       ),
                                                          //                     ),
                                                          //                   ),
                                                          //                 ),
                                                          //               ),
                                                          //             )),
                                                          //       ],
                                                          //     )
                                                          // ),
                                                          // Expanded(
                                                          //     flex: 2,
                                                          //     child:
                                                          //     Row(
                                                          //       children: [
                                                          //         Expanded(
                                                          //             flex: 2,
                                                          //             child: SizedBox(
                                                          //               height: 60,
                                                          //               child: Padding(
                                                          //                 padding:
                                                          //                 const EdgeInsets.all(2.0),
                                                          //                 child: Container(
                                                          //                   decoration: BoxDecoration(
                                                          //                       shape: BoxShape.rectangle,
                                                          //                       borderRadius:
                                                          //                       BorderRadius.circular(
                                                          //                           4.0),
                                                          //                       border: Border.all(
                                                          //                           color: Colors.black),
                                                          //                       // color: Colors.grey
                                                          //                   ),
                                                          //                   child: Center(
                                                          //                     child: FittedBox(
                                                          //                       fit: BoxFit.contain,
                                                          //                       child: Text(
                                                          //                         "${stockPositionCategoryProductsSearchResultList[index].productSKU}",
                                                          //                         style: const TextStyle(
                                                          //                           fontFamily:
                                                          //                           'Montserrat',
                                                          //                           color: Colors.black,
                                                          //                           fontWeight:
                                                          //                           FontWeight.bold,
                                                          //                           fontSize: 36.0,
                                                          //                         ),
                                                          //                       ),
                                                          //                     ),
                                                          //                   ),
                                                          //                 ),
                                                          //               ),
                                                          //             )),
                                                          //         Expanded(
                                                          //             flex: 2,
                                                          //             child: SizedBox(
                                                          //               height: 60,
                                                          //               child: Padding(
                                                          //                 padding:
                                                          //                 const EdgeInsets.all(2.0),
                                                          //                 child: Container(
                                                          //                   decoration: BoxDecoration(
                                                          //                       shape: BoxShape.rectangle,
                                                          //                       borderRadius:
                                                          //                       BorderRadius.circular(
                                                          //                           4.0),
                                                          //                       border: Border.all(
                                                          //                           color: Colors.black),
                                                          //                       // color: Colors.grey
                                                          //                   ),
                                                          //                   child: Center(
                                                          //                     child: FittedBox(
                                                          //                       fit: BoxFit.contain,
                                                          //                       child: Text(
                                                          //                         "${stockPositionCategoryProductsSearchResultList[index].productBarCode}",
                                                          //                         style: const TextStyle(
                                                          //                           fontFamily:
                                                          //                           'Montserrat',
                                                          //                           color: Colors.black,
                                                          //                           fontWeight:
                                                          //                           FontWeight.bold,
                                                          //                           fontSize: 36.0,
                                                          //                         ),
                                                          //                       ),
                                                          //                     ),
                                                          //                   ),
                                                          //                 ),
                                                          //               ),
                                                          //             )),
                                                          //       ],
                                                          //     )
                                                          // ),
                                                          // Expanded(
                                                          //     flex: 2,
                                                          //     child:
                                                          //     Row(
                                                          //       children: [
                                                          //         Expanded(
                                                          //             flex: 2,
                                                          //             child: SizedBox(
                                                          //               height: 60,
                                                          //               child: Padding(
                                                          //                 padding:
                                                          //                 const EdgeInsets.all(2.0),
                                                          //                 child: Container(
                                                          //                   decoration: BoxDecoration(
                                                          //                       shape: BoxShape.rectangle,
                                                          //                       borderRadius:
                                                          //                       BorderRadius.circular(
                                                          //                           4.0),
                                                          //                       border: Border.all(
                                                          //                           color: Colors.black),
                                                          //                       // color: Colors.grey
                                                          //                   ),
                                                          //                   child: Center(
                                                          //                     child: FittedBox(
                                                          //                       fit: BoxFit.contain,
                                                          //                       child: Text(
                                                          //                         "${stockPositionCategoryProductsSearchResultList[index].productCategory}",
                                                          //                         style: const TextStyle(
                                                          //                           fontFamily:
                                                          //                           'Montserrat',
                                                          //                           color: Colors.black,
                                                          //                           fontWeight:
                                                          //                           FontWeight.bold,
                                                          //                           fontSize: 36.0,
                                                          //                         ),
                                                          //                       ),
                                                          //                     ),
                                                          //                   ),
                                                          //                 ),
                                                          //               ),
                                                          //             )),
                                                          //         Expanded(
                                                          //             flex: 2,
                                                          //             child: SizedBox(
                                                          //               height: 60,
                                                          //               child: Padding(
                                                          //                 padding:
                                                          //                 const EdgeInsets.all(2.0),
                                                          //                 child: Container(
                                                          //                   decoration: BoxDecoration(
                                                          //                       shape: BoxShape.rectangle,
                                                          //                       borderRadius:
                                                          //                       BorderRadius.circular(
                                                          //                           4.0),
                                                          //                       border: Border.all(
                                                          //                           color: Colors.black),
                                                          //                       // color: Colors.grey
                                                          //                   ),
                                                          //                   child: Center(
                                                          //                     child: FittedBox(
                                                          //                       fit: BoxFit.contain,
                                                          //                       child: Text(
                                                          //                         "${stockPositionCategoryProductsSearchResultList[index].productBrand}",
                                                          //                         style: const TextStyle(
                                                          //                           fontFamily:
                                                          //                           'Montserrat',
                                                          //                           color: Colors.black,
                                                          //                           fontWeight:
                                                          //                           FontWeight.bold,
                                                          //                           fontSize: 36.0,
                                                          //                         ),
                                                          //                       ),
                                                          //                     ),
                                                          //                   ),
                                                          //                 ),
                                                          //               ),
                                                          //             )),
                                                          //       ],
                                                          //     )
                                                          // ),
                                                          // Expanded(
                                                          //     flex: 2,
                                                          //     child:
                                                          //     Row(
                                                          //       children: [
                                                          //         Expanded(
                                                          //             flex: 2,
                                                          //             child: SizedBox(
                                                          //               height: 60,
                                                          //               child: Padding(
                                                          //                 padding:
                                                          //                 const EdgeInsets.all(2.0),
                                                          //                 child: Container(
                                                          //                   decoration: BoxDecoration(
                                                          //                     shape: BoxShape.rectangle,
                                                          //                     borderRadius:
                                                          //                     BorderRadius.circular(
                                                          //                         4.0),
                                                          //                     border: Border.all(
                                                          //                         color: Colors.black),
                                                          //                     // color: Colors.grey
                                                          //                   ),
                                                          //                   child: Center(
                                                          //                     child: FittedBox(
                                                          //                       fit: BoxFit.contain,
                                                          //                       child: Text(
                                                          //                         "${stockPositionCategoryProductsSearchResultList[index].productStockInwardTillDate}",
                                                          //                         style: const TextStyle(
                                                          //                           fontFamily:
                                                          //                           'Montserrat',
                                                          //                           color: Colors.black,
                                                          //                           fontWeight:
                                                          //                           FontWeight.bold,
                                                          //                           fontSize: 36.0,
                                                          //                         ),
                                                          //                       ),
                                                          //                     ),
                                                          //                   ),
                                                          //                 ),
                                                          //               ),
                                                          //             )),
                                                          //         Expanded(
                                                          //             flex: 2,
                                                          //             child: SizedBox(
                                                          //               height: 60,
                                                          //               child: Padding(
                                                          //                 padding:
                                                          //                 const EdgeInsets.all(2.0),
                                                          //                 child: Container(
                                                          //                   decoration: BoxDecoration(
                                                          //                     shape: BoxShape.rectangle,
                                                          //                     borderRadius:
                                                          //                     BorderRadius.circular(
                                                          //                         4.0),
                                                          //                     border: Border.all(
                                                          //                         color: Colors.black),
                                                          //                     // color: Colors.grey
                                                          //                   ),
                                                          //                   child: Center(
                                                          //                     child: FittedBox(
                                                          //                       fit: BoxFit.contain,
                                                          //                       child: Text(
                                                          //                         "${stockPositionCategoryProductsSearchResultList[index].productStockOutwardTillDate }",
                                                          //                         style: const TextStyle(
                                                          //                           fontFamily:
                                                          //                           'Montserrat',
                                                          //                           color: Colors.black,
                                                          //                           fontWeight:
                                                          //                           FontWeight.bold,
                                                          //                           fontSize: 36.0,
                                                          //                         ),
                                                          //                       ),
                                                          //                     ),
                                                          //                   ),
                                                          //                 ),
                                                          //               ),
                                                          //             )),
                                                          //       ],
                                                          //     )
                                                          // ),
                                                          // Expanded(
                                                          //     flex: 2,
                                                          //     child:
                                                          //     Row(
                                                          //       children: [
                                                          //         Expanded(
                                                          //             flex: 2,
                                                          //             child: SizedBox(
                                                          //               height: 60,
                                                          //               child: Padding(
                                                          //                 padding:
                                                          //                 const EdgeInsets.all(2.0),
                                                          //                 child: Container(
                                                          //                   decoration: BoxDecoration(
                                                          //                     shape: BoxShape.rectangle,
                                                          //                     borderRadius:
                                                          //                     BorderRadius.circular(
                                                          //                         4.0),
                                                          //                     border: Border.all(
                                                          //                         color: Colors.black),
                                                          //                     // color: Colors.grey
                                                          //                   ),
                                                          //                   child: Center(
                                                          //                     child: FittedBox(
                                                          //                       fit: BoxFit.contain,
                                                          //                       child: Text(
                                                          //                         "${stockPositionCategoryProductsSearchResultList[index].productRecentStockPositionResetDate}",
                                                          //                         style: const TextStyle(
                                                          //                           fontFamily:
                                                          //                           'Montserrat',
                                                          //                           color: Colors.black,
                                                          //                           fontWeight:
                                                          //                           FontWeight.bold,
                                                          //                           fontSize: 36.0,
                                                          //                         ),
                                                          //                       ),
                                                          //                     ),
                                                          //                   ),
                                                          //                 ),
                                                          //               ),
                                                          //             )),
                                                          //         Expanded(
                                                          //             flex: 2,
                                                          //             child: SizedBox(
                                                          //               height: 60,
                                                          //               child: Padding(
                                                          //                 padding:
                                                          //                 const EdgeInsets.all(2.0),
                                                          //                 child: Container(
                                                          //                   decoration: BoxDecoration(
                                                          //                     shape: BoxShape.rectangle,
                                                          //                     borderRadius:
                                                          //                     BorderRadius.circular(
                                                          //                         4.0),
                                                          //                     border: Border.all(
                                                          //                         color: Colors.black),
                                                          //                     // color: Colors.grey
                                                          //                   ),
                                                          //                   child: Center(
                                                          //                     child: FittedBox(
                                                          //                       fit: BoxFit.contain,
                                                          //                       child: Text(
                                                          //                         "${stockPositionCategoryProductsSearchResultList[index].productRecentStockOutwardDate}",
                                                          //                         style: const TextStyle(
                                                          //                           fontFamily:
                                                          //                           'Montserrat',
                                                          //                           color: Colors.black,
                                                          //                           fontWeight:
                                                          //                           FontWeight.bold,
                                                          //                           fontSize: 36.0,
                                                          //                         ),
                                                          //                       ),
                                                          //                     ),
                                                          //                   ),
                                                          //                 ),
                                                          //               ),
                                                          //             )),
                                                          //       ],
                                                          //     )
                                                          // ),
                                                        ],
                                                        ),
                                                      ),
                                                    ]
                                                ),
                                              ),
                                            ],
                                          ),
                                        ));
                                  }),
                            ),
                          )
        //       } else {
        //         return const Center(
        //             child: Text(
        //               "COMING SOON!!",
        //               style: TextStyle(
        //                   color: Colors.black,
        //                   fontFamily: "Montserrat",
        //                   fontSize: 12.0,
        //                   fontWeight: FontWeight.bold),
        //             ));
        //       }
        //     } else {
        //       return const Center(
        //         child: CircularProgressIndicator(),
        //       );
        //     }
        //   },
        //   stream: FirebaseDatabase.instance
        //       .ref()
        //       .child('stores')
        //       .child('KIRANAWALA_STORE_11')
        //       .child('products')
        //       .orderByChild('category')
        //       .equalTo(categorySelected)
        //       .onValue,
        // ),
      ]
          )
        ),
    )
    )
    );
  }
}