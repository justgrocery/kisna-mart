import 'package:algolia_helper_flutter/algolia_helper_flutter.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:ansimart/show-product-details.dart';
import 'home-page-list-view-search.dart';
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

class AlgoliaSearch extends StatefulWidget {
  const AlgoliaSearch({super.key, required this.title});

  final String title;

  @override
  State<AlgoliaSearch> createState() => _AlgoliaSearchState();
}

class _AlgoliaSearchState extends State<AlgoliaSearch> {

  final _searchTextController = TextEditingController();

  final _productsSearcher = HitsSearcher(
      applicationID: '9O18BA0LFN',
      apiKey: '026b89dcc31cb40b79ee51e48974ff05',
      indexName: 'dev_PRODS');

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
        print('Algolia Search - Product Return Mode');
      }
    barCodeSearchResultsMap = {};
    _searchTextController.addListener(
          () => _productsSearcher.applyState(
            (state) => state.copyWith(
          query: _searchTextController.text,
          page: 0,
        ),
      ),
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
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        if(kDebugMode)
        {
          print('Back Button Pressed.');
        }
        Navigator.of(context).pop();
        Navigator.push<dynamic>(context,
            MaterialPageRoute<dynamic>(builder: (context)
        {
          return const HomePageListViewSearch();
        }));
        return true;

      },
      child: Scaffold(
        key: _mainScaffoldKey,
        appBar: AppBar(
          title: TextField(
            controller: _searchTextController,
            cursorColor: Colors.black,

            decoration: const InputDecoration(
              border: InputBorder.none,
              hintText: 'Enter a search term',
              filled:true,
              fillColor: Colors.white
            ),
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
      ),
    );
  }

  Widget _hits(BuildContext context) => PagedListView<int, Product>(
      pagingController: _pagingController,
      builderDelegate: PagedChildBuilderDelegate<Product>(
          noItemsFoundIndicatorBuilder: (_) => const Center(
            child: Text('No results found'),
          ),
          itemBuilder: (_, item, __) => GestureDetector(
            onTap: (){
              imProductFound = true;
              imSKUToUpdate = int.parse(item.productcode.toString());;
              imBarCodeSearchResultsMap[int.parse(item.productcode.toString())] =  imProductBasicDetails(
                  item.name,
                  item.price,
                  int.parse(item.productcode.toString()),
                  item.barcode,
                  item.image,
                  item.category,
                  item.brand,
                  'ACTIVE',
                  'KIRNAWALA_STORE_11',
                  '',
                '',
                '',
                '',
                '',
                'ACTIVE',
                'N/A'
              );

              imProductSearchResult = imProductBasicDetails(
                  item.name,
                  item.price,
                  int.parse(item.productcode.toString()),
                  item.barcode,
                  item.image,
                  item.category,
                  item.brand,
                  'ACTIVE',
                  'KIRNAWALA_STORE_11',
                  '',
                '',
                '',
                '',
                '',
                  'ACTIVE'
                  'N/A',
                'N/A'
              );

              imProductFound = true;
              Navigator.of(context).pop(null);
              Navigator.of(context).push<dynamic>(
                  MaterialPageRoute<dynamic>(builder: (BuildContext context) {
                    return const ShowProductDetails();
                  })
              );
            },
            child: Container(
              color: Colors.white,
              height:100,
              padding: const EdgeInsets.all(8),
              child: Row(
                children: [
                  Expanded(
                      flex:2,
                      child: Image.network(item.image)
                    ),
                    Expanded(
                      flex:6,
                      child:Column(
                        children: [
                          Row(
                            children: [
                              Expanded(
                                  child: Text(item.name,
                                      style:const TextStyle(
                                    fontFamily: 'Montserrat',
                                  ))
                              ),
                            ],
                          ),
                              Row(
                                children: [
                                  Expanded(child: Text(item.price.toString(),style:const TextStyle(
                                    fontFamily: 'Montserrat',
                                  )) ),
                                ],
                              ),
                              Row(
                                  children: [
                                    Expanded(child: Text(item.barcode,style:const TextStyle(
                                      fontFamily: 'Montserrat',
                                    ))),
                                    Expanded(child: Text(item.productcode.toString(),style:const TextStyle(
                                      fontFamily: 'Montserrat',
                                    )))
                                  ],
                                )
                        ],
                      )

                  ),
                ],
              ),
            ),
          )));

  Widget _filters(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: const Text('Filters'),
    ),
    body: StreamBuilder<List<SelectableItem<Facet>>>(
        stream: _facetList.facets,
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const SizedBox.shrink();
          }
          final selectableFacets = snapshot.data!;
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
        }),
  );

  @override
  void dispose() {
    _searchTextController.dispose();
    // _productSearcher.dispose();
    _pagingController.dispose();
    _filterState.dispose();
    _facetList.dispose();
    super.dispose();
  }
}
