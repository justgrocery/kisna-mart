import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_datetime_picker_plus/flutter_datetime_picker_plus.dart';
import 'package:intl/intl.dart';

import 'main.dart';

late String stockOutwardForDateAsDDMMYYYY;
late double singleProductStockOutwardForDate;

class SingleProductStockOutward extends StatefulWidget {
  const SingleProductStockOutward({super.key});

  @override
  _SingleProductStockOutwardState createState() =>
      _SingleProductStockOutwardState();
}

class _SingleProductStockOutwardState extends State<SingleProductStockOutward> {


  retrieveStockOutwardForDate(String dateAsDDMMYYYY)
  {
    if(kDebugMode)
    {
      print('stockInwardForDate:Retrieving Stock Inward For Date:$dateAsDDMMYYYY');
    }

    singleProductStockOutwardForDate = 0.0;
    stockOutwardForDateAsDDMMYYYY = DateFormat('ddMMyyyy').format(DateTime.now());

    var year = dateAsDDMMYYYY.substring(4,8);
    var month = dateAsDDMMYYYY.substring(2,4);
    var day = dateAsDDMMYYYY.substring(0,2);

    FirebaseDatabase
        .instance
        .ref()
        .child('storeTerminals')
        .child('POS_11')
        .child('sales')
        .child(year)
        .child(month)
        .child(day)
        .child('productSalePosition')
        .child(imSKUToUpdate.toString())
        .child('salePosition')
        .once()
        .then((productSalePositionDatabaseEvent) {
      if (productSalePositionDatabaseEvent.snapshot.value != null) {
        if (kDebugMode) {
          print(productSalePositionDatabaseEvent.snapshot.value);
        }
        singleProductStockOutwardForDate = double.parse(productSalePositionDatabaseEvent.snapshot.value.toString());
      }
    });
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    stockOutwardForDateAsDDMMYYYY = DateFormat('ddMMyyyy').format(DateTime.now());
    retrieveStockOutwardForDate(stockOutwardForDateAsDDMMYYYY);
  }

  @override
  Widget build(BuildContext context) {
    return
      Scaffold(
        resizeToAvoidBottomInset: false,
        appBar: AppBar(
          centerTitle: true,
          title: const Text(
              'STOCK INWARD',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: 'Montserrat',
                fontSize: 14.0,
                color: Colors.black,
                fontWeight: FontWeight.bold,
              )
          ),
          automaticallyImplyLeading: false,
          leading: IconButton(
            icon:const Icon(Icons.keyboard_backspace),
            onPressed: (){
              singleProductStockInwardQuantity = 0;
              // stockInwardQuantityAvailable = false;
              // Navigator.of(context).push<dynamic>(MaterialPageRoute<dynamic>(builder:(BuildContext context){
              //   return const ShowProductDetails();
              // }));
            },
          ),
        ),
        body:
        SingleChildScrollView(
          child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Center(child: Image.network(imProductSearchResult.productImageURL,
                    width:MediaQuery.of(context).size.width,
                    height:MediaQuery.of(context).size.height/3,
                    fit:BoxFit.contain)),
                Center(child: Text(productSearchResult.productName.toString())),

                Padding(
                  padding: const EdgeInsets.fromLTRB(8,2,8,2),
                  child: Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.rectangle,
                      color: const Color(0xFFFFFFFF),
                      border: Border.all(color: Colors.blueGrey),
                    ),
                    child: Row(
                      children: [
                        const Expanded(child:Text('SKU:', textAlign: TextAlign.left,),),
                        Expanded(child:Text(skuToUpdate.toString(),textAlign: TextAlign.left,style:const TextStyle(fontWeight: FontWeight.bold)))
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(8,2,8,2),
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
                            child:Text(productSearchResult.productBarCode.toString().toUpperCase(),textAlign: TextAlign.left,style:const TextStyle(fontWeight: FontWeight.bold)))
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(8, 2,8,2),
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
                            child:Text('Rs.${productSearchResult.productPrice}/-',textAlign: TextAlign.left,style:const TextStyle(fontWeight: FontWeight.bold)))
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(8,2,8,2),
                  child: Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.rectangle,
                      color:Colors.grey,
                      border: Border.all(color: Colors.blueGrey),
                    ),
                    child: Row(
                      children: [
                        const Expanded(
                          child:Text('STOCK OUTWARD FOR DATE:', textAlign: TextAlign.left,),),
                        Expanded(
                            child:Text('$stockInwardTillDate',textAlign: TextAlign.left,style:const TextStyle(fontWeight: FontWeight.bold)))
                      ],
                    ),
                  ),
                ),
              ]
          ),
        ),
      );
  }
}
