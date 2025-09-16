import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';
import '../../main.dart';
import 'add-product-with-barcode.dart';


class AddProductSelectProductBrand extends StatefulWidget {
  const AddProductSelectProductBrand({super.key});

  @override
  _AddProductSelectProductBrandState createState() => _AddProductSelectProductBrandState();
}

class _AddProductSelectProductBrandState extends State<AddProductSelectProductBrand> {


FocusNode brandListFocusNode = new FocusNode();
int highlightedBrandListItemIndex = 0;

final ItemScrollController brandSearchResultsItemScrollController = ItemScrollController();
final ScrollOffsetController brandSearchResultsScrollOffsetController = ScrollOffsetController();
final ItemPositionsListener brandSearchResultsItemPositionsListener = ItemPositionsListener.create();

FocusNode brandSearchFormFieldFocusNode = FocusNode();
FocusNode brandSearchTextInputFocusNode = FocusNode();
TextEditingController brandSearchTextInputTextEditingController = TextEditingController();



 bool retrievingBrands = false;

 void getProductBrands() async{
   retrievingBrands = true;
   brandSearchResults = <String>[];
   productBrands = <String>[];

   FirebaseDatabase
   .instance
   .ref()
   .child('brands')
   .once()
   .then((productBrandsDatabaseEvent){
     if(productBrandsDatabaseEvent.snapshot.value != null)
     {
       if (kDebugMode) {
         print('Product Categories Child Node Available');
         print(productBrandsDatabaseEvent.snapshot.value);
       }
       Map<dynamic, dynamic> brandListSnapshotMap = productBrandsDatabaseEvent.snapshot.value as Map;
       brandListSnapshotMap.forEach((dynamic key, dynamic value){
         if(kDebugMode) {
           print(key.toString());
           print(value['name']);
         }
         productBrands.add(value['name'].toString());
       });

       productBrands.sort((a,b){
         return (
           a.compareTo(b)
         );
       });

       setState(() {
         retrievingBrands = false;
         brandSearchResults = productBrands;
       });
     }
     else
     {
       if (kDebugMode) {
         print('Product Brands Child Not Available');
       }
       setState(() {
         retrievingBrands = false;
       });
     }

   });
 }

Future scrollToItem(int index) async {
  brandSearchResultsItemScrollController.scrollTo(index: index, duration: Duration(seconds: 1));
}

Future<void> _onEventKey(RawKeyEvent event) async {
  return;
}

