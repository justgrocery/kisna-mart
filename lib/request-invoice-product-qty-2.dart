import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:ansimart/point-of-sale.dart';
import 'firebase_options.dart';
import 'package:just_audio/just_audio.dart';
import 'package:intl/intl.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';

import 'main.dart';

class RequestInvoiceProductQty extends StatefulWidget {
  final String title = "KIRANAWALA";

  const RequestInvoiceProductQty({super.key});

  @override
  _RequestInvoiceProductQtyState createState() => _RequestInvoiceProductQtyState();
}

class _RequestInvoiceProductQtyState extends State<RequestInvoiceProductQty> {
  _RequestInvoiceProductQtyState() : super();

  final GlobalKey<ScaffoldState> _key = GlobalKey();

  late AppBar appBar;
  Color listViewItemHighlightedColor = Colors.green;
  Color highlightedDuplicateListViewItemColor = Colors.green;
  int highlightedListViewItemIndex = 0;
  int highlightedDuplicateListViewItemIndex = 0;

  FocusNode selectedInvoiceProductQtyInputFocusNode = FocusNode();
  TextEditingController selectedInvoiceProductQtyInputTextEditingController = new TextEditingController();


  String selectedInvoiceProductName = selectedInvoiceProduct['productName'];
  String selectedInvoiceProductImage = selectedInvoiceProduct['productImageURL'];
  double selectedInvoiceProductPrice = double.parse(selectedInvoiceProduct['productPrice'].toString());
  double selectedInvoiceProductBilledQty = double.parse(selectedInvoiceProduct['productBilledQty'].toString());






  // playSound() async {
  //   final player = AudioPlayer();
  //   final duration = await player.setAsset('beep-02.mp3');
  //   player.play();
  // }

  @override
  void initState() {
    super.initState();

    selectedInvoiceProductName = selectedInvoiceProduct['productName'];
    selectedInvoiceProductImage = selectedInvoiceProduct['productImageURL'];
    selectedInvoiceProductPrice = double.parse(selectedInvoiceProduct['productPrice'].toString());
    selectedInvoiceProductBilledQty = double.parse(selectedInvoiceProduct['productBilledQty'].toString());

    // playSound();
    WidgetsBinding.instance?.addPostFrameCallback((_) {
      // do something
      // print("Build Completed");
      FocusScope.of(context).requestFocus(selectedInvoiceProductQtyInputFocusNode);
    });

    selectedInvoiceProductQtyInputTextEditingController.text = selectedInvoiceProductBilledQty.toString();
    selectedInvoiceProductQtyInputFocusNode.addListener(() {
      if(selectedInvoiceProductQtyInputFocusNode.hasFocus) {
        selectedInvoiceProductQtyInputTextEditingController.selection = TextSelection(baseOffset: 0, extentOffset: selectedInvoiceProductQtyInputTextEditingController.text.length);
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
      centerTitle: true,
      title: Container(
        margin: const EdgeInsets.all(2.0),
        decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: const BorderRadius.all(Radius.circular(10.0)),
            border: Border.all(color: Colors.red)),
        child: FittedBox(
          fit:BoxFit.contain,
          child: Text(
              'SELECTED INVOICE PRODUCT QTY UPDATION',
            style: const TextStyle(
              fontFamily: 'Montserrat',
              color: Colors.black,
              fontWeight: FontWeight.bold,
              fontSize: 30.0,
            ),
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
                  image: NetworkImage(selectedCartProductImage),
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ),
          SizedBox(
              width: MediaQuery.of(context).size.width,
              height: appBar.preferredSize.height * 2,
              child: Text(
                selectedCartProductName,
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
                '\u20B9' + selectedCartProductPrice.toString() + '/-',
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
                  height: appBar.preferredSize.height,
                  child: Text(
                    '\u20B9' + selectedInvoiceProductBilledQty.toString() + '/-',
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
                focusNode: selectedInvoiceProductQtyInputFocusNode,
                controller: selectedInvoiceProductQtyInputTextEditingController,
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
                      (double.tryParse(selectedInvoiceProductQtyInputTextEditingController.text.toString()) != null) )
                   {
                    Navigator.of(context).pop(value);
                  } else {
                    print(
                        'Entered Barcode is either null,empty or invalid. Please check');
                    selectedInvoiceProductQtyInputTextEditingController.text = '';
                    selectedInvoiceProductQtyInputFocusNode.requestFocus();
                  }
                },
                onChanged: (value){
                  if ( (value.toString().length > 1) && !(double.tryParse(selectedInvoiceProductQtyInputTextEditingController.text.toString()) != null) ){
                    selectedInvoiceProductQtyInputTextEditingController.text = '';
                    selectedInvoiceProductQtyInputFocusNode.requestFocus();
                  }
                },
              )),
        ]))));
  }
}
