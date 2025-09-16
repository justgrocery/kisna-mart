// import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../main.dart';
import 'package:firebase_database/firebase_database.dart';


class ProductBasicDetailsRequestPrice extends StatefulWidget {
  @override
  _ProductBasicDetailsRequestPriceState createState() => _ProductBasicDetailsRequestPriceState();
}

class _ProductBasicDetailsRequestPriceState extends State<ProductBasicDetailsRequestPrice> {
  TextEditingController productPriceTextController = TextEditingController();
  String inputValue = '';

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    productPriceTextController.text = newProductPrice.toString();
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
              // Navigator.of(context).pop();
              // Navigator.of(context).push<dynamic>(
              //     MaterialPageRoute<dynamic>(
              //         builder:(BuildContext context){
              //           return ProductUpdateOptions();
              //         }
              //     )
              // );
            },
          ),
          title:Text('CHANGE PRODUCT PRICE',
            style: TextStyle(
              fontFamily: 'Montserrat',
              fontWeight: FontWeight.bold,
              fontSize: 18.0,
              color: Colors.white,
            ),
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
                  Column(
                    children: <Widget>[
                      Container(
                        child: TextField(
                          controller:productPriceTextController,
                          keyboardType: TextInputType.number,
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
                                  fontSize: 24.0,
                                  fontWeight: FontWeight.bold)),
                          onChanged: (value) {
                            inputValue = value.toString();
                          },
                          onSubmitted: (value){
                            Navigator.of(context).pop(num.parse(inputValue));
                          },
                        ),
                      ),
                    ],
                  ),
                  // if(!kIsWeb)
                  // Container(
                  //   width: MediaQuery.of(context).size.width,
                  //   child: ElevatedButton(
                  //       // color:Colors.blue,
                  //       onPressed:() {
                  //         print('RequestValue:inputValue:' + inputValue);
                  //         if (inputValue != null &&
                  //             num.parse(inputValue) > 0) {
                  //             Navigator.of(context).pop(num.parse(inputValue));
                  //
                  //         }
                  //       },
                  //       child:Text('CONFIRM',
                  //           style:TextStyle(
                  //             fontFamily: 'Montserrat',
                  //             fontWeight:FontWeight.bold,
                  //             fontSize: 24.0,
                  //             color:Colors.white,
                  //           ))
                  //   ),
                  // )
                ],
              )

          )
      );

  }
}
