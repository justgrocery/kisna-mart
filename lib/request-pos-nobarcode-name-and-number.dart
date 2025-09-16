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

class RequestNameNumber extends StatefulWidget {
  final String title = "KIRANAWALA";

  const RequestNameNumber({super.key});

  @override
  _RequestNameNumberState createState() => _RequestNameNumberState();
}

class _RequestNameNumberState extends State<RequestNameNumber> {
  _RequestNameNumberState() : super();

  final GlobalKey<ScaffoldState> _key = GlobalKey();

  late AppBar appBar;
  Color listViewItemHighlightedColor = Colors.green;
  Color highlightedDuplicateListViewItemColor = Colors.green;
  int highlightedListViewItemIndex = 0;
  int highlightedDuplicateListViewItemIndex = 0;

  FocusNode noBarCodeProductPriceInputFocusNode = new FocusNode();
  FocusNode noBarCodeTextFormFieldFocusNode = new FocusNode();

  FocusNode noBarCodeProductNameInputFocusNode = new FocusNode();
  FocusNode noBarCodeProductNameTextFormFieldFocusNode = new FocusNode();

  String noBarCodeProductPriceInput = '0.0';
  String noBarCodeProductNameInput = 'PRODUCTNAME';

  TextEditingController noBarCodeProductPriceInputTextEditingController = new TextEditingController();
  TextEditingController noBarCodeProductNameInputTextEditingController = new TextEditingController();



  // playSound() async {
  //   final player = AudioPlayer();
  //   final duration = await player.setAsset('button-14.mp3');
  //   player.play();
  // }

  @override
  void initState() {
    WidgetsFlutterBinding.ensureInitialized();
    super.initState();
    noBarCodeProductPriceInput = '1.0';
    noBarCodeProductPriceInputTextEditingController.text = noBarCodeProductPriceInput;

    noBarCodeProductNameInput = 'PRODUCTNAME';
    noBarCodeProductNameInputTextEditingController.text = noBarCodeProductNameInput;

    // noBarCodeProductPriceInputFocusNode.addListener(() {
    //   if(noBarCodeProductPriceInputFocusNode.hasFocus) {
    //     noBarCodeProductPriceInputTextEditingController.selection = TextSelection(baseOffset: 0, extentOffset: noBarCodeProductPriceInputTextEditingController.text.length);
    //   }
    // });

    noBarCodeProductNameInputFocusNode.addListener(() {
      if(noBarCodeProductNameInputFocusNode.hasFocus) {
        noBarCodeProductNameInputTextEditingController.selection = TextSelection(baseOffset: 0, extentOffset: noBarCodeProductNameInputTextEditingController.text.length);
      }
    });

    // playSound();
    WidgetsBinding.instance?.addPostFrameCallback((_) {
      // do something
      // print("Build Completed");
      FocusScope.of(context).requestFocus(noBarCodeProductNameInputFocusNode);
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
      leading: IconButton(
        icon: Icon(Icons.keyboard_backspace),
        onPressed: (){
          Navigator.of(context).pop();
        },
      ),
      title: Container(
        margin: const EdgeInsets.all(2.0),
        decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: const BorderRadius.all(Radius.circular(10.0)),
        ),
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
        print('FocusScope -> Focus ->arrowDown:Handled');
        return KeyEventResult.handled;
      }
      if (event.isKeyPressed(LogicalKeyboardKey.arrowUp)) {
        print('FocusScope:Arrow Key Up Pressed.');
        print('FocusScope -> Focus ->arrowUp:Handled');
        return KeyEventResult.handled;;
      }
      if (event.isKeyPressed(LogicalKeyboardKey.tab)) {
        print('FocusScope -> Focus ->Tab:Handled');
        return KeyEventResult.handled;
      }
      if (event.isKeyPressed(LogicalKeyboardKey.escape)) {
        print('RequestNumber -> FocusScope -> Focus -> Escape -> Handled');
        // if (noBarCodeProductPriceInputTextEditingController.text.toString() != null && noBarCodeProductPriceInputTextEditingController.text.toString().length > 0) {
        //   Navigator.of(context).pop(double.parse(noBarCodeProductPriceInputTextEditingController.text.toString()));
        // }
        // else {
        //   print('Entered Barcode is either null,empty or invalid. Please check');
          Navigator.of(context).pop(null);
        // }
        return KeyEventResult.handled;
      }
      return KeyEventResult.ignored;
    },
    child:
      Scaffold(
        appBar: appBar,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
                width: MediaQuery.of(context).size.width,
                height: appBar.preferredSize.height,
                child:
                Text(
                  'Product Name',
                  style: TextStyle(
                    fontFamily: 'Montserrat',
                    fontWeight: FontWeight.bold,
                    fontSize: 24.0,
                    color: Colors.black,
                  ),
                  textAlign: TextAlign.center,
                )
            ),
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
                  focusNode: noBarCodeProductNameTextFormFieldFocusNode,
                  child: TextFormField(
                      focusNode: noBarCodeProductNameInputFocusNode,
                      controller: noBarCodeProductNameInputTextEditingController,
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
                      onFieldSubmitted: (value) {
                        if (value != null && value.toString().length > 0) {
                          noBarCodePOSProductName = value.toString();
                          FocusScope.of(context).requestFocus(noBarCodeProductPriceInputFocusNode);
                        }
                        else {
                          print('Entered Barcode is either null,empty or invalid. Please check');
                        }
                      }
                  ),
                )
            ),
            SizedBox(
                width: MediaQuery.of(context).size.width,
                height: appBar.preferredSize.height,
                child:
                Text(
                    requestNumberMessage,
                    style: TextStyle(
                      fontFamily: 'Montserrat',
                      fontWeight: FontWeight.bold,
                      fontSize: 24.0,
                      color: Colors.black,
                    ),
                    textAlign: TextAlign.center,
                )
            ),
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
                  focusNode: noBarCodeTextFormFieldFocusNode,
                  child: TextFormField(
                      focusNode: noBarCodeProductPriceInputFocusNode,
                      controller: noBarCodeProductPriceInputTextEditingController,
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
                      onFieldSubmitted: (value) {
                        if (value != null && value.toString().length > 0 && double.tryParse(value.toString()) != null) {
                          noBarCodePOSProductPrice = double.parse(value.toString());
                          Navigator.of(context).pop();
                        }
                        else {
                          print('Entered Barcode is either null,empty or invalid. Please check');
                        }
                      }
                  ),
                )
      ),
    ]
    )
    )));
  }
}
