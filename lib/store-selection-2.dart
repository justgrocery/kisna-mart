import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/widgets.dart';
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

class StoreSelection2 extends StatefulWidget {
  const StoreSelection2({super.key});

  @override
  _StoreSelection2State createState() => _StoreSelection2State();
}

class _StoreSelection2State extends State<StoreSelection2> {
  List<StoreDetails> storeList = [
  ];

  String storeContactMobileNumber = '+917893704037';


  void getProductCategories() async{
    retrievingCategories = true;
    categorySearchResults = <String>[];
    productCategories = <String>[];

    FirebaseDatabase
        .instance
        .ref()
        // .child('stores')
        // .child('KIRANAWALA_STORE_11')
        .child('categories')
        .once()
        .then((productCategoriesDatabaseEvent){
      if(productCategoriesDatabaseEvent.snapshot.value != null)
      {
        if (kDebugMode) {
          print('Product Categories Child Node Available');
          // print(productCategoriesDatabaseEvent.snapshot.value);
        }
        Map<dynamic, dynamic> categoryListSnapshotMap = productCategoriesDatabaseEvent.snapshot.value as Map;
        categoryListSnapshotMap.forEach((dynamic key, dynamic value){
          if(kDebugMode) {
            // print(key.toString());
            // print(value['name']);
          }
          productCategories.add(value['name'].toString());
        });

        productCategories.sort((a,b){
          return (
              a.compareTo(b)
          );
        });

        productCategories.add('COOL DRINKS');

        setState(() {
          retrievingCategories = false;
          categorySearchResults = productCategories;
          // getFullProductListForStoreONCE();
          // getFullProductListForStoreLIVE();
        });

      }
      else
      {
        if (kDebugMode) {
          print('Store Selection: Product Categories Child Not Available');
        }
        setState(() {
          retrievingCategories = false;
        });
      }
    });
  }

  // void uploadSupplierNames() async{
  //
  //   productCategories = <String>[];
  //
  //   FirebaseDatabase
  //       .instance
  //       .ref()
  //       .child('stores')
  //       .child('KIRANAWALA_STORE_11')
  //       .child('suppliers')
  //       .once()
  //       .then((productSuppliersDatabaseEvent){
  //     if(productSuppliersDatabaseEvent.snapshot.value != null)
  //     {
  //       if (kDebugMode) {
  //         print('Product Categories Child Node Available');
  //         // print(productCategoriesDatabaseEvent.snapshot.value);
  //       }
  //       List<dynamic> supplierSnapshotMap = productSuppliersDatabaseEvent.snapshot.value as List;
  //       supplierSnapshotMap.forEach((value){
  //         if(kDebugMode) {
  //           print(value['name']);
  //         }
  //         FirebaseDatabase
  //             .instance
  //             .ref()
  //             .child('stores')
  //             .child('KIRANAWALA_STORE_11')
  //             .child('supplierNames')
  //             .push()
  //             .set({
  //                 'supplierName':value['name']
  //             });
  //       });
  //     }
  //     else
  //     {
  //       if (kDebugMode) {
  //         print('Product Suppliers Node Not Available');
  //       }
  //       setState(() {
  //         retrievingCategories = false;
  //       });
  //     }
  //   });
  // }



  void retrieveSuppliers()
  {

    DatabaseReference ref = FirebaseDatabase.instance.ref(
        'stores/KIRANAWALA_STORE_11/suppliersNames');

// Get the Stream
    Stream<DatabaseEvent> stream = ref.onValue;

// Subscribe to the stream!
    stream.listen((DatabaseEvent databaseEvent) {
      if(databaseEvent != null && databaseEvent.snapshot.value != null)
      {
        List<dynamic> snapshotList = databaseEvent.snapshot.value as List;
        print('storeSelection:Supplier Snapshot');
        // print(snapshotList);
        for (var element in snapshotList) {
          // print(element);
          supplierSnapshotList.add(element);
          suppliers.add(element['supplierName']);
        }
      }
      supplierSearchResults = suppliers;
      if(kDebugMode)
      {
        // print(supplierSnapshotList);
      }

      retrievingSuppliers = false;
        // FocusScope.of(context).requestFocus(supplierSearchTextInputFocusNode);

    });
  }

  void retrieveSupplierInvoiceIds()
  {

    DatabaseReference ref = FirebaseDatabase.instance.ref(
        'invoiceIds');

// Get the Stream
    Stream<DatabaseEvent> stream = ref.onValue;

// Subscribe to the stream!
    stream.listen((DatabaseEvent databaseEvent) {
      if(databaseEvent != null && databaseEvent.snapshot.value != null)
      {
        Map<dynamic,dynamic> snapshotMap = databaseEvent.snapshot.value as Map;
        // print(snapshotMap);
        // print(snapshotMap.length);
        // print(snapshotMap.values);
        // snapshotMap.values.forEach((element) {
        //   print(element);
        // });

        snapshotMap.forEach((key, value) {
          // supplierInvoiceIdSnapshotList.add(value['supplierInvoiceId']);
          supplierInvoiceIds.add(value['supplierInvoiceId']);
        });
        // for (var element in snapshotMap) {
        //   supplierInvoiceIdSnapshotList.add(element);
        //   supplierInvoiceIds.add(element['name']);
        // }
      }
      supplierInvoiceIdSearchResults = supplierInvoiceIds;
      // if(kDebugMode)
      // {
      //   print(supplierInvoiceIdSearchResults);
      // }

      retrievingSuppliers = false;
      // FocusScope.of(context).requestFocus(supplierSearchTextInputFocusNode);

    });
  }

