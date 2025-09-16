import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:just_audio/just_audio.dart';
import 'package:ansimart/point-of-sale-2.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';
import 'inventory-manager.dart';
import 'main.dart';
import 'point-of-sale.dart';

class ShowBarCodeDuplicates extends StatefulWidget {
  final String title = "KIRANAWALA";

  const ShowBarCodeDuplicates({super.key});

  @override
  _ShowBarCodeDuplicatesState createState() => _ShowBarCodeDuplicatesState();
}

class _ShowBarCodeDuplicatesState extends State<ShowBarCodeDuplicates> {
  _ShowBarCodeDuplicatesState() : super();

  final GlobalKey<ScaffoldState> _key = GlobalKey();
  List<GlobalKey> duplicateItemKeys = [];

  late AppBar appBar;
  Color listViewItemHighlightedColor = Colors.green;
  Color highlightedDuplicateListViewItemColor = Colors.green;
  int highlightedListViewItemIndex = 0;
  int latestListViewItemIndex = 0;
  int highlightedDuplicateListViewItemIndex = 0;


  // playSound() async {
  //   final player = AudioPlayer();
  //   final duration = await player.setAsset('beep-02.mp3');
  //   player.play();
  // }

  bool showingDuplicates = false;

  final ItemScrollController duplicateBarCodeItemScrollController = ItemScrollController();
  final ScrollOffsetController duplicateBarCodeItemScrollOffsetController = ScrollOffsetController();
  final ItemPositionsListener duplicateBarCodeItemPositionsListener = ItemPositionsListener.create();

  FocusNode duplicateBarCodeProductListFocusNode = FocusNode();


  @override
  void initState() {
    WidgetsFlutterBinding.ensureInitialized();
    super.initState();
    print('ShowBarCodeDuplicates:initState');

    WidgetsBinding.instance?.addPostFrameCallback((_) {
      // do something
      print("Build Completed");
      FocusScope.of(context).requestFocus(duplicateBarCodeProductListFocusNode);
    });
  }

  @override
  void dispose() {
    super.dispose();
  }

  Future scrollToDuplicateItem(int index) async {
    duplicateBarCodeItemScrollController.scrollTo(index: index, duration: Duration(seconds: 1));
  }


       final itemkey = GlobalKey();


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

  final GlobalKey<AnimatedListState> listKey = GlobalKey<AnimatedListState>();
  final GlobalKey<RefreshIndicatorState> _refreshIndicatorKey = new GlobalKey<RefreshIndicatorState>();

