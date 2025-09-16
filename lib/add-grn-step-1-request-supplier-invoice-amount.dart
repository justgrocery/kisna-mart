import 'package:flutter/material.dart';
import 'package:ansimart/add-grn-step-1.dart';
import 'package:ansimart/add-product-with-barcode.dart';
import 'package:ansimart/main.dart';
import 'package:ansimart/add-supplier-invoice-id.dart';

class AddGRNStep1RequestSupplierInvoiceAmount extends StatefulWidget {
  const AddGRNStep1RequestSupplierInvoiceAmount({super.key});

  @override
  _AddGRNStep1RequestSupplierInvoiceAmountState createState() => _AddGRNStep1RequestSupplierInvoiceAmountState();
}

class _AddGRNStep1RequestSupplierInvoiceAmountState extends State<AddGRNStep1RequestSupplierInvoiceAmount> {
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
          icon: Icon(Icons.keyboard_backspace),
          tooltip: 'Go Back',
          onPressed: () {
            focusGRNSupplierInvoiceIdButtonNode = false;
            focusGRNSupplierInvoiceAmountButtonNode = true;
            focusGRNStockInwardAmountButtonNode = false;
            focusGRNSupplierNameButtonNode = false;
            focusGRNSupplierInvoiceDateButtonNode = false;
            focusGRNStockInwardDateButtonNode = false;
            focusConfirmGRNDetailsButtonNode = false;

            Navigator.of(context).pop(null);
            Navigator.of(context).push<dynamic>(
                MaterialPageRoute<dynamic>(
                    builder: (BuildContext context)
                    {
                      return const AddGRNStep1();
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
                    child:Text('SUPPLIER INVOICE AMOUNT'),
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
                          focusGRNSupplierInvoiceIdButtonNode = false;
                          focusGRNSupplierInvoiceAmountButtonNode = true;
                          focusGRNStockInwardAmountButtonNode = false;
                          focusGRNSupplierNameButtonNode = false;
                          focusGRNSupplierInvoiceDateButtonNode = false;
                          focusGRNStockInwardDateButtonNode = false;
                          focusConfirmGRNDetailsButtonNode = false;

                          Navigator.of(context).pop(null);
                          Navigator.of(context).push<dynamic>(
                              MaterialPageRoute<dynamic>(
                                  builder: (BuildContext context)
                                  {
                                    return const AddGRNStep1();
                                  }));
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
                              if(num.tryParse(inputValue) != null)
                                {
                                  print('AddProductRequestPrice -> inputValue ->' + 'VALID INPUT');
                                  print('AddProductRequestPrice -> inputValue ->' + inputValue);
                                  // Navigator.of(context).pop(num.tryParse(inputValue));

                                  grnSupplierInvoiceAmount = double.parse(inputValue.toString());
                                  focusGRNSupplierInvoiceIdButtonNode = false;
                                  focusGRNSupplierInvoiceAmountButtonNode = false;
                                  focusGRNStockInwardAmountButtonNode = true;
                                  focusGRNSupplierNameButtonNode = false;
                                  focusGRNSupplierInvoiceDateButtonNode = false;
                                  focusGRNStockInwardDateButtonNode = false;
                                  focusConfirmGRNDetailsButtonNode = false;

                                  Navigator.of(context).pop(null);
                                  Navigator.of(context).push<dynamic>(
                                    MaterialPageRoute(builder: (BuildContext context){
                                      return AddGRNStep1();
                                    })
                                  );
                                }
                              else
                                {
                                  print('AddProductRequestPrice -> inputValue -> ' + 'INVALID INPUT');
                                  productPriceTextController.text = '';
                                  FocusScope.of(context).requestFocus(imProductPriceInputFocusNode);
                                }
                            }

                          // print(double.parse(inputValue.toString()));

                          // if(double.parse(inputValue.toString()) > 0)
                          //   Navigator.of(context).pop(inputValue);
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

                          if(inputValue != null && inputValue.isNotEmpty)
                          {
                            if(num.tryParse(inputValue) != null)
                            {
                              print('AddProductRequestPrice -> inputValue ->' + 'VALID INPUT');
                              print('AddProductRequestPrice -> inputValue ->' + inputValue);
                              // Navigator.of(context).pop(num.tryParse(inputValue));

                              grnSupplierInvoiceAmount = double.parse(inputValue.toString());
                              focusGRNSupplierInvoiceIdButtonNode = false;
                              focusGRNSupplierInvoiceAmountButtonNode = false;
                              focusGRNStockInwardAmountButtonNode = true;
                              focusGRNSupplierNameButtonNode = false;
                              focusGRNSupplierInvoiceDateButtonNode = false;
                              focusGRNStockInwardDateButtonNode = false;
                              focusConfirmGRNDetailsButtonNode = false;

                              Navigator.of(context).pop(null);
                              Navigator.of(context).push<dynamic>(
                                  MaterialPageRoute(builder: (BuildContext context){
                                    return AddGRNStep1();
                                  })
                              );
                            }
                            else
                            {
                              print('AddProductRequestPrice -> inputValue -> ' + 'INVALID INPUT');
                              productPriceTextController.text = '';
                              FocusScope.of(context).requestFocus(imProductPriceInputFocusNode);
                            }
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
