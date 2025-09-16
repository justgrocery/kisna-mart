import 'dart:io';

import 'package:ansimart/algolia-search-android.dart';
import 'package:ansimart/point-of-sale-2.dart';
import 'package:ansimart/point-of-sale-android-ver2.dart';
import 'package:ansimart/point-of-sale-android-ver1.dart';
import 'package:ansimart/point-of-sale-4.dart';
import 'package:ansimart/point-of-sale-5.dart';
import 'package:ansimart/point-of-sale-android-ver1.dart';
import 'package:ansimart/show-daily-payments.dart';
import 'package:ansimart/show-stock-outward-invoices-2.dart';
import 'package:ansimart/show-stock-outward-invoices-live.dart';
import 'package:ansimart/show-stock-outward-invoices-pos.dart';
import 'package:ansimart/show-stock-outward-products-between-dates.dart';
import 'package:ansimart/show-stock-outward-products-invoices-standalone.dart';
import 'package:ansimart/stock-outward-between-dates-invoiced-products.dart';
import 'package:ansimart/stock-outward-between-dates.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:ansimart/product-update-select-image.dart';
import 'package:ansimart/product-update-overwrite-price.dart';
import 'package:ansimart/reset-product-stock-position.dart';
import 'package:ansimart/text-based-product-lookup.dart';
import 'package:ansimart/update-product-category.dart';
import 'package:ansimart/single-product-stock-inward.dart';
import 'package:ansimart/update-product-select-product-category.dart';
import '../main.dart';
import 'add-payment.dart';
import 'confirm-product-status-update.dart';
import 'inventory-manager-show-product-details.dart';
import 'inventory-manager.dart';
import 'product-update-category-brand.dart';
import 'product-update-create-duplicate.dart';
import 'product-update-delete-product-2.dart';
import 'product-update-request-name.dart';
import 'retrieve-and-show-product-stock-inward-history.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:intl/intl.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:audioplayers/audioplayers.dart';


class AdminHomePageDummy extends StatefulWidget {
  @override
  _AdminHomePageDummyState createState() => _AdminHomePageDummyState();
}

class _AdminHomePageDummyState extends State<AdminHomePageDummy> {

  @override
  void initState() {
    // TODO: implement initState
    WidgetsFlutterBinding.ensureInitialized();
    super.initState();

    WidgetsBinding.instance?.addPostFrameCallback((_) {
    });
  }


  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return
      Scaffold(
                body: Container(),
      );
  }
}