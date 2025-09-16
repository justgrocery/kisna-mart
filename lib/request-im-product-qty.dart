import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:ansimart/main.dart';
import 'package:ansimart/point-of-sale.dart';
import 'firebase_options.dart';
import 'package:just_audio/just_audio.dart';
import 'package:intl/intl.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';

class IMRequestProductQty extends StatefulWidget {
  final String title = "KIRANAWALA";

  const IMRequestProductQty({super.key});

  @override
  _IMRequestProductQtyState createState() => _IMRequestProductQtyState();
}

class _IMRequestProductQtyState extends State<IMRequestProductQty> {
  _IMRequestProductQtyState() : super();

  final GlobalKey<ScaffoldState> _key = GlobalKey();

  late AppBar appBar;
  Color listViewItemHighlightedColor = Colors.green;
  Color highlightedDuplicateListViewItemColor = Colors.green;
  int highlightedListViewItemIndex = 0;
  int highlightedDuplicateListViewItemIndex = 0;

  FocusNode selectedCartProductQtyInputFocusNode = FocusNode();
  TextEditingController selectedCartProductQtyInputTextEditingController = new TextEditingController();

  FocusNode confirmStockInwardQtyFocusNode = new FocusNode();



  // playSound() async {
  //   final player = AudioPlayer();
  //   final duration = await player.setAsset('beep-02.mp3');
  //   player.play();
  // }