  @override
  Widget build(BuildContext context) {

    duplicateItemKeys = List.generate(stockPositionBarCodeSearchResultsList.length, (index) => GlobalKey());

    // _scrollablePositionedListFocusNode.requestFocus();


    appBar = AppBar(
      automaticallyImplyLeading: false,
      centerTitle: true,
      title: Container(
        margin: const EdgeInsets.all(2.0),
        decoration: BoxDecoration(
            color: Colors.black,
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
            print(data);
            print(event);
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
              if(duplicateBarCodeProductListFocusNode.hasFocus)
                {
                  print('FocusScope:_scrollablePositionedListFocusNode.hasFocus:' + duplicateBarCodeProductListFocusNode.hasFocus.toString());
                  if (stockPositionBarCodeSearchResultsList.length > 0)
                  {
                    highlightedDuplicateListViewItemIndex = highlightedDuplicateListViewItemIndex + 1;
                    if (highlightedDuplicateListViewItemIndex == stockPositionBarCodeSearchResultsList.length) {
                      highlightedDuplicateListViewItemIndex = 0;
                    }
                    // cartProductsListViewFocusNode.requestFocus();
                    setState(() {
                      scrollToDuplicateItem(highlightedDuplicateListViewItemIndex);
                    });
                  }
                }
              else
                {
                  if (stockPositionBarCodeSearchResultsList.length > 0)
                  {
                    FocusScope.of(context).requestFocus(duplicateBarCodeProductListFocusNode);

                    setState(() {
                      highlightedDuplicateListViewItemIndex = 0;
                      scrollToDuplicateItem(highlightedListViewItemIndex);
                    });
                  }
                }
              print('FocusScope -> Focus ->arrowDown:Handled');
              return KeyEventResult.handled;
            }
            if (event.isKeyPressed(LogicalKeyboardKey.arrowUp)) {
              print('FocusScope:Arrow Key Up Pressed.');
              if(duplicateBarCodeProductListFocusNode.hasFocus)
              {
                print('FocusScope:_scrollablePositionedListFocusNode.hasFocus:' + duplicateBarCodeProductListFocusNode.hasFocus.toString());
                if (stockPositionBarCodeSearchResultsList.length > 0)
                {
                  highlightedDuplicateListViewItemIndex = highlightedDuplicateListViewItemIndex - 1;
                  if (highlightedDuplicateListViewItemIndex < 0) {
                    highlightedDuplicateListViewItemIndex = stockPositionBarCodeSearchResultsList.length - 1;
                  }
                  setState(() {
                    scrollToDuplicateItem(highlightedDuplicateListViewItemIndex);
                  });
                }
              }
              else
                {
                  if (barCodeSearchResults2.length > 0)
                  {
                    duplicateBarCodeProductListFocusNode.unfocus();
                    FocusScope.of(context).requestFocus(duplicateBarCodeProductListFocusNode);

                    highlightedDuplicateListViewItemIndex = stockPositionBarCodeSearchResultsList.length - 1;
                    setState(() {
                      scrollToDuplicateItem(highlightedDuplicateListViewItemIndex);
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
              print('FocusScope:_scrollablePositionedListFocusNode.hasFocus:' + duplicateBarCodeProductListFocusNode.hasFocus.toString());
              Navigator.of(context).pop(null);
              return KeyEventResult.handled;
            }
            if (event.isKeyPressed(LogicalKeyboardKey.enter) || event.isKeyPressed(LogicalKeyboardKey.numpadEnter)) {
              print('FocusScope -> Focus ->Enter:Handled');
              print(highlightedListViewItemIndex);
              print(stockPositionBarCodeSearchResultsList[highlightedDuplicateListViewItemIndex]);
              print(stockPositionBarCodeSearchResultsList[highlightedDuplicateListViewItemIndex].productName);
              print(stockPositionBarCodeSearchResultsList[highlightedDuplicateListViewItemIndex].productPrice);
              print(stockPositionBarCodeSearchResultsList[highlightedDuplicateListViewItemIndex].productSKU);
              Navigator.of(context).pop(stockPositionBarCodeSearchResultsList[highlightedDuplicateListViewItemIndex]);

              return KeyEventResult.handled;
            }
            return KeyEventResult.ignored;
          },
        child: Scaffold(
          appBar: AppBar(
            automaticallyImplyLeading: false,
            centerTitle: true,
            title: Container(
              margin: const EdgeInsets.all(2.0),
              decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: const BorderRadius.all(Radius.circular(0.0)),
                  border: Border.all(color: Colors.black)),
              child: Text(
                'BARCODE DUPLICATES',
                style: const TextStyle(
                  fontFamily: 'Montserrat',
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          body: Column(
            mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
            SizedBox(
              height: appBar.preferredSize.height * 11,
              child: RawKeyboardListener
              (
              focusNode: duplicateBarCodeProductListFocusNode,
              onKey: _onEventKey,
                child: ScrollablePositionedList.builder(
                    itemScrollController: duplicateBarCodeItemScrollController,
                    itemPositionsListener: duplicateBarCodeItemPositionsListener,
                    scrollOffsetController: duplicateBarCodeItemScrollOffsetController,
                    reverse: false,
                    initialScrollIndex: 0,
                    scrollDirection: Axis.vertical,
                    itemCount: stockPositionBarCodeSearchResultsList.length,
                    itemBuilder: (BuildContext context, int index) {
                      return InkWell(
                          focusColor: Colors.blue,
                          hoverColor: Colors.blue,
                          onTap: (){
                            print('clicked item $index');
                            highlightedDuplicateListViewItemIndex = index;
                            setState(() {

                            });
                            Navigator.of(context).pop(stockPositionBarCodeSearchResultsList[highlightedDuplicateListViewItemIndex]);
                          },
                          onDoubleTap: (){
                            highlightedDuplicateListViewItemIndex = index;
                            setState(() {

                            });
                            Navigator.of(context).pop(stockPositionBarCodeSearchResultsList[highlightedDuplicateListViewItemIndex]);
                          },
                          child:
                          Container(
                            key: duplicateItemKeys[index],
                            margin: const EdgeInsets.all(2.0),
                            decoration: BoxDecoration(
                                // color: (highlightedListViewItemIndex == index)
                                //     ? listViewItemHighlightedColor
                                //     : Colors.grey,
                                color:(duplicateBarCodeProductListFocusNode.hasFocus && highlightedDuplicateListViewItemIndex == index) ? Colors.blue:Colors.white,
                                borderRadius:
                                    const BorderRadius.all(Radius.circular(5.0)),
                                border: Border.all(color: Colors.blueGrey)),
                            child: Column(
                              children: [
                                SizedBox(
                                  height: 120,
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
                                                image: NetworkImage(stockPositionBarCodeSearchResultsList[index].productImageURL),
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
                                                stockPositionBarCodeSearchResultsList[index].productName
                                                    .toUpperCase(),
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
                                              child: Row(
                                                children: [
                                                  Expanded(
                                                    flex: 2,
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
                                                              "\u20B9${stockPositionBarCodeSearchResultsList[index].productPrice}/-",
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
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ]),
                                      ),
                                    ],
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
      ),
    );
  }
}
