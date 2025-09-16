import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:store_admin/modules/point-of-sale/pos-home-page.dart';
import 'package:store_admin/modules/point-of-sale/pos-request-qty.dart';
import '../../main.dart';



class POSProductUpdateOptions extends StatefulWidget {
  const POSProductUpdateOptions({super.key});

  @override
  _POSProductUpdateOptionsState createState() => _POSProductUpdateOptionsState();
}

class _POSProductUpdateOptionsState extends State<POSProductUpdateOptions> {

  late num qtyInCart;


  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    productPriceTextController.text = cartProducts[selectedPOSProductIndex].productPrice.toStringAsFixed(2);

    if (kDebugMode) {
      print(selectedPOSProductIndex);
    }
    if (kDebugMode) {
      print(cartProducts);
    }
    if (kDebugMode) {
      print(cartProducts[selectedPOSProductIndex]);
    }
    if (kDebugMode) {
      print(cartProducts[selectedPOSProductIndex].productName);
    }
    if (kDebugMode) {
      print(cartProducts[selectedPOSProductIndex].productPrice);
    }

    if (kDebugMode) {
      print(cartProducts[selectedPOSProductIndex].qtyInCart);
    }
  }

  TextEditingController productPriceTextController = TextEditingController();
  String inputValue = '';



  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async => false,
      child: Scaffold(
          appBar: AppBar(
            automaticallyImplyLeading: false,
            leading: IconButton(
              icon: const Icon(Icons.keyboard_backspace),
              onPressed: () {
                // Navigator.of(context).pop();
                Navigator.of(context).push<dynamic>(
                    MaterialPageRoute<dynamic>(
                        builder: (BuildContext context) {
                          return POSHomePage();
                        }));
              },
            ),
            centerTitle: true,

          ),
          body:
        Container(
      decoration: BoxDecoration(
          border: Border.all(color: Colors.grey, width: 2.0),
          borderRadius: const BorderRadius.all(Radius.circular(5.0))),
      height: MediaQuery.of(context).size.height,
      child: Column(children: <Widget>[
        Expanded(
          flex:4,
          child: Container(
            width: MediaQuery.of(context).size.width,
            child: Stack(
                children:<Widget>[
                  Positioned(
                    child:
                    Center(
                      child: Text(
                      cartProducts[selectedPOSProductIndex].productName,
                        maxLines: 2,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                            fontFamily: "Montserrat"),
                      ),
                    ),
                  ),
                  // Positioned(
                  //   right:0.0,
                  //   child:
                  //   Container(
                  //     child: IconButton(
                  //       icon:const Icon(Icons.check_circle,color:Colors.green, size: 40.0,),
                  //       onPressed: (){
                  //         Navigator.of(context).pop();
                  //       //   Navigator.of(context).push<dynamic>(
                  //       //       MaterialPageRoute<dynamic>(
                  //       //           builder: (BuildContext context) {
                  //       //             return POSProductLookUp();
                  //       //           }));
                  //       },
                  //     ),
                  //   ),
                  // )

                ]
            ),
          ),
        ),
        Expanded(
          flex:2,
          child: Row(
            children: <Widget>[
              Expanded(
                flex:2,
                child: Row(
                  children: <Widget>[
                          Expanded(
                          flex:2,
                          child:
                            Text(
                              '\u20B9' + cartProducts[selectedPOSProductIndex].productPrice.toStringAsFixed(2),
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold,
                                  fontFamily: "Montserrat"),
                            ),
                          ),

                    // const Expanded(flex:1,
                    //     child:Icon(Icons.shopping_cart, color:Colors.black38)
                    // ),
                    Expanded(
                      flex:2,
                      child:

                      // TextField(
                      //     controller:productPriceTextController,
                      //     keyboardType: TextInputType.number,
                      //     style: const TextStyle(
                      //       fontFamily: 'Montserrat',
                      //       fontWeight: FontWeight.bold,
                      //       fontSize: 24.0,
                      //       color: Colors.black,
                      //     ),
                      //     autofocus: true,
                      //     textAlign: TextAlign.center,
                      //     cursorColor: Colors.black,
                      //     cursorWidth: 8.0,
                      //     decoration: const InputDecoration(
                      //         hintStyle: TextStyle(
                      //             fontFamily: 'Montserrat',
                      //             fontSize: 24.0,
                      //             fontWeight: FontWeight.bold)),
                      //     onChanged: (value) {
                      //       cartProducts[selectedPOSProductIndex].productPrice  = num.parse(value.toString());
                      //     },

                      ElevatedButton(
                        onPressed:() {
                          Navigator.of(context).push<dynamic>(
                              MaterialPageRoute<dynamic>(
                                  builder: (BuildContext context) {
                                    return const POSRequestQty();
                                  })).then((dynamic requestedQty) {
                            if (kDebugMode) {
                              print(requestedQty);
                            }
                            if (requestedQty != null) {
                              double updatedQty =
                                  double.parse(requestedQty.toString());
                              cartItemCount = cartItemCount - cartProducts[selectedPOSProductIndex].qtyInCart + updatedQty;
                              cartTotal = cartTotal - (cartProducts[selectedPOSProductIndex].productPrice * cartProducts[selectedPOSProductIndex].qtyInCart)
                                                    + (cartProducts[selectedPOSProductIndex].productPrice * updatedQty);
                              cartProducts[selectedPOSProductIndex].qtyInCart = updatedQty;
                              setState(() {

                              });
                            }
                          });
                        },
                        child:Text(
                            cartProducts[selectedPOSProductIndex].qtyInCart.toStringAsFixed(2),
                            maxLines: 2,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontFamily: "Montserrat"),
                          ),
                      )
                    ),
                    Expanded(flex:2,
                      child: Text(
                        "\u20B9" + (cartProducts[selectedPOSProductIndex].productPrice * cartProducts[selectedPOSProductIndex].qtyInCart).toStringAsFixed(2),
                        maxLines: 2,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                            fontFamily: "Montserrat"),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        Expanded(
            flex:10,
            child:Center(
              child: Image.network(cartProducts[selectedPOSProductIndex].productImageURL,
              )
            )
        ),
        Expanded(
          flex:2,
          child:Row(
            children: <Widget>[
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: ElevatedButton(
                    // color: Colors.white,
                    child: const Icon(Icons.exposure_neg_1, color: Colors.white,),
                    onPressed: () {
                      cartProducts[selectedPOSProductIndex].qtyInCart = cartProducts[selectedPOSProductIndex].qtyInCart - 1;
                      cartItemCount = cartItemCount - 1;
                      cartTotal = cartTotal - cartProducts[selectedPOSProductIndex].productPrice;
                      if (cartProducts[selectedPOSProductIndex].qtyInCart == 0) {
                        cartProductCount = cartProductCount - 1;
                        cartProductMap.remove(cartProducts[selectedPOSProductIndex].productID.toString());
                        if(cartProductCount > 0)
                        {
                          cartProducts = [];
                          for (int i = 0; i < cartProductMap.length; i++) {
                            cartProducts.add(cartProductMap.values.elementAt(i));
                          }
                        }
                        else
                        {
                          cartProducts = [];
                          cartProductMap = {};
                        }
                        // setState(() {
                        //
                        // });
                        Navigator.of(context).pop();
                        Navigator.of(context).push<dynamic>(MaterialPageRoute<dynamic>(builder: (BuildContext context){
                          return const POSHomePage();
                        }));
                      }
                      else {
                        cartProductMap[cartProducts[selectedPOSProductIndex].productID.toString()] = cartProducts[selectedPOSProductIndex];
                        cartProducts = [];
                        for (int i = 0; i < cartProductMap.length; i++) {
                          cartProducts.add(cartProductMap.values.elementAt(i));
                        }
                        setState(() {
                        });
                      }
                    },
                  ),
                ),
              ),
              Expanded(
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: ElevatedButton(
                            // color: Colors.white,
                            child: const Icon(Icons.delete, color: Colors.white,),
                            onPressed: (){
                                cartItemCount = cartItemCount - cartProducts[selectedPOSProductIndex].qtyInCart;
                                cartTotal = cartTotal - cartProducts[selectedPOSProductIndex].productPrice * cartProducts[selectedPOSProductIndex].qtyInCart;
                                cartProductCount = cartProductCount - 1;
                                cartProductMap.remove(
                                    cartProducts[selectedPOSProductIndex].productID.toString());

                              cartProducts.clear();
                              for (int i = 0; i < cartProductMap.length; i++) {
                                cartProducts.add(cartProductMap.values.elementAt(i));
                              }
                                Navigator.of(context).pop();
                                Navigator.of(context).push<dynamic>(MaterialPageRoute<dynamic>(builder: (BuildContext context){
                                  return const POSHomePage();
                                }));
                            },
                          ),
                        )
                    ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: ElevatedButton(
                    // color: Colors.white,
                    child: const Icon(Icons.exposure_plus_1, color: Colors.white),
                    onPressed: () {
                      cartProducts[selectedPOSProductIndex].qtyInCart = cartProducts[selectedPOSProductIndex].qtyInCart + 1;
                      cartItemCount = cartItemCount + 1;
                      cartTotal = cartTotal + cartProducts[selectedPOSProductIndex].productPrice;
                      setState(() {
                        // qtyInCart = cartProduct.qtyInCart;
                      });
                    },
                  ),
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: ElevatedButton(
                    // color: Colors.white,
                    child: const Icon(Icons.arrow_back, color: Colors.white),
                    onPressed: () {
                      Navigator.of(context).push<dynamic>(
                      MaterialPageRoute<dynamic>(
                      builder: (BuildContext context) {
                      return const POSHomePage();
                      }));
                      },
                  ),
                ),
              ),
                ]
              ),
        ),
      ]),
        )
      ),
    );
  }
}