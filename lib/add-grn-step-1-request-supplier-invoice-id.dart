import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:ansimart/main.dart';
import 'package:ansimart/add-grn-step-1.dart';


class AddGRNStep1RequestSupplierInvoiceId extends StatefulWidget {
  const AddGRNStep1RequestSupplierInvoiceId({super.key});

  @override
  _AddGRNStep1RequestSupplierInvoiceIdState createState() => _AddGRNStep1RequestSupplierInvoiceIdState();
}

class _AddGRNStep1RequestSupplierInvoiceIdState extends State<AddGRNStep1RequestSupplierInvoiceId> {
  TextEditingController imProductNameTextController = TextEditingController();
  String inputValue = '';

  FocusNode imProductNameTextFormFieldFocusNode = new FocusNode();
  FocusNode imProductNameTextInputFieldFocusNode = new FocusNode();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    imProductNameTextController.text = '';

    WidgetsBinding.instance?.addPostFrameCallback((_) {
      // do something
      print("Build Completed");
      FocusScope.of(context).requestFocus(imProductNameTextInputFieldFocusNode);
    });
  }

  @override
  Widget build(BuildContext context) {
    {
      return FocusScope(
          autofocus: true,
          child: Focus(
          autofocus: true,
          canRequestFocus: true,
          onKey: (data, event) {
        if (event.isKeyPressed(LogicalKeyboardKey.escape)) {
          print('FocusScope -> Focus ->Escape:Handled');
          focusGRNSupplierInvoiceIdButtonNode = true;
          focusGRNSupplierInvoiceAmountButtonNode = false;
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
          return KeyEventResult.handled;
        }
        if (event.isKeyPressed(LogicalKeyboardKey.enter) || event.isKeyPressed(LogicalKeyboardKey.numpadEnter)) {
          print('FocusScope -> Focus ->Enter:Captured');
          // singleProductStockInwardQuantity = 0;
          // stockInwardQuantityAvailable = false;
          Navigator.of(context).pop(null);
          // Navigator.of(context).push<dynamic>(
          //     MaterialPageRoute<dynamic>(builder: (BuildContext context) {
          //       return const ShowProductDetails();
          //     }));
          print('FocusScope -> Focus ->Enter:Handled');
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
    // Navigator.of(context).push<dynamic>(
    // MaterialPageRoute<dynamic>(builder: (BuildContext context) {
    // return const ShowProductDetails();
    // }));
    return true;
    },
    child:
    Scaffold(
      appBar :  AppBar(
      automaticallyImplyLeading: false,
      leading: IconButton(
        icon: Icon(Icons.keyboard_backspace),
        tooltip: 'Go Back',
        onPressed: () {
          focusGRNSupplierInvoiceIdButtonNode = true;
          focusGRNSupplierInvoiceAmountButtonNode = false;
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
          body: Container(
              width: MediaQuery.of(context).size.width,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  Container(
                    child: Text('INVOICE ID'),
                  ),
                  Container(
                    height: 100.0,
                    child:
                    RawKeyboardListener(
                        onKey: (key){
                          print('Key Captured!!');
                          print(key);
                          print(key.data);
                         if(key.runtimeType == RawKeyUpEvent) {
                            print('Key UP Event Captured');
                            print(key.data.keyLabel);
                          }

                          return null;
                          },
                        //   (key) {
                        //   print(key);
                        //   print(key.data);
                        //   print(key.runtimeType.toString());
                        //   print(key.logicalKey.keyId);
                        //   print(key.logicalKey.keyLabel);
                        //   if(key.runtimeType.toString() == 'RawKeyDownEvent'){
                        //     if(key.logicalKey.keyLabel == 'Arrow Down')
                        //     {
                        //       print('Arrow Down Pressed');
                        //     }
                        //     if(key.logicalKey.keyLabel == 'Arrow Up')
                        //     {
                        //       print('Arrow Up Pressed');
                        //     }
                        //     if(key.logicalKey.keyLabel == 'Escape')
                        //     {
                        //       print('Escape Pressed');
                        //       Navigator.of(context).pop();
                        //     }
                        //   }
                        // }
                        focusNode: imProductNameTextFormFieldFocusNode,
                        child: TextField(
                          focusNode: imProductNameTextInputFieldFocusNode,
                          controller: imProductNameTextController,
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
                          onSubmitted: (value) {
                            print('RequestValue:inputValue:' +
                                imProductNameTextController.text);
                            print('RequestValue:inputValue:' + inputValue);
                            if (inputValue.length > 0) {
                              // Navigator.of(context).pop(inputValue);
                              grnSupplierInvoiceId = inputValue.toString().trim().toUpperCase();

                              focusGRNSupplierInvoiceIdButtonNode = false;
                              focusGRNSupplierInvoiceAmountButtonNode = true;
                              focusGRNStockInwardAmountButtonNode = false;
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
                                FocusScope.of(context).requestFocus(imProductNameTextInputFieldFocusNode);
                              }
                          },
                          //
                          //   // if(productNameTextController.text != null && productNameTextController.text != '')
                          //   // {
                          //   //   FirebaseFirestore.instance.collection('stores').doc('KIRANAWALA_STORE_11').collection('PRODUCTS').doc(imSKUToUpdate.toString()).update(<String,dynamic>{'name':productNameTextController.text});
                          //   //
                          //   //   FirebaseDatabase
                          //   //       .instance
                          //   //       .ref()
                          //   //       .child('stores')
                          //   //       .child('KIRANAWALA_STORE_11')
                          //   //       .child('products')
                          //   //       .child(imSKUToUpdate.toString())
                          //   //       .update(<String, String>{
                          //   //     'title':productNameTextController.text
                          //   //   }).then((value){
                          //   //     print('PRODUCT NAME UPDATE SUCCESSFUL :' + imSKUToUpdate.toString());
                          //   //     imProductBasicDetails l_productBasicDetails = new imProductBasicDetails(
                          //   //       productNameTextController.text.toUpperCase(),
                          //   //       imProductSearchResult
                          //   //           .productPrice,
                          //   //       imSKUToUpdate,
                          //   //       imProductSearchResult
                          //   //           .productBarCode,
                          //   //       imProductSearchResult
                          //   //           .productImageURL,
                          //   //       imProductSearchResult
                          //   //           .productCategory,
                          //   //       imProductSearchResult
                          //   //           .productBrand,
                          //   //       'ACTIVE',
                          //   //       imProductSearchResult
                          //   //           .productParentStore,
                          //   //       imProductSearchResult
                          //   //           .productCreationTimeStamp,
                          //   //       imProductSearchResult.productRecentStockOutwardDate,
                          //   //       imProductSearchResult.productRecentStockOutwardTime,
                          //   //       imProductSearchResult.productRecentStockOutwardTimeStamp,
                          //   //       imProductSearchResult.productRecentStockOutwardTimeAsMilliSecondsSinceEpoch,
                          //   //     );
                          //   //
                          //   //     // barCodeSearchResultsMap = <int, ProductBasicDetails>{};
                          //   //     // barCodeSearchResultsMap[skuToUpdate] = l_productBasicDetails;
                          //   //     //
                          //   //     // barCodeSearchResults = <ProductBasicDetails>[];
                          //   //     // barCodeSearchResultsMap.forEach((key, value) {
                          //   //     //   barCodeSearchResults.add(value);
                          //   //     // });
                          //   //
                          //   //     imProductSearchResult = l_productBasicDetails;
                          //   //
                          //   //     imProductCodeToProductBasicDetailsMap.remove(imSKUToUpdate);
                          //   //     imProductCodeToProductBasicDetailsMap[imSKUToUpdate] = l_productBasicDetails;
                          //   //
                          //   //     imProductBasicDetailsList.clear();
                          //   //     imProductCodeToProductBasicDetailsMap.forEach((key, value) {
                          //   //       imProductBasicDetailsList.add(value);
                          //   //     });
                          //   //
                          //   //     Navigator.of(context).pop();
                          //   //     // Navigator.of(context).push<dynamic>(
                          //   //     //     MaterialPageRoute<dynamic>(
                          //   //     //         builder: (BuildContext context) {
                          //   //     //           return InventoryManagerShowProductDetails();
                          //   //     //         }
                          //   //     //     )
                          //   //     // );
                          //   //   }).catchError((dynamic error){
                          //   //     print('PRODUCT NAME UPDATE FAILED :' + skuToUpdate.toString());
                          //   //     Navigator.of(context).pop();
                          //   //     // Navigator.of(context).push<dynamic>(
                          //   //     //     MaterialPageRoute<dynamic>(
                          //   //     //         builder:(BuildContext context){
                          //   //     //           return ShowNameUpdateError();
                          //   //     //         }
                          //   //     //     )
                          //   //     // );
                          //   //   });
                          //   // }
                          // },
                        ))),
                    // TextField(
                    //   controller: productNameTextController,
                    //   textCapitalization: TextCapitalization.characters,
                    //   keyboardType: TextInputType.text,
                    //   minLines: 3,
                    //   maxLines: 3,
                    //   style: TextStyle(
                    //     fontFamily: 'Montserrat',
                    //     fontWeight: FontWeight.bold,
                    //     fontSize: 24.0,
                    //     color: Colors.black,
                    //   ),
                    //   autofocus: true,
                    //   textAlign: TextAlign.center,
                    //   cursorColor: Colors.black,
                    //   cursorWidth: 8.0,
                    //   decoration: InputDecoration(
                    //       hintStyle: TextStyle(
                    //           fontFamily: 'Montserrat',
                    //           fontSize: 30.0,
                    //           fontWeight: FontWeight.bold)),
                    //   onChanged: (value) {
                    //     inputValue = value;
                    //   },
                    // ),
                  Container(
                    width: MediaQuery.of(context).size.width,
                    child: ElevatedButton(
                        // color: Colors.blue,
                        onPressed: () {
                          print('RequestValue:inputValue:' +
                              imProductNameTextController.text);
                          print('RequestValue:inputValue:' + inputValue);
                          if (inputValue.length > 0) {
                            // Navigator.of(context).pop(inputValue);
                            grnSupplierInvoiceId = inputValue.toString().trim().toUpperCase();

                            focusGRNSupplierInvoiceIdButtonNode = false;
                            focusGRNSupplierInvoiceAmountButtonNode = false;
                            focusGRNStockInwardAmountButtonNode = false;
                            focusGRNStockInwardProductCountButtonNode = false;
                            focusGRNStockInwardItemQtyButtonNode = false;
                            focusGRNSupplierNameButtonNode = true;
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
                        },
                        child: Text('CONFIRM',
                            style: TextStyle(
                              fontFamily: 'Montserrat',
                              fontWeight: FontWeight.bold,
                              fontSize: 24.0,
                              color: Colors.black,
                            ))),
                  )
                ],
              ))))));
    }
  }
}
