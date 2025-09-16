import 'package:ansimart/point-of-sale-android-ver3.dart' hide cartsOnHoldList;
import 'package:ansimart/point-of-sale/pos-android.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';
import 'main.dart';
import 'package:intl/intl.dart';

class ShowCartsOnHold extends StatefulWidget {
  final String title = "KIRANAWALA";

  const ShowCartsOnHold({super.key});

  @override
  _ShowCartsOnHoldState createState() =>
      _ShowCartsOnHoldState();
}

class _ShowCartsOnHoldState extends State<ShowCartsOnHold> {
  _ShowCartsOnHoldState() : super();

  final GlobalKey<ScaffoldState> _key = GlobalKey();
  List<GlobalKey> cartsOnHoldListItemKeys = [];
  List<GlobalKey> cartProductListItemKeys = [];

  late AppBar appBar;
  // Color cartsOnHoldListViewItemHighlightedColor = Colors.green;
  int highlightedCartsOnHoldListViewItemIndex = 0;

  final ItemScrollController cartsOnHoldListItemScrollController =
      ItemScrollController();
  final ScrollOffsetController cartsOnHoldListItemScrollOffsetController =
      ScrollOffsetController();
  final ItemPositionsListener cartsOnHoldListItemPositionsListener =
      ItemPositionsListener.create();

  // Color cartsOnHoldListViewItemHighlightedColor = Colors.green;
  int highlightedCartProductListViewItemIndex = 0;

  final ItemScrollController cartProductListItemScrollController = ItemScrollController();
  final ScrollOffsetController cartProductListItemScrollOffsetController = ScrollOffsetController();
  final ItemPositionsListener cartProductListItemPositionsListener = ItemPositionsListener.create();

  FocusNode cartsOnHoldListFocusNode = FocusNode();
  FocusNode cartsProductListFocusNode = FocusNode();


  Map<String, dynamic> stockOutwardMap = {};
  String salePositionStartDateShortFormat =
      DateFormat('yyyyMMdd').format(DateTime.now());
  String salePositionStartDateLongFormat =
      DateFormat('ddMMMyyyy').format(DateTime.now());
  String salePositionEndDateShortFormat =
      DateFormat('yyyyMMdd').format(DateTime.now());
  String salePositionEndDateLongFormat =
      DateFormat('ddMMMyyyy').format(DateTime.now());

  @override
  void initState() {
    WidgetsFlutterBinding.ensureInitialized();
    super.initState();
    print('ShowCartsOnHold:initState()');
    print('ShowCartsOnHold:initState:cartsOnHoldList:');
    print(cartsOnHoldList);
    print('ShowCartsOnHold:initState:cartsOnHoldList:Carts:');
    cartsOnHoldList.forEach((cartOnHold) {
      print(cartOnHold);
      print(cartOnHold['cartTotal']);
      print(cartOnHold['cartItemQty']);
      print(cartOnHold['cartProductCount']);
      print(cartOnHold['cartProducts']);
    });

    WidgetsBinding.instance?.addPostFrameCallback((_) {
      print("Build Completed");
      FocusScope.of(context).requestFocus(cartsOnHoldListFocusNode);
    });
  }

  @override
  void dispose() {
    super.dispose();
  }

  // Future scrollToDuplicateItem(int index) async {
  //   duplicateBarCodeItemScrollController.scrollTo(index: index, duration: Duration(seconds: 1));
  // }

  // final itemkey = GlobalKey();

  Future<void> _onEventKey(RawKeyEvent event) async {
    return;
  }

  Future<void> _onCartProductListEventKey(RawKeyEvent event) async {
    return;
  }

  final GlobalKey<AnimatedListState> listKey = GlobalKey<AnimatedListState>();
  final GlobalKey<RefreshIndicatorState> _refreshIndicatorKey =
      new GlobalKey<RefreshIndicatorState>();

  Future scrollToCartsOnHoldListItem(int index) async {
    cartsOnHoldListItemScrollController.scrollTo(
        index: index, duration: Duration(seconds: 1));
    // productBarcodeInputFocusNode.requestFocus();
  }

