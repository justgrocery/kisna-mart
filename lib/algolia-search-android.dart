import 'package:algoliasearch/algoliasearch_lite.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';

import 'main.dart';

class AlgoliaSearchAndroid extends StatefulWidget {
  @override
  _AlgoliaSearchAndroidState createState() => _AlgoliaSearchAndroidState();
}

class _AlgoliaSearchAndroidState extends State<AlgoliaSearchAndroid> {
  final SearchClient _client = SearchClient(
    appId: '9O18BA0LFN',
    apiKey: '026b89dcc31cb40b79ee51e48974ff05',
  );

  List<dynamic> _searchResults = [];


  List<stockPositionProductDetails> textBasedSearchResultList = [];
  Map<int,stockPositionProductDetails> textBasedSearchResultMap = {};
  int highlightedPOSTextBasedSearchResultItemIndex = 0;
  final TextEditingController searchTextInputTextEditingController = TextEditingController();

  final ItemScrollController textSearchResultScrollController = ItemScrollController();
  final ScrollOffsetController textSearchResultScrollOffsetController = ScrollOffsetController();
  final ItemPositionsListener textSearchResultPositionsListener = ItemPositionsListener.create();

  FocusNode searchTextInputFocusNode = new FocusNode();
  FocusNode searchTextFormFieldFocusNode = new FocusNode();
  FocusNode textBasedSearchResultListFocusNode = new FocusNode();

  List<dynamic> stockPositionTextSearchResultList = [];

  AppBar appBar = new AppBar();

  Future<void> onEventKey(KeyEvent event) async {
    return;
  }

  Future scrollToItem(int index) async {
    textSearchResultScrollController.scrollTo(index: index, duration: Duration(seconds: 1));
    // productBarcodeInputFocusNode.requestFocus();
  }

