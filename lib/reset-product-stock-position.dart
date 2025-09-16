import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:just_audio/just_audio.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:intl/intl.dart';
import 'package:ansimart/show-category-products-2.dart';
import 'package:ansimart/stock-position-live.dart';

import 'main.dart';
import 'point-of-sale.dart';

class ResetProductStockPosition extends StatefulWidget {
  final String title = "KIRANAWALA";

  const ResetProductStockPosition({super.key});

  @override
  _ResetProductStockPositionState createState() => _ResetProductStockPositionState();
}

class _ResetProductStockPositionState extends State<ResetProductStockPosition> {
  _ResetProductStockPositionState() : super();

  final GlobalKey<ScaffoldState> _key = GlobalKey();

  late AppBar appBar;
  Color listViewItemHighlightedColor = Colors.green;
  Color highlightedDuplicateListViewItemColor = Colors.green;
  int highlightedListViewItemIndex = 0;
  int highlightedDuplicateListViewItemIndex = 0;

  FocusNode noBarCodeProductPriceInputFocusNode = new FocusNode();
  FocusNode noBarCodeTextFormFieldFocusNode = new FocusNode();

  FocusNode confirmProductStockPositionResetNoButtonFocusNode = new FocusNode();
  FocusNode confirmProductStockPositionResetYesButtonFocusNode = new FocusNode();
  String noBarCodeProductPriceInput = '0.0';

  TextEditingController noBarCodeProductPriceInputTextEditingController = new TextEditingController();

  playSound() async {
    final player = AudioPlayer();
    final duration = await player.setAsset('button-14.mp3');
    player.play();
  }

