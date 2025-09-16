import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:ansimart/main.dart';
import 'firebase_options.dart';
import 'package:just_audio/just_audio.dart';
import 'package:intl/intl.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';

class ShowModalConfirmProductStatusUpdate extends StatefulWidget {
  final String title = "KIRANAWALA";

  const ShowModalConfirmProductStatusUpdate({super.key});

  @override
  _ShowModalConfirmProductStatusUpdateState createState() => _ShowModalConfirmProductStatusUpdateState();
}

class _ShowModalConfirmProductStatusUpdateState extends State<ShowModalConfirmProductStatusUpdate> {
  _ShowModalConfirmProductStatusUpdateState() : super();

  final GlobalKey<ScaffoldState> _key = GlobalKey();

  late AppBar appBar;
  Color listViewItemHighlightedColor = Colors.green;
  Color highlightedDuplicateListViewItemColor = Colors.green;
  int highlightedListViewItemIndex = 0;
  int highlightedDuplicateListViewItemIndex = 0;

  FocusNode noBarCodeProductPriceInputFocusNode = new FocusNode();
  FocusNode noBarCodeTextFormFieldFocusNode = new FocusNode();

  FocusNode confirmClearCartNoButtonFocusNode = new FocusNode();
  FocusNode confirmClearCartYesButtonFocusNode = new FocusNode();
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
    noBarCodeProductPriceInput = '1.0';
    noBarCodeProductPriceInputTextEditingController.text = noBarCodeProductPriceInput;

    noBarCodeProductPriceInputFocusNode.addListener(() {
      if(noBarCodeProductPriceInputFocusNode.hasFocus) {
        noBarCodeProductPriceInputTextEditingController.selection = TextSelection(baseOffset: 0, extentOffset: noBarCodeProductPriceInputTextEditingController.text.length);
      }
    });

