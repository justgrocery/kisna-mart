import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_datetime_picker_plus/flutter_datetime_picker_plus.dart';
import 'package:intl/intl.dart';
import 'package:store_admin/modules/point-of-sale/show-billed-products.dart';

import '../../main.dart';

class POSShowBillsForDate extends StatefulWidget {
  const POSShowBillsForDate({super.key});

  @override
  _POSShowBillsForDateState createState() => _POSShowBillsForDateState();
}

List<String> orderIds =  [];
List<dynamic> billList = <dynamic>[];
List<Widget> billWidgetList = [];
bool refreshingData = false;
late String lastUpdateTimeStampAsString;

class _POSShowBillsForDateState extends State<POSShowBillsForDate> {




  List invoicesForDate = [];

  @override
  void initState() {
    super.initState();
    saleAnalysisDate =
        DateFormat('dd-MM-yyyy').format(DateTime.now());
    totalSaleAsString = '';
    totalWalkinsAsString = '';

    POSShowBillsSelectedDate = DateTime.now();

    orderIds = [];
    if (kDebugMode) {
      print('ShowBillsForDate:initState()');
    }
    refreshingData = true;
    // getTotalSaleAndWalkinsForDate();
    getBillsForDate();    
  }


void getTotalSaleAndWalkinsForDate(){

    if (kDebugMode) {
      print('getting Fresh Data');
    }
    // salePerTerminal = [];

    POSShowBillsSelectedDateDD = DateFormat('dd').format(POSShowBillsSelectedDate);
    POSShowBillsSelectedDateMM = DateFormat('MM').format(POSShowBillsSelectedDate);
    POSShowBillsSelectedDateYYYY = DateFormat('yyyy').format(POSShowBillsSelectedDate);
    POSShowBillsSelectedDateAsDDMMMYYYY = DateFormat('ddMMMyyyy').format(POSShowBillsSelectedDate).toUpperCase();

    if(kDebugMode) {
      print(POSShowBillsSelectedDateAsDDMMMYYYY);
      print(POSShowBillsSelectedDate);
      print(POSShowBillsSelectedDateDD);
      print(POSShowBillsSelectedDateMM);
      print(POSShowBillsSelectedDateYYYY);
    }

      FirebaseDatabase.instance.
          ref().
          child('storeTerminals').
          child('POS_2').
          child('sales').
          child(POSShowBillsSelectedDateYYYY).
          child(POSShowBillsSelectedDateMM).
          child(POSShowBillsSelectedDateDD).
          child('totalSale').
          once().
          then((totalSaleDatabaseEvent){
            if (totalSaleDatabaseEvent.snapshot.value != null)
            {
              FirebaseDatabase.instance.
                ref().
                child('storeTerminals').
                child('POS_2').
                child('sales').
                child(POSShowBillsSelectedDateYYYY).
                child(POSShowBillsSelectedDateMM).
                child(POSShowBillsSelectedDateMM).
                child('totalWalkins').
                once().
                then((totalWalkinsDatabaseEvent){
                  if (totalWalkinsDatabaseEvent.snapshot.value != null) {
                    totalSale = double.parse(totalSaleDatabaseEvent.snapshot.value.toString());
                    totalSaleAsString = totalSale.toStringAsFixed(0);

                    totalWalkins = int.parse(totalWalkinsDatabaseEvent.snapshot.value.toString());
                    totalWalkinsAsString = totalWalkins.toStringAsFixed(0);
                    if(kDebugMode)
                    {
                      print(totalSaleAsString);
                      print(totalWalkinsAsString);
                    }
                    setState(() {

                    });
                  }
                });
            }
          });
           setState(() {
            print(totalSaleAsString);
            print(totalWalkinsAsString);
            });
  }


