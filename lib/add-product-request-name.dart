import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:ansimart/add-product-with-barcode.dart';
import './../main.dart';


class AddProductRequestName extends StatefulWidget {
  const AddProductRequestName({super.key});

  @override
  _AddProductRequestNameState createState() => _AddProductRequestNameState();
}

class _AddProductRequestNameState extends State<AddProductRequestName> {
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
          // singleProductStockInwardQuantity = 0;
          // stockInwardQuantityAvailable = false;
          Navigator.of(context).pop(null);
          // Navigator.of(context).push<dynamic>(
          //     MaterialPageRoute<dynamic>(builder: (BuildContext context) {
          //       return const ShowProductDetails();
          //     }));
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

      newProductName = 'PRODUCT NAME';
      newProductNameAvailable = false;
      focusProductBarCodeButton = false;
      focusProductNameButton =  true;
      focusProductPriceButton = false;
      focusProductCategoryButton =  false;
      focusProductBrandButton =  false;
      focusAddProductButton =  false;

      Navigator.of(context).pop(null);
      Navigator.of(context).push<dynamic>(
          MaterialPageRoute(builder: (BuildContext context){
            return AddNewProduct();
          })
      );
    return true;
    },
    child:
    Scaffold(
          appBar: AppBar(
            automaticallyImplyLeading: false,
            leading: IconButton(
              icon: Icon(Icons.keyboard_backspace),
              tooltip: 'Go Back',
              onPressed: () {
                Navigator.of(context).pop(null);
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
                    child: Text('NAME'),
                  ),
                  Container(
                    height: 100.0,
                    child:
                    TextField(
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
                          newProductName = inputValue.toString().trim();
                          newProductNameAvailable = true;

                          focusProductBarCodeButton = false;
                          focusProductNameButton =  false;
                          focusProductPriceButton = true;
                          focusProductCategoryButton =  false;
                          focusProductBrandButton =  false;
                          focusAddProductButton =  false;

                          Navigator.of(context).pop(null);
                          Navigator.of(context).push<dynamic>(
                            MaterialPageRoute(builder: (BuildContext context){
                              return AddNewProduct();
                            })
                          );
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
                    )),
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
                  // Container(
                  //   width: MediaQuery.of(context).size.width,
                  //   child: ElevatedButton(
                  //       // color: Colors.blue,
                  //       onPressed: () {
                  //         print('RequestValue:inputValue:' +
                  //             imProductNameTextController.text);
                  //         print('RequestValue:inputValue:' + inputValue);
                  //         if (inputValue.length > 0) {
                  //           // Navigator.of(context).pop(inputValue);
                  //           newProductName = inputValue.toString().trim();
                  //           newProductNameAvailable = true;
                  //
                  //           focusProductBarCodeButton = false;
                  //           focusProductNameButton =  false;
                  //           focusProductPriceButton = true;
                  //           focusProductCategoryButton =  false;
                  //           focusProductBrandButton =  false;
                  //           focusAddProductButton =  false;
                  //
                  //           Navigator.of(context).pop(null);
                  //           Navigator.of(context).push<dynamic>(
                  //               MaterialPageRoute(builder: (BuildContext context){
                  //                 return AddProductWithBarcode();
                  //               })
                  //           );
                  //         }
                  //       },
                  //       child: Text('CONFIRM',
                  //           style: TextStyle(
                  //             fontFamily: 'Montserrat',
                  //             fontWeight: FontWeight.bold,
                  //             fontSize: 24.0,
                  //             color: Colors.black,
                  //           ))),
                  // )
                ],
              ))))));
    }
  }
}
