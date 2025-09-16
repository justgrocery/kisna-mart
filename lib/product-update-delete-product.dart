import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:ansimart/im-show-barcode-duplicates.dart';
import 'package:ansimart/inventory-manager-text-based-product-lookup.dart';
import 'package:ansimart/retrieve-and-show-barcode-results.dart';
import 'package:ansimart/show-category-products-2.dart';
import 'package:ansimart/show-product-details.dart';
import '../../main.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:barcode_scan2/barcode_scan2.dart';
import 'add-product-request-barcode.dart';


class ProductUpdateDeleteProduct extends StatefulWidget {
  const ProductUpdateDeleteProduct({super.key});

  @override
  _ProductUpdateDeleteProductState createState() => _ProductUpdateDeleteProductState();
}

bool deletingProduct = true;
bool deletionSuccessful = false;

class _ProductUpdateDeleteProductState extends State<ProductUpdateDeleteProduct> {
  TextEditingController productPriceTextController = TextEditingController();
  String inputValue = '';

  FocusNode yesDeleteButtonFocusNode = new FocusNode();
  FocusNode noDeleteButtonFocusNode = new FocusNode();


  @override
  void initState() {
    // TODO: implement initState
    WidgetsFlutterBinding.ensureInitialized();
    super.initState();
    deletingProduct = false;
    deletionSuccessful = false;
    WidgetsBinding.instance?.addPostFrameCallback((_) {
      // print("Build Completed");
      FocusScope.of(context).requestFocus(noDeleteButtonFocusNode);
    });
  }


