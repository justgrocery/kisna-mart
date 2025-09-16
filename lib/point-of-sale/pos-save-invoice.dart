import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:store_admin/modules/point-of-sale/pos-home-page.dart';
import '../../main.dart';


bool savingInvoice = false;
String productLookupStore = '';
double salePositionForRequestedProduct = 0.0;
double stockInwardForRequestedProduct = 0.0;
double stockPositionForRequestedProduct = 0.0;

class POSSaveInvoice extends StatefulWidget {
  const POSSaveInvoice({super.key});

  @override
  _POSSaveInvoiceState createState() => _POSSaveInvoiceState();
}

class _POSSaveInvoiceState extends State<POSSaveInvoice> {

  late String invoiceId;

  late num totalWalkinsAfter;
  late num totalSaleAfter;
  late num cashSaleAfter;
  late num bankCardSaleAfter;
  late num eWalletSaleAfter;
  late num foodCardSaleAfter;
  late num upiSaleAfter;

  saveToFirebase(String firebaseNode, double value)
  {
    double valueAfter = value;
    FirebaseDatabase.instance.ref()
        .child(firebaseNode)
        .once()
        .then((databaseEvent){
        if(databaseEvent.snapshot.value != null)
        {
          valueAfter = valueAfter + double.parse(databaseEvent.snapshot.value.toString());
        }

        FirebaseDatabase.instance.ref()
            .child(firebaseNode)
            .set(valueAfter);
    });
  }

