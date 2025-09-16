import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/widgets.dart';
import 'package:ansimart/show-all-categories.dart';
import 'package:ansimart/store-admin-show-store-product-categories.dart';
import 'package:ansimart/store-admin-home-page-categories.dart';
import 'dart:async';

import 'home-page-list-view-search.dart';
import 'main.dart';

int currentVersion = 0;
int latestVersion = 0;

int currentBuildNumber = 0;
int latestBuildNumber = 0;

String appName = 'N/A';
String packageName = 'N/A';
String version = 'N/A';

bool is64Bit = false;

class StoreAdmin extends StatefulWidget {
  const StoreAdmin({super.key});

  @override
  _StoreAdminState createState() => _StoreAdminState();
}

class _StoreAdminState extends State<StoreAdmin> {
  List<StoreDetails> storeList = [
  ];

  String storeContactMobileNumber = '+917893704037';

  @override
  void initState() {

    super.initState();
    getActiveCategoriesFromStore();
  }

  @override
  Widget build(BuildContext context) {
        return WillPopScope(
          onWillPop: () async{
            return false;
          },
          child: Scaffold(
              appBar: AppBar(
                centerTitle: true,
                title: Text('STORE ADMIN',
                    style: TextStyle(
                        fontFamily: 'Montserrat',
                        fontWeight: FontWeight.bold,
                        fontSize: 30.0)),
              ),
              body: Container(
                color: Colors.white,
                child: Dialog(
                  child: new Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Expanded(flex: 2, child: new CircularProgressIndicator()),
                      SizedBox(width: 10.0),
                      Expanded(
                          flex: 12,
                          child: Text("Loading Store.Please be patient..")),
                    ],
                  ),
                ),
              )),
        );
      }

  Widget buildStoreLoadingStatus() {
    if (!retrievingProductsNode) {
      if (!storeLoadingSuccessful) {
        return const Text('SELECT&PROCEED',
            style: TextStyle(
              fontFamily: 'Montserrat',
              fontSize: 14.0,
              fontWeight: FontWeight.bold,
            ));
      } else {
        return const Text('STORE LOADED SUCCESSFULLY.',
            style: TextStyle(
              fontFamily: 'Montserrat',
              fontSize: 14.0,
              fontWeight: FontWeight.bold,
            ));
      }
    } else {
      return Container(
        color: Colors.white,
        child: Dialog(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircularProgressIndicator(),
              Text("Loading Store..."),
            ],
          ),
        ),
      );
    }
  }

  Widget buildProceedButton() {
    if (selectedStoreDetails == null) {
      return const ElevatedButton(
//        color: Colors.purple[200],
        onPressed: null,
        child: Text('PROCEED',
            style: TextStyle(
                color: Colors.white,
                fontFamily: 'Montserrat',
                fontSize: 16.0,
                fontWeight: FontWeight.bold)),
      );
    } else {
      return ElevatedButton(
        // elevation: 4.0,
//        color: Colors.purple[200],
//       color:Colors.blue,
        onPressed: () {
          setState(() {
            retrievingProductsNode = true;
          });

          getActiveCategoriesFromStore();
          // getProductsFromStore();
        },
        child: const Text('PROCEED',
            style: TextStyle(
                color: Colors.white,
                fontFamily: 'Montserrat',
                fontSize: 16.0,
                fontWeight: FontWeight.bold)),
      );
    }
  }

  void getActiveCategoriesFromStore() {
    if(kDebugMode)
      {
        print('Retrieving CategoriesMaster Node');
      }
    categoryNameCategoryDetailsMap = <String, dynamic>{};
    homeCategoryNameCategoryDetailsMap = <String, dynamic>{};
    homeCategories = <dynamic>[];
    FirebaseDatabase.instance
        .ref()
        .child('stores')
        .child('KIRANAWALA_STORE_11')
        .child('categoriesMaster')
        // // .child('stores')
        // // .child(selectedStoreDetails.storeId)
        // .child()
        .once()
        .then((databaseEvent) {
          // print(databaseEvent);
      if (databaseEvent.snapshot.value != null) {
        // if(kDebugMode) {
        //   print(databaseEvent.snapshot.value);
        // }
        List<dynamic> categoryListSnapshot = databaseEvent.snapshot.value as List;
        categoryListSnapshot.forEach((dynamic categoryDetails) {
          if (categoryDetails['categoryId'] != null &&
              categoryDetails['categoryImage'] != null &&
              categoryDetails['displayPosition'] != null &&
              categoryDetails['displayName'] != null &&
              categoryDetails['isActive'] != null &&
              categoryDetails['isParent'] != null) {
            if (categoryDetails['isActive'] == 'YES') {
              categoryNameCategoryDetailsMap[categoryDetails['categoryName']] =
                  categoryDetails;
              if (categoryDetails['isParent'] == 'YES') {
                if (categoryDetails['subCategories'] != null) {
                  homeCategories.add(categoryDetails);
                  homeCategoryNameCategoryDetailsMap[
                      categoryDetails['categoryName']] = categoryDetails;
                }
              }
            }
          }
        });

        homeCategories.sort((dynamic a, dynamic b) {
          return a['displayPosition'].compareTo(b['displayPosition']);
        });

        if(kDebugMode)
          {
            print('CategoriesMaster Node retrieved successfully');
          }

          storeLoadingSuccessful = true;

        Navigator.push<dynamic>(context,
            MaterialPageRoute<dynamic>(builder: (context) {
              return StoreHomePageCategories();
            }));

      } else {
        setState(() {
          retrievingProductsNode = false;
          storeLoadingSuccessful = false;
        });
      }
    });
  }
}