  @override
  Widget build(BuildContext context) {
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
    return FocusScope(
      autofocus: true,
      child: Focus(
        autofocus: true,
        canRequestFocus: true,
        onKey: (data, event) {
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
            print('FocusScope -> Focus ->F5:Handled');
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
            print('yesDeleteButtonFocusNode.hasFocus' + yesDeleteButtonFocusNode.hasFocus.toString());
            print('noDeleteButtonFocusNode.hasFocus' + noDeleteButtonFocusNode.hasFocus.toString());
            if(yesDeleteButtonFocusNode.hasFocus)
              {
                FocusScope.of(context).requestFocus(noDeleteButtonFocusNode);
              }
            if(noDeleteButtonFocusNode.hasFocus)
              {
                FocusScope.of(context).requestFocus(yesDeleteButtonFocusNode);
              }
            setState(() {

            });
            print('FocusScope -> Focus ->arrowDown:Handled');
            return KeyEventResult.handled;
          }
          if (event.isKeyPressed(LogicalKeyboardKey.arrowUp)) {
            print('FocusScope:Arrow Key Up Pressed.');
            if(yesDeleteButtonFocusNode.hasFocus)
            {
              FocusScope.of(context).requestFocus(noDeleteButtonFocusNode);
            }
            if(noDeleteButtonFocusNode.hasFocus)
            {
              FocusScope.of(context).requestFocus(yesDeleteButtonFocusNode);
            }
            setState(() {

            });
            print('FocusScope -> Focus ->arrowUp:Handled');
            return KeyEventResult.handled;
          }
          if (event.isKeyPressed(LogicalKeyboardKey.arrowRight)) {
            print('FocusScope:Arrow Key Down Pressed.');
            print('yesDeleteButtonFocusNode.hasFocus' + yesDeleteButtonFocusNode.hasFocus.toString());
            print('noDeleteButtonFocusNode.hasFocus' + noDeleteButtonFocusNode.hasFocus.toString());
            if(yesDeleteButtonFocusNode.hasFocus)
            {
              FocusScope.of(context).requestFocus(noDeleteButtonFocusNode);
            }
            if(noDeleteButtonFocusNode.hasFocus)
            {
              FocusScope.of(context).requestFocus(yesDeleteButtonFocusNode);
            }
            setState(() {

            });
            print('FocusScope -> Focus ->arrowDown:Handled');
            return KeyEventResult.handled;
          }
          if (event.isKeyPressed(LogicalKeyboardKey.arrowLeft)) {
            print('FocusScope:Arrow Key Up Pressed.');
            if(yesDeleteButtonFocusNode.hasFocus)
            {
              FocusScope.of(context).requestFocus(noDeleteButtonFocusNode);
            }
            if(noDeleteButtonFocusNode.hasFocus)
            {
              FocusScope.of(context).requestFocus(yesDeleteButtonFocusNode);
            }
            setState(() {

            });
            print('FocusScope -> Focus ->arrowUp:Handled');
            return KeyEventResult.handled;
          }
          if (event.isKeyPressed(LogicalKeyboardKey.tab)) {
            print('FocusScope -> Focus ->Tab:Handled');
            if(yesDeleteButtonFocusNode.hasFocus)
            {
              FocusScope.of(context).requestFocus(noDeleteButtonFocusNode);
            }
            if(noDeleteButtonFocusNode.hasFocus)
            {
              FocusScope.of(context).requestFocus(yesDeleteButtonFocusNode);
            }
            setState(() {

            });
            return KeyEventResult.handled;
          }
          if (event.isKeyPressed(LogicalKeyboardKey.escape)) {
            print('FocusScope -> Focus ->Escape:Handled');
            Navigator.of(context).pop(null);
            return KeyEventResult.handled;
          }
          if (event.isKeyPressed(LogicalKeyboardKey.enter) || event.isKeyPressed(LogicalKeyboardKey.numpadEnter)) {
            print('FocusScope -> Focus ->Enter:Handled');
            if(yesDeleteButtonFocusNode.hasFocus)
              {
                Navigator.of(context).pop();
                Navigator.of(context).push<dynamic>(MaterialPageRoute<dynamic>(builder: (BuildContext context){
                  return const ProductUpdateDeletingProduct();
                }));
              }
            if(noDeleteButtonFocusNode.hasFocus)
              {
                Navigator.of(context).pop(null);
              }
            return KeyEventResult.handled;
          }
          return KeyEventResult.ignored;
        },
        child:
        Scaffold(
            appBar: AppBar(
              automaticallyImplyLeading: false,
              title: const Text('DELETE PRODUCT',
                style: TextStyle(
                  fontFamily: 'Montserrat',
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),

            ),
            body:

            Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[

                  Center(child: Image.network(imProductSearchResult.productImageURL,
                      width:MediaQuery.of(context).size.width,
                      height:MediaQuery.of(context).size.height/3,
                      fit:BoxFit.contain)),
                  Center(child: Text(imProductSearchResult.productName.toString())),

                  Padding(
                    padding: const EdgeInsets.fromLTRB(8,2,8,2,),
                    child: Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.rectangle,
                        color: const Color(0xFFFFFFFF),
                        border: Border.all(color: Colors.blueGrey),
                      ),
                      child: Row(
                        children: [
                          const Expanded(child:Text('SKU:', textAlign: TextAlign.left,),),
                          Expanded(child:Text(imSKUToUpdate.toString(),textAlign: TextAlign.left,style:const TextStyle(fontWeight: FontWeight.bold)))
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(8,2,8,2,),
                    child: Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.rectangle,
                        color: const Color(0xFFFFFFFF),
                        border: Border.all(color: Colors.blueGrey),
                      ),
                      child: Row(
                        children: [
                          const Expanded(
                            child:Text('BARCODE:', textAlign: TextAlign.left,),),
                          Expanded(
                              child:Text(imProductSearchResult.productBarCode.toString().toUpperCase(),textAlign: TextAlign.left,style:const TextStyle(fontWeight: FontWeight.bold)))
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(8,2,8,2,),
                    child: Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.rectangle,
                        color: const Color(0xFFFFFFFF),
                        border: Border.all(color: Colors.blueGrey),
                      ),
                      child: Row(
                        children: [
                          const Expanded(
                            child:Text('PRICE:', textAlign: TextAlign.left,),),
                          Expanded(
                              child:Text('Rs.${imProductSearchResult.productPrice}/-',textAlign: TextAlign.left,style:const TextStyle(fontWeight: FontWeight.bold)))
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(8,2,8,2,),
                    child: Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.rectangle,
                        color: const Color(0xFFFFFFFF),
                        border: Border.all(color: Colors.blueGrey),
                      ),
                      child: Row(
                        children: [
                          const Expanded(
                            child:Text('CATEGORY:', textAlign: TextAlign.left,),),
                          Expanded(
                              child:Text('Rs.${imProductSearchResult.productCategory}/-',textAlign: TextAlign.left,style:const TextStyle(fontWeight: FontWeight.bold)))
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(8,2,8,2,),
                    child: Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.rectangle,
                        color: const Color(0xFFFFFFFF),
                        border: Border.all(color: Colors.blueGrey),
                      ),
                      child: Row(
                        children: [
                          const Expanded(
                            child:Text('BRAND:', textAlign: TextAlign.left,),),
                          Expanded(
                              child:Text('Rs.${imProductSearchResult.productBrand}/-',textAlign: TextAlign.left,style:const TextStyle(fontWeight: FontWeight.bold)))
                        ],
                      ),
                    ),
                  ),
    Padding(
    padding: const EdgeInsets.fromLTRB(8,2,8,2,),
    child: Container(
    decoration: BoxDecoration(
    shape: BoxShape.rectangle,
    color: const Color(0xFFFFFFFF),
    border: Border.all(color: Colors.blueGrey),
    ),
    child:
    Row(
                      children: <Widget>[
                        Expanded(
                          flex: 2,
                          child: RawKeyboardListener(
                            focusNode:yesDeleteButtonFocusNode,
                            onKey: null,
                            child: Container(
                              padding: EdgeInsets.all(8.0),
                              decoration:BoxDecoration(
                                color:(yesDeleteButtonFocusNode.hasFocus?Colors.blueGrey:Colors.white)
                              ),
                              child: ElevatedButton(
                                // color:Colors.blue,
                                  onPressed: () {
                                    Navigator.of(context).pop();
                                    Navigator.of(context).push<dynamic>(MaterialPageRoute<dynamic>(builder: (BuildContext context){
                                      return const ProductUpdateDeletingProduct();
                                    }));

                                  },
                                  child: const Text('YES',
                                      style: TextStyle(
                                        fontFamily: 'Montserrat',
                                        fontWeight: FontWeight.bold,
                                        color: Colors.blueGrey,
                                      ))
                              ),
                            ),
                          ),
                        ),

                          Expanded(
                            flex: 2,
                            child:  RawKeyboardListener(
                              focusNode:noDeleteButtonFocusNode,
                              onKey: null,
                              child:Container(
                              padding: EdgeInsets.all(8.0),
                              decoration:BoxDecoration(
                                color:(noDeleteButtonFocusNode.hasFocus?Colors.blueGrey:Colors.white)
                              ),
                              child: ElevatedButton(
                                // color:Colors.blue,
                                  onPressed: () {
                                    Navigator.of(context).pop();
                                    // Navigator.of(context).push<dynamic>(
                                    //     MaterialPageRoute<dynamic>(builder: (BuildContext context){
                                    //       return ProductLookupResults();
                                    //     })
                                    // );
                                  },
                                  child: const Text('NO',
                                      style: TextStyle(
                                        fontFamily: 'Montserrat',
                                        fontWeight: FontWeight.bold,
                                        color: Colors.blueGrey,
                                      ))
                              ),
                            ),
                          ),
                        ),
                      ]
                  ),),),
                  // Center(child: Image.network(productSearchResult.productImageURL,
                  //     height: MediaQuery.of(context).size.height/3,
                  //   width:MediaQuery.of(context).size.width,
                  //     fit:BoxFit.contain)),
                  // Container(
                  //     decoration: BoxDecoration(
                  //       shape: BoxShape.rectangle,
                  //       color: const Color(0xFFFFFFFF),
                  //       borderRadius: BorderRadius.circular(8.0),
                  //       border: Border.all(color: Colors.blueGrey),
                  //     ),
                  //   padding: const EdgeInsets.all(8.0),
                  //   width:MediaQuery.of(context).size.width,
                  //   child: Text(
                  //     productSearchResult.productName.toString(),
                  //     maxLines: 3,
                  //     textAlign: TextAlign.center,
                  //     style: const TextStyle(
                  //         color: Colors.black,
                  //         fontSize: 16.0,
                  //         fontWeight: FontWeight.bold,
                  //         fontFamily: "Montserrat"),
                  //   ),
                  // ),
                  // Container(
                  //   decoration: BoxDecoration(
                  //     shape: BoxShape.rectangle,
                  //     color: const Color(0xFFFFFFFF),
                  //     borderRadius: BorderRadius.circular(8.0),
                  //     border: Border.all(color: Colors.blueGrey),
                  //   ),
                  //   padding: const EdgeInsets.all(8.0),
                  //   width:MediaQuery.of(context).size.width,
                  //   child: Text(
                  //     "\u20B9" + productSearchResult.productPrice.toString() + './-',
                  //     maxLines: 2,
                  //     textAlign: TextAlign.center,
                  //     style: const TextStyle(
                  //         color: Colors.black,
                  //         fontSize: 16.0,
                  //         fontWeight: FontWeight.bold,
                  //         fontFamily: "Montserrat"),
                  //   ),
                  // ),
                  // Container(
                  //   decoration: BoxDecoration(
                  //     shape: BoxShape.rectangle,
                  //     color: const Color(0xFFFFFFFF),
                  //     borderRadius: BorderRadius.circular(8.0),
                  //     border: Border.all(color: Colors.blueGrey),
                  //   ),
                  //   padding: const EdgeInsets.all(8.0),
                  //   width:MediaQuery.of(context).size.width,
                  //   child: Text(
                  //     productSearchResult.productID.toString(),
                  //     maxLines: 2,
                  //     textAlign: TextAlign.center,
                  //     style: const TextStyle(
                  //         color: Colors.black,
                  //         fontSize: 16.0,
                  //         fontWeight: FontWeight.bold,
                  //         fontFamily: "Montserrat"),
                  //   ),
                  // ),
                  //
                  // Container(
                  //   decoration: BoxDecoration(
                  //     shape: BoxShape.rectangle,
                  //     color: const Color(0xFFFFFFFF),
                  //     borderRadius: BorderRadius.circular(8.0),
                  //     border: Border.all(color: Colors.blueGrey),
                  //   ),
                  //   padding: const EdgeInsets.all(8.0),
                  //   width:MediaQuery.of(context).size.width,
                  //   child: Text(
                  //     productSearchResult.productBarCode.toString(),
                  //     maxLines: 2,
                  //     textAlign: TextAlign.center,
                  //     style: const TextStyle(
                  //         color: Colors.black,
                  //         fontSize: 16.0,
                  //         fontWeight: FontWeight.bold,
                  //         fontFamily: "Montserrat"),
                  //   ),
                  // ),
                  // Container(
                  //   decoration: BoxDecoration(
                  //     shape: BoxShape.rectangle,
                  //     color: const Color(0xFFFFFFFF),
                  //     borderRadius: BorderRadius.circular(8.0),
                  //     border: Border.all(color: Colors.blueGrey),
                  //   ),
                  //   padding: const EdgeInsets.all(8.0),
                  //   width:MediaQuery.of(context).size.width,
                  //   child: Text(
                  //     productSearchResult.productCategory.toString(),
                  //     maxLines: 2,
                  //     textAlign: TextAlign.center,
                  //     style: const TextStyle(
                  //         color: Colors.black,
                  //         fontSize: 16.0,
                  //         fontWeight: FontWeight.bold,
                  //         fontFamily: "Montserrat"),
                  //   ),
                  // ),
                  // Container(
                  //   decoration: BoxDecoration(
                  //     shape: BoxShape.rectangle,
                  //     color: const Color(0xFFFFFFFF),
                  //     borderRadius: BorderRadius.circular(8.0),
                  //     border: Border.all(color: Colors.blueGrey),
                  //   ),
                  //   padding: const EdgeInsets.all(8.0),
                  //   width:MediaQuery.of(context).size.width,
                  //   child: Text(
                  //     productSearchResult.productBrand.toString(),
                  //     maxLines: 2,
                  //     textAlign: TextAlign.center,
                  //     style: const TextStyle(
                  //         color: Colors.black,
                  //         fontSize: 16.0,
                  //         fontWeight: FontWeight.bold,
                  //         fontFamily: "Montserrat"),
                  //   ),
                  // ),
                ]),

            // Column(
            //   crossAxisAlignment: CrossAxisAlignment.center,
            //   mainAxisAlignment: MainAxisAlignment.center,
            //   children: <Widget>[
            //     Expanded(
            //       flex: 4,
            //       child: Container(
            //         decoration: BoxDecoration(
            //           shape: BoxShape.rectangle,
            //           color: const Color(0xFFFFFFFF),
            //           borderRadius: BorderRadius.circular(8.0),
            //           image: DecorationImage(
            //             image: NetworkImage(
            //                 barCodeSearchResultsMap[skuToUpdate]!
            //                     .productImageURL.toString()),
            //             fit: BoxFit.contain,
            //           ),
            //         ),
            //         child: Container(),
            //       ),
            //     ),
            //     Expanded(
            //       flex:1,
            //       child: Container(
            //         width: MediaQuery
            //             .of(context)
            //             .size
            //             .width,
            //         child: Text(
            //           barCodeSearchResultsMap[skuToUpdate]!.productName
            //               .toString(),
            //           maxLines: 3,
            //           style: const TextStyle(
            //             fontFamily: 'Montserrat',
            //             fontWeight: FontWeight.bold,
            //             color: Colors.black,
            //           ),
            //         ),
            //       ),
            //     ),
            //     Expanded(
            //       flex:1,
            //       child: Container(
            //         width: MediaQuery
            //             .of(context)
            //             .size
            //             .width,
            //         child: Text("\u20B9${barCodeSearchResultsMap[skuToUpdate]!.productPrice}",
            //           textAlign: TextAlign.center,
            //           style: const TextStyle(
            //             fontFamily: 'Montserrat',
            //             fontWeight: FontWeight.bold,
            //             color: Colors.black,
            //           ),
            //         ),
            //       ),
            //     ),
            //     Expanded(
            //       flex:1,
            //       child: Container(
            //         width: MediaQuery
            //             .of(context)
            //             .size
            //             .width,
            //         child: Text(
            //           barCodeSearchResultsMap[skuToUpdate]!.productBarCode
            //               .toString(),
            //           textAlign: TextAlign.center,
            //           style: const TextStyle(
            //             fontFamily: 'Montserrat',
            //             fontWeight: FontWeight.bold,
            //             color: Colors.black,
            //           ),
            //         ),
            //       ),
            //     ),
            //     Expanded(
            //       flex:1,
            //       child: SizedBox(
            //         width: MediaQuery
            //             .of(context)
            //             .size
            //             .width,
            //         child: Text(
            //           barCodeSearchResultsMap[skuToUpdate]!.productID
            //               .toString(),
            //           textAlign: TextAlign.center,
            //           style: const TextStyle(
            //             fontFamily: 'Montserrat',
            //             fontWeight: FontWeight.bold,
            //             color: Colors.black,
            //           ),
            //         ),
            //       ),
            //     ),
            //     Expanded(
            //       flex:1,
            //       child: SizedBox(
            //         width: MediaQuery
            //             .of(context)
            //             .size
            //             .width,
            //         child: const Center(
            //           child: Text('DELETE. ARE YOU SURE?',
            //               style: TextStyle(
            //                 fontFamily: 'Montserrat',
            //                 fontWeight: FontWeight.bold,
            //               )),
            //         ),
            //       ),
            //     ),
            //     Expanded(
            //       flex:1,
            //       child: SizedBox(
            //           width: MediaQuery
            //               .of(context)
            //               .size
            //               .width,
            //           child:
            //
            //           Row(
            //               children: <Widget>[
            //                 Expanded(
            //                   flex: 2,
            //                   child: ElevatedButton(
            //                     // color:Colors.blue,
            //                       onPressed: () {
            //                         Navigator.of(context).pop();
            //                         Navigator.of(context).push<dynamic>(MaterialPageRoute<dynamic>(builder: (BuildContext context){
            //                           return const ProductUpdateDeletingProduct();
            //                         }));
            //
            //                           },
            //                       child: const Text('YES',
            //                           style: TextStyle(
            //                             fontFamily: 'Montserrat',
            //                             fontWeight: FontWeight.bold,
            //                             color: Colors.white,
            //                           ))
            //                   ),
            //                 ),
            //                 Expanded(
            //                   flex: 2,
            //                   child: ElevatedButton(
            //                     // color:Colors.blue,
            //                       onPressed: () {
            //                         Navigator.of(context).pop();
            //                         // Navigator.of(context).push<dynamic>(
            //                         //     MaterialPageRoute<dynamic>(builder: (BuildContext context){
            //                         //       return ProductLookupResults();
            //                         //     })
            //                         // );
            //                       },
            //                       child: const Text('NO',
            //                           style: TextStyle(
            //                             fontFamily: 'Montserrat',
            //                             fontWeight: FontWeight.bold,
            //                             color: Colors.white,
            //                           ))
            //                   ),
            //                 ),
            //               ]
            //           )
            //
            //       ),
            //     )
            //   ],
            // )
        )));
  }
}


class ProductUpdateDeletingProduct extends StatefulWidget {
  const ProductUpdateDeletingProduct({super.key});

