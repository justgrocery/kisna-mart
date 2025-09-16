import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:ansimart/product-update-options.dart';
import 'package:ansimart/show-product-details.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';
import 'im-show-barcode-duplicates.dart';
import 'inventory-manager-show-product-stock-position.dart';
import 'main.dart';
import 'package:firebase_database/firebase_database.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';

class InventoryManagerTextBasedProductLookup extends StatefulWidget {
  final String title = "KIRANAWALA";

  const InventoryManagerTextBasedProductLookup({super.key});

  @override
  _InventoryManagerTextBasedProductLookupState createState() => _InventoryManagerTextBasedProductLookupState();
}

class _InventoryManagerTextBasedProductLookupState extends State<InventoryManagerTextBasedProductLookup> {
  _InventoryManagerTextBasedProductLookupState() : super();

  final GlobalKey<ScaffoldState> _key = GlobalKey();

  late AppBar appBar;

  final ItemScrollController textSearchResultScrollController = ItemScrollController();
  final ScrollOffsetController textSearchResultScrollOffsetController = ScrollOffsetController();
  final ItemPositionsListener textSearchResultPositionsListener = ItemPositionsListener.create();

  FocusNode textBasedSearchFormFieldFocusNode = FocusNode();
  FocusNode textBasedSearchResultListFocusNode = FocusNode();
  FocusNode searchTextInputFocusNode = FocusNode();
  TextEditingController searchTextInputTextEditingController = TextEditingController();


  @override
  void initState() {
    WidgetsFlutterBinding.ensureInitialized();
    super.initState();

    print('InventoryManagerTextBasedProductLookup -> initState -> imProductBasicDetailsList :' + imProductBasicDetailsList.length.toString());

    searchTextInputTextEditingController.text = searchTextInput;

   // playSound();
    WidgetsBinding.instance?.addPostFrameCallback((_) {
      // print("Build Completed");
      // if(textBasedSearchResultList.length > 0) {
      //   FocusScope.of(context).requestFocus(textBasedSearchResultListFocusNode);
      //   scrollToItem(highlightedTextBasedSearchResultItemIndex);
      // }
      // else
      //   {
          FocusScope.of(context).requestFocus(searchTextInputFocusNode);
        // }
        });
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
    // print(event);
    // print('scrollablePositionedList:' + event.logicalKey.keyLabel);
    // print('scrollablePositionedList:' + _scrollablePositionedListFocusNode.hasFocus.toString());
    // print('scrollablePositionedList: ScrollablePositionedList has Focus');
    //
    // if (event.runtimeType.toString() == 'RawKeyDownEvent') {
    //   if (event.isKeyPressed(LogicalKeyboardKey.arrowDown)) {
    //     print('Arrow Left Key Pressed:');
    //     return;
    //   }
    // }
    return;
  }

