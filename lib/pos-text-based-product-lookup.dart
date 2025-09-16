import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:ansimart/point-of-sale.dart';
import 'package:ansimart/show-product-details.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';
import 'main.dart';

class POSTextBasedProductLookup extends StatefulWidget {
  final String title = "KIRANAWALA";

  const POSTextBasedProductLookup({super.key});

  @override
  _POSTextBasedProductLookupState createState() => _POSTextBasedProductLookupState();
}

class _POSTextBasedProductLookupState extends State<POSTextBasedProductLookup> {
  _POSTextBasedProductLookupState() : super();

  final GlobalKey<ScaffoldState> _key = GlobalKey();

  late AppBar appBar;

  final ItemScrollController textSearchResultScrollController = ItemScrollController();
  final ScrollOffsetController textSearchResultScrollOffsetController = ScrollOffsetController();
  final ItemPositionsListener textSearchResultPositionsListener = ItemPositionsListener.create();

  FocusNode textBasedSearchFormFieldFocusNode = FocusNode();
  FocusNode textBasedSearchResultListFocusNode = FocusNode();
  FocusNode searchTextInputFocusNode = FocusNode();
  TextEditingController searchTextInputTextEditingController = TextEditingController();

  String searchTextInput = '';
  List<dynamic> textBasedSearchResultList = [];



