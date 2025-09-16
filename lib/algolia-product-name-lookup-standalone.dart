import 'package:algolia_helper_flutter/algolia_helper_flutter.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import 'main.dart';

class SearchMetadata {
  final int nbHits;

  const SearchMetadata(this.nbHits);

  factory SearchMetadata.fromResponse(SearchResponse response) =>
      SearchMetadata(response.nbHits);
}

class Product {
  final String name;
  final String image;
  final String barcode;
  final num price;
  final num productcode;
  final String category;
  final String brand;

  Product(this.productcode, this.barcode,  this.name, this.price, this.image, this.category,this.brand);

  static Product fromJson(Map<String, dynamic> json) {
    return Product(json['productcode'], json['barcode'], json['name'], json['price'], json['imageurl'], json['category'], json['brand']);
  }
}

class HitsPage {
  const HitsPage(this.items, this.pageKey, this.nextPageKey);

  final List<Product> items;
  final int pageKey;
  final int? nextPageKey;

  factory HitsPage.fromResponse(SearchResponse response) {
    final items = response.hits.map(Product.fromJson).toList();
    final isLastPage = response.page >= response.nbPages;
    final nextPageKey = isLastPage ? null : response.page + 1;
    return HitsPage(items, response.page, nextPageKey);
  }
}

class AlgoliaSearchReturnProduct extends StatefulWidget {
  const AlgoliaSearchReturnProduct({super.key, required this.title});

  final String title;

  @override
  State<AlgoliaSearchReturnProduct> createState() => _AlgoliaSearchReturnProductState();
}

class _AlgoliaSearchReturnProductState extends State<AlgoliaSearchReturnProduct> {

  final TextEditingController algoliaSearchTextEditingController = TextEditingController();
  final FocusNode algoliaSearchTextInputFocusNode = FocusNode();

  final _productsSearcher = HitsSearcher(
      applicationID: '9O18BA0LFN',
      apiKey: '026b89dcc31cb40b79ee51e48974ff05',
      indexName: 'dev_PRODS',
  );

  Stream<SearchMetadata> get _searchMetadata =>
      _productsSearcher.responses.map(SearchMetadata.fromResponse);

  final PagingController<int, Product> _pagingController =
  PagingController(firstPageKey: 0);

  Stream<HitsPage> get _searchPage =>
      _productsSearcher.responses.map(HitsPage.fromResponse);

  final GlobalKey<ScaffoldState> _mainScaffoldKey = GlobalKey();

  final _filterState = FilterState();

  late final _facetList = FacetList(
      searcher: _productsSearcher,
      filterState: _filterState,
      attribute: 'brand');

  @override
  void initState() {
    super.initState();
    if(kDebugMode)
      {
        print('Product Search - Standalone Mode');
      }
    algoliaSearchTextEditingController.addListener(
          ()=>{
            if(algoliaSearchTextEditingController.text.length > 3)
              {
                _productsSearcher
                    .applyState(
                        (state) =>

                        state.copyWith(
                          query: algoliaSearchTextEditingController.text,
                          page: 0,
                          hitsPerPage: 20000
                        )
                ),
              }
          }
    );
    _searchPage.listen((page) {
      if (page.pageKey == 0) {
        _pagingController.refresh();
      }
      _pagingController.appendPage(page.items, page.nextPageKey);
    }).onError((error) => _pagingController.error = error);
    _pagingController.addPageRequestListener((pageKey) =>
        _productsSearcher.applyState((state) => state.copyWith(page: pageKey)));
    _productsSearcher.connectFilterState(_filterState);
    _filterState.filters.listen((_) => _pagingController.refresh());

    WidgetsBinding.instance?.addPostFrameCallback((_) {
      // do something
      print("Build Completed");
      FocusScope.of(context).requestFocus(algoliaSearchTextInputFocusNode);
    });

    print(algoliaSearchTextEditingController.text);

    _productsSearcher
        .applyState(
            (state) =>
            state.copyWith(
                query: algoliaSearchTextEditingController.text,
                page: 0,
            )
    );

    _productsSearcher.responses.forEach((response) {
      print(response.hits.length);
    });
  }