  @override
  void initState() {
    super.initState();

    // playSound();
    WidgetsBinding.instance?.addPostFrameCallback((_) {
      // do something
      // print("Build Completed");
      FocusScope.of(context).requestFocus(selectedCartProductQtyInputFocusNode);
    });

    selectedCartProductQtyInputTextEditingController.text = '0';
    selectedCartProductQtyInputFocusNode.addListener(() {
      if(selectedCartProductQtyInputFocusNode.hasFocus) {
        selectedCartProductQtyInputTextEditingController.selection = TextSelection(baseOffset: 0, extentOffset: selectedCartProductQtyInputTextEditingController.text.length);
      }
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
      leading: IconButton(
        onPressed:(){
          Navigator.of(context).pop();
        },
        icon:Icon(Icons.keyboard_backspace)
      ),
      centerTitle: true,
      title: Container(
        margin: const EdgeInsets.all(2.0),
        decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: const BorderRadius.all(Radius.circular(10.0)),
            border: Border.all(color: Colors.red)),
        child: Text(
          'PRODUCT QUANTITY',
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
        return KeyEventResult.handled;
      }
      if (event.isKeyPressed(LogicalKeyboardKey.tab)) {
        print('FocusScope -> Focus ->Tab:Handled');
        return KeyEventResult.handled;
      }
      if (event.isKeyPressed(LogicalKeyboardKey.escape)) {
        print('FocusScope -> Focus ->Escape:Handled');
        // if (( selectedCartProductQtyInputTextEditingController.text != null) &&
        //     (selectedCartProductQtyInputTextEditingController.text.toString().length > 0) &&
        //     (double.tryParse(selectedCartProductQtyInputTextEditingController.text.toString())) != null &&
        //     (double.tryParse(selectedCartProductQtyInputTextEditingController.text.toString())) != null &&
        //     double.parse(selectedCartProductQtyInputTextEditingController.text.toString()) >= 0) {
        //   Navigator.of(context).pop(selectedCartProductQtyInputTextEditingController.text.toString());
        // } else {
          print('Returning to POS Home empty-handed!!');
          Navigator.of(context).pop("0");

        // }
        // Navigator.of(context).pop("0");
        return KeyEventResult.handled;
      }
      if (event.isKeyPressed(LogicalKeyboardKey.enter) || event.isKeyPressed(LogicalKeyboardKey.numpadEnter)) {
        print('RequestDate -> FocusScope -> Focus -> Enter -> Captured');
        print('RequestDate -> FocusScope -> Focus -> Enter -> Handled');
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
            height: appBar.preferredSize.height * 6,
            child: Container(
              //margin: new EdgeInsets.only(left: 46.0),
              decoration: BoxDecoration(
                shape: BoxShape.rectangle,
                borderRadius: BorderRadius.circular(8.0),
                image: DecorationImage(
                  image: NetworkImage(imProductSearchResult.productImageURL.toString()),
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ),
          SizedBox(
              width: MediaQuery.of(context).size.width,
              height: appBar.preferredSize.height * 2,
              child: Text(
                imProductSearchResult.productName.toString(),
                style: TextStyle(
                  fontFamily: 'Montserrat',
                  fontWeight: FontWeight.bold,
                  fontSize: 24.0,
                  color: Colors.black,
                ),
                textAlign: TextAlign.center,
              )),
          SizedBox(
              width: MediaQuery.of(context).size.width,
              height: appBar.preferredSize.height,
              child: Text(
                '\u20B9' + imProductSearchResult.productPrice.toString() + '/-',
                style: TextStyle(
                  fontFamily: 'Montserrat',
                  fontWeight: FontWeight.bold,
                  fontSize: 48.0,
                  color: Colors.black,
                ),
                textAlign: TextAlign.center,
              )),
          SizedBox(
              width: MediaQuery.of(context).size.width,
              height: appBar.preferredSize.height * 2,
              child: TextFormField(
                focusNode: selectedCartProductQtyInputFocusNode,
                controller: selectedCartProductQtyInputTextEditingController,
                textCapitalization: TextCapitalization.characters,
                keyboardType: TextInputType.text,
                style: TextStyle(
                  fontFamily: 'Montserrat',
                  fontWeight: FontWeight.bold,
                  fontSize: 48.0,
                  color: Colors.black,
                ),
                autofocus: true,
                textAlign: TextAlign.center,
                cursorColor: Colors.black,
                cursorWidth: 8.0,
                decoration: InputDecoration(
                    hintStyle: TextStyle(
                        fontFamily: 'Montserrat',
                        fontSize: 48.0,
                        fontWeight: FontWeight.bold)),
                onFieldSubmitted: (value) {
                  if ((value != null) &&
                      (value.toString().length > 0) &&
                      (double.tryParse(selectedCartProductQtyInputTextEditingController.text.toString()) != null) )
                   {
                     print('RequestIMProductQty -> selectedCartProductQtyInputFocusNode -> OnFiledSubmitted -> Text Input ');
                      print(selectedCartProductQtyInputTextEditingController.text.toString());
                      Navigator.of(context).pop(double.parse(selectedCartProductQtyInputTextEditingController.text.toString()));
                   } else {
                    print(
                        'Entered Barcode is either null,empty or invalid. Please check');
                        selectedCartProductQtyInputTextEditingController.text = '';
                        selectedCartProductQtyInputFocusNode.requestFocus();
                  }
                },
                onChanged: (value){
                  if ( (value.toString().length > 1) && !(double.tryParse(selectedCartProductQtyInputTextEditingController.text.toString()) != null) ){
                    selectedCartProductQtyInputTextEditingController.text = '';
                    selectedCartProductQtyInputFocusNode.requestFocus();
                  }
                },
              )),
              // SizedBox(
              //   width:MediaQuery.of(context).size.width,
              //   child: RawKeyboardListener(
              //     focusNode: confirmStockInwardQtyFocusNode,
              //     onKey: null,
              //     child: Container(
              //       decoration: BoxDecoration(
              //         shape: BoxShape.rectangle,
              //         color: (confirmStockInwardQtyFocusNode.hasFocus)?Colors.greenAccent:Colors.blueGrey,
              //         border: Border.all(color:(confirmStockInwardQtyFocusNode.hasFocus)?Colors.greenAccent:Colors.blueGrey),
              //       ),
              //       child: Padding(
              //         padding: const EdgeInsets.fromLTRB(8.0,0.0,0.0,0.0),
              //         child: ElevatedButton(
              //             style: ButtonStyle(
              //                 backgroundColor: (confirmStockInwardQtyFocusNode.hasFocus)?MaterialStatePropertyAll(Colors.greenAccent):MaterialStatePropertyAll(Colors.blueGrey)
              //             ),
              //             onPressed: (){
              //               if((selectedCartProductQtyInputTextEditingController.text.toString().length > 1) && double.tryParse(selectedCartProductQtyInputTextEditingController.text.toString()) != null)
              //                 Navigator.of(context).pop(double.tryParse(selectedCartProductQtyInputTextEditingController.text.toString()));
              //             },
              //             child: Text('CONFIRM STOCK INWARD QTY')
              //         ),
              //       ),
              //     ),
              //   ),
              // ),
        ]))));
  }
}
