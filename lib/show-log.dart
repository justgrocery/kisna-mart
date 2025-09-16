import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:ansimart/add-grn-request-stock-inward-item-qty.dart';
import 'package:ansimart/add-grn-request-supplier-invoice-amount.dart';
import 'package:ansimart/add-grn-request-supplier-invoice-id.dart';
import 'package:ansimart/add-grn-step-1-show-upload-status.dart';
import 'package:ansimart/request-date-object.dart';
import 'admin-home-page.dart';
import 'request-grn-stock-inward-date-object.dart';
import 'request-grn-supplier-invoice-date-object.dart';
import 'package:ansimart/select-supplier.dart';
import 'package:ansimart/show-grn-upload-status.dart';
import 'package:ansimart/main.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:intl/intl.dart';

import 'add-grn-request-stock-inward-amount.dart';
import 'add-grn-request-stock-inward-product-count.dart';
import 'add-grn-select-supplier.dart';
import 'add-grn-step-1-request-stock-inward-amount.dart';
import 'package:ansimart/add-grn-step-1-request-stock-inward-date.dart';
import 'add-grn-step-1-request-supplier-invoice-amount.dart';
import 'add-grn-step-1-request-supplier-invoice-date.dart';
import 'add-grn-step-1-request-supplier-invoice-id.dart';
import 'add-grn-step-1-select-supplier.dart';

class ShowLog extends StatefulWidget {
  const ShowLog({super.key});

  @override
  _ShowLogState createState() => _ShowLogState();
}

class _ShowLogState extends State<ShowLog> {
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
          Navigator.of(context).pop(null);
          Navigator.of(context).push<dynamic>(
              MaterialPageRoute<dynamic>(builder: (BuildContext context){
                return AdminHomePage();
              })
          );
        },
      ),
    );

        return
              Scaffold(
            appBar: AppBar(
              automaticallyImplyLeading: false,
              leading: IconButton(
                icon: Icon(Icons.keyboard_backspace),
                tooltip: 'Go Back',
                onPressed: () {
                  Navigator.of(context).pop(null);
                  Navigator.of(context).push<dynamic>(
                      MaterialPageRoute<dynamic>(builder: (BuildContext context){
                        return AdminHomePage();
                      })
                  );
                },
              ),
            ),
            body: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[

                  Container(
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: SizedBox(
                        width: MediaQuery.of(context).size.width,
                        child: Text(logMessage),
                      ),
                    ),
                  ),

                ],
              ),
            ));
  }
}