  @override
  Widget build(BuildContext context) {
    appBar = AppBar(
      automaticallyImplyLeading: false,
      centerTitle: true,
      leading: IconButton(
        icon:Icon(Icons.keyboard_backspace_outlined),
        onPressed: (){
          textBasedSearchResultList = [];
          textBasedSearchResultMap = {};
          searchTextInput = '';
          imProductFound = false;
          Navigator.of(context).pop(null);
          Navigator.of(context).push<dynamic>(
              MaterialPageRoute(builder:(BuildContext context){
                return ShowProductDetails();
              })
          );

        },
      ),
      title: Container(
        margin: const EdgeInsets.all(2.0),
        // decoration: BoxDecoration(
        //     color: Colors.white,
        //     borderRadius: const BorderRadius.all(Radius.circular(10.0)),
        //     border: Border.all(color: Colors.red)),
        child: Text(
          'KIRANAWALA',
          style: const TextStyle(
            fontFamily: 'Montserrat',
            color: Colors.black,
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
              if (textBasedSearchResultList.length > 0)
              {
                highlightedTextBasedSearchResultItemIndex = highlightedTextBasedSearchResultItemIndex + 1;
                if (highlightedTextBasedSearchResultItemIndex == textBasedSearchResultList.length) {
                  highlightedTextBasedSearchResultItemIndex = 0;
                }
                setState(() {
                  scrollToItem(highlightedTextBasedSearchResultItemIndex);
                });
              }
            }
            else
            {
              if (textBasedSearchResultList.length > 0)
              {
                FocusScope.of(context).requestFocus(textBasedSearchResultListFocusNode);

                setState(() {
                  highlightedTextBasedSearchResultItemIndex = 0;
                  scrollToItem(highlightedTextBasedSearchResultItemIndex);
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
              if (textBasedSearchResultList.length > 0)
              {
                highlightedTextBasedSearchResultItemIndex = highlightedTextBasedSearchResultItemIndex - 1;
                if (highlightedTextBasedSearchResultItemIndex < 0) {
                  highlightedTextBasedSearchResultItemIndex = textBasedSearchResultList.length - 1;
                }
                setState(() {
                  scrollToItem(highlightedTextBasedSearchResultItemIndex);
                });
              }
            }
            else
            {
              if (textBasedSearchResultList.length > 0)
              {
                FocusScope.of(context).requestFocus(textBasedSearchResultListFocusNode);

                highlightedTextBasedSearchResultItemIndex = highlightedTextBasedSearchResultItemIndex - 1;
                if(highlightedTextBasedSearchResultItemIndex < 0)
                  {
                    highlightedTextBasedSearchResultItemIndex = textBasedSearchResultList.length - 1;
                  }
                setState(() {
                  scrollToItem(highlightedTextBasedSearchResultItemIndex);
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
            print('InventoryManagerTextBasedProdu > FocusScope -> Focus -> Escape -> textBasedSearchResultListFocusNode.hasFocus:' + textBasedSearchResultListFocusNode.hasFocus.toString());
            print('InventoryManagerTextBasedProdu > FocusScope -> Focus -> Escape -> searchTextInputFocusNode.hasFocus:' + searchTextInputFocusNode.hasFocus.toString());
            if(textBasedSearchResultListFocusNode.hasFocus) {
              print('FocusScope:textBasedSearchResultListFocusNode.hasFocus');
              // searchTextInput = '';
              // searchTextInputTextEditingController.text = '';

              FocusScope.of(context).requestFocus(searchTextInputFocusNode);

              if(textBasedSearchResultList.length > 0) {
                highlightedTextBasedSearchResultItemIndex = 0;

                setState(() {
                  scrollToItem(highlightedTextBasedSearchResultItemIndex);
                });
              }

            }
            else if(searchTextInputFocusNode.hasFocus)
              {
                if(searchTextInput.length > 0 )
                  {
                    print('InventoryManagerTextBasedProductLookup -> Escape -> searchTextInputFocusNode -> textBasedSearchResultList' + textBasedSearchResultList.length.toString() );
                    print('InventoryManagerTextBasedProductLookup -> Escape -> searchTextInputFocusNode -> imProductBasicDetailsList' + imProductBasicDetailsList.length.toString() );
                      searchTextInput = '';
                      searchTextInputTextEditingController.text = '';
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

                    FocusScope.of(context).requestFocus(searchTextInputFocusNode);
                      setState(() {

                      });
                  }
                else
                  {
                    print('InventoryManagerTextBasedProductLookup -> Escape -> searchTextInputFocusNode -> textBasedSearchResultList' + textBasedSearchResultList.length.toString() );
                    print('InventoryManagerTextBasedProductLookup -> Escape -> searchTextInputFocusNode -> imProductBasicDetailsList' + imProductBasicDetailsList.length.toString() );


                    textBasedSearchResultList = [];
                    textBasedSearchResultMap = {};
                    searchTextInput = '';
                    imProductFound = false;
                    Navigator.of(context).pop(null);
                    Navigator.of(context).push<dynamic>(
                        MaterialPageRoute(builder:(BuildContext context){
                          return ShowProductDetails();
                        })
                    );
                  }

              }
            return KeyEventResult.handled;
          }
          if (event.isKeyPressed(LogicalKeyboardKey.enter) || event.isKeyPressed(LogicalKeyboardKey.numpadEnter)) {
            print('FocusScope -> Focus ->Enter:Handled');
            if(textBasedSearchResultListFocusNode.hasFocus)
            {
              print('FocusScope:_scrollablePositionedListFocusNode.hasFocus:' + textBasedSearchResultListFocusNode.hasFocus.toString());
              print('Highlighted Item Index:' + highlightedTextBasedSearchResultItemIndex.toString());
              // print(textBasedSearchResultList[highlightedTextBasedSearchResultItemIndex]['title']);
              // print(textBasedSearchResultList[highlightedTextBasedSearchResultItemIndex]['barcode']);
              // print(textBasedSearchResultList[highlightedTextBasedSearchResultItemIndex]['productcode']);
              // print(textBasedSearchResultList[highlightedTextBasedSearchResultItemIndex]['price']);
              // print(textBasedSearchResultList[highlightedTextBasedSearchResultItemIndex]['category']);
              // print(textBasedSearchResultList[highlightedTextBasedSearchResultItemIndex]['brand']);
              // print(textBasedSearchResultList[highlightedTextBasedSearchResultItemIndex]['imageurl']);
              stockPositionProductDetails productBasicDetails = textBasedSearchResultList[highlightedTextBasedSearchResultItemIndex];
              // imProductBasicDetails(
              //     textBasedSearchResultList[highlightedTextBasedSearchResultItemIndex]['title'],
              //     textBasedSearchResultList[highlightedTextBasedSearchResultItemIndex]['price'],
              //     textBasedSearchResultList[highlightedTextBasedSearchResultItemIndex]['productcode'],
              //     textBasedSearchResultList[highlightedTextBasedSearchResultItemIndex]['barcode'],
              //     textBasedSearchResultList[highlightedTextBasedSearchResultItemIndex]['imageurl'],
              //     textBasedSearchResultList[highlightedTextBasedSearchResultItemIndex]['category'],
              //     textBasedSearchResultList[highlightedTextBasedSearchResultItemIndex]['brand'],
              //     'ACTIVE',
              //     'KIRANAWALA_STORE_11',
              //     'NA'
              //     );
              // print(productBasicDetails);

              // Navigator.of(context).pop();

              imProductFound = true;
              imSKUToUpdate =
                  productBasicDetails
                      .productSKU;
              stockPositionProductSearchResult =
                  productBasicDetails;

              imBarCodeSearchResultsMap.clear();
              imBarCodeSearchResultsMap[imSKUToUpdate] = imProductSearchResult;

              imBarCodeSearchResults.clear();
              imBarCodeSearchResultsMap.forEach((key, value) {
                imBarCodeSearchResults.add(value);
              });

              print('Length of List:' + imBarCodeSearchResults.length.toString());

              Navigator.of(context).pop(null);

              Navigator.of(context).push<dynamic>(
                  MaterialPageRoute<dynamic>(
                      builder: (BuildContext context) {
                        return ShowProductDetails();
                      }
                  )
              );
            }
            else
              {
                FocusScope.of(context).requestFocus(searchTextInputFocusNode);
              }
            return KeyEventResult.handled;
          }
          return KeyEventResult.ignored;
        },
        child: Scaffold(
          appBar:appBar,
          body: SingleChildScrollView(
            child: Column(children: [
              SizedBox(
                height: appBar.preferredSize.height * 2,
                width: MediaQuery.of(context).size.width,
                child: Column(children: [
                  SizedBox(
                      width: MediaQuery.of(context).size.width,
                      height: appBar.preferredSize.height,
                      child:
                      RawKeyboardListener(
                        onKey:(key){},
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
                              highlightedTextBasedSearchResultItemIndex = 0;
                              if (value != null) {
                                if (value
                                    .toString()
                                    .length > 3) {
                                  // print(value);

                                  searchTextInput = value.toString();
                                  print('searchTextInput:' + searchTextInput);

                                  List<dynamic> tempSearchResultList = [];

                                  stockPositionProductDetailsList.forEach((imProduct) {
                                    if (imProduct.productName != null &&
                                        imProduct.productName.toString()
                                            .toLowerCase()
                                            .contains(
                                            searchTextInput.toLowerCase())) {
                                      tempSearchResultList.add(imProduct);
                                    }
                                  });


                                  textBasedSearchResultList.clear();
                                  textBasedSearchResultMap.clear();

                                  tempSearchResultList.reversed.forEach((
                                      element) {
                                    textBasedSearchResultList.add(element);
                                    textBasedSearchResultMap[element.productSKU] =
                                        element;
                                  });

                                  print('textBasedSearchResultList size:' +
                                      textBasedSearchResultList.length
                                          .toString());
                                  print('imProductBasicDetailsList size:' +
                                      imProductBasicDetailsList.length
                                          .toString());
                                  print('imProductBasicDetailsMap size:' +
                                      imProductCodeToProductBasicDetailsMap.length
                                          .toString());

                                  setState(() {

                                  });
                                }
                                else {
                                  print(
                                      'Entered Text / Info is insufficient for search. Please enter more info.');

                                  textBasedSearchResultList.clear();
                                  stockPositionProductDetailsList.clear();
                                  stockPositionSKUToProductDetailsMap.forEach((key, value) {
                                    stockPositionProductDetailsList.add(value);
                                    textBasedSearchResultList.add(value);
                                  });
                                  setState(() {

                                  });
                                }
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
                    height: appBar.preferredSize.height / 2,
                    child: FittedBox(
                      fit: BoxFit.contain,
                      child: Text('Products Matched:' + textBasedSearchResultList.length.toString(),
                        style: const TextStyle(
                          fontFamily: 'Montserrat',
                          color: Colors.red,
                          fontWeight: FontWeight.bold,
                          fontSize: 12.0,
                          backgroundColor: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ]),
              ),
              SizedBox(
                height: appBar.preferredSize.height * 11,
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
                      itemCount: textBasedSearchResultList.length,
                      itemBuilder: (BuildContext context, int index) {
                        return InkWell(
                            focusColor: Colors.blue,
                            hoverColor: Colors.blue,
                            onTap: (){
                              print('clicked item $index');
                              highlightedTextBasedSearchResultItemIndex = index;
                              print('FocusScope:_scrollablePositionedListFocusNode.hasFocus:' + textBasedSearchResultListFocusNode.hasFocus.toString());
                              print('Highlighted Item Index:' + highlightedTextBasedSearchResultItemIndex.toString());
                              // print(textBasedSearchResultList[highlightedTextBasedSearchResultItemIndex]['title']);
                              // print(textBasedSearchResultList[highlightedTextBasedSearchResultItemIndex]['barcode']);
                              // print(textBasedSearchResultList[highlightedTextBasedSearchResultItemIndex]['productcode']);
                              // print(textBasedSearchResultList[highlightedTextBasedSearchResultItemIndex]['price']);
                              // print(textBasedSearchResultList[highlightedTextBasedSearchResultItemIndex]['category']);
                              // print(textBasedSearchResultList[highlightedTextBasedSearchResultItemIndex]['brand']);
                              // print(textBasedSearchResultList[highlightedTextBasedSearchResultItemIndex]['imageurl']);
                              stockPositionProductDetails productBasicDetails = textBasedSearchResultList[highlightedTextBasedSearchResultItemIndex];
                              // imProductBasicDetails(
                              //     textBasedSearchResultList[highlightedTextBasedSearchResultItemIndex]['title'],
                              //     textBasedSearchResultList[highlightedTextBasedSearchResultItemIndex]['price'],
                              //     textBasedSearchResultList[highlightedTextBasedSearchResultItemIndex]['productcode'],
                              //     textBasedSearchResultList[highlightedTextBasedSearchResultItemIndex]['barcode'],
                              //     textBasedSearchResultList[highlightedTextBasedSearchResultItemIndex]['imageurl'],
                              //     textBasedSearchResultList[highlightedTextBasedSearchResultItemIndex]['category'],
                              //     textBasedSearchResultList[highlightedTextBasedSearchResultItemIndex]['brand'],
                              //     'ACTIVE',
                              //     'KIRANAWALA_STORE_11',
                              //     'NA'
                              // );
                              // // print(productBasicDetails);
                              // // Navigator.of(context).pop();

                              imProductFound = true;
                              imSKUToUpdate =
                                  productBasicDetails
                                      .productSKU;
                              stockPositionProductSearchResult =
                                  productBasicDetails;
                              // Navigator.of(context).pop();
                              Navigator.of(context).push<dynamic>(
                                  MaterialPageRoute<dynamic>(
                                      builder: (BuildContext context) {
                                        // return ProductUpdateOptions();
                                        return const ShowProductDetails();
                                      }
                                  )
                              );
                            },
                            onDoubleTap: (){
                              print('clicked item $index');
                              highlightedTextBasedSearchResultItemIndex = index;
                              print('FocusScope:_scrollablePositionedListFocusNode.hasFocus:' + textBasedSearchResultListFocusNode.hasFocus.toString());
                              print('Highlighted Item Index:' + highlightedTextBasedSearchResultItemIndex.toString());
                              // print(textBasedSearchResultList[highlightedTextBasedSearchResultItemIndex]['title']);
                              // print(textBasedSearchResultList[highlightedTextBasedSearchResultItemIndex]['barcode']);
                              // print(textBasedSearchResultList[highlightedTextBasedSearchResultItemIndex]['productcode']);
                              // print(textBasedSearchResultList[highlightedTextBasedSearchResultItemIndex]['price']);
                              // print(textBasedSearchResultList[highlightedTextBasedSearchResultItemIndex]['category']);
                              // print(textBasedSearchResultList[highlightedTextBasedSearchResultItemIndex]['brand']);
                              // print(textBasedSearchResultList[highlightedTextBasedSearchResultItemIndex]['imageurl']);
                              stockPositionProductDetails productBasicDetails = textBasedSearchResultList[highlightedTextBasedSearchResultItemIndex];
                              // imProductBasicDetails(
                              //     textBasedSearchResultList[highlightedTextBasedSearchResultItemIndex]['title'],
                              //     textBasedSearchResultList[highlightedTextBasedSearchResultItemIndex]['price'],
                              //     textBasedSearchResultList[highlightedTextBasedSearchResultItemIndex]['productcode'],
                              //     textBasedSearchResultList[highlightedTextBasedSearchResultItemIndex]['barcode'],
                              //     textBasedSearchResultList[highlightedTextBasedSearchResultItemIndex]['imageurl'],
                              //     textBasedSearchResultList[highlightedTextBasedSearchResultItemIndex]['category'],
                              //     textBasedSearchResultList[highlightedTextBasedSearchResultItemIndex]['brand'],
                              //     'ACTIVE',
                              //     'KIRANAWALA_STORE_11',
                              //     'NA'
                              // );
                              // // print(productBasicDetails);
                              // // Navigator.of(context).pop();

                              imProductFound = true;
                              imSKUToUpdate =
                                  productBasicDetails
                                      .productSKU;
                              stockPositionProductSearchResult =
                                  productBasicDetails;
                              // Navigator.of(context).pop();
                              Navigator.of(context).push<dynamic>(
                                  MaterialPageRoute<dynamic>(
                                      builder: (BuildContext context) {
                                        // return ProductUpdateOptions();
                                        return const ShowProductDetails();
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
                                  color:(highlightedTextBasedSearchResultItemIndex == index && textBasedSearchResultListFocusNode.hasFocus) ? Colors.lightGreen:
                                  ((highlightedTextBasedSearchResultItemIndex == index && searchTextInputFocusNode.hasFocus) ? Colors.blue:Colors.white),
                                  borderRadius:
                                  const BorderRadius.all(Radius.circular(5.0)),
                                  border: Border.all(color: Colors.blueGrey)),
                              child: Column(
                                children: [
                                  SizedBox(
                                    height: 200,
                                    child: Row(
                                      children: <Widget>[
                                        Expanded(
                                          flex: 4,
                                          child: Padding(
                                            padding: const EdgeInsets.all(8.0),
                                            child: Container(
                                              //margin: new EdgeInsets.only(left: 46.0),
                                              decoration: BoxDecoration(
                                                shape: BoxShape.rectangle,
                                                borderRadius:
                                                BorderRadius.circular(8.0),
                                                image: DecorationImage(
                                                  image: NetworkImage(textBasedSearchResultList[index].productImageURL),
                                                  fit: BoxFit.contain,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                        Expanded(
                                          flex: 8,
                                          child: Column(children: <Widget>[
                                            Expanded(
                                              flex: 2,
                                              child: Row(
                                                children: [
                                                  Expanded(
                                                    flex:8,
                                                    child:
                                                  Center(
                                                    child: Text(
                                                      textBasedSearchResultList[index].productName.toUpperCase(),
                                                      maxLines: 3,
                                                      style: const TextStyle(
                                                          color: Colors.black,
                                                          fontSize: 12.0,
                                                          fontWeight: FontWeight.bold,
                                                          fontFamily: "Montserrat"),
                                                    ),
                                                  ),
                                                  ),
                                                  Expanded(
                                                    flex:2,
                                                    child:
                                                    Center(
                                                      child: IconButton(
                                                        icon:Icon(Icons.delete_outline),
                                                        onPressed: (){
                                                          print('InventoryManagerTextBasedProductLookup:Product List -> Delete Icon Pressed');
                                                          print('InventoryManagerTextBasedProductLookup:Product List -> Retrieving Stock Position');
                                                          imSKUToUpdate = textBasedSearchResultList[index].productSKU;
                                                          stockPositionProductSearchResult = textBasedSearchResultList[index];
                                                          String _productName = textBasedSearchResultList[index].productName.toString();

                                                          imRecentStockOutwardDate = 'N/A';
                                                          // imProductCreationTimeStamp = textBasedSearchResultList[index].productCreationTimeStamp.toString();
                                                          imProductCreationTimeStamp = 'N/A';

                                                          FirebaseDatabase.instance
                                                              .ref()
                                                              .child('stores')
                                                              .child('KIRANAWALA_STORE_11')
                                                              .child('stockPosition')
                                                              .child(imSKUToUpdate.toString())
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
                                                                            .child('products')
                                                                            .child(imSKUToUpdate.toString())
                                                                            .remove()
                                                                            .then((value) {
                                                                          if (kDebugMode) {
                                                                            print('Product Removed Successfully!!');
                                                                          }
                                                                          // FirebaseFirestore.instance.collection('stores/KIRANAWALA_STORE_11/PRODUCTS').doc(imSKUToUpdate.toString()).delete().then((value)
                                                                          // {
                                                                            if (kDebugMode) {
                                                                              print('Product Removed Successfully');
                                                                            }

                                                                            print('Product Basic Details List Size (Before Deletion):'  + imProductBasicDetailsList.length.toString());
                                                                            if(imProductBasicDetailsList.length > 0) {
                                                                              imProductCodeToProductBasicDetailsMap
                                                                                  .remove(
                                                                                  imSKUToUpdate);
                                                                              imProductBasicDetailsList
                                                                                  .clear();
                                                                              imProductCodeToProductBasicDetailsMap
                                                                                  .forEach((key,
                                                                                  value) {
                                                                                imProductBasicDetailsList
                                                                                    .add(value);
                                                                              });
                                                                              setState(() {

                                                                              });
                                                                            }
                                                                            print('Product Basic Details List Size (After Deletion):'  + imProductBasicDetailsList.length.toString());

                                                                          print('Text Search Result List Size (Before Deletion):'  + textBasedSearchResultList.length.toString());
                                                                          if(textBasedSearchResultList.length > 0) {
                                                                            textBasedSearchResultMap
                                                                                .remove(
                                                                                imSKUToUpdate);
                                                                            textBasedSearchResultList
                                                                                .clear();
                                                                            textBasedSearchResultMap
                                                                                .forEach((key,
                                                                                value) {
                                                                              textBasedSearchResultList
                                                                                  .add(value);
                                                                            });
                                                                            print('Text Search Result List Size (Before Deletion):'  + textBasedSearchResultList.length.toString());

                                                                            setState(() {
                                                                              confirmIMProductDeletion = false;
                                                                            });
                                                                          }

                                                                            setState(() {
                                                                              // deletingProduct = false;
                                                                              // deletionSuccessful = true;
                                                                              // imProductUpdateInProgress = false;
                                                                            });
                                                                          // }).catchError((value) {
                                                                          //   if (kDebugMode) {
                                                                          //     print('Product Could Not Be Removed. Please try again later!!');
                                                                          //   }
                                                                          //   setState(() {
                                                                          //     // deletingProduct = false;
                                                                          //     // deletionSuccessful = false;
                                                                          //     // imProductUpdateInProgress = false;
                                                                          //   });
                                                                          // });
                                                                        }).catchError((value){
                                                                          if (kDebugMode) {
                                                                            print('Product Could not be removed.');
                                                                          }
                                                                        });
                                                                      }
                                                                  });

                                                                });


                                                        },
                                                      ),
                                                    ),
                                                  )
                                                ],
                                              ),
                                            ),
                                            Expanded(
                                              flex: 2,
                                              child: SizedBox(
                                                height: 60,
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
                                                    child: Row(
                                                      children: [
                                                        Expanded(
                                                          flex:2,
                                                        child:
                                                        Center(
                                                          child: FittedBox(
                                                            fit: BoxFit.contain,
                                                            child: Text(
                                                              "\u20B9${textBasedSearchResultList[index].productPrice}/-",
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
                                                        // if(textBasedSearchResultList[index].productRecentStockOutwardDate != null)
                                                        //   Expanded(
                                                        //     flex:2,
                                                        //   child:
                                                        // Center(
                                                        //   child: FittedBox(
                                                        //     fit: BoxFit.contain,
                                                        //     child: Text(
                                                        //       textBasedSearchResultList[index].productRecentStockOutwardDate,
                                                        //       style: const TextStyle(
                                                        //         fontFamily:
                                                        //         'Montserrat',
                                                        //         color: Colors.black,
                                                        //         fontWeight:
                                                        //         FontWeight.bold,
                                                        //         fontSize: 36.0,
                                                        //       ),
                                                        //     ),
                                                        //   ),
                                                        // ),
                                                        //   )
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                              )),
                                            Expanded(
                                              flex: 2,
                                              child:
                                              Row(
                                                children: [
                                                  Expanded(
                                                      flex: 2,
                                                      child: SizedBox(
                                                        height: 60,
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
                                                                  "${textBasedSearchResultList[index].productSKU}",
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
                                                        height: 60,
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
                                                                  "${textBasedSearchResultList[index].productBarCode}",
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
                                                  height: 60,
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
                                                      child: Row(
                                                        children: [
                                                          Expanded(
                                                            flex:2,
                                                            child:
                                                            Center(
                                                              child: FittedBox(
                                                                fit: BoxFit.contain,
                                                                child: Text(
                                                                  "${textBasedSearchResultList[index].productBrand}",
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
                                                          // if(textBasedSearchResultList[index].productRecentStockOutwardDate != null)
                                                          //   Expanded(
                                                          //     flex:2,
                                                          //   child:
                                                          // Center(
                                                          //   child: FittedBox(
                                                          //     fit: BoxFit.contain,
                                                          //     child: Text(
                                                          //       textBasedSearchResultList[index].productRecentStockOutwardDate,
                                                          //       style: const TextStyle(
                                                          //         fontFamily:
                                                          //         'Montserrat',
                                                          //         color: Colors.black,
                                                          //         fontWeight:
                                                          //         FontWeight.bold,
                                                          //         fontSize: 36.0,
                                                          //       ),
                                                          //     ),
                                                          //   ),
                                                          // ),
                                                          //   )
                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                )),
                                            Expanded(
                                                flex: 2,
                                                child: SizedBox(
                                                  height: 60,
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
                                                      child: Row(
                                                        children: [
                                                          Expanded(
                                                            flex:2,
                                                            child:
                                                            Center(
                                                              child: FittedBox(
                                                                fit: BoxFit.contain,
                                                                child: Text(
                                                                  "${textBasedSearchResultList[index].productCategory}",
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
                                                        ],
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
                                  // SizedBox(
                                  //   height:60,
                                  //   child: Row(
                                  //     children: [
                                  //       Expanded(
                                  //         flex:2,
                                  //       child: Padding(
                                  //         padding: const EdgeInsets.all(2.0),
                                  //         child: Container(
                                  //           decoration: BoxDecoration(
                                  //             shape: BoxShape.rectangle,
                                  //             borderRadius:
                                  //             BorderRadius.circular(4.0),
                                  //             border: Border.all(color: Colors.black),
                                  //               color:Colors.grey
                                  //           ),
                                  //         child:Center(
                                  //         child:
                                  //         FittedBox(
                                  //           fit: BoxFit.contain,
                                  //           child: Text("\u20B9${cartProducts[cartProducts.length -  index - 1].productPrice}/-",
                                  //             style: const TextStyle(
                                  //               fontFamily: 'Montserrat',
                                  //               color: Colors.white,
                                  //               fontWeight: FontWeight.bold,
                                  //               fontSize: 36.0,
                                  //             ),
                                  //           ),
                                  //         ),
                                  //
                                  //         ),
                                  //         ),
                                  //       ),
                                  //       ),
                                  //       Expanded(
                                  //         flex:4,
                                  //         child:  Padding(
                                  //           padding: const EdgeInsets.all(2.0),
                                  //           child: Container(
                                  //             //margin: new EdgeInsets.only(left: 46.0),
                                  //             decoration: BoxDecoration(
                                  //               shape: BoxShape.rectangle,
                                  //               borderRadius:
                                  //               BorderRadius.circular(4.0),
                                  //               border: Border.all(color: Colors.black),
                                  //               color:Colors.grey
                                  //             ),
                                  //             child: Center(
                                  //               child:
                                  //               FittedBox(
                                  //                 fit: BoxFit.contain,
                                  //                 child: Text('${cartProducts[cartProducts
                                  //                     .length -
                                  //                     index - 1]
                                  //                     .qtyInCart}',
                                  //                   style: const TextStyle(
                                  //                     fontFamily: 'Montserrat',
                                  //                     color: Colors.white,
                                  //                     fontWeight: FontWeight.bold,
                                  //                     fontSize: 36.0,
                                  //                   ),
                                  //                 ),
                                  //               ),
                                  //             ),
                                  //           ),
                                  //         ),
                                  //       ),
                                  //       Expanded(
                                  //         flex:6,
                                  //         child:
                                  //         Padding(
                                  //           padding: const EdgeInsets.all(2.0),
                                  //           child: Container(
                                  //           //margin: new EdgeInsets.only(left: 46.0),
                                  //           decoration: BoxDecoration(
                                  //             shape: BoxShape.rectangle,
                                  //             borderRadius:
                                  //             BorderRadius.circular(8.0),
                                  //             border: Border.all(color: Colors.black),
                                  //             color:Colors.grey
                                  //           ),
                                  //           child:Center(
                                  //             child:
                                  //
                                  //             FittedBox(
                                  //               fit: BoxFit.contain,
                                  //               child:
                                  //                 Text("\u20B9${cartProducts[cartProducts
                                  //                     .length -
                                  //                     index - 1]
                                  //                     .productPrice *
                                  //                     cartProducts[cartProducts
                                  //                         .length -
                                  //                         index - 1]
                                  //                         .qtyInCart}/-",
                                  //                 style: const TextStyle(
                                  //                   fontFamily: 'Montserrat',
                                  //                   color: Colors.white,
                                  //                   fontWeight: FontWeight.bold,
                                  //                   fontSize: 36.0,
                                  //                   // backgroundColor: Colors.white,
                                  //                 ),
                                  //               ),
                                  //             ),
                                  //
                                  //             // Text(
                                  //             //   "\u20B9${cartProducts[cartProducts
                                  //             //       .length -
                                  //             //       index - 1]
                                  //             //       .productPrice *
                                  //             //       cartProducts[cartProducts
                                  //             //           .length -
                                  //             //           index - 1]
                                  //             //           .qtyInCart}/-",
                                  //             //   style: const TextStyle(
                                  //             //       color: Colors
                                  //             //           .black,
                                  //             //       fontSize: 24.0,
                                  //             //       fontWeight: FontWeight
                                  //             //           .bold,
                                  //             //       fontFamily: "Montserrat"),),
                                  //           ),
                                  //           ),
                                  //         )
                                  //       ),
                                  //     ],
                                  //   ),
                                  // ),
                                ],
                              ),
                            ));
                      }),
                ),
              ),
              // ListView.builder(
              //     itemCount: cartProducts.length,
              //     itemBuilder: (BuildContext context, int index)
            ]),
          ),
          // bottomNavigationBar: BottomNavigationBar(
          //   type: BottomNavigationBarType.fixed,
          //   unselectedItemColor: Colors.white,
          //   backgroundColor: Colors.blue,
          //   selectedItemColor: Colors.white,
          //   items: const [
          //     BottomNavigationBarItem(
          //       icon: Icon(Icons.barcode_reader, color: Colors.white),
          //       label: 'SCAN BARCODE',
          //     ),
          //     BottomNavigationBarItem(
          //       icon: Icon(Icons.edit_note, color: Colors.white),
          //       label: 'ENTER BARCODE',
          //     ),
          //     BottomNavigationBarItem(
          //       icon: Icon(Icons.text_snippet_outlined, color: Colors.white),
          //       label: 'TEXT SEARCH',
          //     ),
          //     BottomNavigationBarItem(
          //       icon: Icon(Icons.add, color: Colors.white),
          //       label: 'NO BARCODE',
          //     ),
          //   ],
          //   onTap: (index) {
          //     switch (index) {
          //       case 0:
          //         break;
          //       case 1:
          //         break;
          //       case 2:
          //         break;
          //       case 3:
          //         break;
          //     }
          //   },
          // ),
        ),
      ),
    );
  }
}