  List<dynamic> selectableFacets = [];
  AppBar appBar = AppBar(
    automaticallyImplyLeading: false,
    centerTitle: true,
    title: Container(
      margin: const EdgeInsets.all(2.0),
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: const BorderRadius.all(Radius.circular(10.0)),
          border: Border.all(color: Colors.red)),
      child: Text(
        'KIRANAWALA',
        style: const TextStyle(
          fontFamily: 'Montserrat',
          color: Colors.black,
          fontWeight: FontWeight.bold,
          fontSize: 30.0,
        ),
      ),
    ),
  );

  @override
  Widget build(BuildContext context) {

    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
    return FocusScope(
        autofocus: true,
        child: Focus(
          autofocus: true,
          canRequestFocus: true,
          onKey: (data, event) {
            if (event.isKeyPressed(LogicalKeyboardKey.f1)) {
              print('FocusScope -> Focus ->F1:Handled');
              return KeyEventResult.handled;
            }
            if (event.isKeyPressed(LogicalKeyboardKey.f2)) {
              print('FocusScope -> Focus ->F2:Handled');
              return KeyEventResult.handled;
            }
            if (event.isKeyPressed(LogicalKeyboardKey.f3)) {
              print('FocusScope -> Focus ->F3:Handled');
              return KeyEventResult.handled;
            }
            if (event.isKeyPressed(LogicalKeyboardKey.f4)) {
              print('FocusScope -> Focus ->F4:Handled');
              return KeyEventResult.handled;
            }
            if (event.isKeyPressed(LogicalKeyboardKey.f5)) {
              print('FocusScope -> Focus ->F5:Handled');
              return KeyEventResult.handled;
            }
            if (event.isKeyPressed(LogicalKeyboardKey.f6)) {
              print('FocusScope -> Focus ->F6:Handled');
              return KeyEventResult.handled;
            }
            if (event.isKeyPressed(LogicalKeyboardKey.f7)) {
              print('FocusScope -> Focus ->F7:Handled');
              return KeyEventResult.handled;
            }
            if (event.isKeyPressed(LogicalKeyboardKey.f8)) {
              print('FocusScope -> Focus ->F8:Handled');
              return KeyEventResult.handled;
            }
            if (event.isKeyPressed(LogicalKeyboardKey.f9)) {
              print('FocusScope -> Focus ->F9:Handled');
              return KeyEventResult.handled;
            }
            if (event.isKeyPressed(LogicalKeyboardKey.f10)) {
              print('FocusScope -> Focus ->F10:Handled');
              return KeyEventResult.handled;
            }
            if (event.isKeyPressed(LogicalKeyboardKey.f11)) {
              print('FocusScope -> Focus ->F11:Handled');
              return KeyEventResult.handled;
            }
            if (event.isKeyPressed(LogicalKeyboardKey.f12)) {
              print('FocusScope -> Focus ->F12:Handled');
              return KeyEventResult.handled;
            }
            if (event.isKeyPressed(LogicalKeyboardKey.arrowDown)) {
              print('FocusScope:Arrow Key Down Pressed.');
              print(selectableFacets);
              print(selectableFacets.length);
              print('FocusScope -> Focus ->arrowDown:Handled');
              // _refreshIndicatorKey.currentState!.show();
              return KeyEventResult.handled;
            }
            if (event.isKeyPressed(LogicalKeyboardKey.arrowUp)) {
              print('FocusScope:Arrow Key Up Pressed.');
              print('FocusScope -> Focus ->arrowUp:Handled');
              // _refreshIndicatorKey.currentState!.show();
              return KeyEventResult.handled;
            }
            if (event.isKeyPressed(LogicalKeyboardKey.tab)) {
              print('FocusScope -> Focus ->Tab:Handled');
              // _refreshIndicatorKey.currentState!.show();
              return KeyEventResult.handled;
            }
            if (event.isKeyPressed(LogicalKeyboardKey.escape)) {
              print('FocusScope -> Focus ->Escape:Handled');
              // print('FocusScope:_scrollablePositionedListFocusNode.hasFocus:' + _scrollablePositionedListFocusNode.hasFocus.toString());
              // _refreshIndicatorKey.currentState!.show();
              Navigator.of(context).pop(null);
              return KeyEventResult.handled;
            }
            if (event.isKeyPressed(LogicalKeyboardKey.enter) || event.isKeyPressed(LogicalKeyboardKey.numpadEnter)) {
              print('FocusScope -> Focus ->Enter:Handled');
              return KeyEventResult.handled;
            }
            return KeyEventResult.ignored;
          },
          child:
    Scaffold(
      key: _mainScaffoldKey,
      appBar: AppBar(
        title: TextFormField(
          controller: algoliaSearchTextEditingController,
          cursorColor: Colors.black,
          focusNode: algoliaSearchTextInputFocusNode,
          textCapitalization: TextCapitalization.characters,
          keyboardType: TextInputType.text,
          style: TextStyle(
            fontFamily: 'Montserrat',
            fontWeight: FontWeight.bold,
            fontSize: 24.0,
            color: Colors.black,
          ),
          autofocus: true,
          textAlign: TextAlign.center,
          cursorWidth: 8.0,
          decoration: InputDecoration(
              hintStyle: TextStyle(
                  fontFamily: 'Montserrat',
                  fontSize: 30.0,
                  fontWeight: FontWeight.bold)),
        ),
        actions: [
          IconButton(
              onPressed: () => _mainScaffoldKey.currentState?.openEndDrawer(),
              icon: const Icon(Icons.filter_list_sharp))
        ],
      ),
      endDrawer: Drawer(
        child: _filters(context),
      ),
      body: Center(
        child: Column(
          children: <Widget>[
            // SizedBox(
            //     height: 44,
            //     child: TextField(
            //       controller: _searchTextController,
            //       decoration: const InputDecoration(
            //         border: InputBorder.none,
            //         hintText: 'Enter a search term',
            //         prefixIcon: Icon(Icons.search),
            //       ),
            //     )),
            StreamBuilder<SearchMetadata>(
              stream: _searchMetadata,
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return const SizedBox.shrink();
                }
                return Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text('${snapshot.data!.nbHits} hits'),
                );
              },
            ),
            Expanded(
              child: _hits(context),
            )
          ],
        ),
      ),
    )));
  }

    Widget _hits(BuildContext context) => PagedListView<int, Product>(
      pagingController: _pagingController,
      builderDelegate: PagedChildBuilderDelegate<Product>(
          noItemsFoundIndicatorBuilder: (_) => const Center(
            child: Text('No results found'),
          ),
          // itemBuilder: (_, item, __) => GestureDetector(
          //   onTap: (){
          //     stockPositionProductDetails l_stockPositionProductDetails = stockPositionProductDetails
          //       (
          //         item.name.toUpperCase(),
          //         double.parse(item.price.toString()),
          //         int.parse(item.productcode.toString()),
          //         item.barcode.toString(),
          //         item.image.toString(),
          //         item.category,
          //         item.brand,
          //         'N/A',
          //         'N/A',
          //         'N/A',
          //         0,
          //         0,
          //         0,
          //         'N/A',
          //         'N/A',
          //         'N/A',
          //         'N/A',
          //         0,
          //         0,
          //         'N/A',
          //         'N/A',
          //         'N/A',
          //         'N/A',
          //     );
          //
          //     print('Product Search - Standalone Mode: Search Result');
          //     print(item);
          //     print(item.name);
          //     print(item.price);
          //     print(item.productcode);
          //
          //    Navigator.of(context).pop(l_stockPositionProductDetails);
          //   },
          //   child: Container(
          //     color: Colors.white,
          //     height:100,
          //     padding: const EdgeInsets.all(8),
          //     child: Row(
          //       children: [
          //         Expanded(
          //             flex:2,
          //             child: Image.network(item.image)
          //           ),
          //           Expanded(
          //             flex:6,
          //             child:Column(
          //               children: [
          //                 Row(
          //                   children: [
          //                     Expanded(
          //                         child: Text(item.name,
          //                             style:const TextStyle(
          //                           fontFamily: 'Montserrat',
          //                         ))
          //                     ),
          //                   ],
          //                 ),
          //                     Row(
          //                       children: [
          //                         Expanded(child: Text(item.price.toString(),style:const TextStyle(
          //                           fontFamily: 'Montserrat',
          //                         )) ),
          //                       ],
          //                     ),
          //                     Row(
          //                         children: [
          //                           Expanded(child: Text(item.barcode,style:const TextStyle(
          //                             fontFamily: 'Montserrat',
          //                           ))),
          //                           Expanded(child: Text(item.productcode.toString(),style:const TextStyle(
          //                             fontFamily: 'Montserrat',
          //                           )))
          //                         ],
          //                       )
          //               ],
          //             )
          //
          //         ),
          //       ],
          //     ),
          //   ),
          // )
          itemBuilder: (_, item, __) => GestureDetector(
            onTap: (){
                  stockPositionProductDetails l_stockPositionProductDetails = stockPositionProductDetails
                    (
                      item.name.toUpperCase(),
                      double.parse(item.price.toString()),
                      int.parse(item.productcode.toString()),
                      item.barcode.toString(),
                      item.image.toString(),
                      item.category,
                      item.brand,
                      'N/A',
                      'N/A',
                      'N/A',
                      0,
                      0,
                      0,
                      'N/A',
                      'N/A',
                      'N/A',
                      'N/A',
                      0,
                      0,
                      'N/A',
                      'N/A',
                      'N/A',
                      'N/A',
                  );

                  print('Product Search - Standalone Mode: Search Result');
                  print(item);
                  print(item.name);
                  print(item.price);
                  print(item.productcode);

                 Navigator.of(context).pop(l_stockPositionProductDetails);
            },
              child:Container(
                margin: const EdgeInsets.all(2.0),
                decoration: BoxDecoration(
                  // color: (highlightedListViewItemIndex == index)
                  //     ? listViewItemHighlightedColor
                  //     : Colors.grey,
                  //   color:(highlightedCategoryProductsListItemIndex == index && categoryProductListFocusNode.hasFocus) ? Colors.lightGreen:
                  //   ((highlightedCategoryProductsListItemIndex == index && categoryProductSearchTextInputFocusNode.hasFocus) ? Colors.blue:Colors.white),
                    borderRadius:
                    const BorderRadius.all(Radius.circular(5.0)),
                    border: Border.all(color: Colors.blueGrey)),
                child: Column(
                  children: [
                    SizedBox(
                      height: appBar.preferredSize.height * 3,
                      child: Row(
                          children: <Widget>[
                            Expanded(
                              flex: 4,
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child:
                                Column(
                                  children: <Widget>[
                                    Expanded(
                                        flex: 1,
                                        child:
                                        Container(
                                          width: double.infinity,
                                          height: appBar.preferredSize
                                              .height * 1,
                                          decoration: new BoxDecoration(
                                            shape: BoxShape.rectangle,
                                            borderRadius:
                                            new BorderRadius.circular(8.0),
                                          ),
                                          child: Text(
                                            "\u20B9" +
                                                item.price.toString(),
                                            maxLines: 4,
                                            style: TextStyle(
                                                color: Colors.black,
                                                fontSize: 18.0,
                                                fontWeight: FontWeight.bold,
                                                fontFamily: "Montserrat"),
                                          ),
                                        )),
                                    Expanded(
                                      flex: 2,
                                      child: Container(
                                        width: double.infinity,
                                        height: appBar.preferredSize.height *
                                            2,
                                        decoration: new BoxDecoration(
                                          shape: BoxShape.rectangle,
                                          color: new Color(0xFFFFFFFF),
                                          borderRadius:
                                          new BorderRadius.circular(8.0),
                                          image: DecorationImage(
                                            image: NetworkImage(
                                                item.image),
                                            fit: BoxFit.contain,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 8,
                              child: Column(
                                children: <Widget>[
                                  Expanded(
                                    flex: 4,
                                    child: Row(
                                      children: [
                                        Expanded(
                                          flex: 8,
                                          child:
                                          Center(
                                            child: Text(
                                              item.name.toUpperCase(),
                                              maxLines: 3,
                                              style: const TextStyle(
                                                  color: Colors.black,
                                                  fontSize: 16.0,
                                                  fontWeight: FontWeight.bold,
                                                  fontFamily: "Montserrat"),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Expanded(
                                    flex: 4,
                                    child: Row(
                                      children: [
                                        Expanded(
                                          flex: 8,
                                          child:
                                          Center(
                                            child: Text(
                                              item.barcode.toUpperCase(),
                                              maxLines: 3,
                                              style: const TextStyle(
                                                  color: Colors.black,
                                                  fontSize: 16.0,
                                                  fontWeight: FontWeight.bold,
                                                  fontFamily: "Montserrat"),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Expanded(
                                    flex: 4,
                                    child: Row(
                                      children: [
                                        Expanded(
                                          flex: 8,
                                          child:
                                          Center(
                                            child: Text(
                                              item.productcode.toString(),
                                              maxLines: 3,
                                              style: const TextStyle(
                                                  color: Colors.black,
                                                  fontSize: 16.0,
                                                  fontWeight: FontWeight.bold,
                                                  fontFamily: "Montserrat"),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),

                          ]
                      ),
                    ),
                  ],
                ),
              )
          )
          )
      );

  Widget _filters(BuildContext context) =>
    StreamBuilder<List<SelectableItem<dynamic>>>(
        stream: _facetList.facets,
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const SizedBox.shrink();
          }
          selectableFacets = snapshot.data!;
          return ListView.builder(
              padding: const EdgeInsets.all(8),
              itemCount: selectableFacets.length,
              itemBuilder: (_, index) {
                final selectableFacet = selectableFacets[index];
                return CheckboxListTile(
                  value: selectableFacet.isSelected,
                  title: Text(
                      "${selectableFacet.item.value} (${selectableFacet.item.count})"),
                  onChanged: (_) {
                    _facetList.toggle(selectableFacet.item.value);
                  },
                );
              });
        });

  @override
  void dispose() {
    algoliaSearchTextEditingController.dispose();
    // _productSearcher.dispose();
    _pagingController.dispose();
    _filterState.dispose();
    _facetList.dispose();
    super.dispose();
  }
}
