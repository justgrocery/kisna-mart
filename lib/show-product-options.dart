import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:ansimart/main.dart';
// import 'package:justgrocery/stock-position-admin.dart';
import 'package:ansimart/stock-position-live.dart';
import 'firebase_options.dart';
import 'package:just_audio/just_audio.dart';
import 'package:intl/intl.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';



bool showProductStockInwardHistoryEnabled = false;

class ProductOptionsModalBottomSheet extends StatefulWidget {
  final String title = "KIRANAWALA";

  const ProductOptionsModalBottomSheet({super.key});

  @override
  _ProductOptionsModalBottomSheetState createState() => _ProductOptionsModalBottomSheetState();
}

class _ProductOptionsModalBottomSheetState extends State<ProductOptionsModalBottomSheet> {
  _ProductOptionsModalBottomSheetState() : super();

  final GlobalKey<ScaffoldState> _key = GlobalKey();

  late AppBar appBar;
  Color listViewItemHighlightedColor = Colors.green;
  Color highlightedDuplicateListViewItemColor = Colors.green;
  int highlightedListViewItemIndex = 0;
  int highlightedDuplicateListViewItemIndex = 0;

  FocusNode noBarCodeProductPriceInputFocusNode = new FocusNode();
  FocusNode noBarCodeTextFormFieldFocusNode = new FocusNode();

  FocusNode confirmProductStockPositionResetButtonFocusNode = new FocusNode();
  FocusNode productStockInwardHistoryButtonFocusNode = new FocusNode();
  String noBarCodeProductPriceInput = '0.0';

  TextEditingController noBarCodeProductPriceInputTextEditingController = new TextEditingController();


  playSound() async {
    final player = AudioPlayer();
    // final duration = await player.setUrl('https://firebasestorage.googleapis.com/v0/b/oshop-21421.appspot.com/o/sounds%2Fjustgrocery%2Fbutton-14.mp3?alt=media&token=37886ea5-c43c-43af-bf2c-f2bd7ace14df');
    print('Playing from Assets Folder');
    final duration = await player.setAsset('assets/sounds/button-14.mp3');
    // final duration = await player.setAsset('sounds/button-14.mp3');
    player.play();
  }