  GetProductBasicDetailsONCE()
  {
    ProductBasicDetailsLoading = true;
    ProductBasicDetailsAvailable = false;


    ICProductBasicDetailsStockCount = 0;
    ICProductBasicDetailsInStockCount = 0;
    ICProductBasicDetailsOutOfStockCount = 0;

    ICProductSKUToProductBasicDetailsMap = {};
    ICProductBarCodeToProductBasicDetailsMap = {};
    ICProductBasicDetailsSearchResultDisplayList = [];
    ICProductBasicDetailsSearchResultInStockList = [];
    ICProductBasicDetailsSearchResultOutOfStockList = [];

    ICProductBasicDetailsSearchResultsInStockCount = 0;
    ICProductBasicDetailsSearchResultsOutOfStockCount = 0;
    ICProductBasicDetailsSearchResultsStockCount = 0;



    FirebaseDatabase.instance.ref().child('Stores/KisnaMart/Inventory/ProductBasicDetails').once().then((DatabaseEvent databaseEvent) {
      print('StoreSelection -> GetProductBasicDetailsONCE -> Received Update From Store');
      print('StoreSelection -> GetProductBasicDetailsONCE -> Processing DatabaseEvent');
      print('StoreSelection -> GetProductBasicDetailsONCE -> Product Update In Progress:' + productUpdateInProgress.toString());

      if (databaseEvent != null && databaseEvent.snapshot != null &&
          databaseEvent.snapshot.value != null) {
        productSnapshotUpdateAvailable = true;
        print(
            'StoreSelection -> GetProductBasicDetailsONCE -> Product Snapshot update Available:' +
                productSnapshotUpdateAvailable.toString());
        // print(databaseEvent.snapshot.value);
        ICProductSnapshotMap = databaseEvent.snapshot.value as Map;
        print(
            'StoreSelection -> GetProductBasicDetailsONCE -> productSnapshotMap -> Size' +
                ICProductSnapshotMap.length.toString());

        ICProductSnapshotList = [];


        ICProductBasicDetailsStockCount = 0;
        ICProductBasicDetailsInStockCount = 0;
        ICProductBasicDetailsOutOfStockCount = 0;

        ICProductSKUToProductBasicDetailsMap = {};
        ICProductBarCodeToProductBasicDetailsMap = {};

        ICProductBasicDetailsSearchResultsInStockCount = 0;
        ICProductBasicDetailsSearchResultsOutOfStockCount = 0;
        ICProductBasicDetailsSearchResultsStockCount = 0;


        ICProductSnapshotMap.forEach((key, value) {
          // if(kDebugMode) {
          //   print('Processing Product Basic Details For :' + key.toString());
          // }
          if( value['Name'] != null &&
              value['Price'] != null &&
              value['BarCode'] != null &&
              value['SKU'] != null &&
              value['Category'] != null &&
              value['Brand'] != null &&
              value['ImageURL'] != null &&
              value['Availability'] != null) {
            ICProductSnapshotList.add(value);
            ICProductBasicDetails icProductBasicDetails = ICProductBasicDetails(
                value['Name'],
                double.parse(value['Price'].toString()),
                value['BarCode'],
                int.parse(value['SKU'].toString()),
                value['Category'],
                value['Brand'],
                value['ImageURL'],
                value['Availability']
            );
            ICProductSKUToProductBasicDetailsMap[int.parse(
                value['SKU'].toString())] =
                icProductBasicDetails;

            ICProductBarCodeToProductBasicDetailsMap[value['BarCode']
                .toString()] =
                icProductBasicDetails;

            if (value['Availability'] == 'IN-STOCK') {
              ICProductBasicDetailsInStockCount =
                  ICProductBasicDetailsInStockCount + 1;
              ICProductBasicDetailsInStockList.add(icProductBasicDetails);
            }
            if (value['Availability'] == 'OUT-OF-STOCK') {
              ICProductBasicDetailsOutOfStockCount =
                  ICProductBasicDetailsOutOfStockCount + 1;
              ICProductBasicDetailsOutOfStockList.add(icProductBasicDetails);
            }
          }
        });

        ICProductBasicDetailsList = [];
        ICProductSKUToProductBasicDetailsMap.forEach((key, value) {
          ICProductBasicDetailsList.add(value);
        });

        ICProductBasicDetailsStockCount = ICProductBasicDetailsList.length;
        // ICProductBasicDetailsInStockCount = ICProductBasicDetailsInStockList.length;
        // ICProductBasicDetailsOutOfStockCount = ICProductBasicDetailsOutOfStockList.length;
        //
        ICProductBasicDetailsSearchResultList = ICProductBasicDetailsList;
        ICProductBasicDetailsSearchResultsStockCount = ICProductBasicDetailsSearchResultList.length;
        ICProductBasicDetailsSearchResultsInStockCount = ICProductBasicDetailsInStockCount;
        ICProductBasicDetailsSearchResultsOutOfStockCount = ICProductBasicDetailsOutOfStockCount;
        ICProductBasicDetailsSearchResultInStockList = ICProductBasicDetailsInStockList;
        ICProductBasicDetailsSearchResultOutOfStockList = ICProductBasicDetailsOutOfStockList;

        ICProductBasicDetailsSearchResultDisplayList = ICProductBasicDetailsSearchResultList;

        ProductBasicDetailsAvailable = true;
        ProductBasicDetailsLoading = false;
        if(kDebugMode)
        {
          print('StoreSelection -> GetProductBasicDetailsONCE -> Total Stock Count :' + ICProductBasicDetailsStockCount.toString());
          print('StoreSelection -> GetProductBasicDetailsONCE -> In-Stock Count ->' + ICProductBasicDetailsInStockCount.toString());
          print('StoreSelection -> GetProductBasicDetailsONCE -> Out-Of-Stock Count :' + ICProductBasicDetailsOutOfStockCount.toString());
          print('StoreSelection -> GetProductBasicDetailsONCE -> Search Results Total Stock Count :' + ICProductBasicDetailsSearchResultsStockCount.toString());
          print('StoreSelection -> GetProductBasicDetailsONCE -> Search Results In-Stock Count :' + ICProductBasicDetailsSearchResultsInStockCount.toString());
          print('StoreSelection -> GetProductBasicDetailsONCE -> Search Results Out-Of-Stock Count :' + ICProductBasicDetailsSearchResultsOutOfStockCount.toString());
        }
        setState(() {

        });
      }
      else
        {
          ProductBasicDetailsAvailable = false;
          ProductBasicDetailsLoading = false;

          if(kDebugMode)
          {
              print('GetProductBasicDetailsOnce: NO DATA AVAILABLE AT THE SPECIFIED NODE');
          }
        }

    });

  }