  @override
  void initState() {
    WidgetsFlutterBinding.ensureInitialized();
    super.initState();

    print('ResetProductStockPosition -> Product Details -> (See Below)');
    print(stockPositionProductSKUToUpdate);
    print(stockPositionProductToUpdate);
    // stockPositionProductDetails? stockPositionItemToReset = stockPositionMap[stockPositionProductSKUToUpdate];
    print('SKU:' + stockPositionProductToUpdate.productSKU.toString());
    print('Name:' + stockPositionProductToUpdate.productName.toString());
    print('PRICE:' + stockPositionProductToUpdate.productPrice.toString());

    productStockPositionResetInProgress = true;

    FirebaseDatabase
        .instance
        .ref()
        .child('stores')
        .child('KIRANAWALA_STORE_11')
        .child('stockPosition')
        .child(stockPositionProductSKUToUpdate.toString())
    // 'stores/' + 'KIRANAWALA_STORE_11' +  '/stockPosition/' + stockPositionProductSKUToUpdate.toString())
        .update({
                  'stockInwardTillDate':0,
                  'stockOutwardTillDate':0,
                  'recentStockPositionResetDate':DateFormat('dd-MMM-yyyy').format(DateTime.now()),
                  'recentStockPositionResetTime':DateFormat('HH:mm:ss:SSS').format(DateTime.now()),
                  'recentStockPositionResetTimeStamp':DateFormat('dd-MMM-yyyy:HH:mm:ss:SSS').format(DateTime.now()),
                  'recentStockPositionResetTimeAsMilliSecondsSinceEpoch':DateTime.now().millisecondsSinceEpoch,
                  'recentStockOutwardTimeAsMilliSecondsSinceEpoch': 0,
                  'recentStockOutwardDate':'N/A',
                  'recentStockOutwardTime':'N/A',
                  'recentStockOutwardTimeStamp':'N/A',
                })
        .then((dynamic value){
      print('Stock Position Reset Successful');
      print('Updating Stock Position Reset History Now.');
      // stockPositionProductToUpdate = stockPositionCategoryProductMap[stockPositionProductSKUToUpdate]!;
      print(stockPositionProductSKUToUpdate);
      print(stockPositionProductToUpdate);
          FirebaseDatabase
              .instance
              // .ref('stores/' + 'KIRANAWALA_STORE_11' +  '/stockPosition/' + stockPositionProductSKUToUpdate.toString() + '/stockPositionResetHistory/' + DateTime.now().millisecondsSinceEpoch.toString())
              .ref()
              .child('stores')
              .child('KIRANAWALA_STORE_11')
               .child('stockPosition')
               .child(stockPositionProductSKUToUpdate.toString())
                .child('stockPositionResetHistory')
                .child(DateTime.now().millisecondsSinceEpoch.toString())
              .set({
                'stockInwardTillDate':0,
                'stockOutwardTillDate':0,
                'recentStockPositionResetDate':DateFormat('dd-MMM-yyyy').format(DateTime.now()),
                'recentStockPositionResetTime':DateFormat('HH:mm:ss:SSS').format(DateTime.now()),
                'recentStockPositionResetTimeStamp':DateFormat('dd-MMM-yyyy:HH:mm:ss:SSS').format(DateTime.now()),
                'recentStockOutwardTimeAsMilliSecondsSinceEpoch':0,
                'recentStockOutwardDate':'N/A',
                'recentStockOutwardTime':'N/A',
                'recentStockOutwardTimeStamp':'N/A'
              })
              .then((dynamic value){
                  print('Stock Position Reset History Update Successful');
                  productStockPositionResetInProgress = false;
                  print('Go Back & Show Latest Stock Position');
                  // stockPositionProductToUpdate = stockPositionCategoryProductMap[stockPositionProductSKUToUpdate]!;
                  print(stockPositionProductSKUToUpdate);
                  print(stockPositionProductToUpdate);

                  stockPositionProductToUpdate.productStockInwardTillDate = 0;
                  stockPositionProductToUpdate.productStockOutwardTillDate = 0;
                  stockPositionProductToUpdate.productRecentStockPositionResetDate = DateFormat('dd-MMM-yyyy').format(DateTime.now());
                  stockPositionProductToUpdate.productRecentStockPositionResetTime = DateFormat('HH:mm:ss:SSS').format(DateTime.now());
                  stockPositionProductToUpdate.productRecentStockOutwardTimeAsMilliSecondsSinceEpoch = 0;
                  stockPositionProductToUpdate.productRecentStockOutwardDate = 'N/A';
                  stockPositionProductToUpdate.productRecentStockOutwardTime = 'N/A';
                  stockPositionProductToUpdate.productRecentStockOutwardTimeStamp = 'N/A';

                  stockPositionCategoryProductMap[stockPositionProductSKUToUpdate] = stockPositionProductToUpdate!;
                  stockPositionCategoryProductsSearchResultsMap[stockPositionProductSKUToUpdate] = stockPositionProductToUpdate!;


                  // stockPositionCategoryProductMap.remove(
                  //     int.parse(
                  //         imProductSearchResult.productID
                  //             .toString()));
                  // stockPositionCategoryProductsSearchResultsMap
                  //     .remove(int.parse(
                  //     imProductSearchResult.productID
                  //         .toString()));

                  print(
                      'stockPositionCategoryProductMap Size :' +
                          stockPositionCategoryProductMap
                              .length.toString());
                  print(
                      'stockPositionCategoryProductSearchResultsMap Size :' +
                          stockPositionCategoryProductsSearchResultsMap
                              .length.toString());
                  // print('stockPositionCategoryProductSearchList Size :' + stockPositionCategoryProductsSearchResultList.length.toString());

                  // stockPositionCategoryProductMap[int
                  //     .parse(
                  //     imProductSearchResult.productID
                  //         .toString())] =
                  //     stockPositionProductToUpdate;
                  // stockPositionCategoryProductsSearchResultsMap[int
                  //     .parse(
                  //     imProductSearchResult.productID
                  //         .toString())] =
                  //     stockPositionProductToUpdate;
                  //
                  // print(
                  //     'stockPositionCategoryProductMap Size :' +
                  //         stockPositionCategoryProductMap
                  //             .length.toString());
                  // print(
                  //     'stockPositionCategoryProductSearchResultsMap Size :' +
                  //         stockPositionCategoryProductsSearchResultsMap
                  //             .length.toString());
                  // print('stockPositionCategoryProductSearchMap Size :' + stockPositionCategoryProductsSearchResultList.length.toString());

                  stockPositionCategoryProductList = [];
                  stockPositionCategoryProductsSearchResultList =
                  [];

                  stockPositionCategoryProductMap
                      .forEach((key, value) {
                    stockPositionCategoryProductList.add(
                        value);
                  });

                  stockPositionCategoryProductsSearchResultsMap
                      .forEach((key, value) {
                    stockPositionCategoryProductsSearchResultList
                        .add(value);
                  });

                  print(
                      'stockPositionCategoryProductMap Size :' +
                          stockPositionCategoryProductMap
                              .length.toString());
                  print(
                      'stockPositionCategoryProductSearchResultsMap Size :' +
                          stockPositionCategoryProductsSearchResultsMap
                              .length.toString());

                  stockPositionCategoryProductsSearchResultList
                      .sort((dynamic a, dynamic b) {
                    return (a.productName).compareTo(
                        b.productName);
                  });

                  Navigator.of(context).pop();
                  // Navigator.of(context).push<dynamic>(
                  //   MaterialPageRoute(builder: (context){
                  //     return ShowCategoryProducts();
                  //   }));

              }).catchError((dynamic error){
                print('Exception thrown while updating stock Position Reset History');
                print(error.toString());
                print('Stock Position Reset History Update UnSuccessful:');
              });
          }).catchError((dynamic error){
            print('Exception thrown while updating stock Position');
            print(error.toString());
            print('Stock Position Resest UnSuccessful:');
          });
    // playSound();
    WidgetsBinding.instance?.addPostFrameCallback((_) {
      // do something
      print("Build Completed");
      FocusScope.of(context).requestFocus(confirmProductStockPositionResetNoButtonFocusNode);
    });
  }

