import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:async';

import 'package:ansimart/firebase_options.dart';
import 'package:ansimart/point-of-sale/pos-show-carts-on-hold.dart';
import 'package:ansimart/point-of-sale/show-bills.dart';
import 'package:ansimart/modules/product-lookup/barcode-scanner.dart';
import 'package:firebase_core/firebase_core.dart';
// import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_datetime_picker_plus/flutter_datetime_picker_plus.dart';
import 'package:intl/intl.dart';
import 'package:barcode_scan2/barcode_scan2.dart';

import 'package:store_admin/main.dart';
import 'package:store_admin/modules/point-of-sale/pos-payment-modes.dart';
import 'package:store_admin/modules/point-of-sale/pos-product-update-options.dart';
import 'package:store_admin/modules/point-of-sale/pos-show-duplicates.dart';
import 'package:store_admin/modules/product-lookup/algolia-product-name-lookup-standalone.dart';
import 'package:store_admin/pages/home-page.dart';
import 'package:store_admin/pages/stock-inward-store-admin-show-selected-category-products.dart';

import '../../pages/add-product-request-barcode.dart';
import '../../pages/add-product-request-price.dart';
import '../../package:ansimart/retrieve-and-show-barcode-results.dart';
import '../product-lookup/barcode-scanner.dart';
import 'package:barcode_scan2/barcode_scan2.dart';
import 'package:firebase_database/firebase_database.dart';

import 'pos-request-qty.dart';
import 'package:flutter_beep/flutter_beep.dart';
import 'package:soundpool/soundpool.dart';
import 'package:assets_audio_player/assets_audio_player.dart';

class SoundService {
  Soundpool? pool;
  int? soundId;
  SoundService() {
    init();
  }
  Future init() async {
    pool = Soundpool.fromOptions();
    soundId = await rootBundle
        .load('assets/barcode-scan-success-long.mp3') //your sound file name here
        .then((ByteData soundData) {
      return pool!.load(soundData);
    });
  }
  playSound() {
    pool!.play(soundId!);
  }
}

SoundService x = SoundService();




class POSHomePage extends StatefulWidget {

  final String title = "KIRANAWALA";

  const POSHomePage({super.key});

  @override
  _POSHomePageState createState() => _POSHomePageState();
}

class _POSHomePageState extends State<POSHomePage> {
  _POSHomePageState() : super();

  final GlobalKey<ScaffoldState> _key = GlobalKey();

  late AppBar appBar;

  @override
  void initState() {
    super.initState();
    FlutterBeep.playSysSound(AndroidSoundIDs.TONE_CDMA_ABBR_ALERT);
    searchingBarCode =false;
    retrievingProductDetails =false;


    // Soundpool pool = Soundpool.fromOptions();
    // rootBundle.load('barcode-scan-success-long.mp3') //your sound file name here
    //     .then((ByteData soundData) {
    //         pool.load(soundData).then((soundId) {
    //           pool.play(soundId);
    //   });
    // });

    // cartProducts = [];
    // cartProductMap = {};
    // cartTotal = 0;
    // cartProductCount = 0;
    // cartItemCount = 0;
  }

