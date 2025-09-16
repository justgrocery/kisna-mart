import 'package:flutter/material.dart';
import './../main.dart';


// class AddProductRequestPrice extends StatefulWidget {
//   const AddProductRequestPrice({super.key});
//
//   @override
//   _AddProductRequestPriceState createState() => _AddProductRequestPriceState();
// }
//
// class _AddProductRequestPriceState extends State<AddProductRequestPrice> {
//   String inputValue = '';
//   TextEditingController productPriceTextController =  TextEditingController();
//


class RequestQuantity extends StatefulWidget {

  const RequestQuantity({super.key});

  @override
  _RequestQuantityState createState() => _RequestQuantityState();
}

class _RequestQuantityState extends State<RequestQuantity> {
  String inputValue = '';
  TextEditingController quantityTextController =  TextEditingController();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    quantityTextController.text = '';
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
                    child:Text('QUANTITY'),
                  ),
                  Container(
                    height:100.0,
                    child: TextField(
                      controller:quantityTextController,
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
                              color:Colors.blueGrey,
                            ))
                    ),
                  )
                ],
              )

          )
      );

  }
}
