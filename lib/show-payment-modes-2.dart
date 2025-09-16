import 'package:ansimart/point-of-sale-android-ver3.dart';
import 'package:ansimart/point-of-sale/pos-android.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:just_audio/just_audio.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';

List<String>  paymentModeList = ['CASH', 'BANK-CARD', 'FOOD-CARD', 'UPI', 'CREDIT'];


class ShowPaymentModes extends StatefulWidget {
  final String title = "KIRANAWALA";

  const ShowPaymentModes({super.key});


  @override
  _ShowPaymentModesState createState() => _ShowPaymentModesState();
}

class _ShowPaymentModesState extends State<ShowPaymentModes> {
  _ShowPaymentModesState() : super();

  final GlobalKey<ScaffoldState> _key = GlobalKey();
  List<GlobalKey> paymentModeItemKeys = [];
  List<FocusNode> _focusNodes = [];

  late AppBar appBar;
  Color highlightedPaymentModeListViewItemColor = Colors.green;
  int highlightedPaymentModeListViewItemIndex = 0;


  final ItemScrollController paymentModeItemScrollController = ItemScrollController();
  final ScrollOffsetController paymentModeItemScrollOffsetController = ScrollOffsetController();
  final ItemPositionsListener paymentModeItemPositionsListener = ItemPositionsListener.create();

  FocusNode paymentModeListFocusNode = FocusNode();


  @override
  void initState() {
    WidgetsFlutterBinding.ensureInitialized();
    super.initState();

    WidgetsBinding.instance?.addPostFrameCallback((_) {
      // do something
      print("Build Completed");
      FocusScope.of(context).requestFocus(paymentModeListFocusNode);
    });
  }

  @override
  void dispose() {
    super.dispose();
  }