  @override
  void initState() {
    WidgetsFlutterBinding.ensureInitialized();
    super.initState();

    searchTextInputTextEditingController.text = searchTextInput;
    // print(productSnapshotList);
    // productSnapshotList.forEach((element) {
    //   print(element['title']);
    // });

    // playSound();
    WidgetsBinding.instance?.addPostFrameCallback((_) {
      // print("Build Completed");
      FocusScope.of(context).requestFocus(searchTextInputFocusNode);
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

  int highlightedTextBasedSearchResultItemIndex = 0;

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
            print('FocusScope -> Focus ->Escape:Handled');
            print('InventoryManagerTextBasedProductLookUp -> FocusScope -> LogicalKeyboardKey -> Escape -> Captured');
            print('InventoryManagerTextBasedProductLookUp -> FocusScope -> LogicalKeyboardKey -> Escape -> textBasedSearchResultListFocusNode -> '+ textBasedSearchResultListFocusNode.hasFocus.toString());
            print('InventoryManagerTextBasedProductLookUp -> FocusScope -> LogicalKeyboardKey -> Escape -> searchTextInputFocusNode -> '+ searchTextInputFocusNode.hasFocus.toString());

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
                if(searchTextInput.length >0 )
                  {
                      searchTextInput = '';
                      searchTextInputTextEditingController.text = '';
                      textBasedSearchResultList = [];

                    FocusScope.of(context).requestFocus(searchTextInputFocusNode);

                  }
                else
                  {
                    print('InventoryManagerTextBasedProductLookUp -> LogicalKeyboardKey -> Escape -> Captured');
                    // Navigator.of(context).pop();
                    Navigator.of(context).push<dynamic>(
                        MaterialPageRoute<dynamic>(builder: (BuildContext context) {
                          return const ShowProductDetails();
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
              print(textBasedSearchResultList[highlightedTextBasedSearchResultItemIndex]['title']);
              print(textBasedSearchResultList[highlightedTextBasedSearchResultItemIndex]['barcode']);
              print(textBasedSearchResultList[highlightedTextBasedSearchResultItemIndex]['productcode']);
              print(textBasedSearchResultList[highlightedTextBasedSearchResultItemIndex]['price']);
              print(textBasedSearchResultList[highlightedTextBasedSearchResultItemIndex]['category']);
              print(textBasedSearchResultList[highlightedTextBasedSearchResultItemIndex]['brand']);
              print(textBasedSearchResultList[highlightedTextBasedSearchResultItemIndex]['imageurl']);
              imProductBasicDetails productBasicDetails =
              imProductBasicDetails(
                  textBasedSearchResultList[highlightedTextBasedSearchResultItemIndex]['title'],
                  textBasedSearchResultList[highlightedTextBasedSearchResultItemIndex]['price'],
                  textBasedSearchResultList[highlightedTextBasedSearchResultItemIndex]['productcode'],
                  textBasedSearchResultList[highlightedTextBasedSearchResultItemIndex]['barcode'],
                  textBasedSearchResultList[highlightedTextBasedSearchResultItemIndex]['imageurl'],
                  textBasedSearchResultList[highlightedTextBasedSearchResultItemIndex]['category'],
                  textBasedSearchResultList[highlightedTextBasedSearchResultItemIndex]['brand'],
                  'ACTIVE',
                'ACTIVE',
                  'KIRANAWALA_STORE_11',
                  'NA',
                  'NA',
                      'NA',
                      'NA',
                      'NA',
                  textBasedSearchResultList[highlightedTextBasedSearchResultItemIndex]['recentAccessTimeStmap'],
                  );
              print(productBasicDetails);
              Navigator.of(context).pop(productBasicDetails);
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
          body: Column(children: [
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
                                  fontSize: 30.0,
                                  fontWeight: FontWeight.bold)),
                          onChanged: (value) {
                            if (value != null && value
                                .toString()
                                .length > 3) {
                              // print(value);
                              searchTextInput = value.toString();
                              print('searchTextInput:' + searchTextInput);

                              List<dynamic> productSearchList = [];


                              imProductSnapshotList.forEach((element) {
                              if(element['title'] != null && element['title'].toString().toLowerCase().contains(searchTextInput.toLowerCase()))
                                {
                                  productSearchList.add(element);
                                }
                              });


                              textBasedSearchResultList.clear();
                              productSearchList.reversed.forEach((element) {
                                 textBasedSearchResultList.add(element);
                              });


                              // print(textBasedSearchResultList);

                              // productBarCodeInput = value.toString();
                              // print('BarCode Input:' + productBarCodeInput);
                              // productBarCodeTextEditingController.text = '';
                              // getProductDetails();
                              print(textBasedSearchResultList.length);
                              setState(() {

                              });
                            }
                            else {
                              print('Entered Text / Info is insufficient for search. Please enter more info.');
                              textBasedSearchResultList = [];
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
                // SizedBox(
                //   height: appBar.preferredSize.height,
                //   width: MediaQuery.of(context).size.width,
                //   child:
                //       // RawKeyboardListener(
                //       //   focusNode: productBarcodeInputFocusNode,
                //       //   onKey: (event) {
                //       //     if (event.logicalKey == LogicalKeyboardKey.tab) {
                //       //       print('TAB pressed in BarCode Input Field');
                //       //     }
                //       //
                //       //   },
                //       //   child:
                //       RawKeyboardListener(
                //         focusNode: productBarcodeInputFocusNode,
                //
                //         onKey:(RawKeyEvent event){
                //           print(event);
                //           print('RawKeyboardListener:' + event.logicalKey.keyLabel);
                //           print('RawKeyboardListener:' + 'Barcode Input Node has focus');
                //           if(event.logicalKey.keyLabel == 'Numpad Enter' || event.logicalKey.keyLabel == 'Enter')
                //             {
                //               print('Enter Button Pressed:');
                //             }
                //         },
                //         child: TextField(
                //             controller: productBarCodeTextEditingController,
                //             textCapitalization: TextCapitalization.characters,
                //             keyboardType: TextInputType.text,
                //             style: TextStyle(
                //               fontFamily: 'Montserrat',
                //               fontWeight: FontWeight.bold,
                //               fontSize: 24.0,
                //               color: Colors.black,
                //             ),
                //             autofocus: true,
                //             textAlign: TextAlign.center,
                //             cursorColor: Colors.black,
                //             cursorWidth: 8.0,
                //             decoration: InputDecoration(
                //                 hintStyle: TextStyle(
                //                     fontFamily: 'Montserrat',
                //                     fontSize: 30.0,
                //                     fontWeight: FontWeight.bold)),
                //             onChanged:(value){
                //               print('productBarCodeInput:TextField:onChanged:' + value);
                //             },
                //             // onSubmitted: (value) {
                //             //   productBarCodeInput = value;
                //             //   print(productBarCodeInput);
                //             //   if(productBarCodeInput.length > 0 && productBarCodeInput != '' && productBarCodeInput != null) {
                //             //     getProductDetails();
                //             //   }
                //             //   // FlutterBeep.playSysSound(41);
                //             //
                //             //   setState(() {
                //             //     // FlutterBeep.playSysSound(AndroidSoundIDs.TONE_CDMA_ABBR_ALERT);
                //             //   });
                //             //
                //             //   // Navigator.of(context).pop();
                //             //   // Navigator.of(context).push<dynamic>(
                //             //   //     MaterialPageRoute<dynamic>(
                //             //   //         builder: (BuildContext context) {
                //             //   //           return POSShowCartProducts();
                //             //   //         }
                //             //   //     )
                //             //   // );
                //             // }
                //             ),
                //       ),
                //   // ),
                // ),
                SizedBox(
                  width: MediaQuery.of(context).size.width,
                  height: appBar.preferredSize.height,
                  child: FittedBox(
                    fit: BoxFit.contain,
                    child: Text('Products Matched:' + textBasedSearchResultList.length.toString(),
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
                // Center(
                //   child: Text('\u20B9' + cartTotal.toStringAsFixed(2) + '/-',
                //     style: const TextStyle(
                //       fontFamily: 'Montserrat',
                //       color: Colors.black,
                //       fontWeight: FontWeight.bold,
                //       fontSize: 36.0,
                //       backgroundColor: Colors.white,
                //     ),),
                // )),
                // Expanded(
                //   flex:1,
                //   child: ElevatedButton(
                //       onPressed:(){
                //         showDialog(
                //           context: context,
                //           barrierDismissible: false,
                //           builder: (BuildContext context) {
                //             return AlertDialog(
                //               title: const Text('EMPTYING CART...'),
                //               content: const Text('ARE YOU SURE?'),
                //               actions: <Widget>[
                //                 ElevatedButton(
                //                     child: const Text('YES'),
                //                     onPressed: () {
                //                       setState(() {
                //                         // clearCartEnabled = true;
                //                       });
                //
                //                       if(clearCartEnabled)
                //                       {
                //                         cartProducts.clear();
                //                         cartProductMap = {};
                //                         cartTotal = 0.0;
                //                         cartProductCount = 0;
                //                         cartItemQty = 0.0;
                //                         Navigator.of(context).pop();
                //                         setState(() {
                //                         });
                //                       }
                //                     }),
                //                 ElevatedButton(
                //                     child: const Text('NO'),
                //                     onPressed: () {
                //                       Navigator.of(context).pop();
                //                     }),
                //               ],
                //             );
                //           },
                //         );
                //       },
                //       child: const Icon(Icons.delete_rounded, color:Colors.red, size:36.0)
                //   ),
                // ),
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
                            setState(() {

                            });
                          },
                          child:
                          Container(
                            margin: const EdgeInsets.all(2.0),
                            decoration: BoxDecoration(
                              // color: (highlightedListViewItemIndex == index)
                              //     ? listViewItemHighlightedColor
                              //     : Colors.grey,
                                color:(textBasedSearchResultListFocusNode.hasFocus && highlightedTextBasedSearchResultItemIndex == index) ? Colors.blue:Colors.white,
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
                                                image: NetworkImage(textBasedSearchResultList[index]['imageurl']),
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
                                            child: Center(
                                              child: Text(
                                                textBasedSearchResultList[index]['title'].toUpperCase(),
                                                maxLines: 3,
                                                style: const TextStyle(
                                                    color: Colors.black,
                                                    fontSize: 16.0,
                                                    fontWeight: FontWeight.bold,
                                                    fontFamily: "Montserrat"),
                                              ),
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
                                                  child: Center(
                                                    child: FittedBox(
                                                      fit: BoxFit.contain,
                                                      child: Text(
                                                        "\u20B9${textBasedSearchResultList[index]['price']}/-",
                                                        style: const TextStyle(
                                                          fontFamily:
                                                          'Montserrat',
                                                          color: Colors.black,
                                                          fontWeight:
                                                          FontWeight.bold,
                                                          fontSize: 36.0,
                                                        ),
                                                      ),
                                                    ),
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
                                                                "${textBasedSearchResultList[index]['productcode']}",
                                                                style: const TextStyle(
                                                                  fontFamily:
                                                                  'Montserrat',
                                                                  color: Colors.black,
                                                                  fontWeight:
                                                                  FontWeight.bold,
                                                                  fontSize: 36.0,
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
                                                                "${textBasedSearchResultList[index]['barcode']}",
                                                                style: const TextStyle(
                                                                  fontFamily:
                                                                  'Montserrat',
                                                                  color: Colors.black,
                                                                  fontWeight:
                                                                  FontWeight.bold,
                                                                  fontSize: 36.0,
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