  void getProductDetails()
  {

    setState(() {
      searchingBarCode = true;
      barCodeSearchResults = <ProductBasicDetails>[];
      barCodeSearchResultsMap = <int, ProductBasicDetails>{};
    });

    FirebaseDatabase.instance
        .ref()
        .child('stores')
        .child('KIRANAWALA_STORE_11')
        .child('products')
        .orderByChild('barcode')
        .equalTo(barCodeToSearch.toLowerCase())
        .once()
        .then((databaseEvent) {
      if (databaseEvent.snapshot.value != null) {
//        barCodeSearchResults = new List<ProductBasicDetails>();
//        barCodeSearchResultsMap = new Map<int, ProductBasicDetails>();
      Map<dynamic, dynamic> productSnapshotList = databaseEvent.snapshot.value as Map;
      productSnapshotList.forEach((dynamic key, dynamic value) {
          barCodeSearchResultsMap[int.parse(key)] = ProductBasicDetails(
              value['title'],
              value['price'],
              value['productcode'],
              value['barcode'],
              value['imageurl'],
              value['category'],
              value['brand'],
              'N/A',
              'N/A',
              'N/A'
          );
        });
        if (kDebugMode) {
          print(barCodeSearchResultsMap);
        }
        if (kDebugMode) {
          print(barCodeSearchResultsMap.length);
        }

        barCodeSearchResultsMap.forEach((key, value) {
          barCodeSearchResults.add(value);
        });

        if(barCodeSearchResultsMap.isEmpty)
          {
           if(kDebugMode)
             {
               print('Barcode Search returned no results!!');
             }
           setState(() {
             searchingBarCode = false;



           });
          }
        else if(barCodeSearchResultsMap.length == 1)
        {
          barCodeSearchResultsMap.forEach((key, value) {
            if (kDebugMode) {
              print(value.productCategory);
            }
            productSearchResult = value;
            if(value.productCategory == 'NON-LEAFY VEG' || value.productCategory == 'LOOSE GROCERY' || value.productCategory == 'LEAFY VEG')
            {
              if (kDebugMode) {
                print('Requesting Product Quantity');
              }

              // Navigator.of(context).push<dynamic>(MaterialPageRoute<dynamic>(
              //     builder:(BuildContext context){
              //       return POSRequestQty();
              //     }

              Navigator.of(context).push<dynamic>(MaterialPageRoute<dynamic>(builder:(BuildContext context){
                return const POSRequestQty();
              })).then((dynamic requestedQty){
                if (kDebugMode) {
                  print(requestedQty);
                }
                if(requestedQty != null)
                {
                  POSRequiredQty = double.parse(requestedQty.toString());

                  CartProduct cartProduct;
                  if (cartProductMap.containsKey(
                      value.productID.toString())) {
                    cartProduct =
                    cartProductMap[value.productID.toString()]!;
                    cartProduct.qtyInCart = cartProduct.qtyInCart + POSRequiredQty;
                    cartItemCount = cartItemCount + POSRequiredQty;
                    cartTotal = cartTotal + cartProduct.productPrice;
                    cartProductMap[value.productID.toString()] = cartProduct;8904287001021

                  }
                  else {
                    cartProductCount = cartProductCount + 1;
                    cartItemCount = cartItemCount + POSRequiredQty;
                    cartProduct = CartProduct(
                        barCodeSearchResultsMap[value.productID]!.productName
                            .toString(),
                        barCodeSearchResultsMap[value.productID]!.productID
                            .toString(),
                        barCodeSearchResultsMap[value.productID]!.productBarCode
                            .toString(),
                        barCodeSearchResultsMap[value.productID]!.productPrice,
                        barCodeSearchResultsMap[value.productID]!.productImageURL,
                        POSRequiredQty);
                    cartTotal = cartTotal + cartProduct.productPrice * POSRequiredQty;
                    cartProductMap[value.productID
                        .toString()] = cartProduct;
                  }
                  cartProducts.clear();
                  for (int i = 0; i < cartProductMap.length; i++) {
                    cartProducts.add(cartProductMap.values.elementAt(i));
                  }

                  // FlutterBeep.playSysSound(41);


                  setState(() {
                    FlutterBeep.playSysSound(AndroidSoundIDs.TONE_CDMA_ABBR_ALERT);
                  });

                  // Navigator.of(context).pop();
                  // Navigator.of(context).push<dynamic>(
                  //     MaterialPageRoute<dynamic>(
                  //         builder: (BuildContext context) {
                  //           return POSShowCartProducts();
                  //         }
                  //     )
                  // );
                }
              });
              //     .then((dynamic code){
              //   if(code != null)
              //   {
              //     setState(() {
              //     });
              //     print(code.toString());
              //   }
              // });
            }
            else
            {
              POSRequiredQty = 1;
              CartProduct cartProduct;
              if (cartProductMap.containsKey(
                  value.productID.toString())) {
                cartProduct =
                cartProductMap[value.productID.toString()]!;
                cartProduct.qtyInCart = cartProduct.qtyInCart + 1;
                cartItemCount = cartItemCount + POSRequiredQty;
                cartTotal = cartTotal + cartProduct.productPrice * POSRequiredQty;
                cartProductMap[value.productID.toString()] = cartProduct;
              }
              else {
                cartProductCount = cartProductCount + 1;
                cartItemCount = cartItemCount + POSRequiredQty;
                cartProduct = CartProduct(
                    barCodeSearchResultsMap[value.productID]!.productName
                        .toString(),
                    barCodeSearchResultsMap[value.productID]!.productID
                        .toString(),
                    barCodeSearchResultsMap[value.productID]!.productBarCode
                        .toString(),
                    barCodeSearchResultsMap[value.productID]!.productPrice,
                    barCodeSearchResultsMap[value.productID]!.productImageURL,
                    POSRequiredQty);
                cartTotal = cartTotal + cartProduct.productPrice * POSRequiredQty;
                cartProductMap[value.productID
                    .toString()] = cartProduct;
              }
              cartProducts.clear();
              for (int i = 0; i < cartProductMap.length; i++) {
                cartProducts.add(cartProductMap.values.elementAt(i));
              }


              setState(() {
                FlutterBeep.playSysSound(AndroidSoundIDs.TONE_CDMA_ABBR_ALERT);
                if (kDebugMode) {
                  print(cartProducts);
                }
              });
              //
              // Navigator.of(context).pop();
              // Navigator.of(context).push<dynamic>(
              //     MaterialPageRoute<dynamic>(
              //         builder: (BuildContext context) {
              //           return POSShowCartProducts();
              //         }
              //     )
              // );
            }
          });
        }
        else
        {
          FlutterBeep.playSysSound(AndroidSoundIDs.TONE_CDMA_ABBR_ALERT);
          // Navigator.of(context).pop();
          Navigator.of(context).push<dynamic>(
              MaterialPageRoute<dynamic>(
                  builder:(BuildContext context){
                    return const POSShowDuplicates();
                  }
              )).then((dynamic value){
                if(value != null)
                  {
                    productSearchResult = value;
                    if (kDebugMode) {
                      print(productSearchResult);
                    }
                    POSRequiredQty = 1;
                    CartProduct cartProduct;
                    if (cartProductMap.containsKey(
                        productSearchResult.productID.toString())) {
                      cartProduct =
                      cartProductMap[productSearchResult.productID.toString()]!;
                      cartProduct.qtyInCart = cartProduct.qtyInCart + 1;
                      cartItemCount = cartItemCount + POSRequiredQty;
                      cartTotal = cartTotal + cartProduct.productPrice * POSRequiredQty;
                      cartProductMap[productSearchResult.productID.toString()] = cartProduct;
                    }
                    else {
                      cartProductCount = cartProductCount + 1;
                      cartItemCount = cartItemCount + POSRequiredQty;
                      cartProduct = CartProduct(
                          productSearchResult.productName
                              .toString(),
                          productSearchResult.productID
                              .toString(),
                          productSearchResult.productBarCode
                              .toString(),
                          productSearchResult.productPrice,
                          productSearchResult.productImageURL,
                          POSRequiredQty);
                      cartTotal = cartTotal + cartProduct.productPrice * POSRequiredQty;
                      cartProductMap[value.productID
                          .toString()] = cartProduct;
                    }
                    cartProducts.clear();
                    for (int i = 0; i < cartProductMap.length; i++) {
                      cartProducts.add(cartProductMap.values.elementAt(i));
                    }


                    setState(() {
                      FlutterBeep.playSysSound(AndroidSoundIDs.TONE_CDMA_ABBR_ALERT);
                      if (kDebugMode) {
                        print(cartProducts);
                      }
                    });

                  }
          }
          );
        }




        setState(() {
          searchingBarCode = false;
        });

      }
      else
      {
        if (kDebugMode) {
          print('Barcode Search Returned nothing!!');
        }

        showDialog(
          context: context,
          barrierDismissible: false,
            builder: (BuildContext context) {
            String title = "NEW VERSION AVAILABLE";
            String message = "UPDATING NOW....";
            String btnLabel = "OK";
            return AlertDialog(
              title: Text(barCodeToSearch),
              content: const Text('BARCODE NOT IN SYSTEM'),
              actions: <Widget>[
                ElevatedButton(
                  child: Text('OKAY'),
                  onPressed: () {
                    Navigator.pop(context);
                  },
                ),
              ],
            );
          },
        );
        setState(() {
          searchingBarCode = false;
        });
        // Navigator.of(context).pop();
        // Navigator.of(context).push<dynamic>(
        //     MaterialPageRoute<dynamic>(
        //         builder:(BuildContext context){
        //           return POSProductLookupResults();
        //         }
        //     )
        // );
      }
    });





  }

