import 'package:flutter/material.dart';
import 'package:ansimart/add-grn-request-supplier-invoice-id.dart';
import 'package:ansimart/add-product-with-barcode.dart';
import 'package:ansimart/add-supplier-invoice-id.dart';
import './../main.dart';

class SingleProductStockInwardRequestQty extends StatefulWidget {
  const SingleProductStockInwardRequestQty({super.key});

  @override
  _SingleProductStockInwardRequestQtyState createState() => _SingleProductStockInwardRequestQtyState();
}

class _SingleProductStockInwardRequestQtyState extends State<SingleProductStockInwardRequestQty> {
  String inputValue = '';
  TextEditingController productPriceTextController =  TextEditingController();
  FocusNode imProductPriceInputFocusNode = new FocusNode();
  FocusNode imProductPriceFormFieldFocusNode = new FocusNode();

  @override
  void initState() {



    WidgetsFlutterBinding.ensureInitialized();
    super.initState();

    productPriceTextController.text = '';


    WidgetsBinding.instance?.addPostFrameCallback((_) {
      // do something
      print("Build Completed");
      FocusScope.of(context).requestFocus(imProductPriceInputFocusNode);
    });
  }

  @override
  Widget build(BuildContext context) {
    return
      Scaffold(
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
                    child:Text('ITEM QTY'),
                  ),
                  RawKeyboardListener(
                    focusNode: imProductPriceFormFieldFocusNode,
                    onKey: (key) {
                      print(key);
                      print(key.data);
                      print(key.runtimeType.toString());
                      print(key.logicalKey.keyId);
                      print(key.logicalKey.keyLabel);
                      if(key.runtimeType.toString() == 'RawKeyDownEvent'){
                        if(key.logicalKey.keyLabel == 'Arrow Down')
                        {
                          print('Arrow Down Pressed');
                        }
                        if(key.logicalKey.keyLabel == 'Arrow Up')
                        {
                          print('Arrow Up Pressed');
                        }
                        if(key.logicalKey.keyLabel == 'Escape')
                        {
                          print('Escape Pressed');
                          Navigator.of(context).pop();
                        }
                      }
                    },
                    child: Container(
                      height:100.0,
                      child: TextFormField(
                        focusNode:imProductPriceInputFocusNode,
                        controller:productPriceTextController,
                        textCapitalization: TextCapitalization.characters,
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
                        onFieldSubmitted: (value){
                          inputValue = value.toString();
                          print('AddProductRequestPrice -> inputValue -> ' + inputValue);
                          if(inputValue != null && inputValue.isNotEmpty)
                          {
                            if(double.parse(inputValue.toString()) > 0)
                            {
                              Navigator.of(context).pop(inputValue);
                            }
                            else
                            {
                              print('AddProductRequestPrice -> inputValue -> ' + 'INVALID INPUT');
                              productPriceTextController.text = '';
                              FocusScope.of(context).requestFocus(imProductPriceInputFocusNode);
                            }
                          }
                        },
                      ),
                    ),
                  ),
                  Container(
                    width: MediaQuery.of(context).size.width,
                    child: ElevatedButton(
                      // color:Colors.blue,
                        onPressed:(){
                          print('RequestValue:inputValue:' + inputValue);
                          if(double.parse(inputValue.toString()) > 0)
                            Navigator.of(context).pop(inputValue);
                        },
                        child:Text('CONFIRM',
                            style:TextStyle(
                              fontFamily: 'Montserrat',
                              fontWeight:FontWeight.bold,
                              fontSize: 24.0,
                              color:Colors.black,
                            ))
                    ),
                  )
                ],
              )

          )
      );

  }
}