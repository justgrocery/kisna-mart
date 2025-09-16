import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/services.dart';
import 'package:ansimart/algolia-product-name-lookup-standalone.dart';
import 'package:ansimart/point-of-sale/barcode-scanner.dart';
import 'package:ansimart/pos-text-based-product-lookup.dart';
import 'package:ansimart/product-update-select-image.dart';
import 'package:ansimart/product-update-options.dart';
import 'package:ansimart/retrieve-and-show-barcode-results.dart';
import 'package:ansimart/show-products-stream-builder.dart';

import 'add-product-request-barcode.dart';
import 'algolia-product-name-lookup.dart';
import 'home-page-list-view-search.dart';
import 'inventory-manager-text-based-product-lookup.dart';
import 'main.dart';
import 'dart:io' show Platform;

class ShowProductDetails extends StatefulWidget {
  const ShowProductDetails({super.key});

  @override
  _ShowProductDetailsState createState() => _ShowProductDetailsState();
}

class _ShowProductDetailsState extends State<ShowProductDetails> {

  String imProductImageURL = 'https://firebasestorage.googleapis.com/v0/b/oshop-21421.appspot.com/o/organization%2Fkiranawala.jpg?alt=media&token=07614d66-6dbc-4e09-a2c5-7db7bf4efdad';


  final storageRef = FirebaseStorage.instance.ref();

  // PlatformFile? file;
  // Future<void> picksinglefile() async {
  //   FilePickerResult? result = await FilePicker.platform.pickFiles(type: FileType.image);
  //   if (result != null) {
  //     file = result.files.first;
  //     // file == null ? false : OpenFile.open(file!.path.toString());
  //     if (file != null) {
  //       print('Preparing to upload image.');
  //       selectedUploadImagePath = file!.path.toString();
  //       selectedUploadImageName = file!.name.toString();
  //       Navigator.of(context).push<dynamic>(MaterialPageRoute(builder: (BuildContext context){
  //         return UploadImage();
  //       })).then((value) {
  //         print('Add Product With BarCode: Returned Image URL:' + value.toString());
  //         setState(() {
  //           productImageURL = value.toString();
  //         });
  //       });
  //     }
  //   }
  // }

  TextEditingController barcodeInputTextController = new TextEditingController();

  FocusNode barCodeInputTextFormFieldFocusNode = new FocusNode();
  FocusNode barCodeInputTextFieldFocusNode = new FocusNode();
  FocusNode productImageFocusNode = new FocusNode();
  FocusNode productDetailsFocusNode = new FocusNode();

  FocusNode textSearchButtonFocusNode = new FocusNode();
  FocusNode textSearchButtonFieldFocusNode = new FocusNode();

  Future getBarCode() async {
    print('HomePageListViewSearch -> getBarCode');

    setState(() {
      searchingBarCode = true;
      imBarCodeSearchResults = <imProductBasicDetails>[];
      imBarCodeSearchResultsMap = <int, imProductBasicDetails>{};
    });

    Navigator.of(context).push<dynamic>(
        MaterialPageRoute<dynamic>(builder: (BuildContext context) {
          return const AddProductRequestBarCode();
        })).then((dynamic value){
      if(value != null) {
        imBarCodeToSearch = value.toString();
        if (kDebugMode) {
          print(imBarCodeToSearch);
        }
        if (imBarCodeToSearch.isNotEmpty) {
          Navigator.of(context).pop();
          Navigator.push<dynamic>(context,
              MaterialPageRoute<dynamic>(builder: (BuildContext context) {
                return const RetrieveAndShowBarCodeResults();
              }));
        }
        else {
          setState(() {
            imRetrievingProductDetails = false;
            Navigator.of(context).pop();
          });
        }
      }
    });
  }


  @override
  void initState() {
    WidgetsFlutterBinding.ensureInitialized();
    super.initState();

    print('ShowProductDetails -> initState');

    if(imProductFound) {
      imSKUToUpdate = imProductSearchResult.productID;
      imProductImageURL = imProductSearchResult.productImageURL;
    }

    if (kDebugMode) {
      print('ShowProductDetails -> initState -> productSearchResult ->');
      print(imProductSearchResult);
      print('ShowProductDetails -> initState -> productImageURL ->' + imProductImageURL.toString());
      print('ShowProductDetails -> initState -> imProductBasicDetailsList ->' + imProductBasicDetailsList.length.toString());
    }

    if(kIsWeb) {
      WidgetsBinding.instance?.addPostFrameCallback((_) {
        FocusScope.of(context).requestFocus(barCodeInputTextFieldFocusNode);
      });
    }
  }

