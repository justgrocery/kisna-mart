import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'add-payment.dart';
import 'package:ansimart/add-supplier-invoice-id.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';
import 'package:ansimart/add-grn-step-1.dart';
import 'package:ansimart/add-supplier.dart';
import 'package:ansimart/main.dart';
import 'package:intl/intl.dart';
// class Category {
//   const Category(this.categoryId, this.categoryName);    
//     final String categoryId;
//     final String categoryName;    
// }

class AddPaymentSelectPaymentMode extends StatefulWidget {
  const AddPaymentSelectPaymentMode({super.key});

  @override
  _AddPaymentSelectPaymentModeState createState() => _AddPaymentSelectPaymentModeState();
}

class _AddPaymentSelectPaymentModeState extends State<AddPaymentSelectPaymentMode> {

FocusNode paymentModeListFocusNode = FocusNode();

final ItemScrollController paymentModeListItemScrollController = ItemScrollController();
final ScrollOffsetController paymentModeListScrollOffsetController = ScrollOffsetController();
final ItemPositionsListener paymentModeListItemPositionsListener = ItemPositionsListener.create();
int highlightedPaymentModeListItemIndex = 0;


  @override
  void initState() {
    WidgetsFlutterBinding.ensureInitialized();

    super.initState();
    WidgetsBinding.instance?.addPostFrameCallback((_) {
      // do something
      // print("Build Completed");
      FocusScope.of(context).requestFocus(paymentModeListFocusNode);
    });
  }

Future<void> _onEventKey(RawKeyEvent event) async {
  return;
}

Future scrollToPaymentModeListViewItem(int index) async {
  paymentModeListItemScrollController.scrollTo(
      index: index, duration: Duration(seconds: 1));
  // productBarcodeInputFocusNode.requestFocus();
}

