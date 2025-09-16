import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:ansimart/show-product-details.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';
import '../../main.dart';
import 'package:intl/intl.dart';

import 'inventory-manager-text-based-product-lookup.dart';



class UpdateProductCategory extends StatefulWidget {
  const UpdateProductCategory({super.key});

  @override
  _UpdateProductCategoryState createState() => _UpdateProductCategoryState();
}

class _UpdateProductCategoryState extends State<UpdateProductCategory> {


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

       productCategories.add('COOL DRINKS');
       productCategories.add('INCENSE');

       setState(() {
         retrievingCategories = false;
         categorySearchResults = productCategories;
       });
     }
     else
     {
       if (kDebugMode) {
         print('updateProductCategory-> Product Categories Child Not Available');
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
    WidgetsFlutterBinding.ensureInitialized();
    categorySearchResults = <String>[];
    categorySearchResults = productCategories;
    getProductCategories();
    WidgetsBinding.instance?.addPostFrameCallback((_) {
      // print("Build Completed");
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
        if (categoryListFocusNode.hasFocus) {
          print('FocusScope:_scrollablePositionedListFocusNode.hasFocus:' +
              categorySearchTextInputFocusNode.hasFocus.toString());
          print('Highlighted Item Index:' +
              highlightedCategoryListItemIndex.toString());
          print('Selected Category:' +
              categorySearchResults[highlightedCategoryListItemIndex]);
          FirebaseDatabase.instance
              .ref()
              .child('stores')
              .child('KIRANAWALA_STORE_11')
              .child('products')
              .child(imSKUToUpdate.toString())
              .update(<String, dynamic>{
            'barcode': imBarCodeSearchResultsMap[imSKUToUpdate]!
                .productBarCode.toString(),
            'productcode': imSKUToUpdate,
            'title': imBarCodeSearchResultsMap[imSKUToUpdate]!
                .productName.toUpperCase(),
            'price': imBarCodeSearchResultsMap[imSKUToUpdate]!
                .productPrice,
            'category': categorySearchResults[highlightedCategoryListItemIndex]
                .toUpperCase(),
            'brand': imBarCodeSearchResultsMap[imSKUToUpdate]!
                .productBrand.toUpperCase(),
            'imageurl': imBarCodeSearchResultsMap[imSKUToUpdate]!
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
            print('Product Added Successfully.');
            imProductBasicDetails l_imProductBasicDetails = new imProductBasicDetails(
              imBarCodeSearchResultsMap[imSKUToUpdate]!
                  .productName.toUpperCase(),
              imBarCodeSearchResultsMap[imSKUToUpdate]!
                  .productPrice,
              imSKUToUpdate,
              imBarCodeSearchResultsMap[imSKUToUpdate]!
                  .productBarCode,
              imBarCodeSearchResultsMap[imSKUToUpdate]!
                  .productImageURL,
              categorySearchResults[highlightedCategoryListItemIndex]
                  .toUpperCase(),
              imBarCodeSearchResultsMap[imSKUToUpdate]!
                  .productBrand,
              'ACTIVE',
              'ACTIVE',
              imBarCodeSearchResultsMap[imSKUToUpdate]!
                  .productParentStore,
              imBarCodeSearchResultsMap[imSKUToUpdate]!
                  .productCreationTimeStamp,
              'N/A',
              'N/A',
              'N/A',
              'N/A',
              imBarCodeSearchResultsMap[imSKUToUpdate]!
                  .productRecentAccessTimeStamp,
            );

            imProductSearchResult = l_imProductBasicDetails;

            print(l_imProductBasicDetails);
            print(imProductSearchResult);

            imProductCodeToProductBasicDetailsMap.remove(imSKUToUpdate);
            imProductCodeToProductBasicDetailsMap[imSKUToUpdate] =
                l_imProductBasicDetails;

            imProductBasicDetailsList.clear();
            imProductCodeToProductBasicDetailsMap.forEach((key, value) {
              imProductBasicDetailsList.add(value);
            });

            textBasedSearchResultMap[imSKUToUpdate]?.productCategory =
                categorySearchResults[highlightedCategoryListItemIndex]
                    .toUpperCase();
            textBasedSearchResultList.clear();
            textBasedSearchResultMap.forEach((key, value) {
              textBasedSearchResultList.add(value);
            });
            if (textBasedSearchResultList.length > 0) {
              Navigator.of(context).pop();
              Navigator.of(context).push<dynamic>(
                  MaterialPageRoute<dynamic>(
                      builder: (BuildContext context) {
                        return InventoryManagerTextBasedProductLookup();
                      }
                  )
              );
            }
            else {
              imProductFound = true;
              Navigator.of(context).pop(null);
              Navigator.of(context).push<dynamic>(
                  MaterialPageRoute<dynamic>(
                      builder: (BuildContext context) {
                        return ShowProductDetails();
                      }
                  )
              );
            }
          });
          return KeyEventResult.handled;
        }
      }
      return KeyEventResult.ignored;
    },
    child:
        Scaffold(appBar:
        AppBar(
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
                      FocusScope.of(context).requestFocus(categorySearchTextInputFocusNode);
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
                        onTap: (){
                          print('Highlighted Item Index:' +
                              highlightedCategoryListItemIndex.toString());
                          print('Selected Category:' +
                              categorySearchResults[highlightedCategoryListItemIndex]);
                          FirebaseDatabase.instance
                              .ref()
                              .child('stores')
                              .child('KIRANAWALA_STORE_11')
                              .child('products')
                              .child(imSKUToUpdate.toString())
                              .update(<String, dynamic>{
                            'barcode': imBarCodeSearchResultsMap[imSKUToUpdate]!
                                .productBarCode.toString(),
                            'productcode': imSKUToUpdate,
                            'title': imBarCodeSearchResultsMap[imSKUToUpdate]!
                                .productName.toUpperCase(),
                            'price': imBarCodeSearchResultsMap[imSKUToUpdate]!
                                .productPrice,
                            'category': categorySearchResults[highlightedCategoryListItemIndex]
                                .toUpperCase(),
                            'brand': imBarCodeSearchResultsMap[imSKUToUpdate]!
                                .productBrand.toUpperCase(),
                            'imageurl': imBarCodeSearchResultsMap[imSKUToUpdate]!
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
                            print('Product Added Successfully.');
                            imProductBasicDetails l_imProductBasicDetails = new imProductBasicDetails(
                              imBarCodeSearchResultsMap[imSKUToUpdate]!
                                  .productName.toUpperCase(),
                              imBarCodeSearchResultsMap[imSKUToUpdate]!
                                  .productPrice,
                              imSKUToUpdate,
                              imBarCodeSearchResultsMap[imSKUToUpdate]!
                                  .productBarCode,
                              imBarCodeSearchResultsMap[imSKUToUpdate]!
                                  .productImageURL,
                              categorySearchResults[highlightedCategoryListItemIndex]
                                  .toUpperCase(),
                              imBarCodeSearchResultsMap[imSKUToUpdate]!
                                  .productBrand,
                              'ACTIVE',
                              'ACTIVE',
                              imBarCodeSearchResultsMap[imSKUToUpdate]!
                                  .productParentStore,
                              imBarCodeSearchResultsMap[imSKUToUpdate]!
                                  .productCreationTimeStamp,
                              'N/A',
                              'N/A',
                              'N/A',
                              'N/A',
                              imBarCodeSearchResultsMap[imSKUToUpdate]!.productRecentAccessTimeStamp
                            );

                            imProductSearchResult = l_imProductBasicDetails;

                            print(l_imProductBasicDetails);
                            print(imProductSearchResult);

                            imProductCodeToProductBasicDetailsMap.remove(imSKUToUpdate);
                            imProductCodeToProductBasicDetailsMap[imSKUToUpdate] =
                                l_imProductBasicDetails;

                            imProductBasicDetailsList.clear();
                            imProductCodeToProductBasicDetailsMap.forEach((key, value) {
                              imProductBasicDetailsList.add(value);
                            });

                            textBasedSearchResultMap[imSKUToUpdate]?.productImageURL =
                                newProductImageURL;
                            textBasedSearchResultList.clear();
                            textBasedSearchResultMap.forEach((key, value) {
                              textBasedSearchResultList.add(value);
                            });
                            if (textBasedSearchResultList.length > 0) {
                              Navigator.of(context).pop();
                              Navigator.of(context).push<dynamic>(
                                  MaterialPageRoute<dynamic>(
                                      builder: (BuildContext context) {
                                        return InventoryManagerTextBasedProductLookup();
                                      }
                                  )
                              );
                            }
                            else {
                              imProductFound = true;
                              Navigator.of(context).pop(null);
                              Navigator.of(context).push<dynamic>(
                                  MaterialPageRoute<dynamic>(
                                      builder: (BuildContext context) {
                                        return ShowProductDetails();
                                      }
                                  )
                              );
                            }
                          });
                        },
                        child: Container(
                          margin: const EdgeInsets.all(2.0),
                          decoration: BoxDecoration(
                              color:
                              (highlightedCategoryListItemIndex == index && categoryListFocusNode.hasFocus) ? Colors.lightGreen:
                              ((highlightedCategoryListItemIndex == index && categorySearchTextInputFocusNode.hasFocus) ? Colors.blue:Colors.white),
                              borderRadius:
                              const BorderRadius.all(Radius.circular(5.0)),
                              border: Border.all(color: Colors.blueGrey)),
                          child: Column(
                            children: [
                              SizedBox(
                                height: appBar.preferredSize.height,
                                child: Row(
                                    children: <Widget>[
                                      Expanded(
                                        child: Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: Container(
                                            //margin: new EdgeInsets.only(left: 46.0),
                                            decoration: BoxDecoration(
                                              shape: BoxShape.rectangle,
                                              borderRadius:
                                              BorderRadius.circular(8.0),
                                            ),
                                            child:Text(categorySearchResults[index])
                                          ),
                                        ),
                                      ),
                                    ]
                                ),
                              ),
                            ],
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