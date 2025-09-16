import 'dart:core';

import 'package:flutter/material.dart';
import 'package:ansimart/show-category-products-2.dart';
import 'package:ansimart/main.dart';
import 'package:firebase_database/firebase_database.dart';

class ShowAllCategories extends StatefulWidget {
  @override
  _ShowAllCategoriesState createState() => _ShowAllCategoriesState();
}

class _ShowAllCategoriesState extends State<ShowAllCategories> {   

  @override
  Widget build(BuildContext context) {
    if (!storeLoadingSuccessful) return Container(
        color: Colors.white,
        child: Dialog(
          child: new Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              new CircularProgressIndicator(),
              new Text("Loading Store...."),
            ],
          ),
        ),
      );
    return Expanded(
      child: ListView.builder(
          itemCount: homeCategories.length,
          itemBuilder: (context, index) {
            List<String> subcategories = [];


            homeCategories[index]['subCategories'].forEach((dynamic entry) {
              subcategories.add(entry['categoryName'].toString());
            });
            return buildHomeCategoryWidget(
                context, homeCategories[index]['displayName'], subcategories);
          }),
    );
  }
  Widget buildSubCategoryWidget(
    BuildContext context, List<String> subcategories) {

  return ListView.builder(
    scrollDirection: Axis.horizontal,
    itemCount: subcategories.length,
    itemBuilder: (context, index) {
      return InkWell(
        onTap: ()
      {
        categorySelected = subcategories[index];

        print('Retrieving products for Category: ' + categorySelected);
        List<Future> futures = [];
        futures.add(FirebaseDatabase.instance
            .ref()
            .child('stores')
            .child('KIRANAWALA_STORE_11')
            .child('products')
            .orderByChild('category')
            .equalTo(categorySelected)
            .once());
        Future.wait<dynamic>(futures).then((List<dynamic> responses) {
          responses.forEach((dynamic response) {
            // print(response);
            String category = '';
            DatabaseEvent databaseEvent = response;
            // print(databaseEvent.snapshot.value);
            // D  ataSnapshot snapshot = response.;
            if (databaseEvent.snapshot.value != null) {
              Map<dynamic, dynamic> values = databaseEvent.snapshot
                  .value as Map;
              List<imProductBasicDetails> prodsForCategory = <
                  imProductBasicDetails>[];
              Map<String, ProductDetails> prodCodeProdDetailsMap = {};
              productMapForCategory = {};
              // print(values);

              // Map<String?, dynamic> databaseEventSnapshotMap = databaseEvent.snapshot.value as Map<String?, dynamic>;
              // print(databaseEventSnapshotMap);
              // print(databaseEventSnapshotMap.length.toString());
              imProductSnapshotList = [];
              values.forEach((key, value) {
                if (value['title'] != null && value['imageurl'] != null) {
                  // print(value);
                  imProductSnapshotList.add(value);
                  imProductSnapshotMap[int.parse(
                      value['productcode'].toString())] =
                      value;
                  String recentStockOutwardDate = 'N/A';
                  String recentStockOutwardTime = 'N/A';
                  String recentStockOutwardTimeStamp = 'N/A';
                  String recentStockOutwardTimeAsMilliSecondsSinceEpoch = 'N/A';
                  String productStatus = 'N/A';
                  String productOnlineStatus = 'N/A';
                  String productParentStore = 'N/A';
                  String productCreationTimeStamp = 'N/A';
                  num recentStockInwardQty = 0;
                  String productRecentAccessTimeStamp = 'N/A';

                  if (value['recentStockOutwardDate'] != null)
                    recentStockOutwardDate = value['recentStockOutwardDate'];

                  if (value['recentStockOutwardTime'] != null) {
                    recentStockOutwardTime =
                        value['recentStockOutwardTime'].toString();
                  }

                  if (value['status'] != null) {
                    productStatus =
                        value['status'].toString();
                  }

                  if (value['onlineStatus'] != null) {
                    productOnlineStatus =
                        value['onlineStatus'].toString();
                  }

                  if (value['parentStore'] != null) {
                    productStatus =
                        value['parentStore'].toString();
                  }

                  if (value['creationTimeStamp'] != null) {
                    productCreationTimeStamp =
                        value['creationTimeStamp'].toString();
                  }

                  if (value['recentStockOutwardTimeStamp'] != null) {
                    recentStockOutwardTimeStamp =
                        value['recentStockOutwardTimeStamp'].toString();
                  }

                  if (value['recentStockOutwardTimeAsMilliSecondsSinceEpoch'] !=
                      null) {
                    recentStockOutwardTimeAsMilliSecondsSinceEpoch =
                        value['recentStockOutwardTimeAsMilliSecondsSinceEpoch']
                            .toString();
                  }

                  if (value['recentStockInwardQty'] !=
                      null) {
                    recentStockInwardQty =
                       num.parse(value['recentStockInwardQty']
                            .toString());
                  }

                  if (value['recentAccessTimeStamp'] !=
                      null) {
                    productRecentAccessTimeStamp =
                        value['recentAccessTimeStamp']
                            .toString();
                  }





                  prodsForCategory.add(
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

                  category = value['category'].toString();


                  productMapForCategory[int.parse(
                      value['productcode'].toString())] = imProductBasicDetails(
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
                }
              });

              categoryProducts = prodsForCategory;

              stockPositionCategoryProductMap = {};
              stockPositionCategoryProductList = [];
              stockPositionCategoryProductsSearchResultList = [];

              List<Future> recentStockOutwardDateFutures = [];
              prodsForCategory.forEach((product) {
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

                stockPositionProductDetails l_stockPositionProductDetails = stockPositionProductDetails
                  (
                  product.productName,
                  product.productPrice,
                  int.parse(product.productID.toString()),
                  product.productBarCode,
                  product.productImageURL,
                  product.productCategory,
                  product.productBrand,
                  recentStockOutwardDate,
                  recentStockOutwardTime,
                  recentStockOutwardTimeStamp,
                  recentStockOutwardTimeAsMilliSecondsSinceEpoch,
                  stockInwardTillDate,
                  stockOutwardTillDate,
                  recentStockInwardDate,
                  recentStockInwardTime,
                  recentStockPositionResetDate,
                  recentStockPositionResetTime,
                  recentStockInwardQty,
                    0,
                    'N/A',
                    'N/A',
                  'ACTIVE',
                    'ACTIVE'
                );
                stockPositionCategoryProductMap[int.parse(product.productID.toString())] =
                    l_stockPositionProductDetails;
                stockPositionCategoryProductsSearchResultsMap[int.parse(product.productID.toString())] =
                    l_stockPositionProductDetails;

                recentStockOutwardDateFutures.add(
                    FirebaseDatabase.instance
                        .ref()
                        .child('stores')
                        .child('KIRANAWALA_STORE_11')
                        .child('stockPosition')
                        .child(product.productID.toString())
                        // .child('recentStockOutwardDate')
                        .once()
                );
              });


              Future.wait<dynamic>(recentStockOutwardDateFutures).then((List<dynamic> responses) {
                responses.forEach((dynamic response) {
                  print(response);
                  String category = '';
                  DatabaseEvent databaseEvent = response;
                  print(databaseEvent.snapshot.value);
                  // D  ataSnapshot snapshot = response.;
                  if (databaseEvent.snapshot.value != null) {
                    Map<dynamic, dynamic> stockPositionSnapshot = databaseEvent
                        .snapshot
                        .value as Map;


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
                    String productStatus = 'INACTIVE';
                    String productOnlineStatus = 'INACTIVE';

                    if (stockPositionSnapshot['stockInwardTillDate'] != null) {
                      stockInwardTillDate = num.parse(
                          stockPositionSnapshot['stockInwardTillDate']
                              .toString());
                    }

                    if (stockPositionSnapshot['stockOutwardTillDate'] != null) {
                      stockOutwardTillDate =
                          num.parse(stockPositionSnapshot['stockOutwardTillDate'].toString());
                    }

                    if (stockPositionSnapshot['recentStockInwardDate'] !=
                        null) {
                      recentStockInwardDate =
                          stockPositionSnapshot['recentStockInwardDate']
                              .toString()
                              .toUpperCase();
                    }
                    if (stockPositionSnapshot['recentStockInwardTime'] !=
                        null) {
                      recentStockInwardTime =
                          stockPositionSnapshot['recentStockInwardTime']
                              .toString()
                              .toUpperCase();
                    }
                    if (stockPositionSnapshot['recentStockPositionResetDate'] !=
                        null) {
                      recentStockPositionResetDate =
                          stockPositionSnapshot['recentStockPositionResetDate']
                              .toString()
                              .toUpperCase();
                    }
                    if (stockPositionSnapshot['recentStockPositionResetTime'] !=
                        null) {
                      recentStockPositionResetTime =
                          stockPositionSnapshot['recentStockPositionResetTime']
                              .toString()
                              .toUpperCase();
                    }


                    if (stockPositionSnapshot['recentStockOutwardDate'] !=
                        null) {
                      recentStockOutwardDate =
                          stockPositionSnapshot['recentStockOutwardDate']
                              .toString()
                              .toUpperCase();
                    }

                    if (stockPositionSnapshot['recentStockOutwardTime'] !=
                        null) {
                      recentStockOutwardTime =
                          stockPositionSnapshot['recentStockOutwardTime']
                              .toString()
                              .toUpperCase();
                    }

                    if (stockPositionSnapshot['recentStockOutwardTimeStamp'] !=
                        null) {
                      recentStockOutwardTimeStamp =
                          stockPositionSnapshot['recentStockOutwardTimeStamp']
                              .toString()
                              .toUpperCase();
                    }

                    if (stockPositionSnapshot['recentStockOutwardTimeAsMilliSecondsSinceEpoch'] !=
                        null &&
                        stockPositionSnapshot['recentStockOutwardTimeAsMilliSecondsSinceEpoch'] !=
                            'N/A') {
                      recentStockOutwardTimeAsMilliSecondsSinceEpoch =
                          int.parse(
                              stockPositionSnapshot['recentStockOutwardTimeAsMilliSecondsSinceEpoch']
                                  .toString());
                    }

                    if (stockPositionSnapshot['recentStockInwardQty'] !=
                        null &&
                        stockPositionSnapshot['recentStockInwardQty'] !=
                            'N/A') {
                      recentStockInwardQty =
                          int.parse(
                              stockPositionSnapshot['recentStockInwardQty']
                                  .toString());
                    }

                    if (stockPositionSnapshot['productStatus'] !=
                        null &&
                        stockPositionSnapshot['productStatus'] !=
                            'N/A') {
                      productStatus =
                              stockPositionSnapshot['productStatus']
                                  .toString();
                    }

                    if (stockPositionSnapshot['productOnlineStatus'] !=
                        null &&
                        stockPositionSnapshot['productOnlineStatus'] !=
                            'N/A') {
                      productOnlineStatus =
                          stockPositionSnapshot['productOnlineStatus']
                              .toString();
                    }


                    if (stockPositionSnapshot['productName'] != null) {
                      // print(value);
                      stockPositionProductDetails l_stockPositionProductDetails = stockPositionProductDetails
                        (
                        stockPositionSnapshot['productName'],
                        stockPositionSnapshot['productPrice'],
                        int.parse(
                            stockPositionSnapshot['productSKU'].toString()),
                        stockPositionSnapshot['productBarCode'],
                        stockPositionSnapshot['productImageURL'],
                        stockPositionSnapshot['productCategory'],
                        stockPositionSnapshot['productBrand'],
                        recentStockOutwardDate,
                        recentStockOutwardTime,
                        recentStockOutwardTimeStamp,
                        recentStockOutwardTimeAsMilliSecondsSinceEpoch,
                        stockInwardTillDate,
                        stockOutwardTillDate,
                        recentStockInwardDate,
                        recentStockInwardTime,
                        recentStockPositionResetDate,
                        recentStockPositionResetTime,
                        recentStockInwardQty,
                          0,
                          'N/A',
                          'N/A',
                          productStatus,
                          productOnlineStatus
                        // value['productRecentStockOutwardDate'],
                        //     value['productRecentStockOutwardTime'],
                        // value['productRecentStockOutwardTimeStamp'],
                        // value['productRecentStockOutwardTimeAsMilliSecondsSinceEpoch'],
                        //     value['productStockInwardTillDate'],
                        // value['productStockOutwardTillDate'],
                        //   value['productStockInwardDate'],
                        //   value['productStockInwardTime'],
                        //   value['productRecentStockPositionDate'],
                        //   value['productRecentStockPositionTime'],
                      );
                      stockPositionCategoryProductMap[int.parse(
                          stockPositionSnapshot['productSKU'].toString())] =
                          l_stockPositionProductDetails;
                      stockPositionCategoryProductsSearchResultsMap[int.parse(
                          stockPositionSnapshot['productSKU'].toString())] =
                          l_stockPositionProductDetails;
                      // filteredStockPositionMap[int.parse(stockPositionSnapshot['productSKU'].toString())] = l_stockPositionProductDetails;
                      stockPositionCategoryProductList.add(
                          l_stockPositionProductDetails);
                      stockPositionCategoryProductsSearchResultList.add(
                          l_stockPositionProductDetails);
                    }
                  }
                });

                print('stockPositionCategoryProductMap Size :' + stockPositionCategoryProductMap.length.toString());

                stockPositionCategoryProductList = [];
                stockPositionCategoryProductsSearchResultList = [];

                stockPositionCategoryProductMap.forEach((key, value) {
                  stockPositionCategoryProductList.add(value);
                  stockPositionCategoryProductsSearchResultList.add(value);
                  stockPositionCategoryProductsSearchResultsMap[key] = value;
                });

                stockPositionCategoryProductsSearchResultList.sort((dynamic a, dynamic b) {
                  return (a.productName).compareTo(b.productName);
                });

                print('stockPositionCategoryProductList Size :' + stockPositionCategoryProductList.length.toString());
                print('stockPositionCategoryProductSearchResultsList Size :' + stockPositionCategoryProductsSearchResultList.length.toString());
                print('stockPositionCategoryProductSearchResultsMap Size :' + stockPositionCategoryProductsSearchResultsMap.length.toString());

                categoryProducts = [];
                productMapForCategory.forEach((key, value) {
                  categoryProducts.add(value);
                });

                print(
                    'Total No. Of. Retrieved Products For Category : ' +
                        categoryProducts.length.toString());

                Navigator.push<dynamic>(context,
                    MaterialPageRoute<dynamic>(builder: (context) {
                      return ShowCategoryProducts();
                    }));
              });


            }
          });
        });
      },

        child: Stack(children: <Widget>[
          Container(
              // margin: const EdgeInsets.all(5.0),
              width: 150.0,
              height: 120.0,
              decoration: BoxDecoration(
                shape: BoxShape.rectangle,
                color: Color(0xFFFFFFFF),
                borderRadius: BorderRadius.circular(8.0),
                // border: Border.all(color: Colors.blueGrey[300]),
                image: DecorationImage(
                  image: NetworkImage(
                      categoryNameCategoryDetailsMap[subcategories[index]]
                          ['categoryImage']),

                  fit: BoxFit.contain,
                ),
              )),
          Positioned(
            left: 25.0,
            bottom: 0.0,
            child: Container(
              height: 20.0,
              child: Text(

                subcategories[index],
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.black,
                  fontFamily: "Montserrat",
                  fontWeight: FontWeight.bold,
                  fontSize: 10.0,
                ),
                maxLines: 2,
                softWrap: true,
              ),
            ),
          ),
        ]),
      );
    },
  );
}

Widget buildHomeCategoryWidget(
    BuildContext context, String categoryName, List<String> subcategories) {
  // print('buildHomeCategoryWidgetNew:subcategories');
  // print(subcategories);
  return Column(children: <Widget>[
    const SizedBox(
      height: 10.0,
    ),
    InkWell(
      onDoubleTap: (){
        print(categoryName);
        categorySelected = categoryName;
        print('Retrieving products for Category: ' + categoryName);
        List<Future> futures = [];
        futures.add(FirebaseDatabase.instance
            .ref()
            .child('stores')
            .child('KIRANAWALA_STORE_11')
            .child('products')
            .orderByChild('category')
            .equalTo(categoryName)
            .once());
        Future.wait<dynamic>(futures).then((List<dynamic> responses) {
          responses.forEach((dynamic response) {
            print(response);
            String category = '';
            DatabaseEvent databaseEvent = response;
            print(databaseEvent.snapshot.value);
            // D  ataSnapshot snapshot = response.;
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
                  String productOnlineStatus = 'INACTIVE';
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
                        value['recentStockOutwardTimeAsMilliSecondsSinceEpoch'].toString();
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
                          productRecentAccessTimeStamp
                      );

                  prodsForCategory.add(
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

                  category = value['category'].toString();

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
                }
              });
              categoryProducts = prodsForCategory;

              print(
                  'Total No. Of. Retrieved Products For Category : ' + categoryProducts.length.toString());

              Navigator.push<dynamic>(context,
                  MaterialPageRoute<dynamic>(builder: (context){
                    return ShowCategoryProducts();
                  }));
            }
          });
        });
      },
      child: Container(
        alignment: Alignment.centerLeft,
        child: Text(categoryName,
            textAlign: TextAlign.left,
            style: TextStyle(
              color: Colors.black,
              fontFamily: 'Montserrat',
              fontSize: 12.0,
              fontWeight: FontWeight.bold,
              // backgroundColor: Colors.blueGrey
            )),
      ),
    ),
    Container(
        // margin: EdgeInsets.symmetric(vertical: 20.0),
        height: 150.0,
        child: buildSubCategoryWidget(context, subcategories)),
    const SizedBox(
      height: 10.0,
    ),
  ]);
}
}


