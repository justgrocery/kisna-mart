import 'dart:async';
import 'package:ansimart/point-of-sale-android-ver1.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:ansimart/add-grn-step-1.dart';
import 'package:ansimart/add-payment.dart';
import 'package:ansimart/algolia-product-name-lookup-standalone.dart';
import 'package:ansimart/inventory-cleaner.dart';
import 'package:ansimart/inventory-manager-text-based-product-lookup.dart';
import 'package:ansimart/inventory-manager.dart';
import 'package:ansimart/point-of-sale-2.dart';
import 'package:ansimart/point-of-sale/barcode-scanner.dart';
import 'package:ansimart/retrieve-and-show-stock-inward-for-supplier.dart';
import 'package:ansimart/select-supplier-and-show-stock-inwards.dart';
import 'package:ansimart/show-daily-payments.dart';
import 'package:ansimart/show-invoices-request-customer-mobile-number.dart';
import 'package:ansimart/store-admin-show-store-product-categories.dart';
import 'package:ansimart/stock-outward-between-dates.dart';
import 'package:ansimart/store-admin.dart';
import 'package:ansimart/text-based-product-lookup.dart';
import 'package:ansimart/retrieve-and-show-barcode-results.dart';
import 'package:ansimart/retrieve-and-show-stock-inward-for-date-standalone2.dart';
import 'package:ansimart/show-all-categories.dart';
import 'package:ansimart/show-product-details.dart';
import 'package:ansimart/show-stock-inward-invoices.dart';
import 'package:whatsapp/whatsapp.dart';
import 'add-product-request-barcode.dart';
import 'main.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:intl/intl.dart';

import 'online-store-home.dart';
import 'online-store-product-lookup.dart';
import 'online-store-show-cart.dart';
import 'online-store-show-store-product-categories.dart';


class OnlineStoreHomePageCategories extends StatefulWidget {

 final String title = "KIRANAWALA";

  const OnlineStoreHomePageCategories({super.key});

  @override
  _OnlineStoreHomePageCategoriesState createState() => _OnlineStoreHomePageCategoriesState();
}

class _OnlineStoreHomePageCategoriesState extends State<OnlineStoreHomePageCategories> {
  _OnlineStoreHomePageCategoriesState() : super();

  final GlobalKey<ScaffoldState> _key = GlobalKey();
  WhatsApp whatsapp = WhatsApp();
  int phoneNumber = 919849494143;