  GetProductBasicDetailsLIVE()
  {
    ProductBasicDetailsLoading = true;
    ProductBasicDetailsAvailable = false;


    ICProductBasicDetailsStockCount = 0;
    ICProductBasicDetailsInStockCount = 0;
    ICProductBasicDetailsOutOfStockCount = 0;

    ICProductSKUToProductBasicDetailsMap = {};
    ICProductBarCodeToProductBasicDetailsMap = {};
    ICProductBasicDetailsSearchResultDisplayList = [];
    ICProductBasicDetailsSearchResultInStockList = [];
    ICProductBasicDetailsSearchResultOutOfStockList = [];

    ICProductBasicDetailsSearchResultsInStockCount = 0;
    ICProductBasicDetailsSearchResultsOutOfStockCount = 0;
    ICProductBasicDetailsSearchResultsStockCount = 0;


    DatabaseReference ref = FirebaseDatabase.instance.ref().child('Stores/KisnaMart/Inventory/ProductBasicDetails');

// Get the Stream
    Stream<DatabaseEvent> stream = ref.onValue;

// Subscribe to the stream!
    stream.listen((DatabaseEvent databaseEvent) {
      // print('Event Type: ${databaseEvent.type}'); // DatabaseEventType.value;
      // print('Snapshot: ${databaseEvent.snapshot}'); // DataSnapshot
      // print(databaseEvent);

      print('StoreSelection -> GetProductBasicDetailsONCE -> Received Update From Store');
      print('StoreSelection -> GetProductBasicDetailsONCE -> Processing DatabaseEvent');
      print('StoreSelection -> GetProductBasicDetailsONCE -> Product Update In Progress:' + productUpdateInProgress.toString());


      if (databaseEvent != null && databaseEvent.snapshot.value != null) {
        productSnapshotListAvailable = true;
        print(
            'StoreSelection -> GetProductBasicDetailsONCE -> Product Snapshot update Available:' +
                productSnapshotUpdateAvailable.toString());
        // print(databaseEvent.snapshot.value);
        ICProductSnapshotMap = databaseEvent.snapshot.value as Map;
        print(
            'StoreSelection -> GetProductBasicDetailsONCE -> productSnapshotMap -> Size' +
                ICProductSnapshotMap.length.toString());

        ICProductSnapshotList = [];


        ICProductBasicDetailsStockCount = 0;
        ICProductBasicDetailsInStockCount = 0;
        ICProductBasicDetailsOutOfStockCount = 0;

        ICProductSKUToProductBasicDetailsMap = {};
        ICProductBarCodeToProductBasicDetailsMap = {};

        ICProductBasicDetailsSearchResultsInStockCount = 0;
        ICProductBasicDetailsSearchResultsOutOfStockCount = 0;
        ICProductBasicDetailsSearchResultsStockCount = 0;


        ICProductSnapshotMap.forEach((key, value) {
          // if(kDebugMode) {
          //   print('Processing Product Basic Details For :' + key.toString());
          // }
          if( value['Name'] != null &&
              value['Price'] != null &&
              value['BarCode'] != null &&
              value['SKU'] != null &&
              value['Category'] != null &&
              value['Brand'] != null &&
              value['ImageURL'] != null &&
              value['Availability'] != null) {
            ICProductSnapshotList.add(value);
            ICProductBasicDetails icProductBasicDetails = ICProductBasicDetails(
                value['Name'],
                double.parse(value['Price'].toString()),
                value['BarCode'],
                int.parse(value['SKU'].toString()),
                value['Category'],
                value['Brand'],
                value['ImageURL'],
                value['Availability']
            );
            ICProductSKUToProductBasicDetailsMap[int.parse(
                value['SKU'].toString())] =
                icProductBasicDetails;

            ICProductBarCodeToProductBasicDetailsMap[value['BarCode']
                .toString()] =
                icProductBasicDetails;

            if (value['Availability'] == 'IN-STOCK') {
              ICProductBasicDetailsInStockCount =
                  ICProductBasicDetailsInStockCount + 1;
              ICProductBasicDetailsInStockList.add(icProductBasicDetails);
            }
            if (value['Availability'] == 'OUT-OF-STOCK') {
              ICProductBasicDetailsOutOfStockCount =
                  ICProductBasicDetailsOutOfStockCount + 1;
              ICProductBasicDetailsOutOfStockList.add(icProductBasicDetails);
            }
          }
        });

        ICProductBasicDetailsList = [];
        ICProductSKUToProductBasicDetailsMap.forEach((key, value) {
          ICProductBasicDetailsList.add(value);
        });

        ICProductBasicDetailsStockCount = ICProductBasicDetailsList.length;
        // ICProductBasicDetailsInStockCount = ICProductBasicDetailsInStockList.length;
        // ICProductBasicDetailsOutOfStockCount = ICProductBasicDetailsOutOfStockList.length;
        //
        ICProductBasicDetailsSearchResultList = ICProductBasicDetailsList;
        ICProductBasicDetailsSearchResultsStockCount = ICProductBasicDetailsSearchResultList.length;
        ICProductBasicDetailsSearchResultsInStockCount = ICProductBasicDetailsInStockCount;
        ICProductBasicDetailsSearchResultsOutOfStockCount = ICProductBasicDetailsOutOfStockCount;
        ICProductBasicDetailsSearchResultInStockList = ICProductBasicDetailsInStockList;
        ICProductBasicDetailsSearchResultOutOfStockList = ICProductBasicDetailsOutOfStockList;

        ICProductBasicDetailsSearchResultDisplayList = ICProductBasicDetailsSearchResultList;

        ProductBasicDetailsAvailable = true;
        ProductBasicDetailsLoading = false;
        if(kDebugMode)
        {
          print('StoreSelection -> GetProductBasicDetailsONCE -> Total Stock Count :' + ICProductBasicDetailsStockCount.toString());
          print('StoreSelection -> GetProductBasicDetailsONCE -> In-Stock Count ->' + ICProductBasicDetailsInStockCount.toString());
          print('StoreSelection -> GetProductBasicDetailsONCE -> Out-Of-Stock Count :' + ICProductBasicDetailsOutOfStockCount.toString());
          print('StoreSelection -> GetProductBasicDetailsONCE -> Search Results Total Stock Count :' + ICProductBasicDetailsSearchResultsStockCount.toString());
          print('StoreSelection -> GetProductBasicDetailsONCE -> Search Results In-Stock Count :' + ICProductBasicDetailsSearchResultsInStockCount.toString());
          print('StoreSelection -> GetProductBasicDetailsONCE -> Search Results Out-Of-Stock Count :' + ICProductBasicDetailsSearchResultsOutOfStockCount.toString());
        }
        setState(() {

        });
      }
      else
      {
        ProductBasicDetailsAvailable = false;
        ProductBasicDetailsLoading = false;

        if(kDebugMode)
        {
          print('GetProductBasicDetailsOnce: NO DATA AVAILABLE AT THE SPECIFIED NODE');
        }
      }

    });

  }