  @override
  void initState() {
    // TODO: implement initState
    POSMessageBody = '';
    super.initState();

    setState(() {
      savingInvoice = true;
    });
    // String startDate = DateFormat('dd-MM-yyyy').format(DateTime.now().add(Duration(days:-1)));
    // String endDate = DateFormat('dd-MM-yyyy').format(DateTime.now().add(Duration(days:-1)));
    // DateTime startDateAsDateTime = DateTime.now().add(Duration(days:-1));
    // DateTime endDateAsDateTime = DateTime.now().add(Duration(days:-1));


    DateTime dateToday = DateTime.now();
    String dateStampDD = DateFormat('dd').format(dateToday);
    String dateStampMM = DateFormat('MM').format(dateToday);
    String dateStampYYYY = DateFormat('yyyy').format(dateToday);

    String dateStamp = DateFormat('ddMMyyyy').format(dateToday);
    String timeStamp = DateFormat('HHmmss').format(dateToday);
    invoiceId = 'POS_2_${dateStamp}_$timeStamp';


    if(kDebugMode) {
      print(dateStamp);
      print(timeStamp);
    }

    billedProducts = [];

    for (var element in cartProducts) {
      billedProducts.add(
          {
            'productBarCode':element.productBarCode,
            'productCode':element.productID,
            'productName':element.productName,
            'productPrice':element.productPrice,
            'productImageURL':element.productImageURL,
            'productBilledQty':element.qtyInCart,
            'productBillAmount':element.productPrice * element.qtyInCart
          });
      if(kDebugMode)
        {
          print(element.productBarCode);
          print(element.productID);
          print(element.productImageURL);
          print(element.productPrice);
          print(element.productName);
          print(element.qtyInCart);
        }
    }
    if(kDebugMode) {
      print(billedProducts);
    }

    String firestoreCollection = 'storeTerminals/POS_2/sales/$dateStampYYYY/$dateStampMM/$dateStampDD/bills';
    String firebaseCollection = 'storeTerminals/POS_2/sales/$dateStampYYYY/$dateStampMM/$dateStampDD/bills';
    // FirebaseDatabase.instance.ref()
    //     .child('storeTerminals/POS_2/sales/' + dateStampYYYY + '/' + dateStampMM + '/' + dateStampDD)
    //     .child('totalSale')
    //     .once()
    //     .then((totalSaleDatabaseEvent){
    //       num totalSaleBefore = 0;
    //       if(totalSaleDatabaseEvent.snapshot.value != null)
    //         {
    //           totalSaleBefore = num.parse(totalSaleDatabaseEvent.snapshot.value.toString());
    //         }
    //         totalSaleAfter = totalSaleBefore + cartTotal;
    //       FirebaseDatabase.instance.ref()
    //           .child('storeTerminals/POS_2/sales/' + dateStampYYYY + '/' + dateStampMM + '/' + dateStampDD)
    //           .update({
    //         'totalSale':totalSaleAfter
    //       });
    //     });

    saveToFirebase('storeTerminals/POS_2/sales/$dateStampYYYY/$dateStampMM/$dateStampDD/totalSale', double.parse(cartTotal.toString()));
    saveToFirebase('storeTerminals/POS_2/sales/$dateStampYYYY/$dateStampMM/$dateStampDD/totalWalkins', 1);
    if(posPaymentMode == 'CASH') {
      saveToFirebase(
          'storeTerminals/POS_2/sales/$dateStampYYYY/$dateStampMM/$dateStampDD/cashSale',
          double.parse(cartTotal.toString()));
    }
    if(posPaymentMode == 'BANKCARD') {
      saveToFirebase(
          'storeTerminals/POS_2/sales/$dateStampYYYY/$dateStampMM/$dateStampDD/bankCardSale',
          double.parse(cartTotal.toString()));
    }
    if(posPaymentMode == 'FOODCARD') {
      saveToFirebase(
          'storeTerminals/POS_2/sales/$dateStampYYYY/$dateStampMM/$dateStampDD/foodCardSale',
          double.parse(cartTotal.toString()));
    }
    if(posPaymentMode == 'UPI') {
      saveToFirebase(
          'storeTerminals/POS_2/sales/$dateStampYYYY/$dateStampMM/$dateStampDD/upiSale',
          double.parse(cartTotal.toString()));
    }



    // FirebaseDatabase.instance.ref()
    //     .child('storeTerminals/POS_2/sales/' + dateStampYYYY + '/' + dateStampMM + '/' + dateStampDD)
    //     .child('totalWalkins')
    //     .once()
    //     .then((totalWalkinsDatabaseEvent){
    //   num totalWalkinsBefore = 0;
    //   if(totalWalkinsDatabaseEvent.snapshot.value != null)
    //   {
    //     totalWalkinsBefore = num.parse(totalWalkinsDatabaseEvent.snapshot.value.toString());
    //   }
    //   totalWalkinsAfter = totalWalkinsBefore + 1;
    //   FirebaseDatabase.instance.ref()
    //       .child('storeTerminals/POS_2/sales/' + dateStampYYYY + '/' + dateStampMM + '/' + dateStampDD)
    //       .update({
    //     'totalWalkins':totalWalkinsAfter
    //   });
    // });

    // if(posPaymentMode == 'CASH')
    //   {
    //     FirebaseDatabase.instance.ref()
    //         .child('storeTerminals/POS_2/sales/' + dateStampYYYY + '/' + dateStampMM + '/' + dateStampDD)
    //         .child('cashSale')
    //         .once()
    //         .then((cashSaleDatabaseEvent){
    //       num cashSaleBefore = 0;
    //       if(cashSaleDatabaseEvent.snapshot.value != null)
    //       {
    //         cashSaleBefore = num.parse(cashSaleDatabaseEvent.snapshot.value.toString());
    //       }
    //
    //       cashSaleAfter = cashSaleBefore + cartTotal;
    //
    //       if(kDebugMode) {
    //         print('cashSaleBefore:$cashSaleBefore');
    //         print('cashSaleAfter:$cashSaleAfter');
    //       }
    //
    //       FirebaseDatabase.instance.ref()
    //           .child('storeTerminals/POS_2/sales/' + dateStampYYYY + '/' + dateStampMM + '/' + dateStampDD)
    //           .update({
    //         'cashSale':cashSaleAfter
    //       });
    //     });
    //   }

    // if(posPaymentMode == 'BANKCARD')
    // {
    //   FirebaseDatabase.instance.ref()
    //       .child('storeTerminals/POS_2/sales/' + dateStampYYYY + '/' + dateStampMM + '/' + dateStampDD)
    //       .child('bankCardSale')
    //       .once()
    //       .then((bankCardSaleDatabaseEvent){
    //     num bankCardSaleBefore = 0;
    //     if(bankCardSaleDatabaseEvent.snapshot.value != null)
    //     {
    //       bankCardSaleBefore = num.parse(bankCardSaleDatabaseEvent.snapshot.value.toString());
    //     }
    //
    //     bankCardSaleAfter = bankCardSaleBefore + cartTotal;
    //
    //     if(kDebugMode) {
    //       print('bankCardSaleBefore:$bankCardSaleBefore');
    //       print('bankCardSaleAfter:$bankCardSaleAfter');
    //     }
    //
    //     FirebaseDatabase.instance.ref()
    //         .child('storeTerminals/POS_2/sales/' + dateStampYYYY + '/' + dateStampMM + '/' + dateStampDD)
    //         .update({
    //       'bankCardSale':bankCardSaleAfter
    //     });
    //   });
    // }

    // if(posPaymentMode == 'FOODCARD')
    // {
    //   FirebaseDatabase.instance.ref()
    //       .child('storeTerminals/POS_2/sales/' + dateStampYYYY + '/' + dateStampMM + '/' + dateStampDD)
    //       .child('foodCardSale')
    //       .once()
    //       .then((foodCardSaleDatabaseEvent){
    //     num foodCardSaleBefore = 0;
    //     if(foodCardSaleDatabaseEvent.snapshot.value != null)
    //     {
    //       foodCardSaleBefore = num.parse(foodCardSaleDatabaseEvent.snapshot.value.toString());
    //     }
    //
    //     foodCardSaleAfter = foodCardSaleBefore + cartTotal;
    //
    //     if(kDebugMode) {
    //       print('foodCardSaleBefore:$foodCardSaleBefore');
    //       print('foodCardSaleAfter:$foodCardSaleAfter');
    //     }
    //
    //     FirebaseDatabase.instance.ref()
    //         .child('storeTerminals/POS_2/sales/' + dateStampYYYY + '/' + dateStampMM + '/' + dateStampDD)
    //         .update({
    //       'foodCardSale':foodCardSaleAfter
    //     });
    //   });
    // }

    // if(posPaymentMode == 'UPI')
    // {
    //   FirebaseDatabase.instance.ref()
    //       .child('storeTerminals/POS_2/sales/' + dateStampYYYY + '/' + dateStampMM + '/' + dateStampDD)
    //       .child('upiSale')
    //       .once()
    //       .then((upiSaleDatabaseEvent){
    //     print(upiSaleDatabaseEvent);
    //
    //     num upiSaleBefore = 0;
    //     if(upiSaleDatabaseEvent.snapshot.value != null)
    //     {
    //       upiSaleBefore = num.parse(upiSaleDatabaseEvent.snapshot.value.toString());
    //     }
    //
    //     upiSaleAfter = upiSaleBefore + cartTotal;
    //
    //     if(kDebugMode)
    //       {
    //         print('upiSaleBefore:$upiSaleBefore');
    //         print('upiSaleAfter:$upiSaleAfter');
    //       }
    //
    //     FirebaseDatabase.instance.ref()
    //         .child('storeTerminals/POS_2/sales/' + dateStampYYYY + '/' + dateStampMM + '/' + dateStampDD)
    //         .update({
    //       'upiSale':upiSaleAfter
    //     });
    //   });
    // }

    // FirebaseDatabase.instance.reference()
    //     .child('storeTerminals/POS_2/sales/' + dateStampYYYY + '/' + dateStampMM + '/' + dateStampDD)
    //     .child('foodCardSale')
    //     .once()
    //     .then((foodCardSaleSnapshot){
    //   print(foodCardSaleSnapshot);
    //   if(foodCardSaleSnapshot != null)
    //   {
    //     num foodCardSaleBefore;
    //     foodCardSaleBefore = num.parse(foodCardSaleSnapshot.toString());
    //     foodCardSaleAfter = foodCardSaleBefore + cartTotal;
    //   }
    // });

    // FirebaseDatabase.instance.reference()
    //     .child('storeTerminals/POS_2/sales/' + dateStampYYYY + '/' + dateStampMM + '/' + dateStampDD)
    //     .child('eWalletSale')
    //     .once()
    //     .then((eWalletSaleSnapshot){
    //   print(eWalletSaleSnapshot);
    //   if(eWalletSaleSnapshot != null)
    //   {
    //     num eWalletSaleBefore;
    //     eWalletSaleBefore = num.parse(eWalletSaleSnapshot.toString());
    //     eWalletSaleAfter = eWalletSaleBefore + cartTotal;
    //   }
    // });


    // FirebaseDatabase.instance.reference()
    //     .child('storeTerminals/POS_2/sales/' + dateStampYYYY + '/' + dateStampMM + '/' + dateStampDD)
    //     .child('upiSale')
    //     .once()
    //     .then((upiSaleSnapshot){
    //   print(upiSaleSnapshot);
    //   if(upiSaleSnapshot != null)
    //   {
    //     num upiSaleBefore;
    //     upiSaleBefore = num.parse(upiSaleSnapshot.toString());
    //     upiSaleAfter = upiSaleBefore + cartTotal;
    //   }
    // });
        // .child(DateFormat('ddMMyyyy').format(DateTime.now()).toString())



    FirebaseDatabase.instance.ref()
        .child(firebaseCollection)
        .child(invoiceId)
    // .child(DateFormat('ddMMyyyy').format(DateTime.now()).toString())
        .set(<String,dynamic>   {
      'billAmount': cartTotal,
      'billDate': dateStamp,
      'billID': invoiceId,
      'billTime': timeStamp,
      'productCount': cartProductCount,
      'itemCount': cartItemCount,
      'billedProducts': billedProducts,
      'paymentMode': posPaymentMode
    }
    ).then((value) {
      if (kDebugMode) {
        print('Invoice Saved successfully');
      }
      for (var billedProduct in billedProducts) {
        if (kDebugMode) {
          print(billedProduct);
        }
        FirebaseDatabase
            .instance
            .ref()
            .child('storeTerminals')
            .child('POS_2')
            .child('sales')
            .child(dateStampYYYY)
            .child(dateStampMM)
            .child(dateStampDD)
            .child('productSalePosition')
            .child(billedProduct['productCode'])
            .child('salePosition')
            .once()
            .then((productSalePositionDatabaseEvent) {
          double currentSalePosition = 0.0;
          if (productSalePositionDatabaseEvent.snapshot.value != null) {
            currentSalePosition = double.parse(
                productSalePositionDatabaseEvent.snapshot.value.toString());
            if (kDebugMode) {
              print('Current Sale Position for SKU:' +
                  billedProduct['productCode'] + ' is ' +
                  currentSalePosition.toString());
            }
          }

          double updatedSalePosition = currentSalePosition +
              double.parse(billedProduct['productBilledQty'].toString());

          if (kDebugMode) {
            print('Updated Sale Position for SKU:' +
                billedProduct['productCode'] + ' is ' +
                updatedSalePosition.toString());
          }

          FirebaseDatabase
              .instance
              .ref()
              .child('storeTerminals')
              .child('POS_2')
              .child('sales')
              .child(dateStampYYYY)
              .child(dateStampMM)
              .child(dateStampDD)
              .child('productSalePosition')
              .child(billedProduct['productCode'])
              .child('salePosition')
              .set(updatedSalePosition).then((value) {
            if (kDebugMode) {
              print('Product sale Position updated successfully.');
            }
          }).catchError((onError) {
            if (kDebugMode) {
              print('Product Sale Position update Failed.');
            }
          });
        });
      }
      POSMessageBody = '${POSMessageBody}Amount:$cartTotal\n';
      POSMessageBody = '${POSMessageBody}Products:$cartProductCount\n';
      POSMessageBody = '${POSMessageBody}Items:$cartItemCount\n';
      POSMessageBody = '${POSMessageBody}Invoice Id:$invoiceId\n';

      cartProducts.clear();
      cartProductMap = {};
      cartTotal = 0.0;
      cartProductCount = 0;
      cartItemCount = 0.0;

      setState(() {
        savingInvoice = false;
      });
    });


    // Firestore.instance.collection(firestoreCollection).document(invoiceId).setData(
    //     {
    //       'billAmount': cartTotal,
    //       'billDate': dateStamp,
    //       'billID': invoiceId,
    //       'billTime': timeStamp,
    //       'productCount': cartProductCount,
    //       'itemCount': cartItemCount,
    //       'billedProducts': billedProducts,
    //       'paymentMode': posPaymentMode
    //     }
    // ).then((value){
    //   print('Invoice Saved Successfully!!');
    //
    //   setState(() {
    //     savingInvoice = false;
    //   });
    // }).catchError((error)
    // {
    //   print('Invoice could not be saved. Please try again!!');
    // });
  }