  subscribeForLiveStream()
  {
    print('HomePageListViewSearch -> subscribeForLiveStream -> productSnapshotUpdateAvailable ->'+ productSnapshotUpdateAvailable.toString());

    setState(() {
      imProductSnapshotListAvailable = false;
      imProductSnapshotListLoading = true;
    });


    DatabaseReference ref = FirebaseDatabase.instance.ref(
        'stores/KIRANAWALA_STORE_11/products');

// Get the Stream
    Stream<DatabaseEvent> stream = ref.onValue;

// Subscribe to the stream!
    stream.listen((DatabaseEvent databaseEvent) {
      // print('Event Type: ${databaseEvent.type}'); // DatabaseEventType.value;
      // print('Snapshot: ${databaseEvent.snapshot}'); // DataSnapshot
      // print(databaseEvent);

      print('HomePageListViewSearch -> subscribeForLiveStream -> Product Update In Progress' + productUpdateInProgress.toString());
      if(!productUpdateInProgress) {
        print('HomePageListViewSearch -> subscribeForLiveStream -> Processing DatabaseEvent');
        if (databaseEvent != null && databaseEvent.snapshot.value != null) {
          productSnapshotUpdateAvailable = true;
          print('HomePageListViewSearch -> subscribeForLiveStream -> Product Snapshot update Available:' +
              productSnapshotUpdateAvailable.toString());
          // print(databaseEvent.snapshot.value);
          imProductSnapshotMap = databaseEvent.snapshot.value as Map;
          print('HomePageListViewSearch -> subscribeForLiveStream -> productSnapshotMap -> Size' +
              imProductSnapshotMap.length.toString());

          imProductSnapshotList = [];
          imProductSnapshotMap.forEach((key, value) {
            if (value['title'] != null && value['imageurl'] != null) {
              // print(value);
              imProductSnapshotList.add(value);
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
                      'N/A',
                      'N/A',
                      'N/A',
                      'N/A',
                      'N/A',
                      'N/A',
                      'N/A',
                      'N/A',
                      'N/A'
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
                      'N/A',
                      'N/A',
                      'N/A',
                      'N/A',
                      'N/A',
                      'N/A',
                      'N/A',
                      'N/A',
                      'N/A'
                  );

              imProductBasicDetailsList.add(
                  imProductBasicDetails(
                      value['title'],
                      value['price'],
                      value['productcode'],
                      value['barcode'],
                      value['imageurl'],
                      value['category'],
                      value['brand'],
                      'N/A',
                      'N/A',
                      'N/A',
                      'N/A',
                      'N/A',
                      'N/A',
                      'N/A',
                      'N/A',
                      'N/A'
                  ));
            }
            else {
              // print('Something wrong with Product Details JSON!!');
              // print(value);
            }
          });
          print('HomePageListViewSearch -> subscribeForLiveStream -> ProductSnapshotList -> Size ->' + imProductSnapshotList.length.toString());
          setState(() {
            imProductSnapshotListAvailable = true;
            imProductSnapshotListLoading = false;
          });
        }
        else {
          setState(() {
            imProductSnapshotListAvailable = true;
            imProductSnapshotListLoading = false;
          });
        }
      }
    });
  }

  @override
  void initState() {
    super.initState();
    productSnapshotUpdateAvailable = true;
    // getFullProductListForStore();
    // print('HomePageListViewSearch -> initState -> Retrieving Product Snapshot -> Initiated');

  //   FirebaseDatabase.instance.ref().child('stores/KIRANAWALA_STORE_11/products').once().then((DatabaseEvent databaseEvent){
  //     // print(databaseEvent.snapshot.value);
  //     Map<String, dynamic> databaseEventSnapshotMap = databaseEvent.snapshot.value as Map<String, dynamic>;
  //     // print(databaseEventSnapshotMap);
  //     print(databaseEventSnapshotMap.length.toString());
  //     imProductSnapshotList = [];
  //     databaseEventSnapshotMap.forEach((key, value) {
  //       if(value['title'] != null && value['imageurl'] != null)
  //       {
  //         // print(value);
  //         imProductSnapshotList.add(value);
  //         imProductSnapshotMap[int.parse(value['productcode'].toString())] = value;
  //         imProductCodeToProductBasicDetailsMap[int.parse(value['productcode'].toString())] =
  //             imProductBasicDetails(
  //                 value['title'],
  //                 value['price'],
  //                 value['productcode'],
  //                 value['barcode'],
  //                 value['imageurl'],
  //                 value['category'],
  //                 value['brand'],
  //                 'N/A',
  //                 'N/A',
  //                 'N/A');
  //
  //         imProductBarCodeToProductBasicDetailsMap[value['barcode'].toString()] =
  //             imProductBasicDetails(
  //                 value['title'],
  //                 value['price'],
  //                 value['productcode'],
  //                 value['barcode'],
  //                 value['imageurl'],
  //                 value['category'],
  //                 value['brand'],
  //                 'N/A',
  //                 'N/A',
  //                 'N/A');
  //
  //         imProductBasicDetailsList.add(
  //             imProductBasicDetails(
  //                 value['title'],8906071532049

  //                 value['price'],
  //                 value['productcode'],
  //                 value['barcode'],
  //                 value['imageurl'],
  //                 value['category'],
  //                 value['brand'],
  //                 'N/A',
  //                 'N/A',
  //                 'N/A'));
  //       }
  //       else
  //       {
  //         // print('Something wrong with Product Details JSON!!');
  //         // print(value);
  //       }
  //      });
  //
  //     print('HomePageListViewSearch -> initState -> Retrieving Product Snapshot - Completed');
  //     print('Product Snapshot List Size:' + imProductSnapshotList.length.toString());
  //     print('Product Basic Deails List Size:' + imProductBasicDetailsList.length.toString());
  //
  //     setState(() {
  //       productSnapshotUpdateAvailable = true;
  //     });
  // });
}

  Future getBarCode() async {
    print('HomePageListViewSearch -> getBarCode');

    setState(() {
      searchingBarCode = true;
      imBarCodeSearchResults = <imProductBasicDetails>[];
      imBarCodeSearchResultsMap = <int, imProductBasicDetails>{};
    });

    Navigator.of(context).push<dynamic>(
        MaterialPageRoute<dynamic>(builder: (BuildContext context) {
          return const AddProductRequestBarCode();
        })).then((dynamic value){
          if(value != null) {
            imBarCodeToSearch = value.toString();
            if (kDebugMode) {
              print(imBarCodeToSearch);
            }
            if (imBarCodeToSearch.isNotEmpty) {
              Navigator.of(context).pop();
              Navigator.push<dynamic>(context,
                  MaterialPageRoute<dynamic>(builder: (BuildContext context) {
                    return const RetrieveAndShowBarCodeResults();
                  }));
            }
            else {
              setState(() {
                imRetrievingProductDetails = false;
                Navigator.of(context).pop();
              });
            }
          }
            });
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
    return WillPopScope(
      onWillPop: ()async {
        return false;
      },
      child: Scaffold(
        key: _key,
        appBar: AppBar(
          automaticallyImplyLeading: false,
          centerTitle: true,
          title: const Text('ONLINE STORE',
                style: TextStyle(
                    fontFamily: 'Montserrat',
                    fontWeight: FontWeight.bold,
                    color:Colors.black
                ),
          ),

          actions: <Widget>[
            InkWell(
              onTap: (){
                _key.currentState!.openDrawer();
              },
              child: const Icon(
                Icons.menu,
              ),
            ),
            // IconButton(
            //   tooltip: 'Search',
            //   icon: const Icon(Icons.menu),
            //   onPressed: () {
            //     // Navigator.of(context).pop();
            //     // Navigator.of(context).push<dynamic>(MaterialPageRoute<dynamic>(
            //     //     builder:(BuildContext context){
            //     //       return const ScanRetrieveAndShowBarCodeResults();                                                                                                                                                                                                             const ScanRetrieveAndShowBarCodeResults();
            //     //     })
            //     // );
            //     Navigator.of(context).push<dynamic>(MaterialPageRoute<dynamic>(builder:(BuildContext context){
            //       return const BarCodeScanner();
            //     })).then((dynamic value){
            //       if (kDebugMode) {
            //         print(value);
            //         print(value.rawContent);
            //       }
            //       if(value.type != ResultType.Error)
            //       {
            //           barCodeToSearch = value.rawContent;
            //           Navigator.push<dynamic>(context,
            //               MaterialPageRoute<dynamic>(builder: (BuildContext context) {
            //                 return const RetrieveAndShowBarCodeResults();
            //               }));
            //       }
            //       else
            //       {
            //         setState(() {
            //           retrievingProductDetails = false;
            //           Navigator.of(context).pop();
            //         });
            //       }
            //     });
            //   }
            // ),
            // IconButton(
            //     tooltip: 'Search',
            //     icon: const Icon(Icons.edit_rounded),
            //     onPressed: () {
            //       // Navigator.of(context).pop();
            //       // Navigator.of(context).push<dynamic>(MaterialPageRoute<dynamic>(
            //       //     builder:(BuildContext context){
            //       //       return const ScanRetrieveAndShowBarCodeResults();                                                                                                                                                                                                             const ScanRetrieveAndShowBarCodeResults();
            //       //     })
            //       // );
            //       Navigator.of(context).push<dynamic>(
            //           MaterialPageRoute<dynamic>(builder: (BuildContext context) {
            //             return const AddProductRequestBarCode();
            //           })).then((dynamic value){
            //         if (kDebugMode) {
            //           print(value);
            //         }
            //         barCodeToSearch = value;
            //         if(barCodeToSearch.isNotEmpty)
            //         {
            //           Navigator.push<dynamic>(context,
            //               MaterialPageRoute<dynamic>(builder: (BuildContext context) {
            //                 return const RetrieveAndShowBarCodeResults();
            //               }));
            //         }
            //         else
            //         {
            //           setState(() {
            //             retrievingProductDetails = false;
            //             Navigator.of(context).pop();
            //           });
            //         }
            //       });
            //     }
            // ),
          IconButton(
              tooltip: 'Search',
              icon: const Icon(Icons.search),
              onPressed: () {
                imProductFound = false;
                HomePageMode = false;
                InventoryManagerMode = true;
                PointOfSaleMode = false;
                Navigator.of(context).pop(null);
                Navigator.of(context).push<dynamic>(
                    MaterialPageRoute(builder: (BuildContext context) {
                      return OnlineStoreProductLookup(title: 'KIRANAWALA');
                    }
                    ));
              }
          ),
            IconButton(
                tooltip: 'Cart',
                icon: const Icon(Icons.shopping_cart_rounded),
                onPressed: () {
                  Navigator.of(context).pop(null);
                  Navigator.of(context).push<dynamic>(
                      MaterialPageRoute(builder: (BuildContext context) {
                        return OnlineStoreShowCart();
                      }
                      ));
                }
            ),
          ],
        ),
        body: Column(
          children: <Widget>[
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                  alignment: Alignment.centerLeft,
                  child: const Text(
                    'CATEGORIES',
                    style: TextStyle(
                        color: Colors.black,
                        fontFamily: "Montserrat",
                        fontWeight: FontWeight.bold,
                        fontSize: 12.0),
                  )),
            ),
            Container(
              child: OnlineStoreShowProductCategories(),
            ),
          ],
        ),
        // bottomNavigationBar: BottomNavigationBar(
        //   type: BottomNavigationBarType.fixed,
        //   unselectedItemColor: Colors.white,
        //   backgroundColor: Colors.blue,
        //   selectedItemColor: Colors.white,
        //   items: const [
        //     BottomNavigationBarItem(
        //       icon: Icon(Icons.barcode_reader, color: Colors.white),
        //       label: 'SCAN BARCODE',
        //     ),
        //     BottomNavigationBarItem(
        //       icon: Icon(Icons.edit_note, color: Colors.white),
        //       label: 'ENTER BARCODE',
        //     ),
        //     BottomNavigationBarItem(
        //       icon: Icon(Icons.text_snippet_outlined, color: Colors.white),
        //       label: 'TEXT SEARCH',
        //     ),
        //     BottomNavigationBarItem(
        //       icon: Icon(Icons.home_outlined, color: Colors.white),
        //         label: 'HOME',
        //     ),
        //   ],
        //   onTap: (index) {
        //     switch (index) {
        //       case 0:
        //               retrievingProductDetails = false;
        //               Navigator.of(context).push<dynamic>(MaterialPageRoute<dynamic>(builder:(BuildContext context){
        //                 return const BarCodeScanner();
        //               })).then((dynamic value){
        //                   print('BarCodeScanner Result:');
        //                   print(value.toString());
        //                   imBarCodeToSearch = value;
        //
        //                   print(imBarCodeToSearch);
        //                   if(imBarCodeToSearch.isNotEmpty)
        //                   {
        //                     Navigator.push<dynamic>(context,
        //                         MaterialPageRoute<dynamic>(builder: (BuildContext context) {
        //                           return const RetrieveAndShowBarCodeResults();
        //                         }));
        //                   }
        //                   else
        //                   {
        //                     setState(() {
        //                       retrievingProductDetails = false;
        //                       Navigator.of(context).pop();
        //                     });
        //                   }
        //
        //               }).catchError((onError){
        //                 if(kDebugMode) {
        //                   print('Barcode scan returned nothing!!');
        //                   setState(() {
        //                     retrievingProductDetails = false;
        //                   });
        //                 }
        //               });
        //               break;
        //       case 1:
        //         // getBarCode();
        //       Navigator.of(context).pop(null);
        //         Navigator.push<dynamic>(context,
        //             MaterialPageRoute<dynamic>(builder: (BuildContext context) {
        //               return const InventoryManager();
        //             }));;
        //         break;
        //       case 2:
        //         break;
        //       case 3:
        //         break;
        //     }
        //   },
        // ),
      ),
    );
  }
}

