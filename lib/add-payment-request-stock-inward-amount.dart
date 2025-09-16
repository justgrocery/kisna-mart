import 'package:flutter/material.dart';
import 'add-payment.dart';
import 'package:ansimart/main.dart';
import 'package:intl/intl.dart';

class AddPaymentRequestStockInwardAmount extends StatefulWidget {
  const AddPaymentRequestStockInwardAmount({super.key});

  @override
  _AddPaymentRequestStockInwardAmountState createState() => _AddPaymentRequestStockInwardAmountState();
}

class _AddPaymentRequestStockInwardAmountState extends State<AddPaymentRequestStockInwardAmount> {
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
        appBar:AppBar(
        automaticallyImplyLeading: false,
        leading: IconButton(
          icon: Icon(Icons.keyboard_backspace),
          tooltip: 'Go Back',
          onPressed: () {
            focusGRNSupplierInvoiceIdButtonNode = false;
            focusGRNSupplierInvoiceAmountButtonNode = false;
            focusGRNStockInwardAmountButtonNode = true;
            focusGRNSupplierNameButtonNode = false;
            focusGRNSupplierInvoiceDateButtonNode = false;
            focusGRNStockInwardDateButtonNode = false;
            focusConfirmGRNDetailsButtonNode = false;

            Navigator.pop(context);
            Navigator.of(context).push<dynamic>(
                MaterialPageRoute<dynamic>(
                    builder: (BuildContext context)
                    {
                      return const AddPayment();
                    }));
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
                    child:Text('STOCK INWARD AMOUNT'),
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
                          focusGRNSupplierNameButtonNode = false;
                          focusGRNStockInwardAmountButtonNode = true;
                          focusGRNStockInwardDateButtonNode = false;
                          focusConfirmGRNDetailsButtonNode = false;

                          paymentReceiver = 'N/A';
                          paymentMode = 'CASH';
                          paymentDate = DateFormat('dd-MMM-yyyy').format(DateTime.now()).toString().toUpperCase();
                          amountPaid = 0.0;

                          Navigator.pop(context);
                          Navigator.of(context).push<dynamic>(
                              MaterialPageRoute(
                                  builder: (BuildContext context) {
                                    return AddPayment();
                                  })
                          );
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
                        onFieldSubmitted: (value) {
                          inputValue = value.toString();
                          print('AddProductRequestPrice -> inputValue -> ' +
                              inputValue);
                          if (inputValue != null && inputValue.isNotEmpty) {
                            if (num.tryParse(inputValue) != null) {
                              print('AddProductRequestPrice -> inputValue ->' +
                                  'VALID INPUT');
                              print('AddProductRequestPrice -> inputValue ->' +
                                  inputValue);
                              // Navigator.of(context).pop(num.tryParse(inputValue));
                              amountPaid =
                                  double.parse(inputValue.toString());

                              focusGRNSupplierNameButtonNode = false;
                              focusGRNStockInwardAmountButtonNode = false;
                              focusGRNStockInwardDateButtonNode = true;
                              focusConfirmGRNDetailsButtonNode = false;

                              Navigator.of(context).pop(null);
                              Navigator.of(context).push<dynamic>(
                                  MaterialPageRoute(
                                      builder: (BuildContext context) {
                                        return AddPayment();
                                      })
                              );
                            }
                            else {
                              print('AddProductRequestPrice -> inputValue -> ' +
                                  'INVALID INPUT');
                              productPriceTextController.text = '';
                              FocusScope.of(context).requestFocus(
                                  imProductPriceInputFocusNode);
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
                          if(num.tryParse(inputValue) != null)
                          {
                            print('AddProductRequestPrice -> inputValue ->' + 'VALID INPUT');
                            print('AddProductRequestPrice -> inputValue ->' + inputValue);
                            // Navigator.of(context).pop(num.tryParse(inputValue));
                            grnStockInwardAmount = double.parse(inputValue.toString());
                            amountPaid = double.parse(inputValue.toString());

                            focusGRNSupplierNameButtonNode = false;
                            focusGRNStockInwardAmountButtonNode = false;
                            focusGRNStockInwardDateButtonNode = true;
                            focusConfirmGRNDetailsButtonNode = false;

                            Navigator.of(context).pop(null);
                            Navigator.of(context).push<dynamic>(
                                MaterialPageRoute(
                                    builder: (BuildContext context) {
                                      return AddPayment();
                                    })
                            );
                          }
                          else
                          {
                            print('AddProductRequestPrice -> inputValue -> ' + 'INVALID INPUT');
                            productPriceTextController.text = '';
                            FocusScope.of(context).requestFocus(imProductPriceInputFocusNode);
                          }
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
