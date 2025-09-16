import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_datetime_picker_plus/flutter_datetime_picker_plus.dart';
import 'package:intl/intl.dart';
import 'package:store_admin/modules/point-of-sale/pos-home-page.dart';
import 'package:store_admin/modules/point-of-sale/show-billed-products.dart';

import '../../main.dart';

class POSShowCartsOnHold extends StatefulWidget {
  const POSShowCartsOnHold({super.key});

  @override
  _POSShowCartsOnHoldState createState() => _POSShowCartsOnHoldState();
}

List<String> orderIds =  [];
List<dynamic> billList = <dynamic>[];
List<Widget> billWidgetList = [];
bool refreshingData = false;
late String lastUpdateTimeStampAsString;

class _POSShowCartsOnHoldState extends State<POSShowCartsOnHold> {

  List invoicesForDate = [];

  @override
  void initState() {
    super.initState();

    cartsOnHoldList.clear();
    if(kDebugMode) {
      print('Carts on Hold:${cartsOnHoldMap.length}');
    }
    if (kDebugMode) {
      print(cartsOnHoldMap);
    }
    cartsOnHoldMap.forEach((key, value) {
      cartsOnHoldList.add(value);
    });

    if(kDebugMode) {
      print(cartsOnHoldList);
      cartsOnHoldMap.forEach((key, value) {
        print(value);
        print(value.cartProducts);
      });
    }

  }


  @override
  Widget build(BuildContext context) {

      return
        WillPopScope(
            onWillPop:() async => false,
            child:Scaffold(
              resizeToAvoidBottomInset: true,
              appBar: AppBar(
                automaticallyImplyLeading: false,
                centerTitle: true,
                leading: IconButton(
                    icon: const Icon(
                      Icons.keyboard_backspace,
                    ),
                    onPressed: () {
                      Navigator.of(context).pop();
                        Navigator.of(context).push<dynamic>(
                            MaterialPageRoute<dynamic>(builder: (BuildContext context) {
                              return const POSHomePage();
                            }));
                    }
                ),
                title: const Text(
//            storeName,
                  'JUSTGROCERY',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 14.0,
                    fontFamily: "Montserrat",
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              body:

              SizedBox(
                height:MediaQuery.of(context).size.height,
                child:
                  ListView.builder(
                    itemCount: cartsOnHoldList.length,
                    itemBuilder: (context, cartsOnHoldListIndex) {
                      return
                        Container(
                          padding: const EdgeInsets.fromLTRB(8.0, 2.0, 8.0, 2.0),
                            decoration: BoxDecoration(
                                shape: BoxShape.rectangle,
                                borderRadius:
                                BorderRadius.circular(8.0),
                                border: Border.all(color:Colors.grey)
                            ),
                          height: 100,
                          child:
                            ListView.builder(
                              itemCount:cartsOnHoldList[cartsOnHoldListIndex].cartProducts.length,
                              scrollDirection: Axis.horizontal,
                            itemBuilder:(context, cartProductsIndex)
                              {
                                return
                                  Container(
                                    height:120,
                                    //margin: new EdgeInsets.only(left: 46.0),
                                    decoration: BoxDecoration(
                                        shape: BoxShape.rectangle,
                                        borderRadius:
                                        BorderRadius.circular(8.0),
                                        border: Border.all(color:Colors.grey)

                                    ),
                                    child:Padding(
                                      padding: const EdgeInsets.all(2.0),
                                      child:Image.network(cartsOnHoldList[cartsOnHoldListIndex].cartProducts[cartProductsIndex].productImageURL),
                                      // child: Image.network('https://firebasestorage.googleapis.com/v0/b/oshop-21421.appspot.com/o/organization%2Fkiranawala.jpg?alt=media&token=07614d66-6dbc-4e09-a2c5-7db7bf4efdad'),
                                    ),
                                  );
                              }
                            )
                        );
                      }
                      )
                      ),
                    )
              );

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
            }
}