  @override
  void initState() {
    WidgetsFlutterBinding.ensureInitialized();
    super.initState();
    // inventoryManagerSearchMode = true;

    // searchTextInputTextEditingController.text = searchTextInput;
    // _searchResults = [];
    // stockPositionSKUToProductDetailsMap.forEach((key, value) {
    //   _searchResults.add(value);
    // });

    // if(kIsWeb) {
      WidgetsBinding.instance?.addPostFrameCallback((_) {
        // print("Build Completed");
         FocusScope.of(context).requestFocus(searchTextInputFocusNode);
      });
    // }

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
          if (_searchResults.length > 0)
          {
            highlightedPOSTextBasedSearchResultItemIndex = highlightedPOSTextBasedSearchResultItemIndex + 1;
            if (highlightedPOSTextBasedSearchResultItemIndex == _searchResults.length) {
              highlightedPOSTextBasedSearchResultItemIndex = 0;
            }
            setState(() {
              scrollToItem(highlightedPOSTextBasedSearchResultItemIndex);
            });
          }
        }
        else
        {
          if (_searchResults.length > 0)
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
          if (_searchResults.length > 0)
          {
            highlightedPOSTextBasedSearchResultItemIndex = highlightedPOSTextBasedSearchResultItemIndex - 1;
            if (highlightedPOSTextBasedSearchResultItemIndex < 0) {
              highlightedPOSTextBasedSearchResultItemIndex = _searchResults.length - 1;
            }
            setState(() {
              scrollToItem(highlightedPOSTextBasedSearchResultItemIndex);
            });
          }
        }
        else
        {
          if (_searchResults.length > 0)
          {
            FocusScope.of(context).requestFocus(textBasedSearchResultListFocusNode);

            highlightedPOSTextBasedSearchResultItemIndex = highlightedPOSTextBasedSearchResultItemIndex - 1;
            if(highlightedPOSTextBasedSearchResultItemIndex < 0)
            {
              highlightedPOSTextBasedSearchResultItemIndex = _searchResults.length - 1;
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

          if(_searchResults.length > 0) {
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
            _searchResults = [];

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
          print('Inkwell -> onTap ->Enter:Handled');
          stockPositionProductDetails l_stockPositionProductDetails = stockPositionProductDetails
            (
            _searchResults[highlightedPOSTextBasedSearchResultItemIndex]['name'].toUpperCase(),
            double.parse(_searchResults[highlightedPOSTextBasedSearchResultItemIndex]['price'].toString()),
            int.parse(_searchResults[highlightedPOSTextBasedSearchResultItemIndex]['productcode'].toString()),
            _searchResults[highlightedPOSTextBasedSearchResultItemIndex]['barcode'].toString(),
            _searchResults[highlightedPOSTextBasedSearchResultItemIndex]['imageurl'].toString(),
            _searchResults[highlightedPOSTextBasedSearchResultItemIndex]['category'].toString(),
            _searchResults[highlightedPOSTextBasedSearchResultItemIndex]['brand'].toString(),
            'N/A',
            'N/A',
            'N/A',
            0,
            0,
            0,
            'N/A',
            'N/A',
            'N/A',
            'N/A',
            0,
            0,
            'N/A',
            'N/A',
            'N/A',
            'N/A',
          );
          print(l_stockPositionProductDetails.productName);
          print(l_stockPositionProductDetails.productPrice);
          print(l_stockPositionProductDetails.productSKU);
          print(l_stockPositionProductDetails.productBarCode);
          print(l_stockPositionProductDetails.productImageURL);
          print(l_stockPositionProductDetails.productCategory);
          print(l_stockPositionProductDetails.productBrand);
          Navigator.of(context).pop(l_stockPositionProductDetails);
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
      appBar: AppBar(
        title: Text('REMOTE PRODUCT SEARCH'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: <Widget>[
            SizedBox(
                width: MediaQuery.of(context).size.width,
                height: appBar.preferredSize.height,
                child:
                KeyboardListener(
                  onKeyEvent:(key){
                  },
                  focusNode: searchTextFormFieldFocusNode,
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
                    onChanged: (text) {
                      if (text.isNotEmpty) {
                          _performSearch(text);
                      }
                      else {
                        setState(() {
                          _searchResults = [];
                        });
                      }
                    },
                    onFieldSubmitted: (value) {
                      FocusScope.of(context).requestFocus(searchTextInputFocusNode);
                    },
                  ),
                )
            ),
            SizedBox(height: 16.0),
            SizedBox(
              height: MediaQuery.of(context).size.height - (appBar.preferredSize.height * 4),
              child: KeyboardListener
                (
                focusNode: textBasedSearchResultListFocusNode,
                onKeyEvent: onEventKey,
                child:
                ScrollablePositionedList.builder(
                    itemScrollController: textSearchResultScrollController,
                    itemPositionsListener: textSearchResultPositionsListener,
                    scrollOffsetController: textSearchResultScrollOffsetController,
                    reverse: false,
                    initialScrollIndex: 0,
                    scrollDirection: Axis.vertical,
                    itemCount: _searchResults.length,
                    itemBuilder: (BuildContext context, int index) {
                      return InkWell(
                          focusColor: Colors.blue,
                          hoverColor: Colors.blue,
                          onTap: (){
                            print('clicked item $index');
                            highlightedPOSTextBasedSearchResultItemIndex = index;
                            print('Inkwell -> onTap ->Enter:Handled');
                            stockPositionProductDetails l_stockPositionProductDetails = stockPositionProductDetails
                              (
                              _searchResults[index]['name'].toUpperCase(),
                              double.parse(_searchResults[index]['price'].toString()),
                              int.parse(_searchResults[index]['productcode'].toString()),
                              _searchResults[index]['barcode'].toString(),
                              _searchResults[index]['imageurl'].toString(),
                              _searchResults[index]['category'].toString(),
                              _searchResults[index]['brand'].toString(),
                              'N/A',
                              'N/A',
                              'N/A',
                              0,
                              0,
                              0,
                              'N/A',
                              'N/A',
                              'N/A',
                              'N/A',
                              0,
                              0,
                              'N/A',
                              'N/A',
                              'N/A',
                              'N/A',
                            );
                            Navigator.of(context).pop(l_stockPositionProductDetails);
                          },
                          onDoubleTap: (){
                            print('clicked item $index');
                            highlightedPOSTextBasedSearchResultItemIndex = index;
                            print('Inkwell -> onDoubleTap ->Enter:Handled');
                            stockPositionProductDetails l_stockPositionProductDetails = stockPositionProductDetails
                              (
                              _searchResults[index]['name'].toUpperCase(),
                              double.parse(_searchResults[index]['price'].toString()),
                              int.parse(_searchResults[index]['productcode'].toString()),
                              _searchResults[index]['barcode'].toString(),
                              _searchResults[index]['imageurl'].toString(),
                              _searchResults[index]['category'].toString(),
                              _searchResults[index]['brand'].toString(),
                              'N/A',
                              'N/A',
                              'N/A',
                              0,
                              0,
                              0,
                              'N/A',
                              'N/A',
                              'N/A',
                              'N/A',
                              0,
                              0,
                              'N/A',
                              'N/A',
                              'N/A',
                              'N/A',
                            );
                            Navigator.of(context).pop(l_stockPositionProductDetails);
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
                                                          _searchResults[index]['imageurl']),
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
                                                    },
                                                    child: Text(
                                                      "\u20B9" +
                                                          _searchResults[index]['price']
                                                              .toString(),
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
                                              // Positioned(
                                              //   right:0,
                                              //   bottom:0,
                                              //   child: Container(
                                              //     decoration: new BoxDecoration(
                                              //       shape: BoxShape.rectangle,
                                              //       borderRadius:
                                              //       new BorderRadius.circular(8.0),
                                              //     ),
                                              //     child: ElevatedButton(
                                              //         style:ButtonStyle(
                                              //           backgroundColor:MaterialStatePropertyAll(Colors.yellow),
                                              //         ),
                                              //         onPressed: (){
                                              //         },
                                              //         child: Icon(Icons.delete_forever_rounded, color:Colors.red)
                                              //     ),
                                              //   ),
                                              // ),
                                              // Positioned(
                                              //   left:0,
                                              //   bottom:0,
                                              //   child: Container(
                                              //     decoration: new BoxDecoration(
                                              //       shape: BoxShape.rectangle,
                                              //       borderRadius:
                                              //       new BorderRadius.circular(8.0),
                                              //     ),
                                              //     child: ElevatedButton(
                                              //         style:ButtonStyle(
                                              //           backgroundColor:MaterialStatePropertyAll(Colors.yellow),
                                              //         ),
                                              //         onPressed: (){
                                              //         },
                                              //         child: Icon(Icons.arrow_upward_sharp, color:Colors.green)
                                              //     ),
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
                                              Expanded(
                                                flex: 4,
                                                child:
                                                textContainer(_searchResults[index]['name'].toUpperCase(), MediaQuery.of(context).size.width, ((textBasedSearchResultListFocusNode.hasFocus && highlightedPOSTextBasedSearchResultItemIndex == index) ? Colors.blue:Colors.white)),
                                              ),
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
                                              //               },
                                              //               child: Text(
                                              //                 _searchResults[index]['category'].toUpperCase(),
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
                                              //               },
                                              //               child: Text(
                                              //                 _searchResults[index]['brand'].toUpperCase(),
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
                                                flex: 2,
                                                child: textContainer(_searchResults[index]['productcode'].toString().toUpperCase(), MediaQuery.of(context).size.width, (textBasedSearchResultListFocusNode.hasFocus && highlightedPOSTextBasedSearchResultItemIndex == index) ? Colors.blue:Colors.white)
                                                // ElevatedButton(
                                                //   style: ElevatedButton.styleFrom(
                                                //     shape: RoundedRectangleBorder(
                                                //       borderRadius: BorderRadius.zero,
                                                //     ),
                                                //   ),
                                                //   onPressed:(){
                                                //     print('Product Brand Button Pressed');
                                                //     stockPositionProductSearchResult = _searchResults[index];
                                                //   },
                                                //   child: Text(
                                                //     _searchResults[index]['productcode'].toString().toUpperCase(),
                                                //     maxLines: 3,
                                                //     style: const TextStyle(
                                                //         color: Colors.black,
                                                //         fontSize: 12.0,
                                                //         fontWeight: FontWeight.bold,
                                                //         fontFamily: "Montserrat"),
                                                //   ),
                                                // )
                            ,),
                                              Expanded(
                                                flex: 2,
                                                child: textContainer(_searchResults[index]['barcode'].toString().toUpperCase(), MediaQuery.of(context).size.width, (textBasedSearchResultListFocusNode.hasFocus && highlightedPOSTextBasedSearchResultItemIndex == index) ? Colors.blue:Colors.white)
                                              //   Container(
                                              //     padding: EdgeInsets.all(0.0),
                                              //     decoration: BoxDecoration(color:Colors.blueGrey),
                                              //     width:MediaQuery.of(context).size.width,
                                              //     child: ElevatedButton(
                                              //       style: ElevatedButton.styleFrom(
                                              //         shape: RoundedRectangleBorder(
                                              //           borderRadius: BorderRadius.zero,
                                              //         ),
                                              //       ),
                                              //       onPressed:(){
                                              //       },
                                              //       child: Text(
                                              //           _searchResults[index]['barcode'].toString().toUpperCase(),
                                              //         maxLines: 2,
                                              //         textAlign: TextAlign.center,
                                              //         style: TextStyle(
                                              //             color: Colors.black,
                                              //             fontSize: 16.0,
                                              //             fontWeight: FontWeight.bold,
                                              //             fontFamily: "Montserrat"),
                                              //       ),
                                              //     ),
                                              //   ),
                                                // ElevatedButton(
                                                //   style: ElevatedButton.styleFrom(
                                                //     shape: RoundedRectangleBorder(
                                                //       borderRadius: BorderRadius.zero,
                                                //     ),
                                                //   ),
                                                //   onPressed:(){
                                                //     print('Product Brand Button Pressed');
                                                //     stockPositionProductSearchResult = _searchResults[index];
                                                //   },
                                                //   child: Text(
                                                //     _searchResults[index]['barcode'].toString().toUpperCase(),
                                                //     maxLines: 3,
                                                //     style: const TextStyle(
                                                //         color: Colors.black,
                                                //         fontSize: 12.0,
                                                //         fontWeight: FontWeight.bold,
                                                //         fontFamily: "Montserrat"),
                                                //   ),
                                                // ),
                                                ),
                                              // Expanded(
                                              //     flex: 4,
                                              //     child:
                                              //     Row(
                                              //       children: [
                                              //         Expanded(
                                              //           flex: 2,
                                              //           child:
                                              //           ElevatedButton(
                                              //             style: ElevatedButton.styleFrom(
                                              //               shape: RoundedRectangleBorder(
                                              //                 borderRadius: BorderRadius.zero,
                                              //               ),
                                              //             ),
                                              //             onPressed:(){
                                              //             },
                                              //             child: Text(
                                              //               'N/A',
                                              //               maxLines: 3,
                                              //               style: const TextStyle(
                                              //                   color: Colors.black,
                                              //                   fontSize: 12.0,
                                              //                   fontWeight: FontWeight.bold,
                                              //                   fontFamily: "Montserrat"),
                                              //             ),
                                              //           ),),
                                              //         Expanded(
                                              //           flex: 2,
                                              //           child:
                                              //           ElevatedButton(
                                              //             style: ElevatedButton.styleFrom(
                                              //               shape: RoundedRectangleBorder(
                                              //                 borderRadius: BorderRadius.zero,
                                              //               ),
                                              //             ),
                                              //             onPressed:(){
                                              //               print('Product Online Status Button Pressed');
                                              //               stockPositionProductSearchResult = _searchResults[index];
                                              //             },
                                              //             child: Text(
                                              //               'N/A',
                                              //               maxLines: 3,
                                              //               style: const TextStyle(
                                              //                   color: Colors.black,
                                              //                   fontSize: 12.0,
                                              //                   fontWeight: FontWeight.bold,
                                              //                   fontFamily: "Montserrat"),
                                              //             ),
                                              //           ),),
                                              //       ],
                                              //     )
                                              // ),
                                            ],
                                          ),
                                        )
                                      ]
                                  ),
                                ),
                              ],
                            ),
                          ));
                    })
              ,
              ),
            ),
            // Expanded(
            //   child: _searchResults.isNotEmpty
            //       ? ListView.builder(
            //     itemCount: _searchResults.length,
            //     itemBuilder: (context, index) {
            //       return Card(
            //         child: Padding(
            //           padding: const EdgeInsets.all(8.0),
            //           child: Text(_searchResults[index]['name']),
            //         ),
            //       );
            //     },
            //   )
            //       : Center(
            //     child: Text('No results found.'),
            //   ),
            // ),
          ],
        ),
      ),
    )));
  }

  Future<void> _performSearch(String query) async {
    final SearchForHits request = SearchForHits(
      indexName: 'dev_PRODS',
      query: query,
    );

    try {
      final SearchResponse response = await _client.searchIndex(request: request);
      setState(() {
        _searchResults = response.hits ?? [];
      });
    } catch (e) {
      print("Error during search: $e");
    }
  }
}