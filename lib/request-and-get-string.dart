// import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:ansimart/inventory-manager-text-based-product-lookup.dart';
import 'package:ansimart/show-category-products-2.dart';
import 'package:ansimart/show-product-details.dart';
import '../../main.dart';
import 'inventory-manager-show-product-details.dart';
import 'inventory-manager.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';


class RequestAndGetString extends StatefulWidget {
  @override
  _RequestAndGetStringState createState() => _RequestAndGetStringState();
}

class _RequestAndGetStringState extends State<RequestAndGetString> {
  TextEditingController productNameTextController = TextEditingController();

  FocusNode productNameTextFormFieldFocusNode = new FocusNode();
  FocusNode productNameTextInputFieldFocusNode = new FocusNode();

  String inputValue = '';
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    print('ProductUpdateRequestName: SKU' + stockPositionProductSearchResult.productSKU.toString() );
    print('ProductUpdateRequestName: NAME' + stockPositionProductSearchResult.productName);
    productNameTextController.text = stockPositionProductSearchResult.productName;
  }

  @override
  Widget build(BuildContext context) {
    {
      AppBar appBar = AppBar(
        automaticallyImplyLeading: false,
        leading: IconButton(
          icon: Icon(Icons.keyboard_backspace),
          tooltip: 'Go Back',
          onPressed: () {
            Navigator.of(context).pop(null);
          },
        ),
        title:Text('CHANGE PRODUCT NAME',
          style: TextStyle(
            fontFamily: 'Montserrat',
            fontWeight: FontWeight.bold,
            fontSize: 18.0,
            color: Colors.white,
          ),
        ),
      );
      return Scaffold(
          appBar:appBar,
          body:
          Container(
              width: MediaQuery.of(context).size.width,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[

                  Container(
                    width:MediaQuery.of(context).size.width,
                    child: Text('CHANGE NAME',
                      style: TextStyle(
                        fontFamily: 'Montserrat',
                        fontWeight: FontWeight.bold,
                        fontSize: 24.0,
                        color: Colors.black,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  Column(
                    children:<Widget>[
                      Container(
                        width:MediaQuery.of(context).size.width,
                        decoration: BoxDecoration(
                          color: Colors.grey
                        ),
                        child: Text('FROM',
                          style: TextStyle(
                            fontFamily: 'Montserrat',
                            fontWeight: FontWeight.bold,
                            fontSize: 24.0,
                            color: Colors.white,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                      Container(
                        child: Text(stockPositionProductSearchResult.productName,
                          maxLines: 3,
                          style: TextStyle(
                            fontFamily: 'Montserrat',
                            fontWeight: FontWeight.bold,
                            fontSize: 24.0,
                            color: Colors.black,
                          ),
                        ),
                      ),
                    ]

                  ),
                  Column(
                    children: <Widget>[
                      Container(
                        width:MediaQuery.of(context).size.width,
                        decoration: BoxDecoration(
                            color: Colors.grey
                        ),
                        child: Text('TO',
                          style: TextStyle(
                            fontFamily: 'Montserrat',
                            fontWeight: FontWeight.bold,
                            fontSize: 24.0,
                            color: Colors.white,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                      SizedBox(
                          width: MediaQuery.of(context).size.width,
                          height: appBar.preferredSize.height * 2,
                          child: RawKeyboardListener(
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
                              focusNode: productNameTextFormFieldFocusNode,
                              child: TextFormField(
                                  focusNode: productNameTextInputFieldFocusNode,
                                  controller: productNameTextController,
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
                                  onChanged: (value) {
                                      inputValue = value;
                                  },
                                onFieldSubmitted: (value) {
                                  print('RequestValue:inputValue:' +
                                      productNameTextController.text);
                                  if (productNameTextController.text != null &&
                                      productNameTextController.text != '') {
                                    Navigator.of(context).pop(
                                        productNameTextController.text);
                                  }
                                },
                              )),)
                    ],
                  ),

                  Container(
                    width: MediaQuery.of(context).size.width,
                    child: ElevatedButton(
                        // color: Colors.blue,
                        onPressed: () {
                          print('RequestValue:inputValue:' + productNameTextController.text);
                          if(productNameTextController.text != null && productNameTextController.text != '')
                            print('RequestValue:inputValue:' + productNameTextController.text);
                          if(productNameTextController.text != null && productNameTextController.text != '')
                          {


                              Navigator.of(context).pop(productNameTextController.text);
                              // Navigator.of(context).push<dynamic>(
                              //     MaterialPageRoute<dynamic>(
                              //         builder:(BuildContext context){
                              //           return ShowNameUpdateError();
                              //         }
                              //     )
                              // );
                            }
                          }                        ,
                        child: Text('CONFIRM',
                            style: TextStyle(
                              fontFamily: 'Montserrat',
                              fontWeight: FontWeight.bold,
                              fontSize: 24.0,
                              color: Colors.blueGrey,
                            ))),
                  )
                ],
              )));
    }
  }
}