  void getBillsForDate()
  {
    totalSale = 0.0;
    totalWalkins = 0;
    totalSaleAsString = totalSale.toStringAsFixed(2);
    totalWalkinsAsString = totalWalkins.toString();
    billWidgetList = [];
    billList = <dynamic>[];
    lastUpdateTimeStampAsString = 'N/A';

    POSShowBillsSelectedDateDD = DateFormat('dd').format(POSShowBillsSelectedDate);
    POSShowBillsSelectedDateMM = DateFormat('MM').format(POSShowBillsSelectedDate);
    POSShowBillsSelectedDateYYYY = DateFormat('yyyy').format(POSShowBillsSelectedDate);
    POSShowBillsSelectedDateAsDDMMMYYYY = DateFormat('ddMMMyyyy').format(POSShowBillsSelectedDate).toUpperCase();

    if(kDebugMode) {
      print(POSShowBillsSelectedDateAsDDMMMYYYY);
      print(POSShowBillsSelectedDate);
      print(POSShowBillsSelectedDateDD);
      print(POSShowBillsSelectedDateMM);
      print(POSShowBillsSelectedDateYYYY);
    }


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
      .orderByChild('billTime')
      .once()
      .then((databaseEvent){
        if(databaseEvent.snapshot.value != null)
        {
          Map<dynamic,dynamic> snapshotMap = databaseEvent.snapshot.value as Map;
          snapshotMap.forEach((dynamic key,dynamic value){
            billList.add(<dynamic, dynamic>{
              'billTime':value['billTime'],
              'billAmount':value['billAmount'],
              'productCount':value['productCount'],
              'itemCount':value['itemCount']
            });
            totalSale = totalSale + double.parse(value['billAmount'].toString());
            totalWalkins = totalWalkins + 1;
          });
          totalSaleAsString = totalSale.toStringAsFixed(2);
          totalWalkinsAsString = totalWalkins.toString();
          if(kDebugMode)
            {
              print(totalSaleAsString);
              print(totalWalkinsAsString);
            }
          billList.sort((dynamic a,dynamic b){return b['billTime'].compareTo(a['billTime']);});
          for (var bill in billList) {
             billWidgetList.add(
              Padding(
                padding: const EdgeInsets.fromLTRB(8,0,8,0),
                child: ElevatedButton(
                  onPressed:(){
                    selectedBillTime = bill['billTime'];
                    selectedBillProductCount = int.parse(bill['productCount'].toString());
                    selectedBillItemCount = double.parse(bill['itemCount'].toString());
                    selectedBillAmount = double.parse(bill['billAmount'].toString());
                    // Navigator.of(context).pop();
                    Navigator.of(context).push<dynamic>(MaterialPageRoute<dynamic>(builder: (BuildContext context)=>
                        POSShowBilledProducts()
                    ));
                  },
                  child: Row(children: <Widget>[
                    Expanded(
                      flex:8,
                      child:
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child:
                          Text(
                            bill['billTime'],
                            textAlign: TextAlign.right,
                          )
                        )
                    ),
                    Expanded(
                      flex:8,
                      child:Padding(
                        padding: const EdgeInsets.all(8.0),
                        child:Text(
                          bill['billAmount'].toStringAsFixed(2),
                          textAlign: TextAlign.right,
                        ),
                      ),
                    ),
                    Expanded(
                      flex:3,
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child:Text(
                          bill['productCount'].toString(),
                          textAlign: TextAlign.right,
                          )
                        )
                    ),
                     Expanded(
                      flex:5,
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child:Text(
                          bill['itemCount'].toString(),
                          textAlign: TextAlign.right,
                          )
                        )
                    ),
                  ],
            ),
                ),
              ),
            );
          }
          
          setState(() {         
            refreshingData = false;   
            lastUpdateTimeStampAsString = DateFormat('ddMMMyyyy:hhmmss').format(DateTime.now()).toString().toUpperCase();
          });
        }      
      });
  }
  @override
  Widget build(BuildContext context) {

    if(!refreshingData) {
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
                //   Navigator.of(context).push<dynamic>(
                //       MaterialPageRoute<dynamic>(builder: (BuildContext context) {
                //         return POSShowCartProducts();
                //       }));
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
          body: Column(
            children: <Widget>[
              Expanded(
                flex: 2,
                child: Row(
                  children: <Widget>[
                    Expanded(
                      flex: 2,
                      child: ElevatedButton(
                        // color:Colors.grey,
                        onPressed: () {
                          DatePicker.showDatePicker(context,
                              showTitleActions: true,
                              minTime: DateTime(2019, 11, 01),
                              maxTime: DateTime.now(),
                              onChanged: (date) {
                                if(kDebugMode)
                                {
                                   print('change $date');
                                }
                              },
                              onConfirm: (date) {

                                totalSale = 0.0;
                                totalWalkins = 0;
                                totalSaleAsString = totalSale.toStringAsFixed(2);
                                totalWalkinsAsString = totalWalkins.toString();
                                billWidgetList = [];
                                billList = <dynamic>[];
                                lastUpdateTimeStampAsString = 'N/A';

                                POSShowBillsSelectedDate = date;
                                POSShowBillsSelectedDateDD = DateFormat('dd').format(POSShowBillsSelectedDate);
                                POSShowBillsSelectedDateMM = DateFormat('MM').format(POSShowBillsSelectedDate);
                                POSShowBillsSelectedDateYYYY = DateFormat('yyyy').format(POSShowBillsSelectedDate);
                                POSShowBillsSelectedDateAsDDMMMYYYY = DateFormat('ddMMMyyyy').format(POSShowBillsSelectedDate).toUpperCase();

                                if(kDebugMode) {
                                  print(POSShowBillsSelectedDateAsDDMMMYYYY);
                                  print(POSShowBillsSelectedDate);
                                  print(POSShowBillsSelectedDateDD);
                                  print(POSShowBillsSelectedDateMM);
                                  print(POSShowBillsSelectedDateYYYY);
                                }
                                setState(() {});
                              },
                              currentTime: DateTime.now(),
                              locale: LocaleType.en);
                        },
                        child: Text(
                          POSShowBillsSelectedDateAsDDMMMYYYY.toUpperCase(),
                          style: const TextStyle(color: Colors.white,
                              fontSize: 14.0,
                              fontFamily: 'Montserrat',
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 2,
                      child: Container(
                        decoration: BoxDecoration(
                            border: Border.all(color: Colors.white),
                            borderRadius: BorderRadius.all(
                                Radius.circular(4.0))),
                        child: ElevatedButton(
                          // color:Colors.blue,
                          onPressed: () {
                            print('Refreshing Data...');
                            setState(() {
                              refreshingData = true;
                            });
                            // getTotalSaleAndWalkinsForDate();
                            getBillsForDate();
                          },
                          child: const Padding(
                            padding: EdgeInsets.all(8.0),
                            child: Text(
                              'Refresh',
                              style: TextStyle(color: Colors.white,
                                  fontSize: 14.0,
                                  fontFamily: 'Montserrat',
                                  fontWeight: FontWeight.bold),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              Expanded(
                flex: 2,
                child: Row(
                  children: <Widget>[
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(
                            border: Border.all(color: Colors.blue),
                            borderRadius: const BorderRadius.all(
                                Radius.circular(4.0))),
                        height: 30.0,
                        child: Text(
                          'Rs.$totalSaleAsString/-',
                          textAlign: TextAlign.center,
                          style: const TextStyle(color: Colors.blue,
                              fontSize: 14.0,
                              fontFamily: 'Montserrat',
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(
                            border: Border.all(color: Colors.blue),
                            borderRadius: const BorderRadius.all(
                                Radius.circular(4.0))),
                        height: 30.0,
                        child: Text(
                          totalWalkinsAsString,
                          textAlign: TextAlign.center,
                          style: const TextStyle(color: Colors.blue,
                              fontSize: 14.0,
                              fontFamily: 'Montserrat',
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                flex: 2,
                child: Row(children: <Widget>[
                  Expanded(
                    child: SizedBox(
                        height: 30.0,
                        child: const Text(
                          'Last Updated at:',
                          textAlign: TextAlign.center,
                          style: TextStyle(color: Colors.blue,
                              fontSize: 14.0,
                              fontFamily: 'Montserrat',
                              fontWeight: FontWeight.bold
                          ),
                        )
                    ),
                  ),
                  Expanded(
                    child: Container(
                        height: 30.0,
                        child: Text(
                          lastUpdateTimeStampAsString,
                          textAlign: TextAlign.center,
                          style: const TextStyle(color: Colors.blue,
                              fontSize: 14.0,
                              fontFamily: 'Montserrat',
                              fontWeight: FontWeight.bold
                          ),
                        )
                    ),
                  ),

                ],),
              ),
              Expanded(
                flex: 30,
                child: ListView(
                  children: <Widget>[
                    const Divider(
                      height: 5.0,
                    ),
                    Column(
                      children: billWidgetList,
                    ),
                    const SizedBox(
                      height: 5.0,
                    ),
                  ],
                ),
              ),
            ],
          ),
//      bottomNavigationBar: BottomNavigationBar(
//          items: [
//            BottomNavigationBarItem(
//                icon: Icon(Icons.arrow_back), title: Text('GO BACK')),
//            BottomNavigationBarItem(
//                icon: Icon(Icons.home), title: Text('HOME'))
//          ],
//          onTap: (index) {
//            switch (index) {
//              case 0:
//                Navigator.of(context).pop();
//                Navigator.of(context).push<dynamic>(MaterialPageRoute<dynamic>(builder:(BuildContext context){
//                  return ShowTerminalWiseSalePosition();
//                }));
//                break;
//              case 1:
//                Navigator.of(context).pop();
//                Navigator.of(context).push<dynamic>(MaterialPageRoute<dynamic>(builder:(BuildContext context){
//                  return ShowHomePage();
//                }));
//                break;
//            }
//          }),
        ));
    }
      else {
      return
      WillPopScope(
        onWillPop: () async => false,
        child:  Scaffold(
            resizeToAvoidBottomInset: true,
            appBar: AppBar(
              title: const Text(
                'BILLS',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 14.0,
                  fontFamily: "Montserrat",
                  fontWeight: FontWeight.bold,
                ),
              ),
              leading: IconButton(
                icon: Icon(
                  Icons.keyboard_backspace,
                ),
                onPressed: () {
                  Navigator.of(context).pop();
                  // Navigator.of(context).push<dynamic>(
                  //     MaterialPageRoute<dynamic>(
                  //         builder: (BuildContext context) {
                  //           return POSShowCartProducts();
                  //         }));
                },
              ),
            ),
            body: Container(
              color: Colors.white,
              child: Dialog(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: const [
                    CircularProgressIndicator(),
                    Text("Getting Bills....."),
                  ],
                ),
              ),
            )
        ));
    }
    }
}