 @override
  Widget build(BuildContext context) {
    {

      if(savingInvoice) {
        return
          WillPopScope(
            onWillPop: () async => false,
            child: Scaffold(
                appBar: AppBar(
                  centerTitle: true,
                  automaticallyImplyLeading: false,
                  title: const Text(
                    'SAVE INVOICE',
                    style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 24.0,
                        fontFamily: 'Montserrat'),
                  ),
                  // leading: IconButton(icon: Icon(Icons.keyboard_backspace),
                  //     onPressed: () {
                  //       Navigator.of(context).pop();
                  //       Navigator.of(context).push<dynamic>(
                  //           MaterialPageRoute<dynamic>(
                  //               builder: (BuildContext context) {
                  //                 return POSShowCartProducts();
                  //               }
                  //           )
                  //       );
                  //     }),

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
                          child: const Text('SAVING INVOICE....',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Colors.red,
                              fontWeight: FontWeight.bold,
                              fontSize: 18.0,
                              fontFamily: 'Montserrat',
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
                            child: LinearProgressIndicator()
                        ),
                      ),
                    ])
            ),
          );
      }
      else {
        return
          WillPopScope(
            onWillPop: () async => false,
          child:
          Scaffold(
              appBar: AppBar(
                centerTitle: true,
                automaticallyImplyLeading: false,
                title: const Text(
                  'SAVE INVOICE',
                  style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 24.0,
                      fontFamily: 'Montserrat'),
                ),
                leading: IconButton(icon: Icon(Icons.home),
                    onPressed: () {
                      Navigator.of(context).pop();
                      Navigator.of(context).push<dynamic>(
                          MaterialPageRoute<dynamic>(
                              builder: (BuildContext context) {
                                return const POSHomePage();
                              }
                          )
                      );
                    }),

              ),
              body: Container(
                child: Column(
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
                          child: const Text('INVOICE SAVED.',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Colors.green,
                              fontWeight: FontWeight.bold,
                              fontSize: 18.0,
                              fontFamily: 'Montserrat',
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
                          child: Text(invoiceId,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              color: Colors.green,
                              fontWeight: FontWeight.bold,
                              fontSize: 18.0,
                              fontFamily: 'Montserrat',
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
                            // color: Colors.blue,
                            // elevation: 4.0,
                            onPressed: () {
                              Navigator.of(context).pop();
                              Navigator.push<dynamic>(context,
                                  MaterialPageRoute<dynamic>(builder: (
                                      BuildContext context) {
                                    return const POSHomePage();
                                  }));
                            },
                            child: const Text('NEXT INVOICE',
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
                      // Padding(
                      //   padding: const EdgeInsets.all(8.0),
                      //   child: Container(
                      //     width: MediaQuery
                      //         .of(context)
                      //         .size
                      //         .width,
                      //     child:
                      //     // ElevatedButton(
                      //     //   // color: Colors.blue,
                      //     //   // elevation: 4.0,
                      //     //   onPressed: () {
                      //     //     Navigator.of(context).pop();
                      //     //     Navigator.push<dynamic>(context,
                      //     //         MaterialPageRoute<dynamic>(builder: (
                      //     //             BuildContext context) {
                      //     //           return POSRequestMobileNumber();
                      //     //         }));
                      //     //   },
                      //     //   child: const Text('SMS INVOICE',
                      //     //     style: TextStyle(
                      //     //         color: Colors.white,
                      //     //         fontWeight: FontWeight.bold,
                      //     //         fontSize: 18.0,
                      //     //         fontFamily: 'Montserrat'
                      //     //     ),
                      //     //   ),
                      //     // ),
                      //   ),
                      // ),
                    ]),
              )
          ));
      }
    }
  }
}