  @override
  void initState() {
    WidgetsFlutterBinding.ensureInitialized();
    super.initState();
    if(kDebugMode)
      {
        print('ShowProductOptions -> InitState -> skutToReset');
        print(stockPositionSKUToReset);
      }


    // playSound();
    WidgetsBinding.instance?.addPostFrameCallback((_) {
      // do something
      print("Build Completed");
      FocusScope.of(context).requestFocus(confirmProductStockPositionResetButtonFocusNode);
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
        if (productStockInwardHistoryButtonFocusNode.hasFocus) {
          FocusScope.of(context).requestFocus(
              confirmProductStockPositionResetButtonFocusNode);
        }
        if (confirmProductStockPositionResetButtonFocusNode.hasFocus) {
          FocusScope.of(context).requestFocus(
              productStockInwardHistoryButtonFocusNode);
        }
        setState(() {

        });
        print('FocusScope -> Focus ->arrowDown:Handled');
        return KeyEventResult.handled;
      }
      if (event.isKeyPressed(LogicalKeyboardKey.arrowUp)) {
        print('FocusScope:Arrow Key Up Pressed.');
        if (productStockInwardHistoryButtonFocusNode.hasFocus) {
          FocusScope.of(context).requestFocus(
              confirmProductStockPositionResetButtonFocusNode);
        }

        if (confirmProductStockPositionResetButtonFocusNode.hasFocus) {
          FocusScope.of(context).requestFocus(
              productStockInwardHistoryButtonFocusNode);
        }
        setState(() {

        });
        print('FocusScope -> Focus ->arrowUp:Handled');
        return KeyEventResult.handled;;
      }
      if (event.isKeyPressed(LogicalKeyboardKey.tab)) {
        print('FocusScope -> Focus ->Tab:Captured');
        if(confirmProductStockPositionResetButtonFocusNode.hasFocus){
          FocusScope.of(context).requestFocus(productStockInwardHistoryButtonFocusNode);
        }

        if(productStockInwardHistoryButtonFocusNode.hasFocus){
          FocusScope.of(context).requestFocus(confirmProductStockPositionResetButtonFocusNode);
        }
        setState(() {
        });
        print('FocusScope -> Focus ->Tab:Handled');
        return KeyEventResult.handled;
      }
      if (event.isKeyPressed(LogicalKeyboardKey.escape)) {
        print('RequestNumber -> FocusScope -> Focus -> Escape -> Captured');
        if (productStockInwardHistoryButtonFocusNode.hasFocus) {
          print('Confirmed');
          resetProductStockPositionEnabled = true;
          Navigator.of(context).pop(true);
        }
        if (confirmProductStockPositionResetButtonFocusNode.hasFocus) {
          print('Go Back');
          resetProductStockPositionEnabled = false;
          Navigator.of(context).pop(false);
        }

        if(kDebugMode) {
          print('RequestNumber -> FocusScope -> Focus -> Escape -> Handled');
        }
        return KeyEventResult.handled;
      }

          // if(confirmClearCartNoButtonFocusNode.hasFocus){
          //   FocusScope.of(context).requestFocus(confirmClearCartYesButtonFocusNode);
          // }
          if (event.isKeyPressed(LogicalKeyboardKey.arrowLeft)) {
            print(
                'RequestNumber -> FocusScope -> Focus -> arrowLeft -> Handled');
            if (productStockInwardHistoryButtonFocusNode.hasFocus) {
              FocusScope.of(context).requestFocus(
                  confirmProductStockPositionResetButtonFocusNode);
            }
            if (confirmProductStockPositionResetButtonFocusNode.hasFocus) {
              FocusScope.of(context).requestFocus(
                  productStockInwardHistoryButtonFocusNode);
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
            if (productStockInwardHistoryButtonFocusNode.hasFocus) {
              FocusScope.of(context).requestFocus(
                  confirmProductStockPositionResetButtonFocusNode);
            }
            if (confirmProductStockPositionResetButtonFocusNode.hasFocus) {
              FocusScope.of(context).requestFocus(
                  productStockInwardHistoryButtonFocusNode);
            }
            setState(() {

            });
            print('RequestNumber -> FocusScope -> Focus -> arrowRight -> Handled');
            return KeyEventResult.handled;
          }

      if (event.isKeyPressed(LogicalKeyboardKey.enter) || event.isKeyPressed(LogicalKeyboardKey.numpadEnter)) {
        print('RequestNumber -> FocusScope -> Focus -> Enter -> Handled');
        if(confirmProductStockPositionResetButtonFocusNode.hasFocus)
          {
            resetProductStockPositionEnabled = true;
            Navigator.of(context).pop(resetProductStockPositionEnabled);
          }
        if(productStockInwardHistoryButtonFocusNode.hasFocus)
        {
          resetProductStockPositionEnabled = false;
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
            SizedBox(
                width: MediaQuery.of(context).size.width,
                height: appBar.preferredSize.height * 1,
                child: Center(
                  child: FittedBox(
                    fit: BoxFit
                        .contain,
                    child: Text(
                      'RESET STOCK POSITION. ARE YOU SURE?',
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
            // SizedBox(
            //   width: MediaQuery.of(context).size.width,
            //   height: appBar.preferredSize.height * 2,
            //   child: Container(
            //     //margin: new EdgeInsets.only(left: 46.0),
            //     decoration: BoxDecoration(
            //       shape: BoxShape.rectangle,
            //       borderRadius: BorderRadius.circular(8.0),
            //       image: DecorationImage(
            //         image: NetworkImage(skuToReset['productImageURL']),
            //         fit: BoxFit.contain,
            //       ),
            //     ),
            //   ),
            // ),
            // SizedBox(
            //     width: MediaQuery.of(context).size.width,
            //     height: appBar.preferredSize.height * 1,
            //     child:
            //     Center(
            //       child: FittedBox(
            //         fit: BoxFit
            //             .contain,
            //         child: Text(
            //           skuToReset['productName'],
            //           style:
            //           const TextStyle(
            //             fontFamily:
            //             'Montserrat',
            //             color: Colors
            //                 .black,
            //             fontWeight:
            //             FontWeight
            //                 .bold,
            //             fontSize:
            //             24.0,
            //           ),
            //         ),
            //       ),
            //     ),
            //    ),
            // SizedBox(
            //     width: MediaQuery.of(context).size.width,
            //     height: appBar.preferredSize.height * 1,
            //     child: Center(
            //       child: FittedBox(
            //         fit: BoxFit.contain,
            //         child: Text(
            //           skuToReset['productPrice'].toString(),
            //           style: TextStyle(
            //             fontFamily: 'Montserrat',
            //             fontWeight: FontWeight.bold,
            //             fontSize: 24.0,
            //             color: Colors.black,
            //           ),
            //           textAlign: TextAlign.center,
            //         ),
            //       ),
            //     )),
            SizedBox(
                width: MediaQuery.of(context).size.width,
                height: appBar.preferredSize.height * 4,
                child: Column(
                  children: [
                  Expanded(
                    child:
                    RawKeyboardListener(
                      onKey:(key){
                      },
                      focusNode: productStockInwardHistoryButtonFocusNode,
                      child:SizedBox(
                        width: MediaQuery.of(context).size.width,
                        height: appBar.preferredSize.height * 1,
                        child: FittedBox(
                          fit: BoxFit.contain,
                          child: Container(
                            decoration: BoxDecoration(
                                shape: BoxShape.rectangle,
                                borderRadius:
                                BorderRadius.circular(
                                    4.0),
                                border: Border.all(
                                    color: Colors.black),
                                color: ((productStockInwardHistoryButtonFocusNode.hasFocus?Colors.blue:Colors.white))),
                            child:TextButton(
                              style: ButtonStyle(
                                  backgroundColor:MaterialStateProperty.all(((productStockInwardHistoryButtonFocusNode.hasFocus?Colors.blue:Colors.white)))
                              ),
                              child:Text('STOCK INWARD HISTORY',
                                style: TextStyle(
                                  fontFamily: 'Montserrat',
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 48.0,
                                  backgroundColor: ((productStockInwardHistoryButtonFocusNode.hasFocus?Colors.blue:Colors.white)),
                                ),),
                              onPressed:(){
                                print('STOCK INWARD HISTORY');
                                showProductStockInwardHistoryEnabled = true;
                                resetProductStockPositionEnabled = false;
                                Navigator.of(context).pop(null);
                              },
                              // style: ButtonStyle(
                              //     backgroundColor:(stockOutwardInvoiceDateFocusNode.hasFocus?MaterialStateProperty.all(Colors.blue):MaterialStateProperty.all(Colors.grey))
                              // ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child:RawKeyboardListener(
                      onKey:(key){
                      },
                      focusNode: confirmProductStockPositionResetButtonFocusNode,
                      child:SizedBox(
                        width: MediaQuery.of(context).size.width,
                        height: appBar.preferredSize.height * 1,
                        child: FittedBox(
                          fit: BoxFit.contain,
                          child: Container(
                            decoration: BoxDecoration(
                                shape: BoxShape.rectangle,
                                borderRadius:
                                BorderRadius.circular(
                                    4.0),
                                border: Border.all(
                                    color: Colors.black),
                                color: ((confirmProductStockPositionResetButtonFocusNode.hasFocus?Colors.blue:Colors.white))),
                            child:TextButton(
                              style: ButtonStyle(
                                  backgroundColor:MaterialStateProperty.all(((confirmProductStockPositionResetButtonFocusNode.hasFocus?Colors.blue:Colors.white)))
                              ),
                              child:Text('RESET PRODUCT STOCK POSITION',
                                style: TextStyle(
                                  fontFamily: 'Montserrat',
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 48.0,
                                  backgroundColor: ((confirmProductStockPositionResetButtonFocusNode.hasFocus?Colors.blue:Colors.white)),
                                ),),
                              onPressed:(){
                                print('PRODUCT STOCK POSITION RESET CONFIRMED');
                                showProductStockInwardHistoryEnabled = false;
                                resetProductStockPositionEnabled = true;
                                Navigator.of(context).pop(resetProductStockPositionEnabled);
                                // Navigator.of(context).push<dynamic>(MaterialPageRoute(builder: (BuildContext context){
                                //   return RequestDate();
                                // })).then((value){
                                //   print('ShowStockOutwardInvoices:F8:RequestDate:Selected Date:'+ value);
                                //   stockOutwardInvoiceStartDateShortFormat = value;
                                //   stockOutwardInvoiceStartDateLongFormat = value.toString().substring(6,8) + '/' +  value.toString().substring(4,6) + '/' + value.toString().substring(0,4);
                                //   getStockOutwardInvoicesForDate();
                                // });
                              },
                              // style: ButtonStyle(
                              //     backgroundColor:(stockOutwardInvoiceDateFocusNode.hasFocus?MaterialStateProperty.all(Colors.blue):MaterialStateProperty.all(Colors.grey))
                              // ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],),
                )]),
            // Row(children: [
            //   Expanded(
            //     child:
            //     RawKeyboardListener(
            //       onKey:(key){
            //       },
            //       focusNode: confirmProductStockPositionResetYesButtonFocusNode,
            //       child:SizedBox(
            //         width: MediaQuery.of(context).size.width,
            //         height: appBar.preferredSize.height * 1,
            //         child: FittedBox(
            //           fit: BoxFit.contain,
            //           child: Container(
            //             decoration: BoxDecoration(
            //                 shape: BoxShape.rectangle,
            //                 borderRadius:
            //                 BorderRadius.circular(
            //                     4.0),
            //                 border: Border.all(
            //                     color: Colors.black),
            //                 color: ((confirmProductStockPositionResetYesButtonFocusNode.hasFocus?Colors.blue:Colors.white))),
            //             child:TextButton(
            //               style: ButtonStyle(
            //                   backgroundColor:MaterialStateProperty.all(((confirmProductStockPositionResetYesButtonFocusNode.hasFocus?Colors.blue:Colors.white)))
            //               ),
            //             child:Text('CONFIRM',
            //               style: TextStyle(
            //                 fontFamily: 'Montserrat',
            //                 color: Colors.black,
            //                 fontWeight: FontWeight.bold,
            //                 fontSize: 48.0,
            //                 backgroundColor: ((confirmProductStockPositionResetYesButtonFocusNode.hasFocus?Colors.blue:Colors.white)),
            //               ),),
            //             onPressed:(){
            //               print('CLEAR CART CONFIRMED');
            //               clearCartEnabled = true;
            //               Navigator.of(context).pop(null);
            //             },
            //             // style: ButtonStyle(
            //             //     backgroundColor:(stockOutwardInvoiceDateFocusNode.hasFocus?MaterialStateProperty.all(Colors.blue):MaterialStateProperty.all(Colors.grey))
            //             // ),
            //           ),
            //         ),
            //       ),
            //       ),
            //     ),
            //   ),
            //   Expanded(
            //     child:RawKeyboardListener(
            //       onKey:(key){
            //       },
            //       focusNode: confirmProductStockPositionResetNoButtonFocusNode,
            //       child:SizedBox(
            //         width: MediaQuery.of(context).size.width,
            //         height: appBar.preferredSize.height * 1,
            //         child: FittedBox(
            //           fit: BoxFit.contain,
            //           child: Container(
            //             decoration: BoxDecoration(
            //                 shape: BoxShape.rectangle,
            //                 borderRadius:
            //                 BorderRadius.circular(
            //                     4.0),
            //                 border: Border.all(
            //                     color: Colors.black),
            //                 color: ((confirmProductStockPositionResetNoButtonFocusNode.hasFocus?Colors.blue:Colors.white))),
            //             child:TextButton(
            //               style: ButtonStyle(
            //                   backgroundColor:MaterialStateProperty.all(((confirmProductStockPositionResetNoButtonFocusNode.hasFocus?Colors.blue:Colors.white)))
            //               ),
            //               child:Text('GO BACK',
            //                 style: TextStyle(
            //                   fontFamily: 'Montserrat',
            //                   color: Colors.black,
            //                   fontWeight: FontWeight.bold,
            //                   fontSize: 48.0,
            //                   backgroundColor: ((confirmProductStockPositionResetNoButtonFocusNode.hasFocus?Colors.blue:Colors.white)),
            //                 ),),
            //               onPressed:(){
            //                 print('CLEAR CART CONFIRMED');
            //                 clearCartEnabled = false;
            //                 Navigator.of(context).pop(null);
            //                 // Navigator.of(context).push<dynamic>(MaterialPageRoute(builder: (BuildContext context){
            //                 //   return RequestDate();
            //                 // })).then((value){
            //                 //   print('ShowStockOutwardInvoices:F8:RequestDate:Selected Date:'+ value);
            //                 //   stockOutwardInvoiceStartDateShortFormat = value;
            //                 //   stockOutwardInvoiceStartDateLongFormat = value.toString().substring(6,8) + '/' +  value.toString().substring(4,6) + '/' + value.toString().substring(0,4);
            //                 //   getStockOutwardInvoicesForDate();
            //                 // });
            //               },
            //               // style: ButtonStyle(
            //               //     backgroundColor:(stockOutwardInvoiceDateFocusNode.hasFocus?MaterialStateProperty.all(Colors.blue):MaterialStateProperty.all(Colors.grey))
            //               // ),
            //             ),
            //           ),
            //         ),
            //       ),
            //     ),
            //   ),
            // ],)
    )));
  }
}
