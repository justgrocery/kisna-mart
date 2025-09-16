import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:ansimart/main.dart';

class POSRequestQty extends StatefulWidget {
  const POSRequestQty({super.key});

  @override
  _POSRequestQtyState createState() => _POSRequestQtyState();
}

class _POSRequestQtyState extends State<POSRequestQty> {
  String inputValue = '';
  TextEditingController qtyTextController =  TextEditingController();
  FocusNode qtyInputFocusNode = new FocusNode();

  @override
  void initState() {

    WidgetsFlutterBinding.ensureInitialized();
    super.initState();

    qtyTextController.text = selectedCartProductQty.toString();

    qtyInputFocusNode.addListener(() {
      if(qtyInputFocusNode.hasFocus) {
        qtyTextController.selection = TextSelection(baseOffset: 0, extentOffset: qtyTextController.text.length);
      }
    });

    WidgetsBinding.instance?.addPostFrameCallback((_) {
      // do something
      // print("Build Completed");
      FocusScope.of(context).requestFocus(qtyInputFocusNode);
    });
  }

  @override
  Widget build(BuildContext context) {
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
        print('FocusScope -> Focus ->arrowDown:Handled');
        return KeyEventResult.handled;
      }
      if (event.isKeyPressed(LogicalKeyboardKey.arrowUp)) {
        print('FocusScope:Arrow Key Up Pressed.');
        return KeyEventResult.handled;
      }
      if (event.isKeyPressed(LogicalKeyboardKey.tab)) {
        print('FocusScope -> Focus -> Tab -> Captured');
        print('FocusScope -> Focus ->Tab -> Handled');
        return KeyEventResult.handled;
      }
      if (event.isKeyPressed(LogicalKeyboardKey.escape)) {
        print('FocusScope -> Focus ->Escape:Handled');
        Navigator.of(context).pop(null);
        return KeyEventResult.handled;
      }
      if (event.isShiftPressed && event.isKeyPressed(LogicalKeyboardKey.tab)) {
        print('FocusScope -> Focus -> Shift : Captured');
        return KeyEventResult.handled;
      }
      if (event.isKeyPressed(LogicalKeyboardKey.enter) || event.isKeyPressed(LogicalKeyboardKey.numpadEnter)) {
        print('FocusScope -> Focus ->Enter:Handled');
          print('Requested Qty Entered:');
          logMessage = logMessage + '\n' +'FocusScope -> Focus ->Enter:Handled';
          print(qtyTextController.text.toString());
          logMessage = logMessage + '\n' +'FocusScope -> Qty Entered -> ' + qtyTextController.text.toString();
          if(double.parse(qtyTextController.text.toString()) >= 0)
          {
            Navigator.of(context).pop(double.parse(qtyTextController.text.toString()));
          }
          else
          {
            qtyTextController.text = '0';
            FocusScope.of(context).requestFocus(qtyInputFocusNode);
          }

        return KeyEventResult.handled;
      }
      return KeyEventResult.ignored;
    },
      child:Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          leading: IconButton(
            icon:Icon(Icons.keyboard_backspace),
            tooltip: 'Go Back',
            onPressed: (){
              Navigator.of(context).pop(null);
//                Navigator.of(context).push<dynamic>(MaterialPageRoute<dynamic>(builder:(BuildContext context){
//                  return UpdateProductDetails();
//                }));
            },
          ),
        ),
          body:
          Container(
              width:MediaQuery.of(context).size.width,
              child:
              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  Container(
                    child:Text(
                        selectedCartProductName,
                      style:TextStyle(
                        fontFamily: 'Montserrat',
                        fontWeight:FontWeight.bold,
                        fontSize: 24.0,
                        color:Colors.black,
                      ),
                    ),
                  ),
                  Container(
                    child:Text(
                      '\u20B9' + selectedCartProductPrice.toString() + '/-',
                      style:TextStyle(
                        fontFamily: 'Montserrat',
                        fontWeight:FontWeight.bold,
                        fontSize: 24.0,
                        color:Colors.black,
                      ),
                    ),
                  ),
                  Container(
                    child:Text('QUANTITY'),
                  ),
                  Container(
                    height:100.0,
                    child: TextField(
                      focusNode: qtyInputFocusNode,
                      controller:qtyTextController,
                      // textCapitalization: TextCapitalization.characters,
                      keyboardType: TextInputType.number,
                      minLines: 3,
                      maxLines: 3,
//                    keyboardType: TextInputType.text,
                      style:TextStyle(
                        fontFamily: 'Montserrat',
                        fontWeight:FontWeight.bold,
                        fontSize: 24.0,
                        color:Colors.black,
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
                      onChanged: (value) {
                        inputValue = value;
                      },
                      onSubmitted: (value){
                        inputValue = value;
                        print('RequestValue:inputValue:' + inputValue);
                        if (inputValue != null && inputValue.length > 0) {
                          if (double.parse(inputValue.toString()) >= 0)
                            {
                              Navigator.of(context).pop(inputValue);
                            }
                          else
                            {
                              qtyTextController.text = '0';
                              FocusScope.of(context).requestFocus(qtyInputFocusNode);
                            }
                        }
                        else
                          {
                            qtyTextController.text = '0';
                            FocusScope.of(context).requestFocus(qtyInputFocusNode);
                          }
                      },
                    ),
                  ),
                  // Container(
                  //   width: MediaQuery.of(context).size.width,
                  //   child: ElevatedButton(
                  //       // color:Colors.blue,
                  //       onPressed:(){
                  //         inputValue = qtyTextController.text;
                  //         print('RequestValue:inputValue:' + inputValue);
                  //         print('RequestValue:inputValue:' + inputValue);
                  //         if (inputValue != null && inputValue.length > 0) {
                  //           if (double.parse(inputValue.toString()) >= 0)
                  //           {
                  //             Navigator.of(context).pop(inputValue);
                  //           }
                  //           else
                  //           {
                  //             qtyTextController.text = '0';
                  //             FocusScope.of(context).requestFocus(qtyInputFocusNode);
                  //           }
                  //         }
                  //         else
                  //         {
                  //           qtyTextController.text = '0';
                  //           FocusScope.of(context).requestFocus(qtyInputFocusNode);
                  //         }
                  //       },
                  //       child:Text('CONFIRM',
                  //           style:TextStyle(
                  //             fontFamily: 'Montserrat',
                  //             fontWeight:FontWeight.bold,
                  //             fontSize: 24.0,
                  //             color:Colors.blueAccent,
                  //           ))
                  //   ),
                  // )
                ],
              )

          )
      )
    )
      );

  }
}