  Future scrollToPaymentMode(int index) async {
    paymentModeItemScrollController.scrollTo(index: index, duration: Duration(seconds: 1));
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

  List<FocusNode> paymentModeFocusNodes = [];

  @override
  Widget build(BuildContext context) {

    paymentModeItemKeys = List.generate(paymentModeList.length, (index) => GlobalKey());

    paymentModeFocusNodes = List.generate(paymentModeList.length, (index) => FocusNode());

    // _scrollablePositionedListFocusNode.requestFocus();


    appBar = AppBar(
      automaticallyImplyLeading: false,
      leading: IconButton(
        icon:Icon(Icons.keyboard_backspace_rounded),
        onPressed: (){
          Navigator.of(context).pop(null);
          Navigator.of(context).push<dynamic>(MaterialPageRoute<dynamic>(builder:(BuildContext context){
            return POSAndroid();
          }));
        },
      ),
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
            // color: Colors.black,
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
    return
      FocusScope(
      autofocus: true,
        child:
        Focus(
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
              if(paymentModeListFocusNode.hasFocus)
                {
                  print('FocusScope:_scrollablePositionedListFocusNode.hasFocus:' + paymentModeListFocusNode.hasFocus.toString());
                  if (paymentModeList.length > 0)
                  {
                    highlightedPaymentModeListViewItemIndex = highlightedPaymentModeListViewItemIndex + 1;
                    if (highlightedPaymentModeListViewItemIndex == paymentModeList.length) {
                      highlightedPaymentModeListViewItemIndex = 0;
                    }
                    // cartProductsListViewFocusNode.requestFocus();
                    setState(() {
                      scrollToPaymentMode(highlightedPaymentModeListViewItemIndex);
                    });
                  }
                }
              else
                {
                  if (paymentModeList.length > 0)
                  {
                    FocusScope.of(context).requestFocus(paymentModeListFocusNode);

                    setState(() {
                      highlightedPaymentModeListViewItemIndex = 0;
                      scrollToPaymentMode(highlightedPaymentModeListViewItemIndex);
                    });
                  }
                }
              print('FocusScope -> Focus ->arrowDown:Handled');
              return KeyEventResult.handled;
            }
            if (event.isKeyPressed(LogicalKeyboardKey.arrowUp)) {
              print('FocusScope:Arrow Key Up Pressed.');
              if(paymentModeListFocusNode.hasFocus)
              {
                print('FocusScope:_scrollablePositionedListFocusNode.hasFocus:' + paymentModeListFocusNode.hasFocus.toString());
                if (paymentModeList.length > 0)
                {
                  highlightedPaymentModeListViewItemIndex = highlightedPaymentModeListViewItemIndex - 1;
                  if (highlightedPaymentModeListViewItemIndex < 0) {
                    highlightedPaymentModeListViewItemIndex = paymentModeList.length - 1;
                  }
                  setState(() {
                    scrollToPaymentMode(highlightedPaymentModeListViewItemIndex);
                  });
                }
              }
              else
                {
                  if (paymentModeList.length > 0)
                  {
                    paymentModeListFocusNode.unfocus();
                    FocusScope.of(context).requestFocus(paymentModeListFocusNode);

                    highlightedPaymentModeListViewItemIndex = paymentModeList.length - 1;
                    setState(() {
                      scrollToPaymentMode(highlightedPaymentModeListViewItemIndex);
                    });
                  }
                }

              print('FocusScope -> Focus ->arrowUp:Handled');
              return KeyEventResult.handled;
            }
            if (event.isKeyPressed(LogicalKeyboardKey.tab)) {
              print('FocusScope -> Focus -> Tab -> Captured');
              if(paymentModeListFocusNode.hasFocus)
              {
                print('FocusScope:_scrollablePositionedListFocusNode.hasFocus:' + paymentModeListFocusNode.hasFocus.toString());
                if (paymentModeList.length > 0)
                {
                  highlightedPaymentModeListViewItemIndex = highlightedPaymentModeListViewItemIndex + 1;
                  if (highlightedPaymentModeListViewItemIndex == paymentModeList.length) {
                    highlightedPaymentModeListViewItemIndex = 0;
                  }
                  // cartProductsListViewFocusNode.requestFocus();
                  setState(() {
                    scrollToPaymentMode(highlightedPaymentModeListViewItemIndex);
                  });
                }
              }
              else
              {
                if (paymentModeList.length > 0)
                {
                  FocusScope.of(context).requestFocus(paymentModeListFocusNode);

                  setState(() {
                    highlightedPaymentModeListViewItemIndex = 0;
                    scrollToPaymentMode(highlightedPaymentModeListViewItemIndex);
                  });
                }
              }
              print('FocusScope -> Focus ->Tab -> Handled');
              return KeyEventResult.handled;
            }
            if (event.isKeyPressed(LogicalKeyboardKey.escape)) {
              print('FocusScope -> Focus ->Escape:Handled');
              // print('FocusScope:_scrollablePositionedListFocusNode.hasFocus:' + duplicateBarCodeProductListFocusNode.hasFocus.toString());
              Navigator.of(context).pop(null);
              return KeyEventResult.handled;
            }
            if (event.isShiftPressed && event.isKeyPressed(LogicalKeyboardKey.tab)) {
              print('FocusScope -> Focus -> Shift : Captured');
              // print('FocusScope:_scrollablePositionedListFocusNode.hasFocus:' + duplicateBarCodeProductListFocusNode.hasFocus.toString());
              // Navigator.of(context).pop(null);
              return KeyEventResult.handled;
            }
            if (event.isKeyPressed(LogicalKeyboardKey.enter) || event.isKeyPressed(LogicalKeyboardKey.numpadEnter)) {
              print('FocusScope -> Focus ->Enter:Handled');
              print(highlightedPaymentModeListViewItemIndex);
              print('Selected Payment Mode:' + paymentModeList[highlightedPaymentModeListViewItemIndex]);
              selectedPaymentModeIndex = highlightedPaymentModeListViewItemIndex;
              WidgetsBinding.instance.focusManager.primaryFocus?.unfocus();
              Navigator.of(context).pop(selectedPaymentModeIndex);

              // print(barCodeSearchResults[highlightedDuplicateListViewItemIndex]);
              // print(barCodeSearchResults[highlightedDuplicateListViewItemIndex].productName);
              // print(barCodeSearchResults[highlightedDuplicateListViewItemIndex].productPrice);
              // print(barCodeSearchResults[highlightedDuplicateListViewItemIndex].productID);
              // Navigator.of(context).pop(barCodeSearchResults[highlightedDuplicateListViewItemIndex]);

              return KeyEventResult.handled;
            }
            if(event.isKeyPressed(LogicalKeyboardKey.numpad3))
              {
                print('FocusScope -> Focus ->Digit 3 :Captured');
                print('FocusScope -> Focus ->Digit 3 :Handled');
                return KeyEventResult.handled;
              }
            return KeyEventResult.ignored;
          },
        child: WillPopScope(
          onWillPop: ()async{
            Navigator.of(context).pop(null);
            Navigator.of(context).push<dynamic>(MaterialPageRoute<dynamic>(builder:(BuildContext context){
              return POSAndroid();
            }));
            return true;
          },
          child: Scaffold(
            appBar:appBar,
            body: Column(
              mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
              SizedBox(
                height: appBar.preferredSize.height * 12,
                child: RawKeyboardListener
                (
                focusNode:paymentModeListFocusNode,
                onKey: _onEventKey,
                  child: ScrollablePositionedList.builder(
                      itemScrollController: paymentModeItemScrollController,
                      itemPositionsListener: paymentModeItemPositionsListener,
                      scrollOffsetController: paymentModeItemScrollOffsetController,
                      reverse: false,
                      initialScrollIndex: 0,
                      scrollDirection: Axis.vertical,
                      itemCount: paymentModeList.length,
                      itemBuilder: (BuildContext context, int index) {
                        return InkWell(
                            focusColor: Colors.blue,
                            hoverColor: Colors.blue,
                            onTap: (){
                              print('Selected Payment Mode:' + paymentModeList[index]);
                              selectedPaymentModeIndex = index;
                              Navigator.of(context).pop(selectedPaymentModeIndex);
                            },
                            child:
                            Container(
                              key: paymentModeItemKeys[index],
                              margin: const EdgeInsets.all(2.0),
                              decoration: BoxDecoration(
                                  // color: (highlightedListViewItemIndex == index)
                                  //     ? listViewItemHighlightedColor
                                  //     : Colors.grey,
                                  color:(paymentModeListFocusNode.hasFocus && highlightedPaymentModeListViewItemIndex == index) ? Colors.blue:Colors.white,
                                  borderRadius:
                                      const BorderRadius.all(Radius.circular(5.0)),
                                  border: Border.all(color: Colors.blueGrey)),
                              child: Column(
                                children: [
                                  SizedBox(
                                    height: 120,
                                    child: Row(
                                      children: <Widget>[                                                                           Expanded(
                                          flex: 8,
                                          child: Column(children: <Widget>[
                                            Expanded(
                                              flex: 2,
                                              child: Center(
                                                child: Text(
                                                    paymentModeList[index].toString().toUpperCase(),
                                                  maxLines: 3,
                                                  style: const TextStyle(
                                                      color: Colors.black,
                                                      fontSize: 24.0,
                                                      fontWeight: FontWeight.bold,
                                                      fontFamily: "Montserrat"),
                                                ),
                                              ),
                                            ),
                                          ]),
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
          // ListView.builder(
          //     itemCount: cartProducts.length,
          //     itemBuilder: (BuildContext context, int index)
            ]),
          ),
        ),
      ),
    );
  }
}