  @override
  Widget build(BuildContext context) {


    AppBar appBar = AppBar(
        automaticallyImplyLeading: false,
        centerTitle: true,
        title: const Text('PRODUCT DETAILS',
            style: TextStyle(
              fontFamily: 'Montserrat',
              fontSize: 18.0,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            )),
        leading: IconButton(
            icon: Icon(Icons.home),
            onPressed: () {
              Navigator.of(context).pop();
              Navigator.of(context).push<dynamic>(
                  MaterialPageRoute<dynamic>(builder: (BuildContext context) {
                    return HomePageListViewSearch();
                  }));
            }));
    return WillPopScope(
      onWillPop: () async {
        Navigator.of(context).pop();
        // Navigator.of(context).push<dynamic>(MaterialPageRoute<dynamic>(builder:(BuildContext context){
        //   return const HomePageListViewSearch();
        // }));
        return true;
      },
      child:
      FocusScope(
      // autofocus: true,
      child: Focus(
      // autofocus: true,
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
      print('FocusScope -> Focus -> F5 -> Captured');
      print('FocusScope -> Focus -> F5 -> Handled');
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
      if(barCodeInputTextFieldFocusNode.hasFocus)
        {
          print('Bar Code Input Field has Focus');
          print('Switching Focus to Image');
          FocusScope.of(context).requestFocus(productImageFocusNode);
          setState(() {

          });
        }
      if(productImageFocusNode.hasFocus)
      {
        print('Product Image Node has Focus');
        FocusScope.of(context).requestFocus(productDetailsFocusNode);
        setState(() {
        });
        print('Switching Focus to Product Details');
      }
      if(productDetailsFocusNode.hasFocus)
        {
          print('Product Details Node has Focus');
          FocusScope.of(context).requestFocus(barCodeInputTextFieldFocusNode);
          setState(() {
          });
          print('Switching Focus to Product Details');
        }
      print('FocusScope -> Focus ->arrowDown:Handled');
      return KeyEventResult.handled;
      }
      if (event.isKeyPressed(LogicalKeyboardKey.arrowUp)) {
      print('FocusScope:Arrow Key Up Pressed.');
      if(barCodeInputTextFieldFocusNode.hasFocus)
        {
          print('Barcode input field has Focus.');
          print('Switching Focus to Product Details Node');
          FocusScope.of(context).requestFocus(productDetailsFocusNode);
        }
      if(productImageFocusNode.hasFocus)
      {
        print('Product Image Node has Focus.');
        print('Switching Focus to Barcode Input Node');
        FocusScope.of(context).requestFocus(barCodeInputTextFieldFocusNode);
      }
      if(productDetailsFocusNode.hasFocus)
      {
        print('Barcode Input Node has Focus.');
        print('Switching Focus to Product Details Node');
        FocusScope.of(context).requestFocus(productImageFocusNode);
      }
      setState(() {
      });
      print('FocusScope -> Focus ->arrowUp:Handled');
      return KeyEventResult.handled;
      }
      if (event.isKeyPressed(LogicalKeyboardKey.tab)) {
      print('FocusScope -> Focus ->Tab:Handled');

      return KeyEventResult.handled;
      }
      if (event.isKeyPressed(LogicalKeyboardKey.escape)) {
        print('FocusScope -> Focus ->Escape:Handled');
        FocusScope.of(context).requestFocus(barCodeInputTextFieldFocusNode);
        setState(() {
        });
        return KeyEventResult.handled;
      }
      if (event.isKeyPressed(LogicalKeyboardKey.enter) ||
      event.isKeyPressed(LogicalKeyboardKey.numpadEnter)) {
      print('FocusScope -> Focus ->Enter:Handled');
      if(productDetailsFocusNode.hasFocus) {
        Future<void> future = showModalBottomSheet(
            context: context,
            builder: (BuildContext context) {
              return BottomSheet(
                  onClosing: () {},
                  builder: (BuildContext context) {
                    imSKUToUpdate = imProductSearchResult.productID;
                    stockPositionProductSearchResult = stockPositionSKUToProductDetailsMap[imSKUToUpdate]!;
                    return ProductUpdateOptions();
                  });
            });
        future.then((void value) => {setState(() {})});
      }
      if(productImageFocusNode.hasFocus)
        {
          Navigator.of(context).pop();
          Navigator.of(context).push<dynamic>(
              MaterialPageRoute<dynamic>(
                  builder:(BuildContext context){
                    return ProductUpdateChangeImage();
                  }
              )
          );
        }
      return KeyEventResult.handled;
      }
      return KeyEventResult.ignored;
      },
      child:
    Scaffold(
        appBar: appBar,
        body:
        SizedBox(
          height: MediaQuery.of(context).size.height - appBar.preferredSize.height,
        child:Column(
            children: <Widget>[
              if(kIsWeb)
                  SizedBox(
                    height: appBar.preferredSize.height,
                    child: Row(
                      children: [
                        Expanded(flex: 2,
                          child: RawKeyboardListener(
                              focusNode: barCodeInputTextFormFieldFocusNode,
                              child: TextFormField(
                                focusNode: barCodeInputTextFieldFocusNode,
                                keyboardType: TextInputType.text,
                                // autofocus: true,
                                textAlign: TextAlign.center,
                                cursorColor: Colors.black,
                                cursorWidth: 8.0,
                                decoration: InputDecoration(
                                    hintText: 'BARCODE',
                                    hintStyle: TextStyle(
                                        fontFamily: 'Montserrat',
                                        fontSize: 24.0,
                                        fontWeight: FontWeight.bold)),
                                controller: barcodeInputTextController,
                                onChanged: (dynamic value) {
                                  imBarCodeToSearch =
                                      barcodeInputTextController.text;
                                },
                                onTap: () {
                                  FocusScope.of(context).requestFocus(
                                      barCodeInputTextFieldFocusNode);
                                  setState(() {

                                  });
                                },
                                onFieldSubmitted: (value) {
                                  if (value != null) {
                                    imBarCodeToSearch = value.toString();
                                    if (kDebugMode) {
                                      print(imBarCodeToSearch);
                                    }
                                    if (imBarCodeToSearch.isNotEmpty) {
                                      Navigator.of(context).pop(null);
                                      Navigator.push<dynamic>(context,
                                          MaterialPageRoute<dynamic>(
                                              builder: (BuildContext context) {
                                                return const RetrieveAndShowBarCodeResults();
                                              }));
                                    }
                                  }
                                },
                              ),
                              onKey: (RawKeyEvent event) {
                                if (event.isKeyPressed(
                                    LogicalKeyboardKey.tab)) {
                                  print('keyboard TAB pressed');
                                  imBarCodeToSearch =
                                      barcodeInputTextController.text;
                                  print(
                                      'ShowProductDetails -> TAB -> imBarCodeToSearch -> ' +
                                          imBarCodeToSearch.toString());
                                  if (kIsWeb) {
                                    if (kDebugMode) {
                                      print('Platform is WEB');
                                      print('Invoking Search in Local DB');
                                    }
                                    textBasedSearchResultMap = {};
                                    stockPositionSKUToProductDetailsMap
                                        .forEach((key, value) {
                                      textBasedSearchResultMap[value
                                          .productSKU] = value;
                                    });

                                    textBasedSearchResultList = [];
                                    textBasedSearchResultMap.forEach((key,
                                        value) {
                                      textBasedSearchResultList.add(value);
                                    });

                                    highlightedTextBasedSearchResultItemIndex =
                                    0;

                                    Navigator.of(context).pop();
                                    Navigator.of(context).push<dynamic>(
                                        MaterialPageRoute<dynamic>(
                                            builder: (BuildContext context) {
                                              return const InventoryManagerTextBasedProductLookup();
                                            })
                                    );
                                    Navigator.of(context).pop();
                                    Navigator.of(context).push<dynamic>(
                                        MaterialPageRoute<dynamic>(
                                            builder: (BuildContext context) {
                                              return const InventoryManagerTextBasedProductLookup();
                                            })
                                    );
                                  }
                                  else if (Platform.isAndroid) {
                                    if (kDebugMode) {
                                      print('Platform is ANDROID');
                                      print('Invoking Algolia Search');
                                    }
                                  }
                                }
                                if (event.isKeyPressed(
                                    LogicalKeyboardKey.escape)) {
                                  print('keyboard ESC pressed');
                                  // Navigator.of(context).pop();
                                  // Navigator.of(context).push<dynamic>(
                                  //     MaterialPageRoute<dynamic>(builder: (BuildContext context) {
                                  //       return const RetrieveAndShowBarCodeResults();
                                  //     })
                                  // );
                                }
                              }
                          ),
                        ),
                        Expanded(
                          flex: 2,
                          child: RawKeyboardListener(
                              focusNode: textSearchButtonFocusNode,
                              child: IconButton(
                                icon: Icon(Icons.textsms_outlined),
                                onPressed: () {
                                  print(
                                      'ShowProductDetails -> textSearchButtonFocusNode -> onPressed()');
                                  if (kIsWeb) {
                                    if (kDebugMode) {
                                      print('Platform is WEB');
                                      print('Invoking Search in Local DB');
                                    }

                                    textBasedSearchResultMap = {};
                                    stockPositionSKUToProductDetailsMap
                                        .forEach((key, value) {
                                      textBasedSearchResultMap[value
                                          .productSKU] = value;
                                    });

                                    textBasedSearchResultList = [];
                                    textBasedSearchResultMap.forEach((key,
                                        value) {
                                      textBasedSearchResultList.add(value);
                                    });

                                    highlightedTextBasedSearchResultItemIndex =
                                    0;

                                    Navigator.of(context).pop();
                                    Navigator.of(context).push<dynamic>(
                                        MaterialPageRoute<dynamic>(
                                            builder: (BuildContext context) {
                                              return const InventoryManagerTextBasedProductLookup();
                                            })
                                    );
                                  }
                                  else if (Platform.isAndroid) {
                                    if (kDebugMode) {
                                      print('Platform is ANDROID');
                                      print('Invoking Algolia Search');
                                      Navigator.of(context).pop();
                                      Navigator.of(context).push<dynamic>(
                                          MaterialPageRoute<dynamic>(
                                              builder: (BuildContext context) {
                                                return InventoryManagerTextBasedProductLookup();
                                              })
                                      ).then((value) =>
                                      {
                                        print(value)
                                      });
                                    }
                                  }
                                },
                                focusNode: textSearchButtonFieldFocusNode,
                              ),
                              onKey: (RawKeyEvent event) {
                                if (event.isKeyPressed(
                                    LogicalKeyboardKey.tab)) {
                                  print('keyboard TAB pressed');
                                  imBarCodeToSearch =
                                      barcodeInputTextController.text;
                                  print(
                                      'ShowProductDetails -> TAB -> imBarCodeToSearch -> ' +
                                          imBarCodeToSearch.toString());

                                  textBasedSearchResultMap = {};
                                  stockPositionSKUToProductDetailsMap
                                      .forEach((key, value) {
                                    textBasedSearchResultMap[value
                                        .productSKU] = value;
                                  });

                                  textBasedSearchResultList = [];
                                  textBasedSearchResultMap.forEach((key,
                                      value) {
                                    textBasedSearchResultList.add(value);
                                  });

                                  highlightedTextBasedSearchResultItemIndex =
                                  0;

                                  Navigator.of(context).pop();
                                  Navigator.of(context).push<dynamic>(
                                      MaterialPageRoute<dynamic>(
                                          builder: (BuildContext context) {
                                            return const InventoryManagerTextBasedProductLookup();
                                          })
                                  );
                                }
                                if (event.isKeyPressed(
                                    LogicalKeyboardKey.escape)) {
                                  print('keyboard ESC pressed');
                                  // Navigator.of(context).pop();
                                  // Navigator.of(context).push<dynamic>(
                                  //     MaterialPageRoute<dynamic>(builder: (BuildContext context) {
                                  //       return const RetrieveAndShowBarCodeResults();
                                  //     })
                                  // );
                                }
                              }
                          ),)
                      ],
                    ),
                  ),

              // TextField(
              //
              //   // keyboardType: TextInputType.number,
              //   style:TextStyle(
              //     fontFamily: 'Montserrat',
              //     fontWeight:FontWeight.bold,
              //     fontSize: 24.0,
              //     color:Colors.black,
              //   ),
              //   autofocus: true,
              //   textAlign: TextAlign.center,
              //   cursorColor: Colors.black,
              //   cursorWidth: 8.0,
              //   decoration: InputDecoration(
              //       hintText: 'BARCODE',
              //       hintStyle: TextStyle(
              //           fontFamily: 'Montserrat',
              //           fontSize: 24.0,
              //           fontWeight: FontWeight.bold)),
              //   onChanged: (value) {
              //     imBarCodeToSearch = value;
              //   },
              //   onSubmitted: (value){
              //     if(value != null) {
              //       imBarCodeToSearch = value.toString();
              //       if (kDebugMode) {
              //         print(imBarCodeToSearch);
              //       }
              //       if (imBarCodeToSearch.isNotEmpty) {
              //         Navigator.push<dynamic>(context,
              //             MaterialPageRoute<dynamic>(builder: (BuildContext context) {
              //               return const RetrieveAndShowBarCodeResults();
              //             }));
              //       }
              //     }
              //   },
              // ),

              if(imProductFound)
               SizedBox(
                    height: MediaQuery.of(context).size.height - appBar.preferredSize.height * 4,
                    width: MediaQuery.of(context).size.width,
                  child:
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                    RawKeyboardListener(
                    focusNode: productImageFocusNode,
                    onKey: null,
                    child:
                    SizedBox(
                        height:(MediaQuery.of(context).size.height - appBar.preferredSize.height * 2)  * 0.25,
                        child:Container(
                          decoration: BoxDecoration(color:(productImageFocusNode.hasFocus?Colors.blue:Colors.white)),
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Center(
                                child: Image.network(
                                          stockPositionProductSearchResult.productImageURL,
                                          height: (MediaQuery.of(context).size.height - appBar.preferredSize.height * 2) * 0.25,
                                          fit: BoxFit.contain
                                )
                            ),
                          ),
                        ),
                      ),
                      ),
                      RawKeyboardListener(
                        focusNode: productDetailsFocusNode,
                        child: SizedBox(
                          height:(MediaQuery.of(context).size.height - appBar.preferredSize.height * 2) * 0.5,
                          child:
                             GestureDetector(
                              onTap: (){
                                // Future<void> future = showModalBottomSheet(
                                //     context: context,
                                //     builder: (BuildContext context) {
                                //       return BottomSheet(
                                //           onClosing: () {},
                                //           builder: (BuildContext context) {
                                //             imSKUToUpdate = imProductSearchResult.productID;
                                //             return ProductUpdateOptions();
                                //           });
                                //     });
                                // future.then((void value) => {setState(() {})});

                                imSKUToUpdate =
                                    imProductSearchResult.productID;

                                stockPositionProductToUpdate = stockPositionProductSearchResult;
                                stockPositionProductSKUToUpdate = stockPositionProductSearchResult.productSKU;

                                // Navigator.of(context).pop();
                                print('ShowProductDetails -> ProductUpdateOptions -> Invoking now...');
                                Navigator.of(context).push<dynamic>(
                                    MaterialPageRoute<dynamic>(
                                        builder: (BuildContext context) {
                                          return ProductUpdateOptions();
                                        }
                                    )
                                ).then((value){
                                  print('Product Update Status:' + value.toString());
                                  print(stockPositionProductSearchResult.productName);
                                  print(imProductSearchResult.productName);
                                  print('Returned from ProductUpdateOptions()');
                                  print('Refreshing State.....');
                                  setState(() {

                                  });
                                });
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                  color:(productDetailsFocusNode.hasFocus?Colors.blue:Colors.white)
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.center,
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: <Widget>[
                                        SizedBox(
                                          height: appBar.preferredSize.height / 2 ,
                                          child: Center(
                                              child:
                                              Text(stockPositionProductSearchResult.productName.toString(),
                                                  style: const TextStyle(
                                                      fontFamily: 'Montserrat',
                                                      fontSize: 12.0,
                                                      fontWeight: FontWeight.bold)
                                              )),
                                        ),
                                        SizedBox(
                                          height: appBar.preferredSize.height / 2,
                                          child: Padding(
                                            padding: const EdgeInsets.fromLTRB(
                                              8,
                                              2,
                                              8,
                                              2,
                                            ),
                                            child: Container(
                                              decoration: BoxDecoration(
                                                shape: BoxShape.rectangle,
                                                color: const Color(0xFFFFFFFF),
                                                border: Border.all(color: Colors.blueGrey),
                                              ),
                                              child: Row(
                                                children: [
                                                  const Expanded(
                                                    flex:2,
                                                    child: Text(
                                                      'SKU:',
                                                      textAlign: TextAlign.left,
                                                        style: const TextStyle(
                                                            fontFamily: 'Montserrat',
                                                            fontSize: 12,
                                                            fontWeight: FontWeight.bold)
                                                    ),
                                                  ),
                                                  Expanded(
                                                    flex:2,
                                                      child: Text(stockPositionProductSearchResult.productSKU.toString(),
                                                          textAlign: TextAlign.left,
                                                          style: const TextStyle(
                                                              fontFamily: 'Montserrat',
                                                              fontSize: 12,
                                                              fontWeight: FontWeight.bold)))
                                                ],
                                              ),
                                            ),
                                          ),
                                        ),
                                        SizedBox(
                                          height: appBar.preferredSize.height / 2,
                                          child: Padding(
                                            padding: const EdgeInsets.fromLTRB(
                                              8,
                                              2,
                                              8,
                                              2,
                                            ),
                                            child: Container(
                                              decoration: BoxDecoration(
                                                shape: BoxShape.rectangle,
                                                color: const Color(0xFFFFFFFF),
                                                border: Border.all(color: Colors.blueGrey),
                                              ),
                                              child: Row(
                                                children: [
                                                  const Expanded(
                                                    flex:2,
                                                    child: Text(
                                                      'BARCODE:',
                                                      textAlign: TextAlign.left,
                                                        style: const TextStyle(
                                                            fontFamily: 'Montserrat',
                                                            fontSize: 12,
                                                            fontWeight: FontWeight.bold)
                                                    ),
                                                  ),
                                                  Expanded(
                                                    flex:2,
                                                      child: Text(
                                                          stockPositionProductSearchResult.productBarCode
                                                              .toString()
                                                              .toUpperCase(),
                                                          textAlign: TextAlign.left,
                                                          style: const TextStyle(
                                                              fontFamily: 'Montserrat',
                                                              fontSize: 12,
                                                              fontWeight: FontWeight.bold)))
                                                ],
                                              ),
                                            ),
                                          ),
                                        ),
                                        SizedBox(
                                          height: appBar.preferredSize.height / 2,
                                          child: Padding(
                                            padding: const EdgeInsets.fromLTRB(
                                              8,
                                              2,
                                              8,
                                              2,
                                            ),
                                            child: Container(
                                              decoration: BoxDecoration(
                                                shape: BoxShape.rectangle,
                                                color: const Color(0xFFFFFFFF),
                                                border: Border.all(color: Colors.blueGrey),
                                              ),
                                              child: Row(
                                                children: [
                                                  const Expanded(
                                                    flex:2,
                                                    child: Text(
                                                      'PRICE:',
                                                      textAlign: TextAlign.left,
                                                        style: const TextStyle(
                                                            fontFamily: 'Montserrat',
                                                            fontSize: 12,
                                                            fontWeight: FontWeight.bold)
                                                    ),
                                                  ),
                                                  Expanded(
                                                    flex:2,
                                                      child: Text(
                                                          'Rs.${stockPositionProductSearchResult.productPrice}/-',
                                                          textAlign: TextAlign.left,
                                                          style: const TextStyle(
                                                            fontFamily: 'Montserrat',
                                                              color:Colors.deepOrangeAccent,
                                                              fontSize: 12,
                                                              fontWeight: FontWeight.bold)))
                                                ],
                                              ),
                                            ),
                                          ),
                                        ),
                                        SizedBox(
                                          height: appBar.preferredSize.height / 2,
                                          child: Padding(
                                            padding: const EdgeInsets.fromLTRB(
                                              8,
                                              2,
                                              8,
                                              2,
                                            ),
                                            child: Container(
                                              decoration: BoxDecoration(
                                                shape: BoxShape.rectangle,
                                                color: const Color(0xFFFFFFFF),
                                                border: Border.all(color: Colors.blueGrey),
                                              ),
                                              child: Row(
                                                children: [
                                                  const Expanded(
                                                    flex:2,
                                                    child: Text(
                                                      'CATEGORY:',
                                                      textAlign: TextAlign.left,
                                                        style: const TextStyle(
                                                            fontFamily: 'Montserrat',
                                                            fontSize: 12,
                                                            fontWeight: FontWeight.bold)
                                                    ),
                                                  ),
                                                  Expanded(
                                                    flex:2,
                                                      child: Text(stockPositionProductSearchResult.productCategory,
                                                          textAlign: TextAlign.left,
                                                          style: const TextStyle(
                                                              fontFamily: 'Montserrat',
                                                              fontSize: 12,
                                                              fontWeight: FontWeight.bold)))
                                                ],
                                              ),
                                            ),
                                          ),
                                        ),
                                        SizedBox(
                                          height: appBar.preferredSize.height / 2,
                                          child: Padding(
                                            padding: const EdgeInsets.fromLTRB(
                                              8,
                                              2,
                                              8,
                                              2,
                                            ),
                                            child: Container(
                                              decoration: BoxDecoration(
                                                shape: BoxShape.rectangle,
                                                color: const Color(0xFFFFFFFF),
                                                border: Border.all(color: Colors.blueGrey),
                                              ),
                                              child: Row(
                                                children: [
                                                  const Expanded(
                                                    flex:2,
                                                    child: Text(
                                                      'BRAND:',
                                                      textAlign: TextAlign.left,
                                                        style: const TextStyle(
                                                            fontFamily: 'Montserrat',
                                                            fontSize: 12,
                                                            fontWeight: FontWeight.bold)
                                                    ),
                                                  ),
                                                  Expanded(
                                                    flex:2,
                                                      child: Text(stockPositionProductSearchResult.productBrand,
                                                          textAlign: TextAlign.left,
                                                          style: const TextStyle(
                                                              fontFamily: 'Montserrat',
                                                                  fontSize: 12,
                                                                  fontWeight: FontWeight.bold)
                                                              ))
                                                ],
                                              ),
                                            ),
                                          ),
                                        ),
                                        SizedBox(
                                          height: appBar.preferredSize.height / 2,
                                          child: Padding(
                                            padding: const EdgeInsets.fromLTRB(
                                              8,
                                              2,
                                              8,
                                              2,
                                            ),
                                            child: Container(
                                              decoration: BoxDecoration(
                                                shape: BoxShape.rectangle,
                                                color: const Color(0xFFFFFFFF),
                                                border: Border.all(color: Colors.blueGrey),
                                              ),
                                              child: Row(
                                                children: [
                                                  const Expanded(
                                                    flex:2,
                                                    child: Text(
                                                        'STOCK POSITION:',
                                                        textAlign: TextAlign.left,
                                                        style: const TextStyle(
                                                            fontFamily: 'Montserrat',
                                                            fontSize: 12,
                                                            fontWeight: FontWeight.bold)
                                                    ),
                                                  ),
                                                  Expanded(
                                                    flex:2,
                                                      child:
                                                      Text("${stockPositionProductSearchResult.productStockInwardTillDate -stockPositionProductSearchResult.productStockOutwardTillDate}",
                                                          textAlign: TextAlign.left,
                                                          style: const TextStyle(
                                                              color:Colors.red,
                                                              fontFamily: 'Montserrat',
                                                              fontSize: 12,
                                                              fontWeight: FontWeight.bold)
                                                      ))
                                                ],
                                              ),
                                            ),
                                          ),
                                        ),
                                        SizedBox(
                                          height: appBar.preferredSize.height / 2,
                                          child: Padding(
                                            padding: const EdgeInsets.fromLTRB(
                                              8,
                                              2,
                                              8,
                                              2,
                                            ),
                                            child: Container(
                                              decoration: BoxDecoration(
                                                shape: BoxShape.rectangle,
                                                color: const Color(0xFFFFFFFF),
                                                border: Border.all(color: Colors.blueGrey),
                                              ),
                                              child: Row(
                                                children: [
                                                  const Expanded(
                                                    flex:2,
                                                    child: Text(
                                                        'I/W TILL DATE:',
                                                        textAlign: TextAlign.left,
                                                        style: const TextStyle(
                                                            fontFamily: 'Montserrat',
                                                            fontSize: 12,
                                                            fontWeight: FontWeight.bold)
                                                    ),
                                                  ),
                                                  Expanded(
                                                      flex:2,
                                                      child: Text(stockPositionProductSearchResult.productStockInwardTillDate.toString(),
                                                          textAlign: TextAlign.left,
                                                          style: const TextStyle(
                                                              fontFamily: 'Montserrat',
                                                              fontSize: 12,
                                                              fontWeight: FontWeight.bold)
                                                      ))
                                                ],
                                              ),
                                            ),
                                          ),
                                        ),
                                        SizedBox(
                                          height: appBar.preferredSize.height / 2,
                                          child: Padding(
                                            padding: const EdgeInsets.fromLTRB(
                                              8,
                                              2,
                                              8,
                                              2,
                                            ),
                                            child: Container(
                                              decoration: BoxDecoration(
                                                shape: BoxShape.rectangle,
                                                color: const Color(0xFFFFFFFF),
                                                border: Border.all(color: Colors.blueGrey),
                                              ),
                                              child: Row(
                                                children: [
                                                  const Expanded(
                                                    flex:2,
                                                    child: Text(
                                                        'O/W TILL DATE:',
                                                        textAlign: TextAlign.left,
                                                        style: const TextStyle(
                                                            fontFamily: 'Montserrat',
                                                            fontSize: 12,
                                                            fontWeight: FontWeight.bold)
                                                    ),
                                                  ),
                                                  Expanded(
                                                    flex:2,
                                                      child: Text(stockPositionProductSearchResult.productStockOutwardTillDate.toString(),
                                                          textAlign: TextAlign.left,
                                                          style: const TextStyle(
                                                              fontFamily: 'Montserrat',
                                                              fontSize: 12,
                                                              fontWeight: FontWeight.bold)
                                                      ))
                                                ],
                                              ),
                                            ),
                                          ),
                                        ),
                                        SizedBox(
                                          height: appBar.preferredSize.height / 2,
                                          child: Padding(
                                            padding: const EdgeInsets.fromLTRB(
                                              8,
                                              2,
                                              8,
                                              2,
                                            ),
                                            child: Container(
                                              decoration: BoxDecoration(
                                                shape: BoxShape.rectangle,
                                                color: const Color(0xFFFFFFFF),
                                                border: Border.all(color: Colors.blueGrey),
                                              ),
                                              child: Row(
                                                children: [
                                                  const Expanded(
                                                    flex:2,
                                                    child: Text(
                                                        'RESET DATE:',
                                                        textAlign: TextAlign.left,
                                                        style: const TextStyle(
                                                            fontFamily: 'Montserrat',
                                                            fontSize: 12,
                                                            fontWeight: FontWeight.bold)
                                                    ),
                                                  ),
                                                  Expanded(
                                                    flex:2,
                                                      child: Text(stockPositionProductSearchResult.productRecentStockPositionResetDate,
                                                          textAlign: TextAlign.left,
                                                          style: const TextStyle(
                                                              fontFamily: 'Montserrat',
                                                              fontSize: 12,
                                                              fontWeight: FontWeight.bold)
                                                      ))
                                                ],
                                              ),
                                            ),
                                          ),
                                        ),
                                        SizedBox(
                                          height: appBar.preferredSize.height / 2,
                                          child: Padding(
                                            padding: const EdgeInsets.fromLTRB(
                                              8,
                                              2,
                                              8,
                                              2,
                                            ),
                                            child: Container(
                                              decoration: BoxDecoration(
                                                shape: BoxShape.rectangle,
                                                color: const Color(0xFFFFFFFF),
                                                border: Border.all(color: Colors.blueGrey),
                                              ),
                                              child: Row(
                                                children: [
                                                  const Expanded(
                                                    flex:2,
                                                    child: Text(
                                                        'RECENT O/W DATE:',
                                                        textAlign: TextAlign.left,
                                                        style: const TextStyle(
                                                            fontFamily: 'Montserrat',
                                                            fontSize: 12,
                                                            fontWeight: FontWeight.bold)
                                                    ),
                                                  ),
                                                  Expanded(
                                                    flex:2,
                                                      child: Text(stockPositionProductSearchResult.productRecentStockOutwardDate,
                                                          textAlign: TextAlign.left,
                                                          style: const TextStyle(
                                                              fontFamily: 'Montserrat',
                                                              fontSize: 12,
                                                              fontWeight: FontWeight.bold)
                                                      ))
                                                ],
                                              ),
                                            ),
                                          ),
                                        ),
                                        SizedBox(
                                          height: appBar.preferredSize.height / 2,
                                          child: Padding(
                                            padding: const EdgeInsets.fromLTRB(
                                              8,
                                              2,
                                              8,
                                              2,
                                            ),
                                            child: Container(
                                              decoration: BoxDecoration(
                                                shape: BoxShape.rectangle,
                                                color: const Color(0xFFFFFFFF),
                                                border: Border.all(color: Colors.blueGrey),
                                              ),
                                              child: Row(
                                                children: [
                                                  const Expanded(
                                                    flex:2,
                                                    child: Text(
                                                        'RECENT I/W DATE:',
                                                        textAlign: TextAlign.left,
                                                        style: const TextStyle(
                                                            fontFamily: 'Montserrat',
                                                            fontSize: 12,
                                                            fontWeight: FontWeight.bold)
                                                    ),
                                                  ),
                                                  Expanded(
                                                    flex:2,
                                                      child: Text(stockPositionProductSearchResult.productRecentStockInwardDate,
                                                          textAlign: TextAlign.left,
                                                          style: const TextStyle(
                                                              fontFamily: 'Montserrat',
                                                              fontSize: 12,
                                                              fontWeight: FontWeight.bold)
                                                      ))
                                                ],
                                              ),
                                            ),
                                          ),
                                        ),
                                        SizedBox(
                                          height: appBar.preferredSize.height / 2,
                                          child: Padding(
                                            padding: const EdgeInsets.fromLTRB(
                                              8,
                                              2,
                                              8,
                                              2,
                                            ),
                                            child: Container(
                                              decoration: BoxDecoration(
                                                shape: BoxShape.rectangle,
                                                color: const Color(0xFFFFFFFF),
                                                border: Border.all(color: Colors.blueGrey),
                                              ),
                                              child: Row(
                                                children: [
                                                  const Expanded(
                                                    flex:2,
                                                    child: Text(
                                                        'RECENT I/W QTY:',
                                                        textAlign: TextAlign.left,
                                                        style: const TextStyle(
                                                            fontFamily: 'Montserrat',
                                                            fontSize: 12,
                                                            fontWeight: FontWeight.bold)
                                                    ),
                                                  ),
                                                  Expanded(
                                                      flex:2,
                                                      child: Text(stockPositionProductSearchResult.productRecentStockInwardQty.toString(),
                                                          textAlign: TextAlign.left,
                                                          style: const TextStyle(
                                                              fontFamily: 'Montserrat',
                                                              fontSize: 12,
                                                              fontWeight: FontWeight.bold)
                                                      ))
                                                ],
                                              ),
                                            ),
                                          ),
                                        ),
                                      ]),
                                ),
                              ),
                            )
                        ),
                      )
                    ],

                  )
                  ),
              if(!imProductFound)
                SizedBox(
                  height:appBar.preferredSize.height * 7,
                  width: MediaQuery.of(context).size.width,
                  child:
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Center(
                        child: Text(
                          messageText
                        ),
                      ),
                    ],
                  )
                ),

       ]
      )
      ),
      bottomNavigationBar: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          unselectedItemColor: Colors.white,
          backgroundColor: Colors.blue,
          selectedItemColor: Colors.white,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.barcode_reader, color: Colors.white),
              label: 'SCAN BARCODE',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.edit_note, color: Colors.white),
              label: 'ENTER BARCODE',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.text_snippet_outlined, color: Colors.white),
              label: 'TEXT SEARCH',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined, color: Colors.white),
              label: 'HOME',
            ),
          ],
          onTap: (index) {
            switch (index) {
              case 0:
                retrievingProductDetails = false;
                Navigator.of(context).push<dynamic>(MaterialPageRoute<dynamic>(builder:(BuildContext context){
                  return const BarCodeScanner();
                })).then((dynamic value){
                  print('BarCodeScanner Result:');
                  print(value.toString());
                  imBarCodeToSearch = value;

                  print(imBarCodeToSearch);
                  if(imBarCodeToSearch.isNotEmpty)
                  {
                    Navigator.push<dynamic>(context,
                        MaterialPageRoute<dynamic>(builder: (BuildContext context) {
                          return const RetrieveAndShowBarCodeResults();
                        }));
                  }
                  else
                  {
                    setState(() {
                      retrievingProductDetails = false;
                      Navigator.of(context).pop();
                    });
                  }

                }).catchError((onError){
                  if(kDebugMode) {
                    print('Barcode scan returned nothing!!');
                    setState(() {
                      retrievingProductDetails = false;
                    });
                  }
                });
                break;
              case 1:
                getBarCode();
                break;
              case 2:
                break;
              case 3:
                break;
            }
          },
        ),
                )
    )));
  }
}
