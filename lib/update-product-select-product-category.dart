import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';
import '../../main.dart';
import 'add-product-with-barcode.dart';
import 'inventory-manager-show-product-details.dart';


class UpdateProductSelectProductCategory extends StatefulWidget {
  const UpdateProductSelectProductCategory({super.key});

  @override
  _UpdateProductSelectProductCategoryState createState() => _UpdateProductSelectProductCategoryState();
}

class _UpdateProductSelectProductCategoryState extends State<UpdateProductSelectProductCategory> {


FocusNode categoryListFocusNode = new FocusNode();
int highlightedCategoryListItemIndex = 0;

final ItemScrollController categorySearchResultsItemScrollController = ItemScrollController();
final ScrollOffsetController categorySearchResultsScrollOffsetController = ScrollOffsetController();
final ItemPositionsListener categorySearchResultsItemPositionsListener = ItemPositionsListener.create();

FocusNode categorySearchFormFieldFocusNode = FocusNode();
FocusNode categorySearchTextInputFocusNode = FocusNode();
TextEditingController categorySearchTextInputTextEditingController = TextEditingController();

 bool retrievingCategories = false;

 void getProductCategories() async{
   retrievingCategories = true;
   categorySearchResults = <String>[];
   productCategories = <String>[];

   FirebaseDatabase
   .instance
   .ref()
   // .child('stores')
   // .child('KIRANAWALA_STORE_11')
   .child('categories')
   .once()
   .then((productCategoriesDatabaseEvent){
     if(productCategoriesDatabaseEvent.snapshot.value != null)
     {
       if (kDebugMode) {
         print('Product Categories Child Node Available');
         print(productCategoriesDatabaseEvent.snapshot.value);
       }
       Map<dynamic, dynamic> categoryListSnapshotMap = productCategoriesDatabaseEvent.snapshot.value as Map;
       categoryListSnapshotMap.forEach((dynamic key, dynamic value){
         if(kDebugMode) {
           print(key.toString());
           print(value['name']);
         }
         productCategories.add(value['name'].toString());
       });

       productCategories.sort((a,b){
         return (
           a.compareTo(b)
         );
       });

       setState(() {
         retrievingCategories = false;
         categorySearchResults = productCategories;
       });
     }
     else
     {
       if (kDebugMode) {
         print('UpdateProductSelectProductCategory -> Product Categories Child Not Available');
       }
       setState(() {
         retrievingCategories = false;
       });
     }

   });
 }

Future scrollToItem(int index) async {
  categorySearchResultsItemScrollController.scrollTo(index: index, duration: Duration(seconds: 1));
}

Future<void> _onEventKey(RawKeyEvent event) async {
  return;
}

  @override
  void initState() {
    super.initState();
    categorySearchResults = <String>[];
    categorySearchResults = productCategories;
    getProductCategories();
    WidgetsBinding.instance?.addPostFrameCallback((_) {
      // do something
      if(kDebugMode) {
        print("Build Completed");
      }
      FocusScope.of(context).requestFocus(categorySearchTextInputFocusNode);
    });
  }

