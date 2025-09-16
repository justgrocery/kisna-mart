import 'dart:io';
import 'package:ansimart/point-of-sale/pos-android.dart';
import 'package:ansimart/update-payment.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:ansimart/point-of-sale-android-ver1.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:ansimart/add-grn-request-stock-inward-item-qty.dart';
import 'package:ansimart/add-grn-request-supplier-invoice-amount.dart';
import 'package:ansimart/add-grn-request-supplier-invoice-id.dart';
import 'package:ansimart/add-grn-step-1-show-upload-status.dart';
import 'package:ansimart/add-payment-request-stock-inward-amount.dart';
import 'package:ansimart/add-payment-select-supplier.dart';
import 'package:ansimart/point-of-sale-2.dart';
import 'package:ansimart/request-date-object.dart';
import 'package:ansimart/request-grn-stock-inward-date-object.dart';
import 'package:ansimart/request-grn-supplier-invoice-date-object.dart';
import 'package:ansimart/retrieve-and-show-stock-inward-for-date-standalone2.dart';
import 'package:ansimart/select-supplier-and-show-stock-inwards.dart';
import 'package:ansimart/select-supplier.dart';
import 'package:ansimart/show-daily-payments.dart';
import 'package:ansimart/show-grn-upload-status.dart';
import 'package:ansimart/show-stock-inward-invoices.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:intl/intl.dart';

import 'package:ansimart/add-grn-request-stock-inward-amount.dart';
import 'package:ansimart/add-grn-request-stock-inward-product-count.dart';
import 'package:ansimart/add-grn-select-supplier.dart';
import 'package:ansimart/add-grn-step-1-request-stock-inward-amount.dart';
import 'package:ansimart/add-grn-step-1-request-stock-inward-date.dart';
import 'package:ansimart/add-grn-step-1-request-supplier-invoice-amount.dart';
import 'package:ansimart/add-grn-step-1-request-supplier-invoice-date.dart';
import 'package:ansimart/add-grn-step-1-request-supplier-invoice-id.dart';
import 'package:ansimart/add-grn-step-1-select-supplier.dart';
import 'package:ansimart/add-grn-step-1.dart';
import 'package:ansimart/add-payment-request-stock-inward-date.dart';
import 'package:ansimart/add-payment-select-payment-mode.dart';
import 'package:ansimart/add-payment-show-upload-status.dart';
import 'package:widget_zoom/widget_zoom.dart';

import 'add-payment.dart';
import 'main.dart';



class ShowPaymentImages extends StatefulWidget {
  const ShowPaymentImages({super.key});

  @override
  _ShowPaymentImagesState createState() => _ShowPaymentImagesState();
}

class _ShowPaymentImagesState extends State<ShowPaymentImages> {

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    AppBar appBar=  AppBar(
      automaticallyImplyLeading: false,
      leading: IconButton(
        icon: Icon(Icons.keyboard_backspace),
        tooltip: 'Go Back',
        onPressed: () {
          Navigator.pop(context);
          Navigator.of(context).push<dynamic>(
            MaterialPageRoute<dynamic>(
              builder:(BuildContext context){
                return ShowDailyPayments();
              }
            )
          );
        },
      ),
      title:Text('ADD PAYMENT'),
      centerTitle: true,
      actions:[
        IconButton(
          icon:Icon(Icons.edit),
          onPressed: (){
            imagePathListForPaymentUpdate = [];
            imageFileListForPaymentUpdate = [];
            Navigator.of(context).pop();
            Navigator.of(context).push<dynamic>(
              MaterialPageRoute(builder:(BuildContext context){
                return UpdatePayment();
              })
            );
          },
        )
      ]

    );

        return
          Scaffold(
        appBar: appBar,
              drawer: Drawer(

                child: ListView(
                  // Important: Remove any padding from the ListView.
                  padding: EdgeInsets.zero,
                  children: [
                    DrawerHeader(
                      decoration: BoxDecoration(color: Colors.blue),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            height:MediaQuery.of(context).size.height * 0.1,
                            alignment: Alignment.center,
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(5.0),
                              child: Image.asset('assets/sounds/kiranawala.jpg'),
                            ),
                          ),
                          //These can go here or below the header with the same background color
                          //Divider(height: 1.0, thickness: 1.0, color: Colors.black),
                          Container(
                              alignment: Alignment.center,
                              child: Text("KIRANAWALA")),
                          //...additional header items here
                        ],
                      ),
                    ),
                    ListTile(
                      leading: const Icon(
                        Icons.train,
                      ),
                      title: const Text('SUPPLIER INVOICES'),
                      onTap: () {

                        Navigator.of(context).pop();
                        Navigator.of(context).push<dynamic>(
                            MaterialPageRoute<dynamic>(
                                builder:(BuildContext context){
                                  return const SelectSupplierAndShowStockInwards();
                                }
                            )
                        );
                      },
                    ),
                    ListTile(
                      leading: const Icon(
                        Icons.train,
                      ),
                      title: const Text('ADD PAYMENT'),
                      onTap: () {
                        String paymentId = DateFormat(
                            'ddMMMyyyy-HHmmss')
                            .format(DateTime.now())
                            .toString().toUpperCase();
                        paymentReceiver = 'N/A';
                        paymentMode = 'CASH';
                        paymentDate = DateFormat('dd-MMM-yyyy').format(DateTime.now()).toString().toUpperCase();
                        amountPaid = 0.0;

                        // Navigator.pop(context);
                        Navigator.of(context).push<dynamic>(
                            MaterialPageRoute<dynamic>(
                                builder:(BuildContext context){
                                  return const AddPayment();
                                }
                            )
                        );
                      },
                    ),
                    ListTile(
                      leading: const Icon(
                        Icons.train,
                      ),
                      title: const Text('SHOW PAYMENTS'),
                      onTap: () {
                        Navigator.of(context).push<dynamic>(
                            MaterialPageRoute<dynamic>(
                                builder:(BuildContext context){
                                  return const ShowDailyPayments();
                                }
                            )
                        );
                      },
                    ),
                    ListTile(
                      leading: const Icon(
                        Icons.train,
                      ),
                      title: const Text('KIRANAWALA-POS'),
                      onTap: () {
                        Navigator.pop(context);
                        Navigator.of(context).push<dynamic>(
                            MaterialPageRoute<dynamic>(
                                builder:(BuildContext context){
                                  return const POSAndroid();
                                }
                            )
                        );
                      },
                    ),