  showAlertDialog(BuildContext context) {

    // set up the buttons
    Widget cancelButton = TextButton(
      child: const Text("Cancel",
          style:TextStyle(
          fontFamily:'Montserrat',
          fontWeight:FontWeight.bold,
          )
      ),
      onPressed:  () {},
    );
    Widget continueButton = TextButton(
      child: Text("Continue"),
      onPressed:  () {},
    );

    // set up the AlertDialog
    AlertDialog alert = AlertDialog(
      title: Text("AlertDialog"),
      content: Text("Would you like to continue learning how to use Flutter alerts?"),
      actions: [
        cancelButton,
        continueButton,
      ],
    );

    // show the dialog
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return alert;
      },
    );
  }

  void getProductDetailsFromAlgolia()
  {

    setState(() {
      searchingBarCode = true;
      barCodeSearchResults = <ProductBasicDetails>[];
      barCodeSearchResultsMap = <int, ProductBasicDetails>{};
    });

    Navigator.of(context).push<dynamic>(
        MaterialPageRoute<dynamic>(builder: (BuildContext context) {
          return const AlgoliaSearchReturnProduct(title: 'KIRANAWALA',);
        })).then((dynamic productSearchResult) {
      if (kDebugMode) {
        print('BarCode From Algolia Name Lookup:$barCodeToSearch');
      }
      ProductBasicDetails algoliaReturnedProduct = productSearchResult;
      skuToUpdate = algoliaReturnedProduct.productID;
      barCodeToSearch = algoliaReturnedProduct.productBarCode;
      if(barCodeToSearch.isNotEmpty)
      {
        barCodeSearchResults.add(productSearchResult);
        barCodeSearchResultsMap[algoliaReturnedProduct.productID] = productSearchResult;

        if (kDebugMode) {
          print(barCodeSearchResultsMap);
        }
        if (kDebugMode) {
          print(barCodeSearchResultsMap.length);
        }
        if (kDebugMode) {
          print(barCodeSearchResults);
        }
        if (kDebugMode) {
          print(barCodeSearchResults.length);
        }
        if (kDebugMode) {
              print(productSearchResult.productCategory);
            }
        if(productSearchResult.productCategory == 'NON-LEAFY VEG' || productSearchResult.productCategory == 'LOOSE GROCERY' || productSearchResult.productCategory == 'LEAFY VEG')
        {
          if (kDebugMode) {
            print('Requesting Product Quantity');
          }

          Navigator.of(context).push<dynamic>(MaterialPageRoute<dynamic>(builder:(BuildContext context){
            return const POSRequestQty();
          })).then((dynamic requestedQty){
            if (kDebugMode) {
              print(requestedQty);
            }
            if(requestedQty != null)
            {
              POSRequiredQty = double.parse(requestedQty.toString());

              CartProduct cartProduct;
              if (cartProductMap.containsKey(
                  productSearchResult.productID.toString())) {
                cartProduct =
                cartProductMap[productSearchResult.productID.toString()]!;
                cartProduct.qtyInCart = cartProduct.qtyInCart + POSRequiredQty;
                cartItemCount = cartItemCount + POSRequiredQty;
                cartTotal = cartTotal + cartProduct.productPrice;
                cartProductMap[productSearchResult.productID.toString()] = cartProduct;
              }
              else {
                cartProductCount = cartProductCount + 1;
                cartItemCount = cartItemCount + POSRequiredQty;
                cartProduct = CartProduct(
                    productSearchResult.productName
                        .toString(),
                    productSearchResult.productID
                        .toString(),
                    productSearchResult.productBarCode
                        .toString(),
                    productSearchResult.productPrice,
                    productSearchResult.productImageURL,
                    POSRequiredQty);
                cartTotal = cartTotal + cartProduct.productPrice * POSRequiredQty;
                cartProductMap[productSearchResult.productID
                    .toString()] = cartProduct;
              }
              cartProducts.clear();
              for (int i = 0; i < cartProductMap.length; i++) {
                cartProducts.add(cartProductMap.values.elementAt(i));
              }

              setState(() {
                FlutterBeep.playSysSound(AndroidSoundIDs.TONE_CDMA_ABBR_ALERT);
              });
            }
          });
          //     .then((dynamic code){
          //   if(code != null)
          //   {
          //     setState(() {
          //     });
          //     print(code.toString());
          //   }
          // });
        }
        else
        {
          POSRequiredQty = 1;
          CartProduct cartProduct;
          if (cartProductMap.containsKey(
              productSearchResult.productID.toString())) {
            cartProduct =
            cartProductMap[productSearchResult.productID.toString()]!;
            cartProduct.qtyInCart = cartProduct.qtyInCart + 1;
            cartItemCount = cartItemCount + POSRequiredQty;
            cartTotal = cartTotal + cartProduct.productPrice * POSRequiredQty;
            cartProductMap[productSearchResult.productID.toString()] = cartProduct;
          }
          else {
            cartProductCount = cartProductCount + 1;
            cartItemCount = cartItemCount + POSRequiredQty;
            cartProduct = CartProduct(
                barCodeSearchResultsMap[productSearchResult.productID]!.productName
                    .toString(),
                barCodeSearchResultsMap[productSearchResult.productID]!.productID
                    .toString(),
                barCodeSearchResultsMap[productSearchResult.productID]!.productBarCode
                    .toString(),
                barCodeSearchResultsMap[productSearchResult.productID]!.productPrice,
                barCodeSearchResultsMap[productSearchResult.productID]!.productImageURL,
                POSRequiredQty);
            cartTotal = cartTotal + cartProduct.productPrice * POSRequiredQty;
            cartProductMap[productSearchResult.productID
                .toString()] = cartProduct;
          }
          cartProducts.clear();
          for (int i = 0; i < cartProductMap.length; i++) {
            cartProducts.add(cartProductMap.values.elementAt(i));
          }


          setState(() {
            FlutterBeep.playSysSound(AndroidSoundIDs.TONE_CDMA_ABBR_ALERT);
            if (kDebugMode) {
              print(cartProducts);
            }
          });
          //
          // Navigator.of(context).pop();
          // Navigator.of(context).push<dynamic>(
          //     MaterialPageRoute<dynamic>(
          //         builder: (BuildContext context) {
          //           return POSShowCartProducts();
          //         }
          //     )
          // );
        }


        setState(() {
          searchingBarCode = false;
        });
      }
      else
      {
        setState(() {
          searchingBarCode = false;
        });
      }
    });









      }


  Widget showCart()
  {
    if(searchingBarCode) {
      return  Column(
    mainAxisAlignment: MainAxisAlignment.center,
    crossAxisAlignment: CrossAxisAlignment.center,
    children: [
      Center(
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: const [
          CircularProgressIndicator(),
          Text("Retrieving Product..."),
        ],
      ),
    ),
  ],
  );
    } else {
      return
        SingleChildScrollView(
          child:
          Column(
              children: [
                Container(
                  decoration: const BoxDecoration(
                    color: Colors.white,
                  ),
                  height: appBar.preferredSize.height,
                  width: MediaQuery
                      .of(context)
                      .size
                      .width,
                  child: Row(
                      children: [
                        SizedBox(
                          width:MediaQuery.of(context).size.width,
                          height:appBar.preferredSize.height,
                          child: FittedBox(
                                    fit: BoxFit.contain,
                                    child: Text('\u20B9${cartTotal.toStringAsFixed(2)}/-',
                                      style: const TextStyle(
                                        fontFamily: 'Montserrat',
                                        color: Colors.black,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 36.0,
                                        backgroundColor: Colors.white,
                                      ),
                                    ),
                            ),
                        ),
                            // Center(
                            //   child: Text('\u20B9' + cartTotal.toStringAsFixed(2) + '/-',
                            //     style: const TextStyle(
                            //       fontFamily: 'Montserrat',
                            //       color: Colors.black,
                            //       fontWeight: FontWeight.bold,
                            //       fontSize: 36.0,
                            //       backgroundColor: Colors.white,
                            //     ),),
                            // )),
                        Expanded(
                          flex:1,
                          child: ElevatedButton(
                            onPressed:(){
                              showDialog(
                                context: context,
                                barrierDismissible: false,
                                builder: (BuildContext context) {
                                  return AlertDialog(
                                    title: const Text('EMPTYING CART...'),
                                    content: const Text('ARE YOU SURE?'),
                                    actions: <Widget>[
                                      ElevatedButton(
                                          child: const Text('YES'),
                                          onPressed: () {
                                            setState(() {
                                              clearCartEnabled = true;
                                            });

                                            if(clearCartEnabled)
                                            {
                                              cartProducts.clear();
                                              cartProductMap = {};
                                              cartTotal = 0.0;
                                              cartProductCount = 0;
                                              cartItemCount = 0.0;
                                              Navigator.of(context).pop();
                                              setState(() {
                                              });
                                            }
                                          }),
                                      ElevatedButton(
                                          child: const Text('NO'),
                                          onPressed: () {
                                              Navigator.of(context).pop();
                                            }),
                                    ],
                                  );
                                },
                              );
                            },
                            child: const Icon(Icons.delete_rounded, color:Colors.red, size:36.0)
                          ),
                        ),
                      ]
                  ),),
                SizedBox(
                  height: appBar.preferredSize.height * 11,
                  child: ListView.builder(
                      itemCount: cartProducts.length,
                      itemBuilder: (BuildContext context, int index) {
                        num qtyInCart = cartProducts[cartProducts.length -
                            index - 1].qtyInCart;
                        return
                          GestureDetector(
                              onTap: () {
                                skuToUpdate = productSearchResult.productID;
                                selectedPOSProductIndex =
                                    cartProducts.length - index - 1;
                                Navigator.of(context).pop();
                                Navigator.of(context).push<dynamic>(
                                    MaterialPageRoute<dynamic>(
                                        builder: (BuildContext context) {
                                          return const POSProductUpdateOptions();
                                        }
                                    )
                                );
                              },

                              //   Future<void> future =  showModalBottomSheet(
                              //       context: context,
                              //       builder: (BuildContext context) {
                              //         return BottomSheet(
                              //             onClosing: () {
                              //
                              //             },
                              //             builder: (BuildContext context) {
                              //               skuToUpdate = productSearchResult.productID;
                              //               selectedPOSProductIndex = index;
                              //               return const POSProductUpdateOptions();
                              //             });
                              //       });
                              //   future.then((void value) => {
                              //     setState(() {
                              //     })
                              //   });
                              // },
                              child:
                              Container(
                                margin: const EdgeInsets.all(2.0),
                                decoration: BoxDecoration(
                                    borderRadius: const BorderRadius.all(Radius
                                        .circular(5.0)),
                                    border: Border.all(color: Colors.blueGrey)),
                                child: Column(
                                  children: [
                                    SizedBox(
                                      height: 120,
                                      child: Row(
                                        children: <Widget>[
                                          Expanded(
                                            flex: 4,
                                            child:
                                            Padding(
                                              padding: const EdgeInsets.all(
                                                  8.0),
                                              child: Container(
                                                //margin: new EdgeInsets.only(left: 46.0),
                                                decoration: BoxDecoration(
                                                  shape: BoxShape.rectangle,
                                                  color: const Color(
                                                      0xFFFFFFFF),
                                                  borderRadius:
                                                  BorderRadius.circular(8.0),
                                                  image: DecorationImage(
                                                    image: NetworkImage(
                                                        cartProducts[cartProducts
                                                            .length - index - 1]
                                                            .productImageURL),
                                                    fit: BoxFit.contain,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                          Expanded(
                                            flex: 8,
                                            child: Column(children: <Widget>[
                                              Expanded(
                                                flex: 2,
                                                child: Center(
                                                  child: Text(
                                                    cartProducts[cartProducts
                                                        .length - index - 1]
                                                        .productName
                                                        .toUpperCase(),
                                                    maxLines: 3,
                                                    style: const TextStyle(
                                                        color: Colors.black,
                                                        fontSize: 16.0,
                                                        fontWeight: FontWeight
                                                            .bold,
                                                        fontFamily: "Montserrat"),
                                                  ),
                                                ),
                                              ),
                                              Expanded(
                                                flex: 2,
                                                child:
                                                SizedBox(
                                                  height:60,
                                                  child: Row(
                                                    children: [
                                                      Expanded(
                                                        flex:2,
                                                        child: Padding(
                                                          padding: const EdgeInsets.all(2.0),
                                                          child: Container(
                                                            decoration: BoxDecoration(
                                                                shape: BoxShape.rectangle,
                                                                borderRadius:
                                                                BorderRadius.circular(4.0),
                                                                border: Border.all(color: Colors.black),
                                                                color:Colors.grey
                                                            ),
                                                            child:Center(
                                                              child:
                                                              FittedBox(
                                                                fit: BoxFit.contain,
                                                                child: Text("\u20B9${cartProducts[cartProducts.length -  index - 1].productPrice}/-",
                                                                  style: const TextStyle(
                                                                    fontFamily: 'Montserrat',
                                                                    color: Colors.white,
                                                                    fontWeight: FontWeight.bold,
                                                                    fontSize: 36.0,
                                                                  ),
                                                                ),
                                                              ),

                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                      Expanded(
                                                        flex:4,
                                                        child:  Padding(
                                                          padding: const EdgeInsets.all(2.0),
                                                          child: Container(
                                                            //margin: new EdgeInsets.only(left: 46.0),
                                                            decoration: BoxDecoration(
                                                                shape: BoxShape.rectangle,
                                                                borderRadius:
                                                                BorderRadius.circular(4.0),
                                                                border: Border.all(color: Colors.black),
                                                                color:Colors.grey
                                                            ),
                                                            child: Center(
                                                              child:
                                                              FittedBox(
                                                                fit: BoxFit.contain,
                                                                child: Text(cartProducts[cartProducts
                                                                    .length -
                                                                    index - 1]
                                                                    .qtyInCart.toStringAsFixed(2),
                                                                  style: const TextStyle(
                                                                    fontFamily: 'Montserrat',
                                                                    color: Colors.white,
                                                                    fontWeight: FontWeight.bold,
                                                                    fontSize: 36.0,
                                                                  ),
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                      Expanded(
                                                          flex:6,
                                                          child:
                                                          Padding(
                                                            padding: const EdgeInsets.all(2.0),
                                                            child: Container(
                                                              //margin: new EdgeInsets.only(left: 46.0),
                                                              decoration: BoxDecoration(
                                                                  shape: BoxShape.rectangle,
                                                                  borderRadius:
                                                                  BorderRadius.circular(8.0),
                                                                  border: Border.all(color: Colors.black),
                                                                  color:Colors.grey
                                                              ),
                                                              child:Center(
                                                                child:

                                                                FittedBox(
                                                                  fit: BoxFit.contain,
                                                                  child:
                                                                  Text('\u20B9${(cartProducts[cartProducts
                                                                      .length -
                                                                      index - 1]
                                                                      .productPrice *
                                                                      cartProducts[cartProducts
                                                                          .length -
                                                                          index - 1]
                                                                          .qtyInCart).toStringAsFixed(2)}/-',
                                                                    style: const TextStyle(
                                                                      fontFamily: 'Montserrat',
                                                                      color: Colors.white,
                                                                      fontWeight: FontWeight.bold,
                                                                      fontSize: 36.0,
                                                                      // backgroundColor: Colors.white,
                                                                    ),
                                                                  ),
                                                                ),

                                                                // Text(
                                                                //   "\u20B9${cartProducts[cartProducts
                                                                //       .length -
                                                                //       index - 1]
                                                                //       .productPrice *
                                                                //       cartProducts[cartProducts
                                                                //           .length -
                                                                //           index - 1]
                                                                //           .qtyInCart}/-",
                                                                //   style: const TextStyle(
                                                                //       color: Colors
                                                                //           .black,
                                                                //       fontSize: 24.0,
                                                                //       fontWeight: FontWeight
                                                                //           .bold,
                                                                //       fontFamily: "Montserrat"),),
                                                              ),
                                                            ),
                                                          )
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ]),
                                          ),
                                        ],
                                      ),
                                    ),
                                    // SizedBox(
                                    //   height:60,
                                    //   child: Row(
                                    //     children: [
                                    //       Expanded(
                                    //         flex:2,
                                    //       child: Padding(
                                    //         padding: const EdgeInsets.all(2.0),
                                    //         child: Container(
                                    //           decoration: BoxDecoration(
                                    //             shape: BoxShape.rectangle,
                                    //             borderRadius:
                                    //             BorderRadius.circular(4.0),
                                    //             border: Border.all(color: Colors.black),
                                    //               color:Colors.grey
                                    //           ),
                                    //         child:Center(
                                    //         child:
                                    //         FittedBox(
                                    //           fit: BoxFit.contain,
                                    //           child: Text("\u20B9${cartProducts[cartProducts.length -  index - 1].productPrice}/-",
                                    //             style: const TextStyle(
                                    //               fontFamily: 'Montserrat',
                                    //               color: Colors.white,
                                    //               fontWeight: FontWeight.bold,
                                    //               fontSize: 36.0,
                                    //             ),
                                    //           ),
                                    //         ),
                                    //
                                    //         ),
                                    //         ),
                                    //       ),
                                    //       ),
                                    //       Expanded(
                                    //         flex:4,
                                    //         child:  Padding(
                                    //           padding: const EdgeInsets.all(2.0),
                                    //           child: Container(
                                    //             //margin: new EdgeInsets.only(left: 46.0),
                                    //             decoration: BoxDecoration(
                                    //               shape: BoxShape.rectangle,
                                    //               borderRadius:
                                    //               BorderRadius.circular(4.0),
                                    //               border: Border.all(color: Colors.black),
                                    //               color:Colors.grey
                                    //             ),
                                    //             child: Center(
                                    //               child:
                                    //               FittedBox(
                                    //                 fit: BoxFit.contain,
                                    //                 child: Text('${cartProducts[cartProducts
                                    //                     .length -
                                    //                     index - 1]
                                    //                     .qtyInCart}',
                                    //                   style: const TextStyle(
                                    //                     fontFamily: 'Montserrat',
                                    //                     color: Colors.white,
                                    //                     fontWeight: FontWeight.bold,
                                    //                     fontSize: 36.0,
                                    //                   ),
                                    //                 ),
                                    //               ),
                                    //             ),
                                    //           ),
                                    //         ),
                                    //       ),
                                    //       Expanded(
                                    //         flex:6,
                                    //         child:
                                    //         Padding(
                                    //           padding: const EdgeInsets.all(2.0),
                                    //           child: Container(
                                    //           //margin: new EdgeInsets.only(left: 46.0),
                                    //           decoration: BoxDecoration(
                                    //             shape: BoxShape.rectangle,
                                    //             borderRadius:
                                    //             BorderRadius.circular(8.0),
                                    //             border: Border.all(color: Colors.black),
                                    //             color:Colors.grey
                                    //           ),
                                    //           child:Center(
                                    //             child:
                                    //
                                    //             FittedBox(
                                    //               fit: BoxFit.contain,
                                    //               child:
                                    //                 Text("\u20B9${cartProducts[cartProducts
                                    //                     .length -
                                    //                     index - 1]
                                    //                     .productPrice *
                                    //                     cartProducts[cartProducts
                                    //                         .length -
                                    //                         index - 1]
                                    //                         .qtyInCart}/-",
                                    //                 style: const TextStyle(
                                    //                   fontFamily: 'Montserrat',
                                    //                   color: Colors.white,
                                    //                   fontWeight: FontWeight.bold,
                                    //                   fontSize: 36.0,
                                    //                   // backgroundColor: Colors.white,
                                    //                 ),
                                    //               ),
                                    //             ),
                                    //
                                    //             // Text(
                                    //             //   "\u20B9${cartProducts[cartProducts
                                    //             //       .length -
                                    //             //       index - 1]
                                    //             //       .productPrice *
                                    //             //       cartProducts[cartProducts
                                    //             //           .length -
                                    //             //           index - 1]
                                    //             //           .qtyInCart}/-",
                                    //             //   style: const TextStyle(
                                    //             //       color: Colors
                                    //             //           .black,
                                    //             //       fontSize: 24.0,
                                    //             //       fontWeight: FontWeight
                                    //             //           .bold,
                                    //             //       fontFamily: "Montserrat"),),
                                    //           ),
                                    //           ),
                                    //         )
                                    //       ),
                                    //     ],
                                    //   ),
                                    // ),
                                  ],
                                ),
                              )
                          );
                      }),
                ),
              ]
          ));
    }
    }

  @override
  Widget build(BuildContext context) {
    appBar = AppBar(
        automaticallyImplyLeading: false,
        centerTitle: true,
        title: Container(
          margin: const EdgeInsets.all(2.0),
          decoration: BoxDecoration(
              color:Colors.white,
              borderRadius: const BorderRadius.all(Radius.circular(10.0)),
              border: Border.all(color: Colors.red)),
          child: Text('${cartProductCount}/${cartItemCount.toStringAsFixed(2)}',
            style: const TextStyle(
              fontFamily: 'Montserrat',
              color:Colors.black,
              fontWeight: FontWeight.bold,
              fontSize:30.0,
            ),

          ),
        ),
        leading:IconButton(
            icon:const Icon(Icons.home),
            onPressed:(){
              Navigator.of(context).pop();
              Navigator.of(context).push<dynamic>(MaterialPageRoute<dynamic>(
                  builder:(BuildContext context){
                    return const HomePageListViewSearch();
                  }
              ));
            }
        ),
        actions:[
          IconButton(
          icon:const Icon(Icons.access_time_filled_outlined),
          onPressed:(){
            Navigator.of(context).pushReplacement(MaterialPageRoute<dynamic>
              (builder: (BuildContext context) {
              return const POSShowCartsOnHold();
            }));
          }
          ),

          IconButton(
            icon:const Icon(Icons.save_outlined),
            tooltip: 'HOLD THIS BILL',
            onPressed: () {
              if (cartTotal > 0) {
                var cartId = DateFormat('yyyyMMddHHmmssSSS').format(
                    DateTime.now());
                if (kDebugMode) {
                  print('Placing Cart On Hold. Cart Id:$cartId');
                }
                cartsOnHoldMap[cartId] = CartDetails(
                                          cartProducts,
                                          cartTotal,
                                          cartProductCount,
                                          cartItemCount,
                                          cartId
                );
                if (kDebugMode)
                {
                  print(cartsOnHoldMap);
                }

                // cartProducts.clear();
                // cartProductMap = {};
                // cartTotal = 0.0;
                // cartProductCount = 0;
                // cartItemCount = 0.0;
                // setState(() {
                // });
              }
            }
          ),
          IconButton(
            icon:const Icon(Icons.shopping_cart_checkout_sharp),
            tooltip: 'PROCEED TO PAYMENT',
            onPressed: (){
              if(cartTotal > 0) {
                Navigator.of(context).pushReplacement(MaterialPageRoute<dynamic>
                  (builder: (BuildContext context) {
                  return const POSPaymentModes();
                }));
              }
            },
          ),
          IconButton(
            icon:const Icon(Icons.delete_rounded),
            tooltip: 'clear cart',
            onPressed: (){
              showDialog(
                context: context,
                barrierDismissible: false,
                builder: (BuildContext context) {
                  return AlertDialog(
                    title: const Text('EMPTYING CART...'),
                    content: const Text('ARE YOU SURE?'),
                    actions: <Widget>[
                      ElevatedButton(
                          child: const Text('YES'),
                          onPressed: () {
                            setState(() {
                              clearCartEnabled = true;
                            });

                            if(clearCartEnabled)
                            {
                              cartProducts.clear();
                              cartProductMap = {};
                              cartTotal = 0.0;
                              cartProductCount = 0;
                              cartItemCount = 0.0;
                              Navigator.of(context).pop();
                              setState(() {
                              });
                            }
                          }),
                          ElevatedButton(
                            child: const Text('NO'),
                            onPressed: () {
                              Navigator.of(context).pop();
                            }),
                    ],
                  );
                },
              );
            },
          ),
        ]
    );
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
      return WillPopScope(
        onWillPop: () async => false,
        child: Scaffold(
          key: _key,
          drawer: Drawer(
            child: ListView(
              children: <Widget>[
                ElevatedButton(
                  onPressed: (){
                    Navigator.of(context).pop();
                    Navigator.of(context).push<dynamic>(
                      MaterialPageRoute<dynamic>(
                        builder:(BuildContext context){
                          return const POSShowBillsForDate();
                        }
                      )
                    );
                  },
                child: Text('BILL HISTORY'),
                )
              ],
            )
          ),
          appBar: appBar,
          body:
          showCart(),
          // Column(
          //   mainAxisAlignment: MainAxisAlignment.center,
          //   crossAxisAlignment: CrossAxisAlignment.center,
          //   children:
          //   clearCartEnabled != true ?
          //     [
          //       // showCart(),
          //       Center(child: Text('$cartProductCount/$cartItemCount@$cartTotal'))
          //
          //     ]
          // :
          //       [
          //         const Center(child: Text('START BILLING'))
          //       ]

          // ),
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
                icon: Icon(Icons.add, color: Colors.white),
                label: 'NO BARCODE',
              ),
            ],
            onTap: (index) {
              switch (index) {
                case 0:
                  clearCartEnabled = false;
                  Navigator.of(context).push<dynamic>(
                      MaterialPageRoute<dynamic>(builder: (BuildContext context) {
                        return const BarCodeScanner();
                      })).then((dynamic value) {
                    if (kDebugMode) {
                      print('Value Returned By Scanner:');
                      print(value);
                      print('Bar Code From Scanner:' + value.rawContent);
                    }
                    if (value.type != ResultType.Error && value.rawContent
                        .toString()
                        .trim()
                        .isNotEmpty) {
                      barCodeToSearch = value.rawContent.toString().toLowerCase();

                      if (barCodeToSearch.isNotEmpty) {
                        getProductDetails();
                        // Navigator.push<dynamic>(context,
                        //     MaterialPageRoute<dynamic>(builder: (BuildContext context) {
                        //       return const RetrieveAndShowBarCodeResults();
                        //     }));
                      }
                      else {
                        if (kDebugMode) {
                          print('Barcode Scanner returned nothing!!');
                        }
                        setState(() {
                          retrievingProductDetails = false;
                        });
                      }
                    }
                    else {
                      if (kDebugMode) {
                        print('Barcode Scanner returned nothing!!');
                      }
                      setState(() {
                        retrievingProductDetails = false;
                      });
                    }
                  });
                  break;
                case 1:
                  clearCartEnabled = false;
                  getBarCode();
                  break;
                case 2:
                  clearCartEnabled = false;
                  getProductDetailsFromAlgolia();
                  break;
                case 3:
                  Navigator.of(context).push<dynamic>(MaterialPageRoute<dynamic>(
                      builder: (BuildContext context) {
                        return const AddProductRequestPrice();
                      }
                  )).then((dynamic returnedPrice) {
                    if (kDebugMode) {
                      print('NOBARCODE PRODUCT PRICE:$returnedPrice');
                    }
                    {
                      String timeStamp = DateFormat('yyyymmddhhmmssSSS').format(
                          DateTime.now().add(const Duration(days: 0)));
                      if (kDebugMode) {
                        print(
                            'NOBARCODEPRODUCT: PRODUCT CODE/BAR CODE:$timeStamp');
                      }
                      noBarCodePOSProductPrice =
                          double.parse(returnedPrice.toString());
                      String noBarCodePOSProductCode = timeStamp;
                      String noBarCodePOSProductBarCode = timeStamp;
                      String noBarCodePOSProductName = timeStamp;
                      String noBarCodePOSProductCategory = 'NOCATEGORY';
                      String noBarCodePOSProductBrand = 'NOBRAND';
                      String noBarCodePOSProductProductImageURL = 'https://firebasestorage.googleapis.com/v0/b/oshop-21421.appspot.com/o/organization%2Fkiranawala.jpg?alt=media&token=07614d66-6dbc-4e09-a2c5-7db7bf4efdad';

                      CartProduct cartProduct;
                      {
                        cartProductCount = cartProductCount + 1;
                        cartItemCount = cartItemCount + POSRequiredQty;
                        cartProduct = CartProduct(
                            noBarCodePOSProductName,
                            noBarCodePOSProductCode,
                            noBarCodePOSProductBarCode,
                            noBarCodePOSProductPrice,
                            noBarCodePOSProductProductImageURL,
                            POSRequiredQty);
                        cartTotal =
                            cartTotal + cartProduct.productPrice * POSRequiredQty;
                        cartProductMap[noBarCodePOSProductCode] = cartProduct;
                      }
                      cartProducts.clear();
                      for (int i = 0; i < cartProductMap.length; i++) {
                        cartProducts.add(cartProductMap.values.elementAt(i));
                      }


                      setState(() {
                        FlutterBeep.playSysSound(
                            AndroidSoundIDs.TONE_CDMA_ABBR_ALERT);
                        if (kDebugMode) {
                          print(cartProducts);
                        }
                      });
                      //
                      // Navigator.of(context).pop();
                      // Navigator.of(context).push<dynamic>(
                      //     MaterialPageRoute<dynamic>(
                      //         builder: (BuildContext context) {
                      //           return POSShowCartProducts();
                      //         }
                      //     )
                      // );
                    }
                  });

                  break;
              }
            },
          ),
        ),
      );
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
          if(value != null)
            {
              barCodeToSearch = value.toString();
              if(barCodeToSearch.isNotEmpty)
              {
                getProductDetails();
              }
              else
              {
                setState(() {
                  retrievingProductDetails = false;
                  searchingBarCode = false;
                });
              }
            }
          else
            {
              setState(() {
                retrievingProductDetails = false;
                searchingBarCode = false;
              });
            }
    });
  }
}


class POSClearCartConfirmation extends StatefulWidget {
  const POSClearCartConfirmation({super.key});

  @override
  _POSClearCartConfirmationState createState() => _POSClearCartConfirmationState();
}

class _POSClearCartConfirmationState extends State<POSClearCartConfirmation> {

  late num qtyInCart;
  late AppBar appBar;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    appBar = AppBar(
      automaticallyImplyLeading: false,
      leading: IconButton(
        icon: const Icon(Icons.keyboard_backspace),
        onPressed: () {
          Navigator.of(context).pop();
          // Navigator.of(context).push<dynamic>(
          //     MaterialPageRoute<dynamic>(
          //         builder: (BuildContext context) {
          //           return POSProductLookUp();
          //         }));
        },
      ),
      centerTitle: true,
      title: const Text('CLEAR CART'),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: appBar,
        body: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[

            Container(
              height:appBar.preferredSize.height,
            ),
            const Text('ARE YOU SURE?'),
            Row(
              children:<Widget>[
                Expanded(
                  child:Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: ElevatedButton(
                      child:const Text('YES'),
                      onPressed:(){
                        Navigator.of(context).pop(true);
                      }
                    ),
                  )
                ),
                Expanded(
                  child:Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: ElevatedButton(
                      child:const Text('NO'),
                      onPressed:(){
                        Navigator.of(context).pop(false);
                      }
                    ),
                  )
                )
              ]
            )
          ]),
        )
    );
  }
}