    playSound();
    WidgetsBinding.instance?.addPostFrameCallback((_) {
      // do something
      print("Build Completed");
      FocusScope.of(context).requestFocus(confirmClearCartNoButtonFocusNode);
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
        if (confirmClearCartYesButtonFocusNode.hasFocus) {
          FocusScope.of(context).requestFocus(
              confirmClearCartNoButtonFocusNode);
        }
        if (confirmClearCartNoButtonFocusNode.hasFocus) {
          FocusScope.of(context).requestFocus(
              confirmClearCartYesButtonFocusNode);
        }
        setState(() {

        });
        print('FocusScope -> Focus ->arrowDown:Handled');
        return KeyEventResult.handled;
      }
      if (event.isKeyPressed(LogicalKeyboardKey.arrowUp)) {
        print('FocusScope:Arrow Key Up Pressed.');
        if (confirmClearCartYesButtonFocusNode.hasFocus) {
          FocusScope.of(context).requestFocus(
              confirmClearCartNoButtonFocusNode);
        }
        if (confirmClearCartNoButtonFocusNode.hasFocus) {
          FocusScope.of(context).requestFocus(
              confirmClearCartYesButtonFocusNode);
        }
        setState(() {

        });
        print('FocusScope -> Focus ->arrowUp:Handled');
        return KeyEventResult.handled;;
      }
      if (event.isKeyPressed(LogicalKeyboardKey.tab)) {
        print('FocusScope -> Focus ->Tab:Captured');
        if(confirmClearCartNoButtonFocusNode.hasFocus){
          FocusScope.of(context).requestFocus(confirmClearCartYesButtonFocusNode);
        }

        if(confirmClearCartYesButtonFocusNode.hasFocus){
          FocusScope.of(context).requestFocus(confirmClearCartNoButtonFocusNode);
        }
        setState(() {
        });
        print('FocusScope -> Focus ->Tab:Handled');
        return KeyEventResult.handled;
      }
      if (event.isKeyPressed(LogicalKeyboardKey.escape)) {
        print('RequestNumber -> FocusScope -> Focus -> Escape -> Captured');
        clearCartEnabled = false;
        Navigator.of(context).pop(null);
        print('RequestNumber -> FocusScope -> Focus -> Escape -> Handled');
        return KeyEventResult.handled;
      }

          // if(confirmClearCartNoButtonFocusNode.hasFocus){
          //   FocusScope.of(context).requestFocus(confirmClearCartYesButtonFocusNode);
          // }
          if (event.isKeyPressed(LogicalKeyboardKey.arrowLeft)) {
            print(
                'RequestNumber -> FocusScope -> Focus -> arrowLeft -> Handled');
            if (confirmClearCartYesButtonFocusNode.hasFocus) {
              FocusScope.of(context).requestFocus(
                  confirmClearCartNoButtonFocusNode);
            }
            if (confirmClearCartNoButtonFocusNode.hasFocus) {
              FocusScope.of(context).requestFocus(
                  confirmClearCartYesButtonFocusNode);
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
            if (confirmClearCartYesButtonFocusNode.hasFocus) {
              FocusScope.of(context).requestFocus(
                  confirmClearCartNoButtonFocusNode);
            }
            if (confirmClearCartNoButtonFocusNode.hasFocus) {
              FocusScope.of(context).requestFocus(
                  confirmClearCartYesButtonFocusNode);
            }
            setState(() {

            });
            print('RequestNumber -> FocusScope -> Focus -> arrowRight -> Handled');
            return KeyEventResult.handled;
          }

      if (event.isKeyPressed(LogicalKeyboardKey.enter) || event.isKeyPressed(LogicalKeyboardKey.numpadEnter)) {
        print('RequestNumber -> FocusScope -> Focus -> Enter -> Handled');
        if(confirmClearCartNoButtonFocusNode.hasFocus)
          {
            clearCartEnabled = false;
            Navigator.of(context).pop(false);
          }
        if(confirmClearCartYesButtonFocusNode.hasFocus)
        {
          clearCartEnabled = true;
          Navigator.of(context).pop(true);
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
            Text('CLEARING CART. SURE?',
              style: TextStyle(
                fontFamily: 'Montserrat',
                color: Colors.black,
                fontWeight: FontWeight.bold,
                fontSize: 24.0,
                backgroundColor: Colors.white,
              ),
            ),
            Row(children: [
              Expanded(
                child:
                RawKeyboardListener(
                  onKey:(key){
                  },
                  focusNode: confirmClearCartYesButtonFocusNode,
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
                            color: ((confirmClearCartYesButtonFocusNode.hasFocus?Colors.blue:Colors.white))),
                        child:TextButton(
                          style: ButtonStyle(
                              backgroundColor:MaterialStateProperty.all(((confirmClearCartYesButtonFocusNode.hasFocus?Colors.blue:Colors.white)))
                          ),
                        child:Text('CONFIRM',
                          style: TextStyle(
                            fontFamily: 'Montserrat',
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                            fontSize: 48.0,
                            backgroundColor: ((confirmClearCartYesButtonFocusNode.hasFocus?Colors.blue:Colors.white)),
                          ),),
                        onPressed:(){
                          print('CLEAR CART CONFIRMED');
                          clearCartEnabled = true;
                          Navigator.of(context).pop(true);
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
                  focusNode: confirmClearCartNoButtonFocusNode,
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
                            color: ((confirmClearCartNoButtonFocusNode.hasFocus?Colors.blue:Colors.white))),
                        child:TextButton(
                          style: ButtonStyle(
                              backgroundColor:MaterialStateProperty.all(((confirmClearCartNoButtonFocusNode.hasFocus?Colors.blue:Colors.white)))
                          ),
                          child:Text('GO BACK',
                            style: TextStyle(
                              fontFamily: 'Montserrat',
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                              fontSize: 48.0,
                              backgroundColor: ((confirmClearCartNoButtonFocusNode.hasFocus?Colors.blue:Colors.white)),
                            ),),
                          onPressed:(){
                            print('CLEAR CART CONFIRMED');
                            clearCartEnabled = false;
                            Navigator.of(context).pop(false);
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
            ],)

    ]
    )
    )));
  }
}