  @override
  _ProductUpdateDeletingProductState createState() => _ProductUpdateDeletingProductState();
}

class _ProductUpdateDeletingProductState extends State<ProductUpdateDeletingProduct> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    setState(() {
      deletingProduct = true;
      deletionSuccessful = false;
      imProductUpdateInProgress = true;
    });

    FirebaseDatabase.instance
        .ref()
        .child('stores')
        .child('KIRANAWALA_STORE_11')
        .child('products')
        .child(imSKUToUpdate.toString())
        .remove()
        .then((value) {
      if (kDebugMode) {
        print('Product Removed Successfully!!');
      }
      // FirebaseFirestore.instance.collection('stores/KIRANAWALA_STORE_11/PRODUCTS').doc(imSKUToUpdate.toString()).delete().then((value)
      // {
        if (kDebugMode) {
          print('Product Removed Successfully');
        }
        setState(() {
          deletingProduct = false;
          deletionSuccessful = true;
          imProductUpdateInProgress = false;
        });
      // }).catchError((value) {
      //   if (kDebugMode) {
      //     print('Product Could Not Be Removed. Please try again later!!');
      //   }
      //   setState(() {
      //     deletingProduct = false;
      //     deletionSuccessful = false;
      //     imProductUpdateInProgress = false;
      //   });
      // });
    }).catchError((value){
      if (kDebugMode) {
        print('Product Could not be removed.');
      }
    });
  }


  Future getBarCode() async {

    setState(() {
      searchingBarCode = true;
      barCodeSearchResults = <ProductBasicDetails>[];
      barCodeSearchResultsMap = <int, ProductBasicDetails>{};
    });

    Navigator.of(context).push<dynamic>(
        MaterialPageRoute<dynamic>(builder: (BuildContext context) {
          return const AddProductRequestBarCode();
        })).then((dynamic value){
      imBarCodeToSearch = value.toString();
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
    });
  }

  @override
  Widget build(BuildContext context) {
    if (deletingProduct) {
      return
        Scaffold(
            appBar: AppBar(
              centerTitle: true,
              automaticallyImplyLeading: false,
              leading: IconButton(
                icon: const Icon(Icons.keyboard_backspace),
                tooltip: 'Go Back',
                onPressed: () {
                  Navigator.of(context).pop(null);
                },
              ),
              title: const Text('DELETE PRODUCT',
                style: TextStyle(
                  fontFamily: 'Montserrat',
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),

            ),
            body:

            SizedBox(
                width: MediaQuery
                    .of(context)
                    .size
                    .width,
                child:
                Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    Container(
                      width: MediaQuery
                          .of(context)
                          .size
                          .width,
                      child: const Center(
                        child: Text('DELETING PRODUCT',
                          maxLines: 3,
                          style: TextStyle(
                            fontFamily: 'Montserrat',
                            fontWeight: FontWeight.bold,
                            fontSize: 24.0,
                            color: Colors.black,
                          ),
                        ),
                      ),
                    ),
                    const LinearProgressIndicator()

                  ],
                )

            )
        );
    }
    else if(deletionSuccessful)
    {

      return Scaffold(
            appBar: AppBar(
              automaticallyImplyLeading: false,
              leading: IconButton(
                icon: const Icon(Icons.keyboard_backspace),
                tooltip: 'Go Back',
                onPressed: () {
                  imProductFound = false;
                  imBarCodeSearchResultsMap.remove(imSKUToUpdate);
                  imBarCodeSearchResults = [];
                  imBarCodeSearchResultsMap.forEach((key, value) {
                    imBarCodeSearchResults.add(value);
                  });

                  imProductCodeToProductBasicDetailsMap.remove(imSKUToUpdate);

                  imProductBasicDetailsList.clear();
                  textBasedSearchResultList.clear();
                  stockPositionSKUToProductDetailsMap.forEach((key, value) {
                    stockPositionProductDetailsList.add(value);
                    textBasedSearchResultList.add(value);
                  });

                  productMapForCategory.remove(imSKUToUpdate);
                  categoryProducts.clear();
                  productMapForCategory.forEach((key, value) {
                    categoryProducts.add(value);
                  });

                  if(categoryProducts.length > 0)
                  {
                    Navigator.of(context).pop();
                    Navigator.of(context).push<dynamic>(
                        MaterialPageRoute<dynamic>(
                            builder:(BuildContext context){
                              return ShowCategoryProducts();
                            }
                        )
                    );
                  }
                  else if(imBarCodeSearchResults.length > 1)
                    {

                      Navigator.of(context).pop();
                      Navigator.of(context).push<dynamic>(
                          MaterialPageRoute(builder:(BuildContext context){
                            return IMShowBarCodeDuplicates();
                          })
                      );
                    }
                  if(imBarCodeSearchResults.length == 1)
                  {
                    imProductSearchResult = imBarCodeSearchResults [0];
                    imProductFound = true;
                    Navigator.of(context).pop();
                    Navigator.of(context).push<dynamic>(
                        MaterialPageRoute(builder:(BuildContext context){
                          return ShowProductDetails();
                        })
                    );
                  }
                },
              ),
              title: const Text('DELETE PRODUCT',
                style: TextStyle(
                  fontFamily: 'Montserrat',
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),

            ),
            body:

            SizedBox(
                width: MediaQuery
                    .of(context)
                    .size
                    .width,
                child:
                Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    SizedBox(
                      width: MediaQuery
                          .of(context)
                          .size
                          .width,
                      child: const Center(
                        child: Text('PRODUCT REMOVED.',
                          maxLines: 3,
                          style: TextStyle(
                            fontFamily: 'Montserrat',
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(
                      width: MediaQuery
                          .of(context)
                          .size
                          .width,
                      child: Center(
                        child: Container(
                        decoration: BoxDecoration(
                          color:Colors.blueGrey
                        ),
                          child: TextButton(
                            autofocus: true,
                            onPressed: () {
                              imProductFound = false;
                              imBarCodeSearchResultsMap.remove(imSKUToUpdate);
                              imBarCodeSearchResults = [];
                              imBarCodeSearchResultsMap.forEach((key, value) {
                                imBarCodeSearchResults.add(value);
                              });

                              imProductCodeToProductBasicDetailsMap.remove(imSKUToUpdate);

                              imProductBasicDetailsList.clear();
                              imProductCodeToProductBasicDetailsMap.forEach((key, value) {
                                imProductBasicDetailsList.add(value);
                              });

                              productMapForCategory.remove(imSKUToUpdate);
                              categoryProducts.clear();
                              productMapForCategory.forEach((key, value) {
                                categoryProducts.add(value);
                              });

                              if(categoryProducts.length > 0)
                              {
                                Navigator.of(context).pop();
                                Navigator.of(context).push<dynamic>(
                                    MaterialPageRoute<dynamic>(
                                        builder:(BuildContext context){
                                          return ShowCategoryProducts();
                                        }
                                    )
                                );
                              }
                              else if (imBarCodeSearchResults.length > 1) {
                                Navigator.of(context).pop();
                                Navigator.of(context).push<dynamic>(
                                    MaterialPageRoute(builder: (
                                        BuildContext context) {
                                      return IMShowBarCodeDuplicates();
                                    })
                                );
                              }
                             else if (imBarCodeSearchResults.length == 1) {
                                imProductSearchResult =
                                imBarCodeSearchResults [0];
                                imProductFound = true;
                                Navigator.of(context).pop();
                                Navigator.of(context).push<dynamic>(
                                    MaterialPageRoute(builder: (
                                        BuildContext context) {
                                      return ShowProductDetails();
                                    })
                                );
                              }
                              else if (imBarCodeSearchResults.length == 0) {
                                imProductFound = false;
                                Navigator.of(context).pop();
                                Navigator.of(context).push<dynamic>(
                                    MaterialPageRoute(builder: (
                                        BuildContext context) {
                                      return ShowProductDetails();
                                    })
                                );
                              }
                              else if(textBasedSearchResultList.length > 0) {
                                textBasedSearchResultMap.remove(imSKUToUpdate);
                                textBasedSearchResultList.clear();
                                textBasedSearchResultMap.forEach((key, value) {
                                  textBasedSearchResultList.add(value);
                                });

                                // Navigator.of(context).pop();
                                // Navigator.of(context).push<dynamic>(
                                //     MaterialPageRoute(builder: (
                                //         BuildContext context) {
                                //       return InventoryManagerTextBasedProductLookup();
                                //     })
                                // );
                              }
                            },
                            child: Text('GO BACK',
                              maxLines: 3,
                              style: TextStyle(
                                fontFamily: 'Montserrat',
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),

                  ],
                )

            ),
          bottomNavigationBar: BottomNavigationBar(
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
            ],
            onTap: (index) {
              switch (index) {
                case 0:
                  // Navigator.of(context).push<dynamic>(MaterialPageRoute<dynamic>(builder:(BuildContext context){
                  //   return const BarCodeScanner();
                  // })).then((dynamic value){
                  //   if (kDebugMode) {
                  //     print(value);
                  //     print(value.rawContent);
                  //   }
                  //   if(value.type != ResultType.Error)
                  //   {
                  //     barCodeToSearch = value.rawContent.toString().toLowerCase();
                  //     if(barCodeToSearch.isNotEmpty)
                  //     {
                  //       Navigator.push<dynamic>(context,
                  //           MaterialPageRoute<dynamic>(builder: (BuildContext context) {
                  //             return const RetrieveAndShowBarCodeResults();
                  //           }));
                  //     }
                  //     else
                  //     {
                  //       setState(() {
                  //         retrievingProductDetails = false;
                  //         Navigator.of(context).pop();
                  //       });
                  //     }
                  //   }
                  //   else
                  //   {
                  //     setState(() {
                  //       retrievingProductDetails = false;
                  //       Navigator.of(context).pop();
                  //     });
                  //   }
                  // });
                  break;
                case 1:
                  getBarCode();
                  break;
                case 2:
                  // Navigator.of(context).pop();
                  // Navigator.of(context).push<dynamic>(
                  //     MaterialPageRoute<dynamic>(builder: (BuildContext context) {
                  //       return const AlgoliaSearch(title:'KIRANAWALA');
                  //     })
                  // );
                  break;
              }
            },
          ),
        );
    }
    else
    {
      return
        Scaffold(
            appBar: AppBar(
              automaticallyImplyLeading: false,
              leading: IconButton(
                icon: const Icon(Icons.keyboard_backspace),
                tooltip: 'Go Back',
                onPressed: () {
                  Navigator.of(context).pop(null);
                },
              ),
              title: const Text('DELETE PRODUCT',
                style: TextStyle(
                  fontFamily: 'Montserrat',
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),

            ),
            body:

            SizedBox(
                width: MediaQuery
                    .of(context)
                    .size
                    .width,
                child:
                Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    SizedBox(
                      width: MediaQuery
                          .of(context)
                          .size
                          .width,
                      child: const Center(
                        child: Text('PRODUCT COULD NOT BE REMOVED.',
                          maxLines: 3,
                          style: TextStyle(
                            fontFamily: 'Montserrat',
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                      ),
                    ),
                  ],
                )

            ),
          bottomNavigationBar: BottomNavigationBar(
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
            ],
            onTap: (index) {
              switch (index) {
                case 0:
                  // Navigator.of(context).push<dynamic>(MaterialPageRoute<dynamic>(builder:(BuildContext context){
                  //   return const BarCodeScanner();
                  // })).then((dynamic value){
                  //   if (kDebugMode) {
                  //     print(value);
                  //     print(value.rawContent);
                  //   }
                  //   if(value.type != ResultType.Error)
                  //   {
                  //     barCodeToSearch = value.rawContent.toString().toLowerCase();
                  //     if(barCodeToSearch.isNotEmpty)
                  //     {
                  //       Navigator.push<dynamic>(context,
                  //           MaterialPageRoute<dynamic>(builder: (BuildContext context) {
                  //             return const RetrieveAndShowBarCodeResults();
                  //           }));
                  //     }
                  //     else
                  //     {
                  //       setState(() {
                  //         retrievingProductDetails = false;
                  //         Navigator.of(context).pop();
                  //       });
                  //     }
                  //   }
                  //   else
                  //   {
                  //     setState(() {
                  //       retrievingProductDetails = false;
                  //       Navigator.of(context).pop();
                  //     });
                  //   }
                  // });
                  break;
                case 1:
                  getBarCode();
                  break;
                case 2:
                  // Navigator.of(context).pop();
                  // Navigator.of(context).push<dynamic>(
                  //     MaterialPageRoute<dynamic>(builder: (BuildContext context) {
                  //       return const AlgoliaSearch(title:'KIRANAWALA');
                  //     })
                  // );
                  break;
              }
            },
          ),
        );
    }
    // else {
    //   return
    //     Scaffold(
    //         appBar: AppBar(
    //           automaticallyImplyLeading: false,
    //           title: const Text('DELETE PRODUCT',
    //             style: TextStyle(
    //               fontFamily: 'Montserrat',
    //               fontWeight: FontWeight.bold,
    //               color: Colors.white,
    //             ),
    //           ),
    //
    //         ),
    //         body:
    //
    //         SizedBox(
    //             width: MediaQuery
    //                 .of(context)
    //                 .size
    //                 .width,
    //             child:
    //             Column(
    //               crossAxisAlignment: CrossAxisAlignment.center,
    //               mainAxisAlignment: MainAxisAlignment.center,
    //               children: <Widget>[
    //                 SizedBox(
    //                   height: MediaQuery
    //                       .of(context)
    //                       .size
    //                       .width,
    //                   width: MediaQuery
    //                       .of(context)
    //                       .size
    //                       .width,
    //                   child: Expanded(
    //                     flex: 4,
    //                     child: Container(
    //                       decoration: BoxDecoration(
    //                         shape: BoxShape.rectangle,
    //                         color: const Color(0xFFFFFFFF),
    //                         borderRadius: BorderRadius.circular(8.0),
    //                         image: DecorationImage(
    //                           image: NetworkImage(
    //                               barCodeSearchResultsMap[skuToUpdate]!
    //                                   .productImageURL.toString()),
    //                           fit: BoxFit.contain,
    //                         ),
    //                       ),
    //                       child: Container(),
    //                     ),
    //                   ),
    //                 ),
    //                 Container(
    //                   width: MediaQuery
    //                       .of(context)
    //                       .size
    //                       .width,
    //                   child: Text(
    //                     barCodeSearchResultsMap[skuToUpdate]!.productName
    //                         .toString(),
    //                     maxLines: 3,
    //                     style: const TextStyle(
    //                       fontFamily: 'Montserrat',
    //                       fontWeight: FontWeight.bold,
    //                       color: Colors.black,
    //                     ),
    //                   ),
    //                 ),
    //                 Container(
    //                   width: MediaQuery
    //                       .of(context)
    //                       .size
    //                       .width,
    //                   child: Text("\u20B9${barCodeSearchResultsMap[skuToUpdate]!.productPrice}",
    //                     textAlign: TextAlign.center,
    //                     style: const TextStyle(
    //                       fontFamily: 'Montserrat',
    //                       fontWeight: FontWeight.bold,
    //                       color: Colors.black,
    //                     ),
    //                   ),
    //                 ),
    //                 Container(
    //                   width: MediaQuery
    //                       .of(context)
    //                       .size
    //                       .width,
    //                   child: Text(
    //                     barCodeSearchResultsMap[skuToUpdate]!.productBarCode
    //                         .toString(),
    //                     textAlign: TextAlign.center,
    //                     style: const TextStyle(
    //                       fontFamily: 'Montserrat',
    //                       fontWeight: FontWeight.bold,
    //                       color: Colors.black,
    //                     ),
    //                   ),
    //                 ),
    //                 SizedBox(
    //                   width: MediaQuery
    //                       .of(context)
    //                       .size
    //                       .width,
    //                   child: Text(
    //                     barCodeSearchResultsMap[skuToUpdate]!.productID
    //                         .toString(),
    //                     textAlign: TextAlign.center,
    //                     style: const TextStyle(
    //                       fontFamily: 'Montserrat',
    //                       fontWeight: FontWeight.bold,
    //                       color: Colors.black,
    //                     ),
    //                   ),
    //                 ),
    //                 SizedBox(
    //                   width: MediaQuery
    //                       .of(context)
    //                       .size
    //                       .width,
    //                   child: const Center(
    //                     child: Text('DELETE. ARE YOU SURE?',
    //                         style: TextStyle(
    //                           fontFamily: 'Montserrat',
    //                           fontWeight: FontWeight.bold,
    //                         )),
    //                   ),
    //                 ),
    //                 SizedBox(
    //                     width: MediaQuery
    //                         .of(context)
    //                         .size
    //                         .width,
    //                     child: Row(
    //                         children: <Widget>[
    //                           Expanded(
    //                             flex: 2,
    //                             child: ElevatedButton(
    //                               // color:Colors.blue,
    //                                 onPressed: () {
    //                                   setState(() {
    //                                     deletingProduct = true;
    //                                     deletionSuccessful = false;
    //                                   });
    //
    //
    //                                 child: const Text('YES',
    //                                     style: TextStyle(
    //                                       fontFamily: 'Montserrat',
    //                                       fontWeight: FontWeight.bold,
    //                                       color: Colors.white,
    //                                     ))
    //                             ),
    //                           ),
    //                           Expanded(
    //                             flex: 2,
    //                             child: ElevatedButton(
    //                               // color:Colors.blue,
    //                                 onPressed: () {
    //                                   Navigator.of(context).pop();
    //                                   // Navigator.of(context).push<dynamic>(
    //                                   //     MaterialPageRoute<dynamic>(builder: (BuildContext context){
    //                                   //       return ProductLookupResults();
    //                                   //     })
    //                                   // );
    //                                 },
    //                                 child: const Text('NO',
    //                                     style: TextStyle(
    //                                       fontFamily: 'Montserrat',
    //                                       fontWeight: FontWeight.bold,
    //                                       color: Colors.white,
    //                                     ))
    //                             ),
    //                           ),
    //                         ]
    //                     )
  }
}