  @override
  void dispose() {
    // ServicesBinding.instance.keyboard.removeHandler(_onKey);
    super.dispose();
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
    return
      FocusScope(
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
        if (confirmProductStockPositionResetYesButtonFocusNode.hasFocus) {
          FocusScope.of(context).requestFocus(
              confirmProductStockPositionResetNoButtonFocusNode);
        }
        if (confirmProductStockPositionResetNoButtonFocusNode.hasFocus) {
          FocusScope.of(context).requestFocus(
              confirmProductStockPositionResetYesButtonFocusNode);
        }
        setState(() {

        });
        print('FocusScope -> Focus ->arrowDown:Handled');
        return KeyEventResult.handled;
      }
      if (event.isKeyPressed(LogicalKeyboardKey.arrowUp)) {
        print('FocusScope:Arrow Key Up Pressed.');
        if (confirmProductStockPositionResetYesButtonFocusNode.hasFocus) {
          FocusScope.of(context).requestFocus(
              confirmProductStockPositionResetNoButtonFocusNode);
        }
        if (confirmProductStockPositionResetNoButtonFocusNode.hasFocus) {
          FocusScope.of(context).requestFocus(
              confirmProductStockPositionResetYesButtonFocusNode);
        }
        setState(() {

        });
        print('FocusScope -> Focus ->arrowUp:Handled');
        return KeyEventResult.handled;;
      }
      if (event.isKeyPressed(LogicalKeyboardKey.tab)) {
        print('FocusScope -> Focus ->Tab:Captured');
        if(confirmProductStockPositionResetNoButtonFocusNode.hasFocus){
          FocusScope.of(context).requestFocus(confirmProductStockPositionResetYesButtonFocusNode);
        }

        if(confirmProductStockPositionResetYesButtonFocusNode.hasFocus){
          FocusScope.of(context).requestFocus(confirmProductStockPositionResetNoButtonFocusNode);
        }
        setState(() {
        });
        print('FocusScope -> Focus ->Tab:Handled');
        return KeyEventResult.handled;
      }
      if (event.isKeyPressed(LogicalKeyboardKey.escape)) {
        print('RequestNumber -> FocusScope -> Focus -> Escape -> Captured');
          print('Go Back & Show Latest Stock Position');
          Navigator.of(context).pop();
          // Navigator.of(context).push<dynamic>(MaterialPageRoute(builder: (BuildContext context){
          //   return StockPositionAdmin();
          // }));
        print('RequestNumber -> FocusScope -> Focus -> Escape -> Handled');
        return KeyEventResult.handled;
      }

          // if(confirmClearCartNoButtonFocusNode.hasFocus){
          //   FocusScope.of(context).requestFocus(confirmClearCartYesButtonFocusNode);
          // }
          if (event.isKeyPressed(LogicalKeyboardKey.arrowLeft)) {
            print(
                'RequestNumber -> FocusScope -> Focus -> arrowLeft -> Handled');
            if (confirmProductStockPositionResetYesButtonFocusNode.hasFocus) {
              FocusScope.of(context).requestFocus(
                  confirmProductStockPositionResetNoButtonFocusNode);
            }
            if (confirmProductStockPositionResetNoButtonFocusNode.hasFocus) {
              FocusScope.of(context).requestFocus(
                  confirmProductStockPositionResetYesButtonFocusNode);
            }
            setState(() {

            });
            print(
                'RequestNumber -> FocusScope -> Focus -> arrowLeft -> Handled');
            return KeyEventResult.handled;
          }
          if (event.isKeyPressed(LogicalKeyboardKey.arrowRight)) {
            print(
                'RequestNumber -> FocusScope -> Focus -> arrowRight -> Handled');
            if (confirmProductStockPositionResetYesButtonFocusNode.hasFocus) {
              FocusScope.of(context).requestFocus(
                  confirmProductStockPositionResetNoButtonFocusNode);
            }
            if (confirmProductStockPositionResetNoButtonFocusNode.hasFocus) {
              FocusScope.of(context).requestFocus(
                  confirmProductStockPositionResetYesButtonFocusNode);
            }
            setState(() {

            });
            print('RequestNumber -> FocusScope -> Focus -> arrowRight -> Handled');
            return KeyEventResult.handled;
          }

      if (event.isKeyPressed(LogicalKeyboardKey.enter) || event.isKeyPressed(LogicalKeyboardKey.numpadEnter)) {
        print('RequestNumber -> FocusScope -> Focus -> Enter -> Handled');
        if(confirmProductStockPositionResetNoButtonFocusNode.hasFocus)
          {
            resetProductStockPositionEnabled = false;
            Navigator.of(context).pop(resetProductStockPositionEnabled);
          }
        if(confirmProductStockPositionResetYesButtonFocusNode.hasFocus)
        {
          resetProductStockPositionEnabled = true;
          Navigator.of(context).pop(resetProductStockPositionEnabled);
        }
        return KeyEventResult.handled;
      }
      return KeyEventResult.ignored;
    },
    child:
      Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if(productStockPositionResetInProgress)
            SizedBox(
                width: MediaQuery.of(context).size.width,
                height: appBar.preferredSize.height * 1,
                child: Center(
                  child: FittedBox(
                    fit: BoxFit
                        .contain,
                    child:
                    Text(
                      'STOCK POSITION BEING RESET FOR SKU:' + skuToReset['productSKU'].toString(),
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
                        24.0,
                      ),
                    ),
                  ),
                ),
            ),
            if(!productStockPositionResetInProgress)
              SizedBox(
                width: MediaQuery.of(context).size.width,
                height: appBar.preferredSize.height * 1,
                child: Center(
                  child: FittedBox(
                    fit: BoxFit
                        .contain,
                    child:
                    Text(
                      'STOCK POSITION RESET SUCCESSFUL FOR SKU:' + skuToReset['productSKU'].toString(),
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
                        24.0,
                      ),
                    ),
                  ),
                ),
              ),
          ]
    ))));
  }
}
