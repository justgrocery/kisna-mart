import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:ansimart/point-of-sale.dart';
// import 'package:store_admin/modules/point-of-sale/pos-home-page.dart';
// import 'package:store_admin/modules/point-of-sale/pos-save-invoice.dart';
import '../../main.dart';

class POSPaymentModes extends StatefulWidget {
  const POSPaymentModes({super.key});

  @override
  _POSPaymentModesState createState() => _POSPaymentModesState();
}

class _POSPaymentModesState extends State<POSPaymentModes> {

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }


 @override
  Widget build(BuildContext context) {
    {
          return
            WillPopScope(
              onWillPop: () async => false,
              // {
              //   final shouldPop = await showDialog<bool>(
              //     context: context,
              //     builder: (context) {
              //       return AlertDialog(
              //         title: const Text('Do you want to go back?'),
              //         actionsAlignment: MainAxisAlignment.spaceBetween,
              //         actions: [
              //           TextButton(
              //             onPressed: () {
              //               Navigator.pop(context, true);
              //               Navigator.of(context).pushReplacement(MaterialPageRoute<dynamic>(
              //                 builder:(BuildContext context){
              //                   return const POSHomePage();
              //                 }
              //               ));
              //             },
              //             child: const Text('Yes'),
              //           ),
              //           TextButton(
              //             onPressed: () {
              //               Navigator.pop(context, false);
              //             },
              //             child: const Text('No'),
              //           ),
              //         ],
              //       );
              //     },
              //   );
              //   return shouldPop!;
              // },
              child: Scaffold(
                  appBar: AppBar(
                    centerTitle: true,
                    actions: <Widget>[
                      IconButton(
                          onPressed:(){
                            Navigator.of(context).pop();
                            Navigator.of(context).push<dynamic>(
                                MaterialPageRoute<dynamic>(
                                    builder: (BuildContext context){
                                      return const PointOfSale3();
                                    }
                                )
                            );
                          },
                          icon:const Icon(Icons.shopping_cart_rounded)
                      ),
                    ],
                    automaticallyImplyLeading: false,
                    title: const Text(
                      'PAYMENT MODES',
                      style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 24.0,
                          fontFamily: 'Montserrat'),
                    ),
                    leading: IconButton(icon:const Icon(Icons.keyboard_backspace),
                        onPressed: (){
                          Navigator.of(context).pop();
                          Navigator.of(context).push<dynamic>(
                              MaterialPageRoute<dynamic>(
                                  builder:(BuildContext context){
                                    return const PointOfSale3();
                                  }
                              )
                          );
                        }),
                  ),
                  body: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: <Widget>[
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Container(
                            width: MediaQuery
                                .of(context)
                                .size
                                .width,
                            child: ElevatedButton(
                                style: ButtonStyle(
                                  backgroundColor: MaterialStatePropertyAll(Colors.blue),
                                  elevation: MaterialStateProperty.all(5),
                                ),
                              onPressed: (){
                                posPaymentMode = 'CASH';
                                // Navigator.of(context).pushReplacement(
                                //     MaterialPageRoute<dynamic>(
                                //       builder:(BuildContext context){
                                //         return const POSSaveInvoice();
                                //       }
                                // )
                                // );
                              },
                              child: const Text('CASH',
                                style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 18.0,
                                    fontFamily: 'Montserrat'
                                ),
                              ),
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: SizedBox(
                            width: MediaQuery
                                .of(context)
                                .size
                                .width,
                            child: ElevatedButton(
                              style: ButtonStyle(
                                backgroundColor: MaterialStatePropertyAll(Colors.blue),
                              ),
                              onPressed: () {
                                posPaymentMode = 'BANKCARD';
                                // Navigator.of(context).pushReplacement(
                                //     MaterialPageRoute<dynamic>(
                                //         builder:(BuildContext context){
                                //           return const POSSaveInvoice();
                                //         }
                                //     )
                                // );
                              },
                              child: const Text('CARD',
                                style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 18.0,
                                    fontFamily: 'Montserrat'
                                ),
                              ),
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Container(
                            width: MediaQuery
                                .of(context)
                                .size
                                .width,
                            child:
                            ElevatedButton(
                                style: ButtonStyle(
                                  backgroundColor: MaterialStatePropertyAll(Colors.blue),
                                ),
                              onPressed: () {
                                posPaymentMode = 'UPI';
                                // Navigator.of(context).pushReplacement(
                                //     MaterialPageRoute<dynamic>(
                                //         builder:(BuildContext context){
                                //           return const POSSaveInvoice();
                                //         }
                                //     )
                                // );
                              },
                              child: const Text('UPI',
                                style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 18.0,
                                    fontFamily: 'Montserrat'
                                ),
                              ),
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Container(
                            width: MediaQuery
                                .of(context)
                                .size
                                .width,
                            child:
                            ElevatedButton(
                              style: ButtonStyle(
                                backgroundColor: MaterialStatePropertyAll(Colors.blue),
                              ),
                              onPressed: () {
                                // posPaymentMode = 'FOODCARD';
                                // Navigator.of(context).pushReplacement(
                                //     MaterialPageRoute<dynamic>(
                                //         builder:(BuildContext context){
                                //           return const POSSaveInvoice();
                                //         }
                                //     )
                                // );
                              },
                              child: const Text('FOOD CARD',
                                style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 18.0,
                                    fontFamily: 'Montserrat'
                                ),
                              ),
                            ),
                          ),
                        ),
                      ])
              ),
            );
    }
  }
}