  @override
  Widget build(BuildContext context) {
    AppBar appBar = AppBar(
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
        if(categoryListFocusNode.hasFocus)
        {
          print('FocusScope:_scrollablePositionedListFocusNode.hasFocus:' + categoryListFocusNode.hasFocus.toString());
          if (categorySearchResults.length > 0)
          {
            highlightedCategoryListItemIndex = highlightedCategoryListItemIndex + 1;
            if (highlightedCategoryListItemIndex == categorySearchResults.length) {
              highlightedCategoryListItemIndex = 0;
            }
            setState(() {
              scrollToItem(highlightedCategoryListItemIndex);
            });
          }
        }
        else
        {
          if (categorySearchResults.length > 0)
          {
            FocusScope.of(context).requestFocus(categoryListFocusNode);

            setState(() {
              highlightedCategoryListItemIndex = 0;
              scrollToItem(highlightedCategoryListItemIndex);
            });
          }
        }
        print('FocusScope -> Focus ->arrowDown:Handled');
        return KeyEventResult.handled;
      }
      if (event.isKeyPressed(LogicalKeyboardKey.arrowUp)) {
        print('FocusScope:Arrow Key Up Pressed.');
        if(categoryListFocusNode.hasFocus)
        {
          print('FocusScope:_scrollablePositionedListFocusNode.hasFocus:' + categoryListFocusNode.hasFocus.toString());
          if (categorySearchResults.length > 0)
          {
            highlightedCategoryListItemIndex = highlightedCategoryListItemIndex - 1;
            if (highlightedCategoryListItemIndex < 0) {
              highlightedCategoryListItemIndex = categorySearchResults.length - 1;
            }
            setState(() {
              scrollToItem(highlightedCategoryListItemIndex);
            });
          }
        }
        else
        {
          if (categorySearchResults.length > 0)
          {
            FocusScope.of(context).requestFocus(categoryListFocusNode);

            highlightedCategoryListItemIndex = highlightedCategoryListItemIndex - 1;
            if(highlightedCategoryListItemIndex < 0)
            {
              highlightedCategoryListItemIndex = categorySearchResults.length - 1;
            }
            setState(() {
              scrollToItem(highlightedCategoryListItemIndex);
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
        print('InventoryManagerTextBasedProdu > FocusScope -> Focus -> Escape -> categoryListFocusNode.hasFocus:' + categoryListFocusNode.hasFocus.toString());
        print('InventoryManagerTextBasedProdu > FocusScope -> Focus -> Escape -> categorySearchTextInputFocusNode.hasFocus:' + categorySearchTextInputFocusNode.hasFocus.toString());
        if(categoryListFocusNode.hasFocus) {
          print('FocusScope:categoryListFocusNode.hasFocus');

          if(highlightedCategoryListItemIndex > 0) {
            highlightedCategoryListItemIndex = 0;

            setState(() {
              scrollToItem(highlightedCategoryListItemIndex);
            });
          }
          else
            {
              FocusScope.of(context).requestFocus(categorySearchTextInputFocusNode);
            }

        }
        else if(categorySearchTextInputFocusNode.hasFocus)
        {
          if(searchTextInput.length > 0 )
          {
            print('InventoryManagerTextBasedProductLookup -> Escape -> searchTextInputFocusNode -> textBasedSearchResultList' + textBasedSearchResultList.length.toString() );
            print('InventoryManagerTextBasedProductLookup -> Escape -> searchTextInputFocusNode -> imProductBasicDetailsList' + imProductBasicDetailsList.length.toString() );
            searchTextInput = '';
            categorySearchTextInputTextEditingController.text = '';

            categorySearchResults = productCategories;

            setState(() {

            });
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
        if(categoryListFocusNode.hasFocus)
        {
          print('FocusScope:_scrollablePositionedListFocusNode.hasFocus:' + categorySearchTextInputFocusNode.hasFocus.toString());
          print('Highlighted Item Index:' + highlightedCategoryListItemIndex.toString());
          print('Selected Category:' + categorySearchResults[highlightedCategoryListItemIndex]);

          Navigator.of(context).pop(categorySearchResults[highlightedCategoryListItemIndex]);

        }
        return KeyEventResult.handled;
      }
      return KeyEventResult.ignored;
    },
    child:
        Scaffold(
          appBar: AppBar(
            title: const Text(
              'Change Product Category',
              style: TextStyle(
                fontFamily: 'Montserrat',
                fontWeight: FontWeight.bold,
              )
            ),
          ),
          body:
          Column(children: [
            SizedBox(
          height: appBar.preferredSize.height * 2,
          width: MediaQuery.of(context).size.width,
          child: Column(children: [
            SizedBox(
                width: MediaQuery.of(context).size.width,
                height: appBar.preferredSize.height,
                child:
                RawKeyboardListener(
                  onKey:(key){
                  },
                  focusNode: categorySearchFormFieldFocusNode,
                  child: TextFormField(
                    focusNode: categorySearchTextInputFocusNode,
                    controller: categorySearchTextInputTextEditingController,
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
                      highlightedCategoryListItemIndex = 0;
                      if (value != null) {
                        if (value
                            .toString()
                            .length > 3) {
                          // print(value);

                          searchTextInput = value.toString();
                          categorySearchResults = [];

                          print('searchTextInput:' + searchTextInput);
                          productCategories.forEach((l_productCategory) {
                            if(l_productCategory.toUpperCase().contains(searchTextInput.toUpperCase())){
                              categorySearchResults.add(l_productCategory);
                            }
                          });

                          setState(() {

                          });
                        }
                      }

                    },
                    onFieldSubmitted: (value) {
                      print('Highlighted Item Index:' + highlightedCategoryListItemIndex.toString());
                      print('Selected Category:' + categorySearchResults[highlightedCategoryListItemIndex]);

                      // Navigator.of(context).pop(categorySearchResults[highlightedCategoryListItemIndex]);

                      FirebaseDatabase.instance
                          .ref()
                          .child('stores')
                          .child('KIRANAWALA_STORE_11')
                          .child('products')
                          .child(stockPositionProductSearchResult.productSKU.toString())
                          .update(<String, dynamic>{
                      'barcode': stockPositionProductSearchResult
                          .productBarCode.toString(),
                      'productcode': stockPositionProductSearchResult.productSKU,
                      'title': stockPositionProductSearchResult
                          .productName.toUpperCase(),
                      'price': num.parse(stockPositionProductSearchResult
                          .productPrice.toString()),
                      'category': selectedCategory.toString().toUpperCase(),
                      'brand': stockPositionProductSearchResult
                          .productBrand.toUpperCase(),
                      'imageurl': stockPositionProductSearchResult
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
                            FirebaseDatabase.instance
                                .ref()
                                .child('stores')
                                .child('KIRANAWALA_STORE_11')
                                .child('stockPosition')
                                .child(stockPositionProductSearchResult.productSKU.toString())
                                .set({
                                  'milliSecondsSinceEpoch': stockPositionProductSearchResult.productRecentStockOutwardTimeAsMilliSecondsSinceEpoch,
                                  'productBarCode': stockPositionProductSearchResult.productBarCode.toString(),
                                  'productBrand': stockPositionProductSearchResult.productBrand.toString(),
                                  'productCategory': selectedCategory.toString(),
                                  'productImageURL': stockPositionProductSearchResult.productImageURL.toString(),
                                  'productName': stockPositionProductSearchResult.productName.toUpperCase(),
                                  'productPrice': stockPositionProductSearchResult.productPrice,
                                  'productSKU': stockPositionProductSearchResult.productSKU ,
                                  'recentStockInwardDate': stockPositionProductSearchResult.productRecentStockInwardDate,
                                  'recentStockInwardQty': stockPositionProductSearchResult.productRecentStockInwardQty,
                                  'recentStockInwardTime': stockPositionProductSearchResult.productRecentStockInwardTime,
                                  'recentStockInwardTimeAsMilliSecondsSinceEpoch': stockPositionProductSearchResult.productRecentStockInwardTime,
                                  'recentStockInwardTimeStamp': stockPositionProductSearchResult.productRecentStockOutwardTimeAsMilliSecondsSinceEpoch,
                                  'recentStockOutwardDate': stockPositionProductSearchResult.productRecentStockOutwardDate,
                                  'recentStockOutwardQty': stockPositionProductSearchResult.productRecentStockOutwardQty,
                                  'recentStockOutwardTime': stockPositionProductSearchResult.productRecentStockOutwardTime,
                                  'recentStockOutwardTimeAsMilliSecondsSinceEpoch': stockPositionProductSearchResult.productRecentStockOutwardTimeAsMilliSecondsSinceEpoch,
                                  'recentStockOutwardTimeStamp': stockPositionProductSearchResult.productRecentStockOutwardTimeStamp,
                                  'recentStockPositionResetDate': stockPositionProductSearchResult.productRecentStockPositionResetDate,
                                  'recentStockPositionResetTime': stockPositionProductSearchResult.productRecentStockPositionResetTime,
                                  'recentStockPositionResetTimeStamp': stockPositionProductSearchResult.productRecentUpdateTimeStamp,
                                  'stockInwardTillDate': stockPositionProductSearchResult.productStockInwardTillDate,
                                  'stockOutwardTillDate': stockPositionProductSearchResult.productStockOutwardTillDate,
                                  'productStatus': stockPositionProductSearchResult.productStatus,
                                  'productOnlineStatus': stockPositionProductSearchResult.productOnlineStatus,
                                }).then((value) {
                                  print('stockPosition Node udpated successfully with New Price.');

                                  print(
                                  'Product Update Options -> stockPositionProductSearchResult -> Category ->' +
                                  stockPositionProductSearchResult.productCategory);
                                  print('Product Update Options -> Change Category ->' +
                                  selectedCategory.toString());
                                  stockPositionProductSearchResult.productCategory =
                                  selectedCategory.toString();
                                  print('Product Update Options -> Change Category ->' +
                                  stockPositionProductSearchResult.productCategory);

                                  stockPositionSKUToProductDetailsMap.remove(stockPositionProductSearchResult.productSKU);
                                  stockPositionSKUToProductDetailsMap[stockPositionProductSearchResult.productSKU] = stockPositionProductSearchResult;

                                  stockPositionProductDetailsList = [];
                                  stockPositionSKUToProductDetailsMap.forEach((key, value) {
                                  stockPositionProductDetailsList.add(value);
                                  });

                                  imProductFound = true;
                                  searchingBarCode = false;
                                  stockPositionBarCodeSearchResultsMap = {};
                                  stockPositionBarCodeSearchResultsList = [];

                                  Navigator.of(context).pop(null);
                                  Navigator.of(context).push<dynamic>(
                                  MaterialPageRoute(builder: (BuildContext context) {
                                  return InventoryManagerShowProductDetails();
                                  }));
                                });
                            });
                    },
                  ),
                )
            ),
          ]),
        ),
            SizedBox(
              height: appBar.preferredSize.height * 11,
              child: RawKeyboardListener
                (
                focusNode: categoryListFocusNode,
                onKey: _onEventKey,
                child: ScrollablePositionedList.builder(
                    itemScrollController: categorySearchResultsItemScrollController,
                    itemPositionsListener: categorySearchResultsItemPositionsListener,
                    scrollOffsetController: categorySearchResultsScrollOffsetController,
                    reverse: false,
                    initialScrollIndex: 0,
                    scrollDirection: Axis.vertical,
                    itemCount: categorySearchResults.length,
                    itemBuilder: (BuildContext context, int index) {
                      return InkWell(
                        onTap:(){
                          setState(() {
                            highlightedCategoryListItemIndex = index;
                          });
                          print('Selected Category:' +
                              categorySearchResults[highlightedCategoryListItemIndex]);
                        },
                        onDoubleTap:() {
                          setState(() {
                            highlightedCategoryListItemIndex = index;
                          });
                          print('Selected Category:' +
                              categorySearchResults[highlightedCategoryListItemIndex]);
                          Navigator.of(context).pop(
                              categorySearchResults[highlightedCategoryListItemIndex]);
                        },
                        child: Container(
                          margin: const EdgeInsets.all(2.0),
                          decoration: BoxDecoration(
                              color:(highlightedCategoryListItemIndex == index) ? Colors.greenAccent:Colors.blueAccent,
                              borderRadius:
                              const BorderRadius.all(Radius.circular(0)),
                              border: Border.all(color: Colors.blueGrey)),
                          child: Padding(
                            padding: const EdgeInsets.all(2.0),
                            child: ElevatedButton(
                              style: ButtonStyle(
                                  backgroundColor: (highlightedCategoryListItemIndex == index)?MaterialStatePropertyAll(Colors.greenAccent):MaterialStatePropertyAll(Colors.blueAccent),
                                  shape: MaterialStateProperty.all(RoundedRectangleBorder(side: BorderSide(color: Colors.white),borderRadius: BorderRadius.circular(0)))
                              ),
                              // color:Colors.blue,
                              child: Text(categorySearchResults[index],
                                  style:const TextStyle(
                                      fontFamily: 'Montserrat',
                                      fontSize:24.0,
                                      fontWeight: FontWeight.bold,
                                      color:Colors.white
                                  )),
                              onHover: (bool hovered){
                                highlightedCategoryListItemIndex = index;
                                setState(() {
                                });
                              },
                              onPressed: (){
                                setState(() {
                                  highlightedCategoryListItemIndex = index;
                                });
                              },
                            ),
                          ),
                        ),
                      );
                    }),
              ),
            ),
          ]),
      )
    )
    );
    }
    }