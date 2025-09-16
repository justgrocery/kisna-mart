import 'package:flutter/material.dart';
import 'package:firebase_database/firebase_database.dart';
import '../main.dart';
import 'home-page-list-view-search.dart';

dynamic globalContext;
Map<int, GlobalKey> cardKeys = new Map();
bool qtyupdated = true;

List<ProductDetails> products = [];

class ProductsListViewStreamBuilder extends StatefulWidget {

    @override
  _ProductsListViewStreamBuilderState createState() =>
      _ProductsListViewStreamBuilderState();
}

class _ProductsListViewStreamBuilderState
    extends State<ProductsListViewStreamBuilder> {
  _ProductsListViewStreamBuilderState() : super();

  @override
  void initState() {
    super.initState();
    print('ProductListViewStreamBuilder -> InitState -> Entered');
  }

  Widget onTapImage(BuildContext context, String imageUrl) {
    return Center(child: Image.network(imageUrl));
  }

  Future<Null> updated(StateSetter updateState) async {
    updateState(() {
      setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    // parentKey = GlobalKey<_SearchAppBarRecipeState>();
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.of(context).pop();
            Navigator.push<dynamic>(context,
                MaterialPageRoute<dynamic>(builder: (BuildContext context) {
                  return HomePageListViewSearch();
                }));
          },
        ),
        title: Center(
          child: Text(
            'PRODUCTS',
            style: TextStyle(
                color: Colors.white,
                fontFamily: "Montserrat",
                fontWeight: FontWeight.bold,
                fontSize: 18.0),
          ),
        ),
        // actions: <Widget>[
        //   //Adding the search widget in AppBar
        //   IconButton(
        //     tooltip: 'Search',
        //     icon: const Icon(Icons.search),
        //     onPressed: () {
        //       Navigator.of(context).pop();
        //       Navigator.of(context).push<dynamic>(
        //           MaterialPageRoute<dynamic>(builder: (BuildContext context) {
        //             return const AlgoliaSearch(title: 'KIRANAWALA');
        //           }));
        //     },
        //   ),
        // ],
      ),
      body: Scrollbar(

        //Displaying all English words in list in app's main page
          child: StreamBuilder(
            builder: (BuildContext context, AsyncSnapshot<dynamic> snapshot) {
              if (snapshot.hasData) {
                if (snapshot.data != null &&
                    snapshot.data.snapshot.value != null) {
                  Map<dynamic, dynamic> map = snapshot.data.snapshot.value;
                  List<dynamic> productListFromEvent = map.values.toList();
                  Map<String,
                      ProductDetails> prodCodeProdDetailsMap = new Map();
                  products = [];
                  productListFromEvent.forEach((dynamic values) {
                    if (values['productcode'].runtimeType.toString() ==
                        'String') {
                      if (values['price'].runtimeType.toString() == 'String') {
                        products.add(ProductDetails(
                            values['title'],
                            double.parse(values['price']),
                            values['productcode'],
                            values['barcode'],
                            values['imageurl']));
                        prodCodeProdDetailsMap[values['productcode']] =
                        new ProductDetails(
                            values['title'],
                            double.parse(values['price']),
                            values['productcode'],
                            values['barcode'],
                            values['imageurl']);
                      } else {
                        products.add(new ProductDetails(
                            values['title'],
                            values['price'],
                            values['productcode'],
                            values['barcode'],
                            values['imageurl']));
                        prodCodeProdDetailsMap[values['productcode']] =
                        new ProductDetails(
                            values['title'],
                            values['price'],
                            values['productcode'],
                            values['barcode'],
                            values['imageurl']);
                      }
                    } else {
                      if (values['price'].runtimeType.toString() == 'String') {
                        products.add(new ProductDetails(
                            values['title'],
                            double.parse(values['price']),
                            values['productcode'].toString(),
                            values['barcode'],
                            values['imageurl']));
                        prodCodeProdDetailsMap[values['productcode']
                            .toString()] =
                        new ProductDetails(
                            values['title'],
                            double.parse(values['price']),
                            values['productcode'].toString(),
                            values['barcode'],
                            values['imageurl']);
                      } else {
                        products.add(new ProductDetails(
                            values['title'],
                            values['price'],
                            values['productcode'].toString(),
                            values['barcode'],
                            values['imageurl']));
                        prodCodeProdDetailsMap[values['productcode']
                            .toString()] =
                        new ProductDetails(
                            values['title'],
                            values['price'],
                            values['productcode'].toString(),
                            values['barcode'],
                            values['imageurl']);
                      }
                    }
                  });

                  products.sort((a, b) {
                    return a.productName
                        .toLowerCase()
                        .compareTo(b.productName.toLowerCase());
                  });
                  return
                    ListView.builder(
                        itemCount: products.length,
                        itemBuilder: (BuildContext context, index) {
                          // num qtyInCart = (cartProductMap.containsKey(
                          //     categoryProducts[index].productID.toString()))
                          //     ? cartProductMap[categoryProducts[index]
                          //     .productID]!
                          //     .qtyInCart
                          //     : 0;
                          return GestureDetector(
                            onTap: () {
                              // Future<void> future = showModalBottomSheet(
                              //     context: context,
                              //     builder: (BuildContext context) {
                              //       return BottomSheet(
                              //           onClosing: () {
                              //
                              //           },
                              //           builder: (BuildContext context) {
                              //             return ShowCartOptions(key:Key('sadfasdfasdf'),index: index);
                              //           });
                              //     });
                              // future.then((void value) =>
                              // {
                              //   setState(() {
                              //     qtyInCart = (cartProductMap.containsKey(
                              //         categoryProducts[index].productID
                              //             .toString()))
                              //         ? cartProductMap[categoryProducts[index]
                              //         .productID]!
                              //         .qtyInCart
                              //         : 0;
                              //   })
                              // });
                            },
                            child: Container(
                              margin: const EdgeInsets.all(2.0),
                              // decoration: BoxDecoration(
                              //     borderRadius: BorderRadius.all(
                              //         Radius.circular(5.0)),
                              //     border: Border.all(
                              //         color: Colors.blueGrey[100])),
                              height: 70,
                              child: Row(
                                children: <Widget>[
                                  Expanded(
                                    flex: 4,
                                    child: Container(
                                      decoration: BoxDecoration(
                                        shape: BoxShape.rectangle,
                                        color: Color(0xFFFFFFFF),
                                        borderRadius: BorderRadius.circular(
                                            8.0),
                                        image: DecorationImage(
                                          image: NetworkImage(
                                              products[index]
                                                  .productImageURL),
                                          fit: BoxFit.contain,
                                        ),
                                      ),
                                      child: Container(),
                                    ),
                                  ),
                                  Expanded(
                                    flex: 6,
                                    child: Column(children: <Widget>[
                                      Text(
                                        products[index]
                                            .productName
                                            .toUpperCase(),
                                        maxLines: 2,
                                        style: const TextStyle(
                                            color: Colors.black,
                                            fontSize: 12.0,
                                            fontWeight: FontWeight.bold,
                                            fontFamily: "Montserrat"),
                                      ),
                                      Row(children: <Widget>[
                                        Expanded(
                                          flex: 12,
                                          child: Container(
                                            child: Text(
                                              "PRICE: \u20B9${products[index]
                                                      .productPrice}",
                                              style: const TextStyle(
                                                  color: Colors.black,
                                                  fontSize: 14.0,
                                                  fontWeight: FontWeight.bold,
                                                  fontFamily: "Montserrat"),
                                            ),
                                          ),
                                        ),
                                        Expanded(
                                          flex: 2,
                                          child: Container(
                                              child: const Icon(Icons.shopping_cart,
                                                  color: Colors
                                                      .lightBlueAccent)),
                                        ),
                                        const Expanded(
                                          flex: 2,
                                          child: Text(
                                            '0',
                                            style: TextStyle(
                                                color: Colors.black,
                                                fontWeight: FontWeight.bold,
                                                fontSize: 16.0,
                                                fontFamily: "Montserrat"),
                                          ),
                                        ),
                                      ]),
                                    ]),
                                  ),
                                ],
                              ),
                            ),
                          );
                        });
                } else {
                  return const Center(
                      child: Text(
                        "COMING SOON!!",
                        style: TextStyle(
                            color: Colors.black,
                            fontFamily: "Montserrat",
                            fontSize: 12.0,
                            fontWeight: FontWeight.bold),
                      ));
                }
              } else {
                return const Center(
                  child: CircularProgressIndicator(),
                );
              }
            },
            stream: FirebaseDatabase.instance
                .ref()
                .child('stores')
                .child('KIRANAWALA_STORE_11')
                .child('products')
                .onValue,
          )),
    );
  }
}