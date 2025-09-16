import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:ansimart/single-product-stock-inward.dart';
import 'package:ansimart/stock-inward-confirm-supplier.dart';
import '../../main.dart';


class SingleProductStockInwardConfirmLandingPrice extends StatefulWidget {
  const SingleProductStockInwardConfirmLandingPrice({super.key});

  @override
  _SingleProductStockInwardConfirmLandingPriceState createState() => _SingleProductStockInwardConfirmLandingPriceState();
}


class _SingleProductStockInwardConfirmLandingPriceState extends State<SingleProductStockInwardConfirmLandingPrice> {

  FocusNode confirmLandingPriceButtonFocusNode = FocusNode();


  @override
  void initState(){
    WidgetsFlutterBinding.ensureInitialized();
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      FocusScope.of(context).requestFocus(confirmLandingPriceButtonFocusNode);
    });
  }

  @override
  Widget build(BuildContext context) {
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
                Navigator.of(context).pop(null);
                // return KeyEventResult.handled;
              }
              if (event.isKeyPressed(LogicalKeyboardKey.enter) || event.isKeyPressed(LogicalKeyboardKey.numpadEnter)) {
                print('RequestNumber -> FocusScope -> Focus -> Enter -> Handled');
                Navigator.of(context).pop();
                Navigator.of(context).push<dynamic>(MaterialPageRoute<dynamic>(builder: (BuildContext context){
                  return const SingleProductStockInwardConfirmSupplier();
                }));
                return KeyEventResult.handled;
              }
              return KeyEventResult.ignored;
            },
            child:
          WillPopScope(
            onWillPop: () async {
              singleProductStockInwardQuantity = 0;
              stockInwardQuantityAvailable = false;
              Navigator.of(context).pop(null);
              Navigator.of(context).push<dynamic>(MaterialPageRoute<dynamic>(builder:(BuildContext context){
                return const SingleProductStockInward();
              }));
              return true;
            },
            child: Scaffold(
              resizeToAvoidBottomInset: false,
              appBar: AppBar(
                centerTitle: true,
                title: const Text(
                    'STOCK INWARD',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontFamily: 'Montserrat',
                      fontSize: 14.0,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    )
                ),
                automaticallyImplyLeading: false,
                leading: IconButton(
                  icon:const Icon(Icons.keyboard_backspace),
                  onPressed: (){
                    singleProductStockInwardQuantity = 0;
                    stockInwardQuantityAvailable = false;
                    Navigator.of(context).push<dynamic>(MaterialPageRoute<dynamic>(builder:(BuildContext context){
                      return const SingleProductStockInward();
                    }));
                  },
                ),
              ),
              body:
              SingleChildScrollView(
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Center(child: Image.network(stockPositionProductSearchResult.productImageURL,
                                      width:MediaQuery.of(context).size.width,
                                      height:MediaQuery.of(context).size.height/3,
                                      fit:BoxFit.contain)),
                      Center(child: Text(stockPositionProductSearchResult.productName.toString())),

                      Padding(
                        padding: const EdgeInsets.fromLTRB(8,2,8,2),
                        child: Container(
                          decoration: BoxDecoration(
                            shape: BoxShape.rectangle,
                            color: const Color(0xFFFFFFFF),
                            border: Border.all(color: Colors.blueGrey),
                          ),
                          child: Row(
                            children: [
                              const Expanded(child:Text('SKU:', textAlign: TextAlign.left,),),
                              Expanded(child:Text(stockPositionProductSearchResult.productSKU.toString(),textAlign: TextAlign.left,style:const TextStyle(fontWeight: FontWeight.bold)))
                            ],
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(8,2,8,2),
                        child: Container(
                          decoration: BoxDecoration(
                            shape: BoxShape.rectangle,
                            color: const Color(0xFFFFFFFF),
                            border: Border.all(color: Colors.blueGrey),
                          ),
                          child: Row(
                            children: [
                              const Expanded(
                              child:Text('BARCODE:', textAlign: TextAlign.left,),),
                              Expanded(
                              child:Text(stockPositionProductSearchResult.productBarCode.toString().toUpperCase(),textAlign: TextAlign.left,style:const TextStyle(fontWeight: FontWeight.bold)))
                            ],
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(8, 2,8,2),
                        child: Container(
                          decoration: BoxDecoration(
                            shape: BoxShape.rectangle,
                            color: const Color(0xFFFFFFFF),
                            border: Border.all(color: Colors.blueGrey),
                          ),
                          child: Row(
                            children: [
                              const Expanded(
                              child:Text('PRICE:', textAlign: TextAlign.left,),),
                              Expanded(
                              child:Text('Rs.${stockPositionProductSearchResult.productPrice}/-',textAlign: TextAlign.left,style:const TextStyle(fontWeight: FontWeight.bold)))
                            ],
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(8, 2,8,2),
                        child: Container(
                          decoration: BoxDecoration(
                            shape: BoxShape.rectangle,
                            color: const Color(0xFFFFFFFF),
                            border: Border.all(color: Colors.blueGrey),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                  child:Text(singleProductStockInwardUnitLandingPrice.toStringAsFixed(2),textAlign: TextAlign.center,style:const TextStyle(fontWeight: FontWeight.bold)))
                            ],
                          ),
                        ),
                      ),
                        SizedBox(
                          width:MediaQuery.of(context).size.width,
                          child: RawKeyboardListener(
                            focusNode: confirmLandingPriceButtonFocusNode,
                            onKey: null,
                            child: Container(
                              decoration: BoxDecoration(
                              shape: BoxShape.rectangle,
                              color: (confirmLandingPriceButtonFocusNode.hasFocus)?Colors.greenAccent:Colors.blueGrey,
                              border: Border.all(color:(confirmLandingPriceButtonFocusNode.hasFocus)?Colors.greenAccent:Colors.blueGrey),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.fromLTRB(8.0,0.0,0.0,0.0),
                                child: ElevatedButton(
                                    style: ButtonStyle(
                                        backgroundColor: (confirmLandingPriceButtonFocusNode.hasFocus)?MaterialStatePropertyAll(Colors.greenAccent):MaterialStatePropertyAll(Colors.blueGrey)
                                    ),
                                  onPressed: (){
                                    Navigator.of(context).pop();
                                    Navigator.of(context).push<dynamic>(MaterialPageRoute<dynamic>(builder: (BuildContext context){
                                    return const SingleProductStockInwardConfirmSupplier();
                                    }));
                                  },
                                  child: Text('CONFIRM LANDING PRICE')
                                ),
                              ),
                            ),
                          ),
                        )
                    ]
                ),
              ),
            ),
          )));
  }
}