  @override
  Widget build(BuildContext context) {
    cartsOnHoldListItemKeys =
        List.generate(cartsOnHoldList.length, (index) => GlobalKey());

    // _scrollablePositionedListFocusNode.requestFocus();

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
          'CARTS ON HOLD',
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
              print('Putting Cart on Hold.');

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
              FocusScope.of(context)
                  .requestFocus(cartsOnHoldListFocusNode);

              highlightedCartsOnHoldListViewItemIndex = highlightedCartsOnHoldListViewItemIndex + 1;
              if(highlightedCartsOnHoldListViewItemIndex == cartsOnHoldList.length)
                {
                  highlightedCartsOnHoldListViewItemIndex = 0;
                }
              setState(() {
                scrollToCartsOnHoldListItem(highlightedCartsOnHoldListViewItemIndex);
              });
              print('FocusScope -> Focus ->arrowDown:Handled');
              return KeyEventResult.handled;
            }
            if (event.isKeyPressed(LogicalKeyboardKey.arrowUp)) {
              print('FocusScope:Arrow Key Up Pressed.');
              FocusScope.of(context)
                  .requestFocus(cartsOnHoldListFocusNode);

              highlightedCartsOnHoldListViewItemIndex = highlightedCartsOnHoldListViewItemIndex - 1;
              if(highlightedCartsOnHoldListViewItemIndex == -1)
              {
                highlightedCartsOnHoldListViewItemIndex = cartsOnHoldList.length - 1;
              }
              setState(() {
                scrollToCartsOnHoldListItem(highlightedCartsOnHoldListViewItemIndex);
              });
              print('FocusScope -> Focus ->arrowUp:Handled');
              return KeyEventResult.handled;
            }
            if (event.isKeyPressed(LogicalKeyboardKey.tab)) {
              print('FocusScope -> Focus ->Tab:Handled');
              return KeyEventResult.handled;
            }
            if (event.isKeyPressed(LogicalKeyboardKey.escape)) {
              print('FocusScope -> Focus ->Escape:Handled');
              Navigator.pop(context);
              Navigator.of(context).push<dynamic>(
                  MaterialPageRoute<dynamic>(
                      builder:(BuildContext context){
                        return const POSAndroid();
                      }
                  )
              );
              return KeyEventResult.handled;
            }
            if (event.isKeyPressed(LogicalKeyboardKey.enter) ||
                event.isKeyPressed(LogicalKeyboardKey.numpadEnter)) {

              print('Selected Cart:' + highlightedCartsOnHoldListViewItemIndex.toString());
              print(cartsOnHoldList[highlightedCartsOnHoldListViewItemIndex]);
              dynamic selectedCartOnHold = cartsOnHoldList[highlightedCartsOnHoldListViewItemIndex];
              print('SelectedCart:cartTotal:' + selectedCartOnHold['cartTotal'].toString());
              print('SelectedCart:cartItemQty:' + selectedCartOnHold['cartItemQty'].toString());
              print('SelectedCart:cartProductCount:' + selectedCartOnHold['cartProductCount'].toString());
              print('SelectedCart:cartProducts:');
              print(selectedCartOnHold['cartProducts']);
              posAndroidCartTotal = selectedCartOnHold['cartTotal'];
              posAndroidCartItemQty = selectedCartOnHold['cartItemQty'];
              posAndroidCartProductCount = selectedCartOnHold['cartProductCount'];
              List<dynamic> selectedCartOnHoldProducts = selectedCartOnHold['cartProducts'];

              cartProductMap.clear();

              selectedCartOnHoldProducts.forEach((cartOnHoldProduct){
              posAndroidCartProductMap[cartOnHoldProduct['productCode'].toString()] =
                POSAndroidCartProduct(
                    cartOnHoldProduct['productName'].toString(),
                    cartOnHoldProduct['productCode'].toString(),
                    cartOnHoldProduct['productBarCode'].toString(),
                    cartOnHoldProduct['productPrice'],
                    cartOnHoldProduct['productImageURL'],
                    cartOnHoldProduct['qtyInCart'],
                    cartOnHoldProduct['timeStamp'],
                    cartOnHoldProduct['productCategory'],
                    cartOnHoldProduct['productBrand'],
                );
              });

              print(posAndroidCartProductMap);
              posAndroidCartProductList.clear();
              posAndroidCartProductMap.forEach((key, value) {
                posAndroidCartProductList.add(value);
              });

              print(posAndroidCartProductList);
              print(posAndroidCartTotal);
              print(posAndroidCartItemQty);
              print(posAndroidCartProductCount);
              cartsOnHoldList.removeAt(highlightedCartsOnHoldListViewItemIndex);
              cartsOnHoldCount = cartsOnHoldCount - 1;
              Navigator.pop(context);
              Navigator.of(context).push<dynamic>(
                  MaterialPageRoute<dynamic>(
                      builder:(BuildContext context){
                        return const POSAndroid();
                      }
                  )
              );

              print('FocusScope -> Focus ->Enter:Handled');

              return KeyEventResult.handled;
            }
            return KeyEventResult.ignored;
          },
          child: Scaffold(
            appBar:appBar,
            body: SingleChildScrollView(
              child: Column(
                  children:[

                SizedBox(
                  height: appBar.preferredSize.height * 11,
                  child: RawKeyboardListener(
                    focusNode: cartsOnHoldListFocusNode,
                    onKey: _onEventKey,
                    child:
                    ScrollablePositionedList.builder(
                        itemScrollController:
                            cartsOnHoldListItemScrollController,
                        itemPositionsListener:
                            cartsOnHoldListItemPositionsListener,
                        scrollOffsetController:
                            cartsOnHoldListItemScrollOffsetController,
                        reverse: false,
                        initialScrollIndex: 0,
                        scrollDirection: Axis.vertical,
                        itemCount: cartsOnHoldList.length,
                        itemBuilder: (BuildContext context, int index) {

                          return InkWell(
                              focusColor: Colors.blue,
                              hoverColor: Colors.blue,
                              onTap: () {
                                print('clicked item $index');
                                highlightedCartsOnHoldListViewItemIndex = index;
                                print('Selected Cart:' + highlightedCartsOnHoldListViewItemIndex.toString());
                                print(cartsOnHoldList[highlightedCartsOnHoldListViewItemIndex]);
                                dynamic selectedCartOnHold = cartsOnHoldList[highlightedCartsOnHoldListViewItemIndex];
                                print('SelectedCart:cartTotal:' + selectedCartOnHold['cartTotal'].toString());
                                print('SelectedCart:cartItemQty:' + selectedCartOnHold['cartItemQty'].toString());
                                print('SelectedCart:cartProductCount:' + selectedCartOnHold['cartProductCount'].toString());
                                print('SelectedCart:cartProducts:');
                                print(selectedCartOnHold['cartProducts']);
                                posAndroidCartTotal = selectedCartOnHold['cartTotal'];
                                posAndroidCartItemQty = selectedCartOnHold['cartItemQty'];
                                posAndroidCartProductCount = selectedCartOnHold['cartProductCount'];
                                List<dynamic> selectedCartOnHoldProducts = selectedCartOnHold['cartProducts'];

                                cartProductMap.clear();

                                selectedCartOnHoldProducts.forEach((cartOnHoldProduct){
                                  posAndroidCartProductMap[cartOnHoldProduct['productCode'].toString()] =
                                      POSAndroidCartProduct(
                                        cartOnHoldProduct['productName'].toString(),
                                        cartOnHoldProduct['productCode'].toString(),
                                        cartOnHoldProduct['productBarCode'].toString(),
                                        cartOnHoldProduct['productPrice'],
                                        cartOnHoldProduct['productImageURL'],
                                        cartOnHoldProduct['qtyInCart'],
                                        cartOnHoldProduct['timeStamp'],
                                        cartOnHoldProduct['productCategory'],
                                        cartOnHoldProduct['productBrand'],
                                      );
                                });

                                print(posAndroidCartProductMap);
                                posAndroidCartProductList.clear();
                                posAndroidCartProductMap.forEach((key, value) {
                                  posAndroidCartProductList.add(value);
                                });

                                print(posAndroidCartProductList);
                                print(posAndroidCartTotal);
                                print(posAndroidCartItemQty);
                                print(posAndroidCartProductCount);
                                cartsOnHoldList.removeAt(highlightedCartsOnHoldListViewItemIndex);
                                cartsOnHoldCount = cartsOnHoldCount - 1;
                                Navigator.pop(context);
                                Navigator.of(context).push<dynamic>(
                                    MaterialPageRoute<dynamic>(
                                        builder:(BuildContext context){
                                          return const POSAndroid();
                                        }
                                    )
                                );

                              },
                              child: Container(
                                key: cartsOnHoldListItemKeys[index],
                                margin: const EdgeInsets.all(2.0),
                                decoration: BoxDecoration(
                                    color: (cartsOnHoldListFocusNode.hasFocus &&
                                            highlightedCartsOnHoldListViewItemIndex ==
                                                index)
                                        ? Colors.blue
                                        : Colors.white,
                                    borderRadius: const BorderRadius.all(
                                        Radius.circular(5.0)),
                                    border: Border.all(color: Colors.blueGrey)),
                                child: Column(
                                  children: [
                                    SizedBox(
                                      height: appBar.preferredSize.height * 2,
                                      child:
                                      ListView.builder(
                                      //   ScrollablePositionedList.builder(
                                      //       itemScrollController:
                                      //       cartProductListItemScrollController,
                                      //       itemPositionsListener:
                                      //       cartProductListItemPositionsListener,
                                      //       scrollOffsetController:
                                      //       cartProductListItemScrollOffsetController,
                                      reverse: false,
                                      scrollDirection: Axis.horizontal,
                                      itemCount: cartsOnHoldList[index]['cartProducts'].length,
                                      itemBuilder: (BuildContext context, int cartProductindex) {
                                        return Container(
                                          height: appBar.preferredSize.height * 1,
                                            width: MediaQuery.of(context).size.width / 4,
                                            // key: cartProductListItemKeys[cartProductindex],
                                            margin: const EdgeInsets
                                                .all(2.0),
                                            decoration: BoxDecoration(
                                              color:Colors.white,
                                                borderRadius: const BorderRadius
                                                    .all(
                                                    Radius.circular(
                                                        5.0)),
                                                border: Border.all(
                                                    color: Colors
                                                        .blueGrey)),
                                              child: Padding(
                                                padding: const EdgeInsets.all(8.0),
                                                child: Container(
                                                  //margin: new EdgeInsets.only(left: 46.0),
                                                  decoration: BoxDecoration(
                                                    shape: BoxShape.rectangle,
                                                    borderRadius:
                                                    BorderRadius.circular(8.0),
                                                    image: DecorationImage(
                                                      image: NetworkImage(cartsOnHoldList[index]['cartProducts'][cartProductindex]['productImageURL']),
                                                      fit: BoxFit.contain,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            );
                                        }
                                      ),
                                    ),
                                    SizedBox(
                                      height: appBar.preferredSize.height * 1,
                                      child:
                                      Row(
                                        children: [
                                          Expanded(
                                            flex: 2,
                                            child: Padding(
                                              padding:
                                              const EdgeInsets
                                                  .all(2.0),
                                              child: Container(
                                                decoration: BoxDecoration(
                                                    shape: BoxShape
                                                        .rectangle,
                                                    borderRadius:
                                                    BorderRadius
                                                        .circular(
                                                        4.0),
                                                    border: Border.all(
                                                        color: Colors
                                                            .black),
                                                    color:
                                                    Colors.grey),
                                                child: Center(
                                                  child: FittedBox(
                                                    fit: BoxFit
                                                        .contain,
                                                    child: Text(
                                                      cartsOnHoldList[
                                                      index]
                                                      [
                                                      'cartProductCount']
                                                          .toString(),
                                                      style:
                                                      const TextStyle(
                                                        fontFamily:
                                                        'Montserrat',
                                                        color: Colors
                                                            .black,
                                                        fontWeight:
                                                        FontWeight
                                                            .bold,
                                                        fontSize:
                                                        36.0,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                          Expanded(
                                            flex: 2,
                                            child: Padding(
                                              padding:
                                                  const EdgeInsets
                                                      .all(2.0),
                                              child: Container(
                                                decoration: BoxDecoration(
                                                    shape: BoxShape
                                                        .rectangle,
                                                    borderRadius:
                                                        BorderRadius
                                                            .circular(
                                                                4.0),
                                                    border: Border.all(
                                                        color: Colors
                                                            .black),
                                                    color:
                                                        Colors.grey),
                                                child: Center(
                                                  child: FittedBox(
                                                    fit: BoxFit
                                                        .contain,
                                                    child: Text(
                                                      cartsOnHoldList[index]['cartItemQty'].toStringAsFixed(2),
                                                      style:
                                                          const TextStyle(
                                                        fontFamily:
                                                            'Montserrat',
                                                        color: Colors
                                                            .black,
                                                        fontWeight:
                                                            FontWeight
                                                                .bold,
                                                        fontSize:
                                                            36.0,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),

                                          Expanded(
                                            flex: 2,
                                            child: Padding(
                                              padding:
                                                  const EdgeInsets
                                                      .all(2.0),
                                              child: Container(
                                                decoration: BoxDecoration(
                                                    shape: BoxShape
                                                        .rectangle,
                                                    borderRadius:
                                                        BorderRadius
                                                            .circular(
                                                                4.0),
                                                    border: Border.all(
                                                        color: Colors
                                                            .black),
                                                    color:
                                                        Colors.grey),
                                                child: Center(
                                                  child: FittedBox(
                                                    fit: BoxFit
                                                        .contain,
                                                    child: Text(
                                                      '\u20B9' + cartsOnHoldList[index]['cartTotal'].toStringAsFixed(2) + '/-',
                                                      style:
                                                          const TextStyle(
                                                        fontFamily:
                                                            'Montserrat',
                                                        color: Colors
                                                            .black,
                                                        fontWeight:
                                                            FontWeight
                                                                .bold,
                                                        fontSize:
                                                            36.0,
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
                                  ],
                                ),
                              ));
                        }),
                  ),
                ),
                ]
                // ListView.builder(
                //     itemCount: cartProducts.length,
                //     itemBuilder: (BuildContext context, int index)
              ),
            ),
          ),
        ));
  }
}