  @override
  void initState() {
    super.initState();
    brandSearchResults = <String>[];
    brandSearchResults = productBrands;
    getProductBrands();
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
        if(brandListFocusNode.hasFocus)
        {
          print('FocusScope:_scrollablePositionedListFocusNode.hasFocus:' + brandListFocusNode.hasFocus.toString());
          if (brandSearchResults.length > 0)
          {
            highlightedBrandListItemIndex = highlightedBrandListItemIndex + 1;
            if (highlightedBrandListItemIndex == brandSearchResults.length) {
              highlightedBrandListItemIndex = 0;
            }
            setState(() {
              scrollToItem(highlightedBrandListItemIndex);
            });
          }
        }
        else
        {
          if (categorySearchResults.length > 0)
          {
            FocusScope.of(context).requestFocus(brandListFocusNode);

            setState(() {
              highlightedBrandListItemIndex = 0;
              scrollToItem(highlightedBrandListItemIndex);
            });
          }
        }
        print('FocusScope -> Focus ->arrowDown:Handled');
        return KeyEventResult.handled;
      }
      if (event.isKeyPressed(LogicalKeyboardKey.arrowUp)) {
        print('FocusScope:Arrow Key Up Pressed.');
        if(brandListFocusNode.hasFocus)
        {
          print('FocusScope:_scrollablePositionedListFocusNode.hasFocus:' + brandListFocusNode.hasFocus.toString());
          if (brandSearchResults.length > 0)
          {
            highlightedBrandListItemIndex = highlightedBrandListItemIndex - 1;
            if (highlightedBrandListItemIndex < 0) {
              highlightedBrandListItemIndex = brandSearchResults.length - 1;
            }
            setState(() {
              scrollToItem(highlightedBrandListItemIndex);
            });
          }
        }
        else
        {
          if (brandSearchResults.length > 0)
          {
            FocusScope.of(context).requestFocus(brandListFocusNode);

            highlightedBrandListItemIndex = highlightedBrandListItemIndex - 1;
            if(highlightedBrandListItemIndex < 0)
            {
              highlightedBrandListItemIndex = brandSearchResults.length - 1;
            }
            setState(() {
              scrollToItem(highlightedBrandListItemIndex);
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
        print('InventoryManagerTextBasedProdu > FocusScope -> Focus -> Escape -> brandListFocusNode.hasFocus:' + brandListFocusNode.hasFocus.toString());
        print('InventoryManagerTextBasedProdu > FocusScope -> Focus -> Escape -> brandSearchTextInputFocusNode.hasFocus:' + brandSearchTextInputFocusNode.hasFocus.toString());
        if(brandListFocusNode.hasFocus) {
          print('FocusScope:brandListFocusNode.hasFocus');

          if(highlightedBrandListItemIndex > 0) {
            highlightedBrandListItemIndex = 0;

            setState(() {
              scrollToItem(highlightedBrandListItemIndex);
            });
          }
          else
            {
              FocusScope.of(context).requestFocus(brandSearchTextInputFocusNode);
            }

        }
        else if(brandSearchTextInputFocusNode.hasFocus)
        {
          if(searchTextInput.length > 0 )
          {
            print('InventoryManagerTextBasedProductLookup -> Escape -> searchTextInputFocusNode -> textBasedSearchResultList' + textBasedSearchResultList.length.toString() );
            print('InventoryManagerTextBasedProductLookup -> Escape -> searchTextInputFocusNode -> imProductBasicDetailsList' + imProductBasicDetailsList.length.toString() );
            searchTextInput = '';
            brandSearchTextInputTextEditingController.text = '';

            brandSearchResults = productCategories;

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
        if(brandListFocusNode.hasFocus)
        {
          print('FocusScope:_scrollablePositionedListFocusNode.hasFocus:' + brandSearchTextInputFocusNode.hasFocus.toString());
          print('Highlighted Item Index:' + highlightedBrandListItemIndex.toString());
          print('Selected brand:' + brandSearchResults[highlightedBrandListItemIndex]);
          // Navigator.of(context).pop(brandSearchResults[highlightedbrandListItemIndex]);

          focusProductBarCodeButton = false;
          focusAddProductButton = true;
          focusProductBrandButton = false;
          focusProductBrandButton = false;
          focusProductNameButton = false;
          focusProductPriceButton = false;
          newProductBrand = brandSearchResults[highlightedBrandListItemIndex];
          Navigator.of(context).pop(null);
          Navigator.of(context).push<dynamic>(
              MaterialPageRoute(builder: (BuildContext context){
                return AddNewProduct();
              })
          );
        }
        return KeyEventResult.handled;
      }
      return KeyEventResult.ignored;
    },
    child:
    WillPopScope(
    onWillPop: () async {
    Navigator.of(context).pop(null);
    return true;
    },
    child:
    Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        leading: IconButton(
          icon: Icon(Icons.keyboard_backspace),
          tooltip: 'Go Back',
          onPressed: () {
            focusProductBarCodeButton = false;
            focusProductNameButton =  false;
            focusProductPriceButton = false;
            focusProductCategoryButton =  true;
            focusProductBrandButton =  false;
            focusAddProductButton =  false;

            Navigator.of(context).pop(null);
            Navigator.of(context).push<dynamic>(
                MaterialPageRoute(builder: (BuildContext context){
                  return AddNewProduct();
                })
            );
          },
        ),
      ),
            body:Column(children: [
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
                  focusNode: brandSearchFormFieldFocusNode,
                  child: TextFormField(
                    focusNode: brandSearchTextInputFocusNode,
                    controller: brandSearchTextInputTextEditingController,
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
                      highlightedBrandListItemIndex = 0;
                      if (value != null) {
                        if (value
                            .toString()
                            .length > 3) {
                          // print(value);

                          searchTextInput = value.toString();
                          brandSearchResults = [];

                          print('searchTextInput:' + searchTextInput);
                          productBrands.forEach((l_productbrand) {
                            if(l_productbrand.toUpperCase().contains(searchTextInput.toUpperCase())){
                              brandSearchResults.add(l_productbrand);
                            }
                          });

                          setState(() {

                          });
                        }
                      }

                    },
                    onFieldSubmitted: (value) {
                      FocusScope.of(context).requestFocus(brandSearchTextInputFocusNode);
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
                focusNode: brandListFocusNode,
                onKey: _onEventKey,
                child: ScrollablePositionedList.builder(
                    itemScrollController: brandSearchResultsItemScrollController,
                    itemPositionsListener: brandSearchResultsItemPositionsListener,
                    scrollOffsetController: brandSearchResultsScrollOffsetController,
                    reverse: false,
                    initialScrollIndex: 0,
                    scrollDirection: Axis.vertical,
                    itemCount: brandSearchResults.length,
                    itemBuilder: (BuildContext context, int index) {
                      return InkWell(
                        onDoubleTap: (){
                          print('Selected brand:' + brandSearchResults[index]);
                          // Navigator.of(context).pop(brandSearchResults[highlightedbrandListItemIndex]);

                          focusProductBarCodeButton = false;
                          focusAddProductButton = true;
                          focusProductCategoryButton = false;
                          focusProductBrandButton = false;
                          focusProductNameButton = false;
                          focusProductPriceButton = false;
                          newProductBrand = brandSearchResults[index];
                          Navigator.of(context).pop(null);
                          Navigator.of(context).push<dynamic>(
                              MaterialPageRoute(builder: (BuildContext context){
                                return AddNewProduct();
                              })
                          );
                        },
                        child: Container(
                          margin: const EdgeInsets.all(2.0),
                          decoration: BoxDecoration(
                              color:(highlightedBrandListItemIndex == index) ? Colors.blue:Colors.white,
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
                                            child:Text(brandSearchResults[index])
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
    ))
    )
    );
    }
    }