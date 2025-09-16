import 'package:flutter/material.dart';
import 'package:ansimart/home-page-list-view-search.dart';
import 'package:ansimart/main.dart';

import 'add-product-with-barcode.dart';

class AddProductRequestBarCode extends StatefulWidget {
  const AddProductRequestBarCode({super.key});

  @override
  _AddProductRequestBarCodeState createState() => _AddProductRequestBarCodeState();
}
class _AddProductRequestBarCodeState extends State<AddProductRequestBarCode> {
  String barCode = '';
  @override
  Widget build(BuildContext context) {
    return
      WillPopScope(
        onWillPop: () async {
          Navigator.of(context).pop(null);
          return true;
        },
        child: Scaffold(
            appBar: AppBar(
                centerTitle: true,
                automaticallyImplyLeading: false,
                leading:IconButton(
                  icon:Icon(Icons.keyboard_backspace),
                  onPressed: (){
                    newProductBarCodeAvailable = false;
                    focusProductBarCodeButton = true;
                    focusProductNameButton = false;
                    focusProductPriceButton = false;
                    focusProductCategoryButton = false;
                    focusProductBrandButton = false;
                    focusAddProductButton = false;

                    Navigator.of(context).pop(null);
                    Navigator.of(context).push<dynamic>(
                        MaterialPageRoute(
                            builder: (BuildContext context) {
                              return AddNewProduct();
                            })
                    );
                  },
                )
            ),
            body:Container(
                width:MediaQuery.of(context).size.width,
                child:
                Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    TextField(
                      keyboardType: TextInputType.text,
                      // keyboardType: TextInputType.number,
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
                          hintText: 'BARCODE',
                          hintStyle: TextStyle(
                              fontFamily: 'Montserrat',
                              fontSize: 24.0,
                              fontWeight: FontWeight.bold)),
                      onChanged: (value) {
                        barCode = value;
                      },
                      onSubmitted: (value) {
                        if (value.length > 0) {
                          // Navigator.of(context).pop(inputValue);
                          newProductBarCode = value.toString().trim();
                          newProductBarCodeAvailable = true;;

                          focusProductBarCodeButton = false;
                          focusProductNameButton = true;
                          focusProductPriceButton = false;
                          focusProductCategoryButton = false;
                          focusProductBrandButton = false;
                          focusAddProductButton = false;

                          Navigator.of(context).pop(null);
                          Navigator.of(context).push<dynamic>(
                              MaterialPageRoute(
                                  builder: (BuildContext context) {
                                    return AddNewProduct();
                                  })
                          );
                        }
                      }
                    ),
                    // Container(
                    //   width: MediaQuery.of(context).size.width,
                    //   child: ElevatedButton(
                    //       // color:Colors.blue,
                    //       onPressed:(){
                    //         Navigator.of(context).pop(barCode);
                    //       },
                    //       child:Text('CONFIRM',
                    //           style:TextStyle(
                    //             fontFamily: 'Montserrat',
                    //             fontWeight:FontWeight.bold,
                    //             fontSize: 24.0,
                    //             color:Colors.black,
                    //           ))
                    //   ),
                    // )
                  ],
                )

            )
        ),
      );
  }
}
