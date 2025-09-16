import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';


import 'package:store_admin/main.dart';
import 'package:store_admin/modules/point-of-sale/show-bills.dart';
class POSShowBilledProducts extends StatefulWidget {
  @override
  _POSShowBilledProductsState createState() => _POSShowBilledProductsState();
}

List<String> orderIds = [];
List<dynamic> billedProductList = [];
List<Widget> billedProductWidgetList = [];

class _POSShowBilledProductsState extends State<POSShowBilledProducts> {

  @override
  void initState() {
    super.initState();
    orderIds = [];
    if (kDebugMode) {
      print('ShowBilledProducts:initState()');
    }
    POSShowBillsSelectedInvoiceId = 'POS_2' + '_' + POSShowBillsSelectedDateDD + POSShowBillsSelectedDateMM + POSShowBillsSelectedDateYYYY +'_' + selectedBillTime;
    print(POSShowBillsSelectedInvoiceId);
    getBilledProducts();    
  }

  void getBilledProducts()
  {
    billedProductWidgetList = [];
    billedProductList = [];
    billAsString = '';
    billAsString = billAsString + 'Final Bill:' + '\t' + selectedBillAmount.toString() + '\n';
    billAsString = billAsString + 'No. Of Products:' + '\t' + selectedBillProductCount.toString() + '\n';
    billAsString = billAsString + 'No. Of Items:' + '\t' + selectedBillItemCount.toString() + '\n';
    FirebaseDatabase
      .instance
      .ref()
      .child('storeTerminals')
      .child('POS_2')
      .child('sales')
      .child(POSShowBillsSelectedDateYYYY)
      .child(POSShowBillsSelectedDateMM)
      .child(POSShowBillsSelectedDateDD)
      .child('bills')
      .child(POSShowBillsSelectedInvoiceId)
      .child('billedProducts')
      .once()
      .then((databaseEvent){
        if(databaseEvent.snapshot.value != null)
        {
          print(databaseEvent.snapshot.value);
          print(databaseEvent.snapshot.value);
          List<dynamic> billedProducts = databaseEvent.snapshot.value as List;
          // for (var billedProduct in billedProducts) {
          //
          //   billedProductList.add(<String, dynamic>{
          //     'name':billedProduct['name'],
          //     'price':billedProduct['price'],
          //     'qty':billedProduct['qty'],
          //   });
          //
          //   // if(billedProduct['productName'].toString().length > 16 )
          //   // {
          //   // billAsString = billAsString
          //   //                   + billedProduct['productName'].substring(0,16) + '\t'
          //   //                   + billedProduct['productPrice'].toString() + '\t'
          //   //                   + billedProduct['productBilledQty'].toString() + '\t'
          //   //                   + billedProduct['productBillAmount'] + '\n';
          //   // }
          //   // else
          //   // {
          //   //   billAsString = billAsString
          //   //                   + billedProduct['productName'] + '\t'
          //   //                   + billedProduct['productPrice'].toString() + '\t'
          //   //                   + billedProduct['productBilledQty'].toString() + '\t'
          //   //                   + billedProduct['productBillAmount'].toString() + '\n';
          //   // }
          // }

          if (kDebugMode) {
            print(billedProductList);
          }
        
          for (var billedProduct in billedProducts) {
            if (kDebugMode) {
              print(billedProduct);
            }
            billedProductWidgetList.add(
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
                                          billedProduct['productImageURL']),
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
                                      billedProduct['productName']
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
                                    height: 60,
                                    child: Row(
                                      children: [
                                        Expanded(
                                          flex: 2,
                                          child: Padding(
                                            padding: const EdgeInsets.all(2.0),
                                            child: Container(
                                              decoration: BoxDecoration(
                                                  shape: BoxShape.rectangle,
                                                  borderRadius:
                                                  BorderRadius.circular(4.0),
                                                  border: Border.all(
                                                      color: Colors.black),
                                                  color: Colors.grey
                                              ),
                                              child: Center(
                                                child:
                                                FittedBox(
                                                  fit: BoxFit.contain,
                                                  child: Text(
                                                    "\u20B9${billedProduct['productPrice']}/-",
                                                    style: const TextStyle(
                                                      fontFamily: 'Montserrat',
                                                      color: Colors.white,
                                                      fontWeight: FontWeight
                                                          .bold,
                                                      fontSize: 36.0,
                                                    ),
                                                  ),
                                                ),

                                              ),
                                            ),
                                          ),
                                        ),
                                        Expanded(
                                          flex: 4,
                                          child: Padding(
                                            padding: const EdgeInsets.all(2.0),
                                            child: Container(
                                              //margin: new EdgeInsets.only(left: 46.0),
                                              decoration: BoxDecoration(
                                                  shape: BoxShape.rectangle,
                                                  borderRadius:
                                                  BorderRadius.circular(4.0),
                                                  border: Border.all(
                                                      color: Colors.black),
                                                  color: Colors.grey
                                              ),
                                              child: Center(
                                                child:
                                                FittedBox(
                                                  fit: BoxFit.contain,
                                                  child: Text(
                                                    '${billedProduct['productBilledQty']}',
                                                    style: const TextStyle(
                                                      fontFamily: 'Montserrat',
                                                      color: Colors.white,
                                                      fontWeight: FontWeight
                                                          .bold,
                                                      fontSize: 36.0,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                        Expanded(
                                            flex: 6,
                                            child:
                                            Padding(
                                              padding: const EdgeInsets.all(
                                                  2.0),
                                              child: Container(
                                                //margin: new EdgeInsets.only(left: 46.0),
                                                decoration: BoxDecoration(
                                                    shape: BoxShape.rectangle,
                                                    borderRadius:
                                                    BorderRadius.circular(8.0),
                                                    border: Border.all(
                                                        color: Colors.black),
                                                    color: Colors.grey
                                                ),
                                                child: Center(
                                                  child:

                                                  FittedBox(
                                                    fit: BoxFit.contain,
                                                    child:
                                                    Text(
                                                      "\u20B9${billedProduct['productPrice'] *
                                                          billedProduct['productBilledQty']}/-",
                                                      style: const TextStyle(
                                                        fontFamily: 'Montserrat',
                                                        color: Colors.white,
                                                        fontWeight: FontWeight
                                                            .bold,
                                                        fontSize: 36.0,
                                                        // backgroundColor: Colors.white,
                                                      ),
                                                    ),
                                                  ),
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
                    ],
                  ),
                )
            );
          }
          setState(() {            
          });             
        }      
      });
  }
  @override
  Widget build(BuildContext context) {
    return
      Scaffold(
          resizeToAvoidBottomInset: true,
      appBar: AppBar(
        automaticallyImplyLeading: false,
            leading:IconButton(
              icon:const Icon(Icons.keyboard_backspace),
              onPressed: (){
                Navigator.of(context).pop();
                // Navigator.of(context).push<dynamic>(MaterialPageRoute<dynamic>(builder:(BuildContext context){
                //   return const POSShowBillsForDate();
                // }));
              },
            ),
            // actions: <Widget>[
            //   IconButton(
            //     icon: const Icon(Icons.share),
            //     onPressed: (){
            //       Navigator.of(context).push<dynamic>(
            //         MaterialPageRoute<dynamic>(
            //           builder: (BuildContext context){
            //            // return SendBillToWhatsapp();
            //            return null;
            //           }
            //         ));
            //       // FlutterOpenWhatsapp.sendSingleMessage("+919849494143", billAsString);
            //     },
            //   )
            // ],
            title: const Text(
              'Billed Products',
              style: TextStyle(
                color: Colors.white,
                fontSize: 14.0,
                fontFamily: "Montserrat",
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
//        drawer: new Drawer(
//        child: new ListView(children: <Widget>[
//          Divider(),
//          InkWell(
//            onTap: () {
//              Navigator.pop(context);
//              Navigator.push(
//                  context,
//                  MaterialPageRoute(
//                      builder: (context) =>
//                          ShowTerminalWiseSalePosition()));
//            },
//            child: ListTile(
//              title: Text('Terminal-Wise Sales'),
//              leading: Icon(Icons.person, color: Colors.green),
//            ),
//          ),
//          Divider(),
//            Divider(),
//          InkWell(
//            onTap: () {
//              Navigator.pop(context);
//              Navigator.push(
//                  context,
//                  MaterialPageRoute(
//                      builder: (context) =>
//                          ShowOrderCount()));
//            },
//            child: ListTile(
//              title: Text('Online Orders'),
//              leading: Icon(Icons.person, color: Colors.green),
//            ),
//          ),
//        ]),
//      ),
                body:Container(
            child: Align(
              alignment: Alignment.center,
              child:ListView(
                              children: <Widget>[
                                // Padding(
                                //   padding: const EdgeInsets.only(top: 8.0),
                                //   child: Center(
                                //         child:Row(children: <Widget>[
                                //   Expanded(
                                //     child:Padding(padding: const EdgeInsets.all(8.0),
                                //     child: Text(
                                //       'TIME',
                                //       textAlign: TextAlign.right,
                                //       )
                                //     ),  ),
                                //   Expanded(
                                //     child:Padding(padding: const EdgeInsets.all(8.0),
                                //     child: Text(
                                //       'AMOUNT',
                                //       textAlign: TextAlign.right,
                                //     ),
                                //     )

                                //   ),
                                //   Expanded(
                                //     child:Padding(padding: const EdgeInsets.all(8.0),
                                //     child: Text(
                                //       'PRODUCTS',
                                //       textAlign: TextAlign.right,
                                //       )
                                //     ),
                                //   ),
                                // ],)),
                                // ),
                                Divider(
                                  height: 5.0,
                                ),
                                Column(
                                  children: billedProductWidgetList,
                                ),
                                SizedBox(
                                  height: 5.0,
                                ),
                              ],
                            ),
            )
          ),
//      bottomNavigationBar: BottomNavigationBar(
//          items: [
//            BottomNavigationBarItem(
//                icon: Icon(Icons.arrow_back), title: Text('GO BACK')),
//            BottomNavigationBarItem(
//                icon: Icon(Icons.home), title: Text('SALE POSITION'))
//          ],
//          onTap: (index) {
//            switch (index) {
//              case 0:
//                Navigator.of(context).pop();
//                Navigator.of(context).push<dynamic>(MaterialPageRoute<dynamic>(builder:(BuildContext context){
//                  return ShowBillsForDate();
//                }));
//                break;
//              case 1:
//                Navigator.of(context).pop();
//                Navigator.of(context).push<dynamic>(MaterialPageRoute<dynamic>(builder:(BuildContext context){
//                  return ShowTerminalWiseSalePosition();
//                }));
//                break;
//            }
//          }),
        );
    }
}