  @override
  Widget build(BuildContext context) {
    AppBar appBar =  AppBar(
      automaticallyImplyLeading: false,
      centerTitle: true,
      title: Container(
        margin: const EdgeInsets.all(2.0),
        child: Text(
          'SUPPLIERS',
          style: const TextStyle(
            fontFamily: 'Montserrat',
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 30.0,
          ),
        ),
      ),
    );
      return FocusScope(
          autofocus: true,
          child: Focus(
            autofocus: true,
            canRequestFocus: true,
            onKey: (data, event) {
              if (event.isKeyPressed(LogicalKeyboardKey.arrowDown)) {
                // print('FocusScope:Arrow Keyf Down Pressed.');
                if (paymentModeListFocusNode.hasFocus) {
                  // print(
                  //     'FocusScope:_scrollablePositionedListFocusNode.hasFocus:' +
                  //         _scrollablePositionedListFocusNode.hasFocus
                  //             .toString());
                  if (paymentModes.length > 0) {
                    highlightedPaymentModeListItemIndex =
                        highlightedPaymentModeListItemIndex + 1;
                    if (highlightedPaymentModeListItemIndex == paymentModes.length) {
                      highlightedPaymentModeListItemIndex = 0;
                    }
                    // cartProductsListViewFocusNode.requestFocus();
                    setState(() {
                      scrollToPaymentModeListViewItem(highlightedPaymentModeListItemIndex);
                    });
                  }
                }
                else {
                  // _scrollablePositionedListFocusNode.requestFocus();
                  if (paymentModes.length > 0) {
                    FocusScope.of(context).requestFocus(
                        paymentModeListFocusNode);

                    setState(() {
                      highlightedPaymentModeListItemIndex = 0;
                      scrollToPaymentModeListViewItem(highlightedPaymentModeListItemIndex);
                    });
                  }
                }
                // print('FocusScope -> Focus ->arrowDown:Handled');
                // _refreshIndicatorKey.currentState!.show();
                return KeyEventResult.handled;
              }
              if (event.isKeyPressed(LogicalKeyboardKey.arrowUp)) {
                print('FocusScope:Arrow Keyf Up Pressed.');
                if (paymentModeListFocusNode.hasFocus) {
                  // print(
                  //     'FocusScope:_scrollablePositionedListFocusNode.hasFocus:' +
                  //         _scrollablePositionedListFocusNode.hasFocus
                  //             .toString());
                  if (paymentModes.length > 0) {
                    highlightedPaymentModeListItemIndex =
                        highlightedPaymentModeListItemIndex - 1;
                    if (highlightedPaymentModeListItemIndex < 0) {
                      highlightedPaymentModeListItemIndex =
                          paymentModes.length - 1;
                    }
                    setState(() {
                      scrollToPaymentModeListViewItem(
                          highlightedPaymentModeListItemIndex);
                    });
                  }

                  // if (paymentModes.length > 0) {
                  //   highlightedPaymentModeListItemIndex =
                  //       highlightedPaymentModeListItemIndex - 1;
                  //   if (highlightedPaymentModeListItemIndex == 0) {
                  //     highlightedPaymentModeListItemIndex = paymentModes.length - 1;
                  //   }
                  //   // cartProductsListViewFocusNode.requestFocus();
                  //   setState(() {
                  //     scrollToPaymentModeListViewItem(highlightedPaymentModeListItemIndex);
                  //   });
                  // }
                }
                else {
                  // _scrollablePositionedListFocusNode.requestFocus();
                  if (paymentModes.length > 0) {
                    FocusScope.of(context).requestFocus(
                        paymentModeListFocusNode);

                    setState(() {
                      highlightedPaymentModeListItemIndex = 0;
                      scrollToPaymentModeListViewItem(highlightedPaymentModeListItemIndex);
                    });
                  }
                }
                // print('FocusScope -> Focus ->arrowDown:Handled');
                // _refreshIndicatorKey.currentState!.show();
                return KeyEventResult.handled;
              }
              if (event.isKeyPressed(LogicalKeyboardKey.escape)) {
                print('FocusScope -> Focus ->Escape:Handled');

                if (paymentModeListFocusNode.hasFocus) {

                  if (paymentModes.length > 0) {
                    highlightedPaymentModeListItemIndex = 0;

                    setState(() {
                      scrollToPaymentModeListViewItem(highlightedPaymentModeListItemIndex);
                    });
                  }
                }
                // _refreshIndicatorKey.currentState!.show();
                return KeyEventResult.handled;
              }
              if (event.isKeyPressed(LogicalKeyboardKey.enter) ||
                  event.isKeyPressed(LogicalKeyboardKey.numpadEnter)) {

                paymentMode = paymentModes[highlightedPaymentModeListItemIndex];
                print('Add Payment -> Select Payment Mode -> selectedPaymentMode ' + paymentMode);

                focusGRNStockInwardAmountButtonNode = false;
                focusGRNSupplierNameButtonNode = false;
                focusGRNStockInwardDateButtonNode = false;
                focusPaymentModeButtonNode = false;
                focusConfirmGRNDetailsButtonNode = true;

                Navigator.pop(context);
                Navigator.of(context).push<dynamic>(MaterialPageRoute<dynamic>(builder: (BuildContext context){
                  return AddPayment();
                }
                ));
                  return KeyEventResult.handled;
                }

              return KeyEventResult.ignored;
            },
            child:
            Scaffold(
              appBar: AppBar(
              automaticallyImplyLeading: false,
              actions: [
                IconButton(
                  icon:Icon(Icons.add_box_sharp),
                  onPressed:(){
                    print('Add New Supplier');
                    Navigator.of(context).pop(null);
                    Navigator.of(context).push<dynamic>(
                      MaterialPageRoute<dynamic>(
                        builder: (BuildContext context){
                          return AddSupplier();
                        }
                      )
                    );
                  },
                  )
              ],
              leading: IconButton(
                icon: Icon(Icons.keyboard_backspace),
                tooltip: 'Go Back',
                onPressed: () {
                  focusGRNStockInwardAmountButtonNode = false;
                  focusGRNSupplierNameButtonNode = false;
                  focusGRNStockInwardDateButtonNode = false;
                  focusPaymentModeButtonNode = false;
                  focusConfirmGRNDetailsButtonNode = true;


                  Navigator.of(context).pop(null);
                  Navigator.of(context).push<dynamic>(
                      MaterialPageRoute<dynamic>(
                          builder: (BuildContext context)
                          {
                            return const AddPayment();
                          }));
                },
              ),
            ),
              body:
              Builder(
                builder: (context) {
                  return Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                    SizedBox(
                      height: (MediaQuery.of(context).size.height - (appBar.preferredSize.height * 3)),
                      child: RawKeyboardListener
                        (
                        focusNode: paymentModeListFocusNode,
                        onKey: _onEventKey,
                        child: ScrollablePositionedList.builder(
                            itemScrollController: paymentModeListItemScrollController,
                            itemPositionsListener: paymentModeListItemPositionsListener,
                            scrollOffsetController: paymentModeListScrollOffsetController,
                            reverse: false,
                            initialScrollIndex: 0,
                            scrollDirection: Axis.vertical,
                            itemCount: paymentModes.length,
                            itemBuilder: (BuildContext context, int index) {
                              return InkWell(
                                focusColor: Colors.blue,
                                hoverColor: Colors.blue,
                                onTap: (){
                                  print('clicked item $index');
                                  highlightedPaymentModeListItemIndex = index;
                                  FocusScope.of(context).requestFocus(paymentModeListFocusNode);
                                  setState(() {

                                  });
                                },
                                onDoubleTap: (){
                                  print('clicked item $index');
                                  highlightedPaymentModeListItemIndex = index;
                                  paymentMode = paymentModes[highlightedPaymentModeListItemIndex];
                                  print('Add GRN -> Select Supplier -> SelectGRNSupplier -> paymentReceiver :' + paymentReceiver);

                                  focusGRNStockInwardAmountButtonNode = false;
                                  focusGRNSupplierNameButtonNode = false;
                                  focusGRNStockInwardDateButtonNode = false;
                                  focusPaymentModeButtonNode = false;
                                  focusConfirmGRNDetailsButtonNode = true;

                                  Navigator.pop(context);
                                  Navigator.of(context).push<dynamic>(
                                      MaterialPageRoute(
                                          builder: (BuildContext context) {
                                            return AddPayment();
                                          }));
                                },
                                child:
                                SizedBox(
                                  height:appBar.preferredSize.height,
                                  child: Container(
                                    margin: const EdgeInsets.all(2.0),
                                    decoration: BoxDecoration(
                                        color: (highlightedPaymentModeListItemIndex == index && paymentModeListFocusNode.hasFocus)
                                            ? Colors.lightGreen:Colors.blue,
                                        // color:(_scrollablePositionedListFocusNode.hasFocus && highlightedListViewItemIndex == index) ? Colors.blue:Colors.white,
                                        borderRadius:
                                        const BorderRadius.all(Radius.circular(5.0)),
                                        border: Border.all(color: Colors.blueGrey)),
                                    child: SizedBox(
                                      height: appBar.preferredSize.height,
                                      child: Row(
                                        children: <Widget>[
                                          Expanded(
                                            flex: 8,
                                            child: Column(children: <Widget>[
                                              Expanded(
                                                flex: 2,
                                                child: Center(
                                                  child: Text(
                                                paymentModes[index]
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
                                            ]),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            }),
                      ),
                    ),
                  ]);
                },
              ),
            ),
          ));
    }
  }