                    ListTile(
                      leading: const Icon(
                        Icons.train,
                      ),
                      title: const Text('ADD SUPPLIER INVOICE ID'),
                      onTap: () {

                        focusGRNSupplierInvoiceIdButtonNode = false;
                        focusGRNSupplierInvoiceAmountButtonNode = false;
                        focusGRNStockInwardAmountButtonNode = false;
                        focusGRNStockInwardProductCountButtonNode = false;
                        focusGRNStockInwardItemQtyButtonNode = false;
                        focusGRNSupplierNameButtonNode = true;
                        focusGRNSupplierInvoiceDateButtonNode = false;
                        focusGRNStockInwardDateButtonNode = false;
                        focusConfirmGRNDetailsButtonNode = false;


                        grnSupplierInvoiceAmount = 0.0;
                        grnStockInwardAmount = 0.0;
                        grnStockInwardProductCount = 0;
                        grnStockInwardItemQty = 0.0;
                        grnSupplierName = 'N/A';
                        grnSupplierInvoiceId = 'N/A';
                        grnSupplierInvoiceDate = 'N/A';
                        grnStockInwardDate = 'N/A';

                        Navigator.pop(context);
                        Navigator.of(context).push<dynamic>(
                            MaterialPageRoute<dynamic>(
                                builder:(BuildContext context){
                                  return const AddGRNStep1();
                                }
                            )
                        );
                      },
                    ),
                    ListTile(
                      leading: const Icon(
                        Icons.train,
                      ),
                      title: const Text('INWARD INVOICES'),
                      onTap: () {
                        Navigator.pop(context);
                        Navigator.of(context).push<dynamic>(
                            MaterialPageRoute<dynamic>(
                                builder:(BuildContext context){
                                  return const StockInwardForDateStandAlone();
                                }
                            )
                        );
                      },
                    ),
                    ListTile(
                      leading: const Icon(
                        Icons.train,
                      ),
                      title: const Text('SHOW SUPPLIER INVOICES'),
                      onTap: () {
                        Navigator.pop(context);
                        Navigator.of(context).push<dynamic>(
                            MaterialPageRoute<dynamic>(
                                builder:(BuildContext context){
                                  return ShowStockInwardInvoices();
                                }
                            )
                        );
                      },
                    ),
                  ],
                ),
              ),
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              if(uploadedImagePathListFromFirebaseStorage.length >0)
              SizedBox(
                height:MediaQuery.of(context).size.height - appBar.preferredSize.height * 2,
                child: Container(
                  margin: EdgeInsets.all(8.0),
                  padding: EdgeInsets.all(8.0),
                  decoration: BoxDecoration(
                    shape: BoxShape.rectangle,
                    border: Border.all(color:Colors.blueGrey),
                    borderRadius: const BorderRadius.all(Radius.circular(10.0)),
                  ),
                  child:

                  ListView.builder(
                      scrollDirection: Axis.vertical,
                      itemCount: uploadedImagePathListFromFirebaseStorage.length,
                      itemBuilder: (BuildContext context, int index) {
                        return Container(
                          margin:EdgeInsets.all(8.0),
                          height: MediaQuery
                              .of(context)
                              .size
                              .width,
                          width: MediaQuery
                              .of(context)
                              .size
                              .width,
                          padding: EdgeInsets.all(8.0),
                          decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: const BorderRadius.all(Radius.circular(10.0)),
                              border: Border.all(color: Colors.blueGrey),
                            //   image: DecorationImage(
                            //     image:  NetworkImage(uploadedImagesForSelectedPayment[index].toString()),
                            //     fit: BoxFit.contain,
                            // ),
                          ),
                          child:WidgetZoom(
                            heroAnimationTag: 'tag',
                            zoomWidget: Image.network(
                              uploadedImagePathListFromFirebaseStorage[index].toString(),
                              width: 150,
                              height: 150,
                            ),

                          ),
                        );
                      }),
                ),
              ),
              if(uploadedImagePathListFromFirebaseStorage.length == 0)
                SizedBox(
                  height:MediaQuery.of(context).size.height - appBar.preferredSize.height * 2,
                  child: Container(
                    margin: EdgeInsets.all(8.0),
                    padding: EdgeInsets.all(8.0),
                    decoration: BoxDecoration(
                      shape: BoxShape.rectangle,
                      border: Border.all(color:Colors.blueGrey),
                      borderRadius: const BorderRadius.all(Radius.circular(10.0)),
                    ),
                    child:

                    Container(
                        margin: EdgeInsets.all(8.0),
                        padding: EdgeInsets.all(8.0),
                          alignment: Alignment.center,
                          child:Text('No Images',
                          style: TextStyle(
                            color:Colors.black
                          ),)
                        )
                  ),
                )
            ],
          ),
        ));
  }
}