  @override
  void initState() {

    super.initState();
    uploadFullProductListToNewStore();
    // getProductCategories();

    // ICProductBasicDetailsStockCount = 0;
    // ICProductBasicDetailsInStockCount = 0;
    // ICProductBasicDetailsOutOfStockCount = 0;
    //
    // ICProductSKUToProductBasicDetailsMap = {};
    // ICProductBarCodeToProductBasicDetailsMap = {};
    // ICProductBasicDetailsSearchResultDisplayList = [];
    // ICProductBasicDetailsSearchResultInStockList = [];
    // ICProductBasicDetailsSearchResultOutOfStockList = [];
    //
    // ICProductBasicDetailsSearchResultsInStockCount = 0;
    // ICProductBasicDetailsSearchResultsOutOfStockCount = 0;
    // ICProductBasicDetailsSearchResultsStockCount = 0;
    //
    // GetProductBasicDetailsONCE();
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
                title: Text('KIRANAWALA',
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


        // getStoreDetails();
        // getFullProductListForStoreONCE();
        // GetProductBasicDetailsONCE();

        storeLoadingSuccessful = true;

        Navigator.push<dynamic>(context,
            MaterialPageRoute<dynamic>(builder: (context) {
              return const HomePageListViewSearch();
            }));

      } else {
        setState(() {
          retrievingProductsNode = false;
          storeLoadingSuccessful = false;
        });
      }
    });
  }

  uploadFullProductListToNewStore(){

    FirebaseDatabase.instance
        .ref()
        .child('Stores')
        .child('Kiranawala')
        .child('KPMart')
        .child('Inventory')
        .child('ProductBasicDetails')
        .remove()
        .then((value){
          print('Stores -> Kiranawala -> KPMart -> Inventory -> ProductBasicDetails removed succesfully');
          FirebaseDatabase.instance
              .ref()
              .child('stores')
              .child('KIRANAWALA_STORE_11')
              .child('products')
              .once()
              .then((databaseEvent) {
        if (databaseEvent != null && databaseEvent.snapshot != null &&
            databaseEvent.snapshot.value != null) {
          imProductSnapshotMap = databaseEvent.snapshot.value as Map;
          print(
              'StoreSelection -> getFullProductListForStoreONCE -> productSnapshotMap -> Size' +
                  imProductSnapshotMap.length.toString());

          imProductSnapshotMap.forEach((key, value) {
            // print(value);
            if (value['title'] != null) {
              FirebaseDatabase.instance
                  .ref()
                  .child('Stores')
                  .child('Kiranawala')
                  .child('KPMart')
                  .child('Inventory')
                  .child('ProductBasicDetails')
                  .child(value['productcode'].toString())
                  .set(<String, dynamic>{
                'BarCode': value['barcode'].toString(),
                'SKU': int.parse(value['productcode'].toString()),
                'Name': value['title'].toString().toUpperCase(),
                'Price': num.parse(value['price'].toString()),
                'Category': value['category'].toString().toUpperCase(),
                'Brand': value['brand'].toString().toUpperCase(),
                'ImageURL':value['imageurl'].toString()
              }).then((value) {
                print('Product Details uploaded successfully');
              });
            }
            else {
              if (kDebugMode) {
                print('Something wrong with Product Details JSON!!');
                print(value);
              }
            }
          });
        }
      });
    }).catchError((onError){
      print('Stores -> Kiranawala -> KPMart -> Inventory -> ProductBasicDetails node does NOT exist');
    });


  }
  getFullProductListForStoreONCE()
  {
    fullProductSnapshotForStoreAvailable = false;
    fullProductSnapshotForStoreLoading = true;
    // List<Future> futures = [];

      stockPositionBarCodeToProductDetailsMap = {};
      stockPositionSKUToProductDetailsMap = {};
      stockPositionBarCodeToProductDetailsMap = {};

      String recentStockOutwardDate = 'N/A';
      String recentStockOutwardTime = 'N/A';
      String recentStockOutwardTimeStamp = 'N/A';
      int recentStockOutwardTimeAsMilliSecondsSinceEpoch = 0;

      num stockInwardTillDate = 0;
      num stockOutwardTillDate = 0;
      String recentStockInwardDate = 'N/A';
      String recentStockInwardTime = 'N/A';
      String recentStockPositionResetDate = 'N/A';
      String recentStockPositionResetTime = 'N/A';
      num recentStockInwardQty = 0;

      print('StoreSelection -> getFullProductListForStoreONCE -> Processing DatabaseEvent');

    DatabaseReference ref = FirebaseDatabase.instance.ref().child('stores/KIRANAWALA_STORE_11/products');

// Get the Stream
    Stream<DatabaseEvent> stream = ref.onValue;

// Subscribe to the stream!
    stream.listen((DatabaseEvent databaseEvent) {
      print('StoreSelection -> getFullProductListForStoreONCE -> Received Update From Store');
      print('Single Product Stock Inward In Progress:' + singleProductStockInwardInProgress.toString());
      print('Single Product Info Update In Progress:' + singleProductInfoUpdateInProgress.toString());
      print('Inventory Manager Single Product Mode  In Progress:' + inventoryManagerSingleProductMode.toString());
      print('Inventory Manager Search Mode In Progress:' + inventoryManagerSearchMode.toString());
      if(!singleProductStockInwardInProgress && !singleProductInfoUpdateInProgress && !inventoryManagerSingleProductMode && !inventoryManagerSearchMode) {
        if (databaseEvent != null && databaseEvent.snapshot != null &&
            databaseEvent.snapshot.value != null) {
          productSnapshotUpdateAvailable = true;
          print(
              'StoreSelection -> getFullProductListForStoreONCE -> Product Snapshot update Available:' +
                  productSnapshotUpdateAvailable.toString());
          // print(databaseEvent.snapshot.value);
          imProductSnapshotMap = databaseEvent.snapshot.value as Map;
          print(
              'StoreSelection -> getFullProductListForStoreONCE -> productSnapshotMap -> Size' +
                  imProductSnapshotMap.length.toString());

          imProductSnapshotList = [];
          imProductCodeToProductBasicDetailsMap = {};
          imProductBarCodeToProductBasicDetailsMap = {};
          imProductBasicDetailsList = [];
          stockPositionBarCodeToProductDetailsMap = {};
          stockPositionSKUToProductDetailsMap = {};

          imProductSnapshotMap.forEach((key, value) {
            // print(value);
            if (value['title'] != null && value['imageurl'] != null) {
              FirebaseDatabase.instance
                      .ref()
                      .child('Stores')
                      .child('KisnaMart')
                      .child('Inventory')
                      .child('ProductBasicDetails')
                      .child(stockPositionProductSearchResult.productSKU.toString())
                      .set(<String, dynamic>{
                    'BarCode': value['barcode'].toString(),
                    'SKU': int.parse(value['productcode'].toString()),
                    'Name': value['title'].toString().toUpperCase(),
                    'Price': num.parse(value['price'].toString()),
                    'Category': value['category'].toString().toUpperCase(),
                    'Brand': value['brand'].toString().toUpperCase(),
                    'ImageURL':value['imageurl'].toString()
                  }).then((value) {
                    print('Product Details uploaded successfully');
                  });
            }
            else {
              if (kDebugMode) {
                print('Something wrong with Product Details JSON!!');
                print(value);
              }

            }
          });

          stockPositionProductDetailsList = [];
          stockPositionSKUToProductDetailsMap.forEach((key, value) {
            stockPositionProductDetailsList.add(value);
          });

          if (kDebugMode) {
            print('Finished Processing Of Full Product Snapshot For Store');
            print('Product Count From Snapshot :' +
                imProductSnapshotList.length.toString());
            print('Product Count From Snapshot :' +
                imProductBarCodeToProductBasicDetailsMap.length.toString());
            print('Product Count After Processing For StockPosition :' +
                stockPositionSKUToProductDetailsMap.length.toString());
          }

          if (HomePageMode) {
            Navigator.push<dynamic>(context,
                MaterialPageRoute<dynamic>(builder: (context) {
                  return const HomePageListViewSearch();
                }));
          }

          // Future.wait<dynamic>(futures).then((List<dynamic> responses) {
          //   // print(responses.length.toString());
          //   responses.forEach((dynamic response) {
          //     // print(response);
          //
          //     DatabaseEvent stockPositionDatabaseEvent = response;
          //     // print(databaseEvent.snapshot.value);
          //     // stockPositionDatabaseEvent snapshot = response.;
          //     if (stockPositionDatabaseEvent.snapshot.value != null) {
          //       Map<dynamic, dynamic> stockPositionSnapshot =
          //       stockPositionDatabaseEvent.snapshot.value as Map;
          //       // print(stockPositionSnapshot);
          //       // print('stockPosition available for SKU' + stockPositionSnapshot['productSKU'].toString());
          //
          //       // print(stockPositionSnapshot);
          //       String recentStockOutwardDate = 'N/A';
          //       String recentStockOutwardTime = 'N/A';
          //       String recentStockOutwardTimeStamp = 'N/A';
          //       int recentStockOutwardTimeAsMilliSecondsSinceEpoch = 0;
          //
          //       num stockInwardTillDate = 0;
          //       num stockOutwardTillDate = 0;
          //       String recentStockInwardDate = 'N/A';
          //       String recentStockInwardTime = 'N/A';
          //       String recentStockPositionResetDate = 'N/A';
          //       String recentStockPositionResetTime = 'N/A';
          //       num recentStockInwardQty = 0;
          //
          //       if (stockPositionSnapshot['stockInwardTillDate'] != null) {
          //         stockInwardTillDate = num.parse(
          //             stockPositionSnapshot['stockInwardTillDate']
          //                 .toString());
          //       }
          //
          //       if (stockPositionSnapshot['stockOutwardTillDate'] != null) {
          //         stockOutwardTillDate =
          //             num.parse(stockPositionSnapshot['stockOutwardTillDate']
          //                 .toString());
          //       }
          //
          //       if (stockPositionSnapshot['recentStockInwardDate'] !=
          //           null) {
          //         recentStockInwardDate =
          //             stockPositionSnapshot['recentStockInwardDate']
          //                 .toString()
          //                 .toUpperCase();
          //       }
          //       if (stockPositionSnapshot['recentStockInwardTime'] !=
          //           null) {
          //         recentStockInwardTime =
          //             stockPositionSnapshot['recentStockInwardTime']
          //                 .toString()
          //                 .toUpperCase();
          //       }
          //       if (stockPositionSnapshot['recentStockPositionResetDate'] !=
          //           null) {
          //         recentStockPositionResetDate =
          //             stockPositionSnapshot['recentStockPositionResetDate']
          //                 .toString()
          //                 .toUpperCase();
          //       }
          //       if (stockPositionSnapshot['recentStockPositionResetTime'] !=
          //           null) {
          //         recentStockPositionResetTime =
          //             stockPositionSnapshot['recentStockPositionResetTime']
          //                 .toString()
          //                 .toUpperCase();
          //       }
          //
          //
          //       if (stockPositionSnapshot['recentStockOutwardDate'] !=
          //           null) {
          //         recentStockOutwardDate =
          //             stockPositionSnapshot['recentStockOutwardDate']
          //                 .toString()
          //                 .toUpperCase();
          //       }
          //
          //       if (stockPositionSnapshot['recentStockOutwardTime'] !=
          //           null) {
          //         recentStockOutwardTime =
          //             stockPositionSnapshot['recentStockOutwardTime']
          //                 .toString()
          //                 .toUpperCase();
          //       }
          //
          //       if (stockPositionSnapshot['recentStockOutwardTimeStamp'] !=
          //           null) {
          //         recentStockOutwardTimeStamp =
          //             stockPositionSnapshot['recentStockOutwardTimeStamp']
          //                 .toString()
          //                 .toUpperCase();
          //       }
          //
          //       if (stockPositionSnapshot['recentStockOutwardTimeAsMilliSecondsSinceEpoch'] !=
          //           null &&
          //           stockPositionSnapshot['recentStockOutwardTimeAsMilliSecondsSinceEpoch'] !=
          //               'N/A') {
          //         recentStockOutwardTimeAsMilliSecondsSinceEpoch =
          //             int.parse(
          //                 stockPositionSnapshot['recentStockOutwardTimeAsMilliSecondsSinceEpoch']
          //                     .toString());
          //       }
          //
          //       if (stockPositionSnapshot['recentStockInwardQty'] !=
          //           null &&
          //           stockPositionSnapshot['recentStockInwardQty'] !=
          //               'N/A') {
          //         recentStockInwardQty =
          //             double.parse(
          //                 stockPositionSnapshot['recentStockInwardQty']
          //                     .toString());
          //       }
          //
          //
          //       if (stockPositionSnapshot['productName'] != null) {
          //         // print(value);
          //         stockPositionProductDetails l_stockPositionProductDetails = stockPositionProductDetails
          //           (
          //             stockPositionSnapshot['productName'],
          //             stockPositionSnapshot['productPrice'],
          //             int.parse(
          //                 stockPositionSnapshot['productSKU'].toString()),
          //             stockPositionSnapshot['productBarCode'],
          //             stockPositionSnapshot['productImageURL'],
          //             stockPositionSnapshot['productCategory'],
          //             stockPositionSnapshot['productBrand'],
          //             recentStockOutwardDate,
          //             recentStockOutwardTime,
          //             recentStockOutwardTimeStamp,
          //             recentStockOutwardTimeAsMilliSecondsSinceEpoch,
          //             stockInwardTillDate,
          //             stockOutwardTillDate,
          //             recentStockInwardDate,
          //             recentStockInwardTime,
          //             recentStockPositionResetDate,
          //             recentStockPositionResetTime,
          //             recentStockInwardQty,
          //             0,
          //             'N/A',
          //             'N/A'
          //         );
          //         // print('StockPositionProductDetails');
          //         // print(l_stockPositionProductDetails.productName);
          //         // print(stockPositionSnapshot['productName']);
          //         stockPositionSKUToProductDetailsMap[int.parse(
          //             stockPositionSnapshot['productSKU'].toString())] =
          //             l_stockPositionProductDetails;
          //         stockPositionBarCodeToProductDetailsMap[stockPositionSnapshot['productBarCode']
          //             .toString()] = l_stockPositionProductDetails;
          //         // print(stockPositionSKUToProductDetailsMap.length.toString());
          //       }
          //     }
          //   });
          //   if (kDebugMode) {
          //     print('All Products retrieved from Stock Position Node');
          //     print('Product Count with Stock Position :' +
          //         stockPositionSKUToProductDetailsMap.length.toString());
          //   }
          //   stockPositionProductDetailsList = [];
          //   stockPositionSKUToProductDetailsMap.forEach((key, value) {
          //     stockPositionProductDetailsList.add(value);
          //   });
          //
          //   // stockPositionProductDetailsList.forEach((element) {
          //   //   stockPositionProductSearchResult = element;
          //   //   FirebaseDatabase.instance
          //   //       .ref()
          //   //       .child('Stores')
          //   //       .child('KisnaMart')
          //   //       .child('Inventory')
          //   //       .child('ProductBasicDetails')
          //   //       .child(stockPositionProductSearchResult.productSKU.toString())
          //   //       .set(<String, dynamic>{
          //   //     'BarCode': stockPositionProductSearchResult
          //   //         .productBarCode.toString(),
          //   //     'SKU': stockPositionProductSearchResult.productSKU,
          //   //     'Name': stockPositionProductSearchResult
          //   //         .productName.toUpperCase(),
          //   //     'Price': num.parse(stockPositionProductSearchResult
          //   //         .productPrice.toString()),
          //   //     'Category': stockPositionProductSearchResult.productCategory.toString().toUpperCase(),
          //   //     'Brand': stockPositionProductSearchResult
          //   //         .productBrand.toUpperCase(),
          //   //     'ImageURL': stockPositionProductSearchResult
          //   //         .productImageURL,
          //   //     'Availability':'OUT-OF-STOCK'
          //   //   }).then((value) {
          //   //     print('Product Details uploaded successfully');
          //   //   });
          //   // });
          //
          //   Navigator.push<dynamic>(context,
          //       MaterialPageRoute<dynamic>(builder: (context) {
          //         return const HomePageListViewSearch();
          //       }));
          // });
        }
        else {
          if (!singleProductStockInwardInProgress) {
            setState(() {
              imProductSnapshotListAvailable = true;
              imProductSnapshotListLoading = false;
            });
          }
        }
      }
      });


  }

  void getStoreDetails() {
    if (kDebugMode) {
      print('getStoreDetails:');
    }
    retrievingStoreDetails = true;
    FirebaseDatabase.instance
        .ref()
        .child('stores')
        .child('KIRANAWALA_STORE_11')
        .child('storeDetails')
        .once()
        .then((databaseEvent) {
      if (databaseEvent.snapshot.value != null) {
        Map<dynamic, dynamic> storeDetailsMap = databaseEvent.snapshot.value as Map;
        // selectedStoreDetails = StoreDetails(
            // storeDetailsMap['storeName'].toString(),
            // storeDetailsMap['storeContactNumber'].toString(),
            // storeDetailsMap['storeAddress'].toString(),
            // storeDetailsMap['storeLocality'].toString(),
            // storeDetailsMap['storePINCode'].toString(),
            // storeDetailsMap['storeGST'].toString(),
            // storeDetailsMap['storeFSSAI'].toString(),
            // double.parse(storeDetailsMap['storeMinimumOrderValue'].toString()),
            // 'N/A',
            // int.parse(storeDetailsMap['displayPosition'].toString()));

            selectedStoreDetails = StoreDetails(
                'KIRANAWALA',
                '789 37 040 37',
                '1-111/2/2/2, POLICE BATALLION ROAD',
                'KONDAPUR',
                '500084',
                '36EZDPR0893E1Z4',
                '0123456789',
                1000,
                'KIRANAWALA_STORE_11',
                1);
      } else {
        selectedStoreDetails = StoreDetails(
            'KIRANAWALA',
            '789 37 040 37',
            '1-111/2/2/2, POLICE BATALLION ROAD',
            'KONDAPUR',
            '500084',
            '36EZDPR0893E1Z4',
            '0123456789',
            1000,
            'KIRANAWALA_STORE_11',
            1);
      }
      setState(() {
        retrievingStoreDetails = false;
      });
    });
  }

  void getProductsFromStore() {
    print('getProductsFromStore:');
    retrievingProductsNode = true;
    categoryProductListMap = {};
    categoryProductNameMap = {};
    allProducts = [];
    productMap = {};
    productNames = [];

    categoryNameCategoryDetailsMap.forEach((dynamic key, dynamic value) {
      categoryProductsAvailable[key] = false;
    });

    List<Future> futures = [];
    storeLoadingSuccessful = true;
    retrievingProductsNode = false;

    homeCategories.forEach((homeCategory){
      // print('homeCategories');
      print('Adding Category to the Futures List' + homeCategory['categoryName']);
      futures.add(FirebaseDatabase.instance
          .ref()
          .child('stores')
          .child('KIRANAWALA_STORE_11')
          .child('products')
          .orderByChild('category')
          .equalTo(homeCategory['categoryName'])
          .once());
    });


    productCategories.forEach((String category) {
      // productsForCategory.clear();
      print('Adding Category to the Futures List : ' + category);
      futures.add(FirebaseDatabase.instance
          .ref()
          .child('stores')
          .child('KIRANAWALA_STORE_11')
          .child('products')
          .orderByChild('category')
          .equalTo(category)
          .once());
    });

    futures.add(FirebaseDatabase.instance
        .ref()
        .child('stores')
        .child('KIRANAWALA_STORE_11')
        .child('products')
        .orderByChild('category')
        .equalTo('POWDERED SPICES')
        .once());
    Future.wait<dynamic>(futures).then((List<dynamic> responses) {
      responses.forEach((dynamic response) {
        // print(response);
        String category = '';
        DatabaseEvent databaseEvent = response;
        // print(databaseEvent.snapshot.value);
        // DataSnapshot snapshot = response.;
        if (databaseEvent.snapshot.value != null) {
          Map<dynamic, dynamic> values = databaseEvent.snapshot.value as Map;
          List<imProductBasicDetails> prodsForCategory = <imProductBasicDetails>[];
          Map<String, ProductDetails> prodCodeProdDetailsMap = {};
          Map<int,imProductBasicDetails> productMapForCategory = {};
          // print(values);

          // Map<String?, dynamic> databaseEventSnapshotMap = databaseEvent.snapshot.value as Map<String?, dynamic>;
          // print(databaseEventSnapshotMap);
          // print(databaseEventSnapshotMap.length.toString());
          imProductSnapshotList = [];
          values.forEach((key, value) {
            if (value['title'] != null && value['imageurl'] != null ) {
              // print(value);
              imProductSnapshotList.add(value);
              imProductSnapshotMap[int.parse(value['productcode'].toString())] =
                  value;
              String recentStockOutwardDate = 'N/A';
              String recentStockOutwardTime = 'N/A';
              String recentStockOutwardTimeStamp = 'N/A';
              String recentStockOutwardTimeAsMilliSecondsSinceEpoch = 'N/A';
              String productStatus = 'N/A';
              String productOnlineStatus = 'N/A';
              String productParentStore = 'N/A';
              String productCreationTimeStamp = 'N/A';
              String productRecentAccessTimeStamp = 'N/A';

              if(value['recentStockOutwardDate'] != null)
                recentStockOutwardDate = value['recentStockOutwardDate'];

              if(value['recentStockOutwardTime'] != null)
                {
                  recentStockOutwardTime = value['recentStockOutwardTime'].toString();
                }

              if(value['status'] != null) {
                productStatus =
                value['status'].toString();
              }
              if(value['onlineStatus'] != null) {
                productOnlineStatus =
                    value['onlineStatus'].toString();
              }

              if(value['parentStore'] != null) {
                productStatus =
                    value['parentStore'].toString();
              }

              if(value['creationTimeStamp'] != null) {
                productCreationTimeStamp =
                    value['creationTimeStamp'].toString();
              }

              if(value['recentStockOutwardTimeStamp'] != null) {
                recentStockOutwardTimeStamp =
                    value['recentStockOutwardTimeStamp'].toString();
              }

              if(value['recentStockOutwardTimeAsMilliSecondsSinceEpoch'] != null) {
                recentStockOutwardTimeAsMilliSecondsSinceEpoch =
                value['recentStockOutwardTimeAsMilliSecondsSinceEpoch'].toString();
              }

              if(value['recentAccessTimeStamp'] != null) {
                productRecentAccessTimeStamp =
                    value['recentAccessTimeStamp'].toString();
              }

              imProductCodeToProductBasicDetailsMap[int.parse(
                  value['productcode'].toString())] =
                  imProductBasicDetails(
                          value['title'],
                          value['price'],
                          value['productcode'],
                          value['barcode'],
                          value['imageurl'],
                          value['category'],
                          value['brand'],
                          productStatus,
                          productOnlineStatus,
                          productParentStore,
                          productCreationTimeStamp,
                          recentStockOutwardDate,
                          recentStockOutwardTime,
                          recentStockOutwardTimeStamp,
                          recentStockOutwardTimeAsMilliSecondsSinceEpoch,
                      productRecentAccessTimeStamp
                      );

              imProductBarCodeToProductBasicDetailsMap[value['barcode']
                  .toString()] =
                  imProductBasicDetails(
                          value['title'],
                          value['price'],
                          value['productcode'],
                          value['barcode'],
                          value['imageurl'],
                          value['category'],
                          value['brand'],
                      productStatus,
                      productOnlineStatus,
                      productParentStore,
                      productCreationTimeStamp,
                      recentStockOutwardDate,
                      recentStockOutwardTime,
                      recentStockOutwardTimeStamp,
                      recentStockOutwardTimeAsMilliSecondsSinceEpoch,
                      productRecentAccessTimeStamp);

              imProductBasicDetailsList.add(
                  imProductBasicDetails(
                      value['title'],
                      value['price'],
                      value['productcode'],
                      value['barcode'],
                      value['imageurl'],
                      value['category'],
                      value['brand'],
                      productStatus,
                      productOnlineStatus,
                      productParentStore,
                      productCreationTimeStamp,
                      recentStockOutwardDate,
                      recentStockOutwardTime,
                      recentStockOutwardTimeStamp,
                      recentStockOutwardTimeAsMilliSecondsSinceEpoch,
                      productRecentAccessTimeStamp
                  ));

              // values.forEach((dynamic key, dynamic values) {
                category = value['category'].toString();
                // print(category);
              //   print(values);
              //   if (values['productcode'].runtimeType.toString() == 'String') {
              //     if (values['price'].runtimeType.toString() == 'String') {
              //       allProducts.add(ProductDetails(
              //           values['title'],
              //           double.parse(values['price'].toString()),
              //           values['productcode'],
              //           values['barcode'],
              //           values['imageurl']));
              //
              //       productMap[values['productcode']] = ProductDetails(
              //           values['title'],
              //           double.parse(values['price'].toString()),
              //           values['productcode'],
              //           values['barcode'],
              //           values['imageurl']);
              //
              //       productNames.add(values['title']);
              //
              //       prodsForCategory.add(ProductDetails(
              //           values['title'],
              //           double.parse(values['price'].toString()),
              //           values['productcode'],
              //           values['barcode'],
              //           values['imageurl']));
              //       prodCodeProdDetailsMap[values['productcode']] =
              //           ProductDetails(
              //               values['title'],
              //               double.parse(values['price'].toString()),
              //               values['productcode'],
              //               values['barcode'],
              //               values['imageurl']);
              //     } else {
              //       allProducts.add(ProductDetails(
              //           values['title'],
              //           values['price'],
              //           values['productcode'],
              //           values['barcode'],
              //           values['imageurl']));
              //       productNames.add(values['title']);
              //
              //       productMap[values['productcode']] = ProductDetails(
              //           values['title'],
              //           values['price'],
              //           values['productcode'],
              //           values['barcode'],
              //           values['imageurl']);
              //
              productMapForCategory[int.parse(value['productcode'].toString())] = imProductBasicDetails(
                  value['title'],
                  value['price'],
                  value['productcode'],
                  value['barcode'],
                  value['imageurl'],
                  value['category'],
                  value['brand'],
                  productStatus,
                  productOnlineStatus,
                  productParentStore,
                  productCreationTimeStamp,
                  recentStockOutwardDate,
                  recentStockOutwardTime,
                  recentStockOutwardTimeStamp,
                  recentStockOutwardTimeAsMilliSecondsSinceEpoch,
                  productRecentAccessTimeStamp
              );
                    // prodsForCategory.add(  imProductBasicDetails(
                    //     value['title'],
                    //     value['price'],
                    //     value['productcode'],
                    //     value['barcode'],
                    //     value['imageurl'],
                    //     value['category'],
                    //     value['brand'],
                    //     productStatus,
                    //     productParentStore,
                    //     productCreationTimeStamp,
                    //     recentStockOutwardDate,
                    //     recentStockOutwardTime,
                    //     recentStockOutwardTimeStamp,
                    //     recentStockOutwardTimeAsMilliSecondsSinceEpoch
                    // ));

                    

              //       prodCodeProdDetailsMap[values['productcode']] =
              //           ProductDetails(
              //               values['title'],
              //               values['price'],
              //               values['productcode'],
              //               values['barcode'],
              //               values['imageurl']);
              //     }
              //   } else {
              //     if (values['price'].runtimeType.toString() == 'String') {
              //       allProducts.add(ProductDetails(
              //           values['title'],
              //           double.parse(values['price'].toString()),
              //           values['productcode'].toString(),
              //           values['barcode'],
              //           values['imageurl']));
              //
              //       productNames.add(values['title']);
              //
              //       productMap[values['productcode'].toString()] =
              //           ProductDetails(
              //               values['title'],
              //               double.parse(values['price'].toString()),
              //               values['productcode'].toString(),
              //               values['barcode'],
              //               values['imageurl']);
              //
              //       prodsForCategory.add(ProductDetails(
              //           values['title'],
              //           double.parse(values['price'].toString()),
              //           values['productcode'].toString(),
              //           values['barcode'],
              //           values['imageurl']));
              //       prodCodeProdDetailsMap[values['productcode'].toString()] =
              //           ProductDetails(
              //               values['title'],
              //               double.parse(values['price'].toString()),
              //               values['productcode'].toString(),
              //               values['barcode'],
              //               values['imageurl']);
              //     } else {
              //       allProducts.add(ProductDetails(
              //           values['title'],
              //           values['price'],
              //           values['productcode'].toString(),
              //           values['barcode'],
              //           values['imageurl']));
              //
              //       productMap[values['productcode'].toString()] =
              //           ProductDetails(
              //               values['title'],
              //               values['price'],
              //               values['productcode'].toString(),
              //               values['barcode'],
              //               values['imageurl']);
              //
              //       productNames.add(values['title']);
              //
              //       prodsForCategory.add(ProductDetails(
              //           values['title'],
              //           values['price'],
              //           values['productcode'].toString(),
              //           values['barcode'],
              //           values['imageurl']));
              //       prodCodeProdDetailsMap[values['productcode'].toString()] =
              //           ProductDetails(
              //               values['title'],
              //               values['price'],
              //               values['productcode'].toString(),
              //               values['barcode'],
              //               values['imageurl']);
              //     }
              //   }
              //   categoryProductsAvailable[category] = true;

              //   categoryProductNameMap[category] = prodCodeProdDetailsMap;
              // });
            }
          });
          categoryProductListMap[category] = prodsForCategory;
          categoryNameToProductMapForCategory[category] = productMapForCategory;
        }
      });
      print(
          'Total No. Of. Retrieved Products:' + imProductBasicDetailsList.length.toString());

      // getStoreDetails();

      // storeLoadingSuccessful = true;
      // retrievingProductsNode = false;

//       Navigator.push<dynamic>(context,
// //          MaterialPageRoute<dynamic>(builder: (context) {
// //        return LandingPage();
//           MaterialPageRoute<dynamic>(builder: (context){
//             return const HomePageListViewSearch();
//       }));
//       setState(() {
//         storeLoadingSuccessful = true;
//         retrievingProductsNode = false;
//       });
    });
  }
}
