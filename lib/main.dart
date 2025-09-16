import 'package:ansimart/add-product-with-barcode.dart';
import 'package:ansimart/admin-home-page-empty.dart';
import 'package:ansimart/inventory-manager.dart';
import 'package:ansimart/point-of-sale-android-ver1.dart';
import 'package:ansimart/point-of-sale/pos-android.dart';
import 'package:ansimart/show-billed-products-2.dart';
import 'package:ansimart/show-stock-outward-invoices-live.dart';
import 'package:ansimart/stock-outward-between-dates-invoiced-products.dart';
import 'package:ansimart/stock-outward-between-dates-invoices.dart';
import 'package:ansimart/stock-outward-between-dates.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'dart:io';
import 'package:intl/intl.dart';
import 'package:twilio_flutter/twilio_flutter.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:visibility_detector/visibility_detector.dart';
import 'admin-home-page.dart';
import 'firebase_options.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:http/http.dart' as http;
import 'dart:async';
import 'dart:convert';
import 'package:mobile_number/mobile_number.dart';
import 'package:firebase_database/firebase_database.dart';

import 'message.dart';
import 'message_list.dart';
// import 'permissions.dart';
import 'token_monitor.dart';

import 'package:esc_pos_utils_plus/esc_pos_utils_plus.dart';
import 'package:flutter_barcode_listener/flutter_barcode_listener.dart';

import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';

File imageForPaymentUpload = new File('');

List<File> imageFileListForPaymentUpload = [];
List<String> imagePathListForPaymentUpload = [];
int imagesUploaded = 0;
List<dynamic> uploadedImagesForSelectedPayment = [];
List<dynamic> uploadedImagePathListFromFirebaseStorage = [];

List<String> imagePathListFromFirebaseStorage = [];

List<File> imageFileListForPaymentUpdate = [];
List<String> imagePathListForPaymentUpdate = [];
int imagesUpdated = 0;
List<String> imagePathListUpdatedFromFirebaseStorage = [];
List<dynamic> updatedImagesForSelectedPayment = [];

class POSAndroidCartProduct {
  String productName;
  String productSKU;
  String productBarCode;
  num productPrice;
  String productImageURL;
  num qtyInCart;
  int timeStamp;
  String productCategory;
  String productBrand;

  POSAndroidCartProduct(this.productName, this.productSKU, this.productBarCode,
      this.productPrice, this.productImageURL, this.qtyInCart,this.timeStamp,this.productCategory, this.productBrand);
}

List<POSAndroidCartProduct> posAndroidCartProductList = <POSAndroidCartProduct>[];
Map<String, POSAndroidCartProduct> posAndroidCartProductMap = <String, POSAndroidCartProduct>{};
double posAndroidCartTotal = 0.0;
int posAndroidCartProductCount = 0;
double posAndroidCartItemQty = 0;

List<dynamic> posAndroidProductListFromSelectedInvoice = [];
dynamic posAndroidSelectedStockOutwardInvoice = {};
dynamic posAndroidStockOutwardInvoiceDetails = {};
Map<String,dynamic> posAndroidBillDetails = {};

class CartProduct {
  String productName;
  String productSKU;
  String productBarCode;
  num productPrice;
  String productImageURL;
  num qtyInCart;
  int timeStamp;
  String productCategory;
  String productBrand;

  CartProduct(this.productName, this.productSKU, this.productBarCode,
      this.productPrice, this.productImageURL, this.qtyInCart,this.timeStamp,this.productCategory, this.productBrand);
}

// List<CartProduct> cartProducts = <CartProduct>[];
// Map<String, CartProduct> cartProductMap = <String, CartProduct>{};

String logMessage = '';

String requestNumberMessage = '';
dynamic selectedStockOutwardInvoiceLive;
List<dynamic> productListFromSelectedInvoiceLive = [];

double grnSupplierInvoiceAmount = 0.0;
double grnStockInwardAmount = 0.0;
int grnStockInwardProductCount = 0;
double grnStockInwardItemQty = 0.0;
String grnSupplierName = 'N/A';
String grnSupplierInvoiceId = 'N/A';
String grnStockInwardId = 'N/A';
String grnSupplierInvoiceDate = 'N/A';
String grnStockInwardDate = 'N/A';
String grnStockInwardRemarks = 'N/A';

String grnPaymentStatus = 'PENDING';
String grnPaymentDate = 'N/A';
String grnPaymentMode = 'N/A';
String grnPaymentRemarks = 'N/A';

late DateTime supplierPaymentDate = DateTime.now();

bool showingStockOutwardInvoices = false;
List<dynamic> paymentList = [];

double singleProductStockInwardQuantity = 0.0;
String productStockInwardUpdateStatus = 'FAILURE';
bool singleProductStockInwardUploadSuccessful = false;
bool singleProductStockInwardUploading = false;

String paymentId = DateFormat(
    'ddMMMyyyy-HHmmss')
    .format(DateTime.now())
    .toString().toUpperCase();
String paymentIdForUpdation = DateFormat(
    'ddMMMyyyy-HHmmss')
    .format(DateTime.now())
    .toString().toUpperCase();
String paymentReceiver = 'N/A';
String paymentMode = 'CASH';
String paymentDate = DateFormat('dd-MMM-yyyy').format(DateTime.now()).toString().toUpperCase();
double amountPaid = 0.0;
String paymentRemarks = 'N/A';

String newSupplierName = 'N/A';
bool newSupplierNameAvailable = false;
bool focusNewSupplierNameButtonNode =  true;
bool focusAddNewSupplierButtonNode =  false;

bool focusGRNSupplierInvoiceIdButtonNode = false;
bool focusGRNSupplierInvoiceAmountButtonNode = false;
bool focusGRNStockInwardAmountButtonNode = false;
bool focusGRNStockInwardProductCountButtonNode = false;
bool focusGRNStockInwardItemQtyButtonNode = false;
bool focusGRNSupplierNameButtonNode = true;
bool focusGRNSupplierInvoiceDateButtonNode = false;
bool focusGRNStockInwardDateButtonNode = false;
bool focusPaymentModeButtonNode = false;
bool focusConfirmGRNDetailsButtonNode = false;

bool focusProductBarCodeButton = true;
bool focusProductNameButton = false;
bool focusProductPriceButton = false;
bool focusProductCategoryButton = false;
bool focusProductBrandButton = false;
bool focusAddProductButton = false;
bool focusAddProductImageButton = false;
bool stockInwardQuantityAvailable = false;

bool posInitialized = false;

List<String> suppliers = <String>[];
List<String> supplierInvoiceIds = <String>[];
List<String> supplierSearchResults = <String>[];
List<String> supplierInvoiceIdSearchResults = <String>[];

Map<String, dynamic> stockInwardInvoiceDetailsSearchResultsMap = Map<String, dynamic>();
List<dynamic> stockInwardInvoiceDetailsSearchResultsList = <dynamic>[];
int stockInwardInvoiceCount = 0;
double stockInwardAmount = 0.0;

Map<String, dynamic> stockInwardInvoiceDetailsMap = Map<String, dynamic>();
List<dynamic> stockInwardInvoiceDetailsList = <dynamic>[];

String productUpdateStatus = 'SUCCESS';
late File selectedImageFile;
late String selectedImageFileName;
late String barCodeToSearch;
late String posPaymentMode;
Map<String,String> monthNumtoString =
{
  '01':'JAN',
  '02':'FEB',
  '03':'MAR',
  '04':'APR',
  '05':'MAY',
  '06':'JUN',
  '07':'JUL',
  '08':'AUG',
  '09':'SEP',
  '10':'OCT',
  '11':'NOV',
  '12':'DEC',
};

Map<String,String> monthStringToNum =
{
  'JAN':'01',
  'FEB':'02',
  'MAR':'03',
  'APR':'04',
  'MAY':'05',
  'JUN':'06',
  'JUL':'07',
  'AUG':'08',
  'SEP':'09',
  'OCT':'10',
  'NOV':'11',
  'DEC':'12',
};

String selectedSupplier = 'KIRANAWALA';
String supplierName = 'KIRANAWALA';
String selectedSupplierInvoiceId = 'NOINVOICEID';

String singleProductStockInwardSupplierInvoiceId = 'NOINVOICEID';
String singleProductStockInwardSelectedSupplier = 'KIRANAWALA';

double singleProductStockInwardUnitLandingPrice = 0.0;
double singleProductStockInwardLandingPrice = 0.0;

double singleProductStockInwardMargin = 0.0;
double singleProductStockInwardMarginAsPercentage = 0.0;

double singleProductStockInwardSchemeDiscount = 0.0;
double singleProductStockInwardSchemeDiscountAsPercentage = 0.0;

double singleProductStockInwardCGSTSlab = 0.0;
double singleProductStockInwardSGSTSlab = 0.0;
double singleProductStockInwardIGSTSlab = 0.0;
double singleProductStockInwardCESSSlab = 0.0;

double singleProductStockInwardGrossUnitPrice = 0.0;
double singleProductStockInwardNettUnitPrice = 0.0;

double singleProductStockInwardGrossTotalAmount = 0.0;

double singleProductStockInwardCGSTAmount = 0.0;
double singleProductStockInwardSGSTAmount = 0.0;
double singleProductStockInwardIGSTAmount = 0.0;
double singleProductStockInwardCESSAmount = 0.0;
double singleProductStockInwardTotalGSTAmount = 0.0;


double singleProductStockInwardCGSTUnitAmount = 0.0;
double singleProductStockInwardSGSTUnitAmount = 0.0;
double singleProductStockInwardIGSTUnitAmount = 0.0;
double singleProductStockInwardCESSUnitAmount = 0.0;
double singleProductStockInwardTotalGSTUnitAmount = 0.0;

double singleProductStockInwardTaxableAmount = 0.0;
double singleProductStockInwardTaxableUnitPrice = 0.0;

List<dynamic> supplierSnapshotList = <dynamic>[];
bool retrievingSuppliers = false;

List<dynamic> supplierInvoiceIdSnapshotList = <dynamic>[];
bool retrievingSupplierInvoiceIds = false;
late String stockInwardDate;
late String stockInwardDateTimeStamp;
late String stockInwardTime;
late double stockInwardQty;

bool fullProductSnapshotForStoreAvailable = false;
bool fullProductSnapshotForStoreLoading = false;

String invoiceId = '';
String invoiceDate = '';
String invoiceTime = '';
String customerMobileNumber = '';
String customerName = '';


class imProductBasicDetails {
  String productName;
  int productID;
  String productBarCode;
  num productPrice;
  String productImageURL;
  String productCategory;
  String productBrand;
  String productStatus;
  String productOnlineStatus;
  String productParentStore;
  String productCreationTimeStamp;
  String productRecentStockOutwardDate;
  String productRecentStockOutwardTime;
  String productRecentStockOutwardTimeStamp;
  String productRecentStockOutwardTimeAsMilliSecondsSinceEpoch;
  String productRecentAccessTimeStamp;

  imProductBasicDetails(
      this.productName,
      this.productPrice,
      this.productID,
      this.productBarCode,
      this.productImageURL,
      this.productCategory,
      this.productBrand,
      this.productStatus,
      this.productOnlineStatus,
      this.productParentStore,
      this.productCreationTimeStamp,
      this.productRecentStockOutwardDate,
      this.productRecentStockOutwardTime,
      this.productRecentStockOutwardTimeStamp,
      this.productRecentStockOutwardTimeAsMilliSecondsSinceEpoch,
      this.productRecentAccessTimeStamp
      );
}

  Map<String, dynamic > stockOutwardInvoiceFromNotification = {};
  List<dynamic> productListFromInvoiceFromNotification = [];


class stockPositionProductDetails {
  String productName;
  int productSKU;
  String productBarCode;
  num productPrice;
  String productImageURL;
  String productCategory;
  String productBrand;
  String productRecentStockOutwardDate;
  String productRecentStockOutwardTime;
  String productRecentStockOutwardTimeStamp;
  int productRecentStockOutwardTimeAsMilliSecondsSinceEpoch;
  num productStockInwardTillDate;
  num productStockOutwardTillDate;
  String productRecentStockInwardDate;
  String productRecentStockInwardTime;
  String productRecentStockPositionResetDate;
  String productRecentStockPositionResetTime;
  num productRecentStockInwardQty;
  num productRecentStockOutwardQty;
  String productRecentIMAccessTimeStamp;
  String productRecentUpdateTimeStamp;
  String productStatus;
  String productOnlineStatus;


  stockPositionProductDetails(
      this.productName,
      this.productPrice,
      this.productSKU,
      this.productBarCode,
      this.productImageURL,
      this.productCategory,
      this.productBrand,
      this.productRecentStockOutwardDate,
      this.productRecentStockOutwardTime,
      this.productRecentStockOutwardTimeStamp,
      this.productRecentStockOutwardTimeAsMilliSecondsSinceEpoch,
      this.productStockInwardTillDate,
      this.productStockOutwardTillDate,
      this.productRecentStockInwardDate,
      this.productRecentStockInwardTime,
      this.productRecentStockPositionResetDate,
      this.productRecentStockPositionResetTime,
      this.productRecentStockInwardQty,
      this.productRecentStockOutwardQty,
      this.productRecentIMAccessTimeStamp,
      this.productRecentUpdateTimeStamp,
      this.productStatus,
      this.productOnlineStatus

      );
}

class ProductDetails {
  final String productName;
  final String productID;
  final String productBarCode;
  final num productPrice;
  final String productImageURL;
  ProductDetails(this.productName, this.productPrice, this.productBarCode,this.productID,this.productImageURL);
}

class ICProductBasicDetails {
  String productName;
  int productSKU;
  String productBarCode;
  num productPrice;
  String productBrand;
  String productCategory;
  String productImageURL;
  String productAvailability;
  ICProductBasicDetails(this.productName, this.productPrice, this.productBarCode,this.productSKU,this.productCategory, this.productBrand, this.productImageURL, this.productAvailability);
}


class ProductBasicDetails {
  String productName;
  int productID;
  String productBarCode;
  num productPrice;
  String productImageURL;
  String productCategory;
  String productBrand;
  String productStatus;
  String productParentStore;
  String productCreationTimeStamp;
  String productOnlineStatus;

  ProductBasicDetails(
      this.productName,
      this.productPrice,
      this.productID,
      this.productBarCode,
      this.productImageURL,
      this.productCategory,
      this.productBrand,
      this.productStatus,
      this.productParentStore,
      this.productCreationTimeStamp,
      this.productOnlineStatus,
      );
}

List<ProductBasicDetails> barCodeSearchResults = <ProductBasicDetails>[];
Map<int, ProductBasicDetails> barCodeSearchResultsMap =
<int, ProductBasicDetails>{};

List<stockPositionProductDetails> barCodeSearchResults2 = <stockPositionProductDetails>[];
Map<int, stockPositionProductDetails> barCodeSearchResultsMap2 =
<int, stockPositionProductDetails>{};

Map<String, stockPositionProductDetails> barCodeToProductDetailsMap2 = <String, stockPositionProductDetails>{};


List<imProductBasicDetails> imBarCodeSearchResults = <imProductBasicDetails>[];
Map<int, imProductBasicDetails> imBarCodeSearchResultsMap = <int, imProductBasicDetails>{};
Map<String, imProductBasicDetails> imBarCodeToProductDetailsMap = <String, imProductBasicDetails>{};


List<stockPositionProductDetails> stockPositionBarCodeSearchResultsList = <stockPositionProductDetails>[];
Map<int, stockPositionProductDetails> stockPositionBarCodeSearchResultsMap = <int, stockPositionProductDetails>{};

Map<String, stockPositionProductDetails> stockPositionBarCodeToProductDetailsMap = <String, stockPositionProductDetails>{};
Map<int, stockPositionProductDetails> stockPositionSKUToProductDetailsMap = <int, stockPositionProductDetails>{};
List<stockPositionProductDetails> stockPositionProductDetailsList = <stockPositionProductDetails>[];



Map<int, imProductBasicDetails> categoryProductCodeToProductDetailsMap = {};

List<imProductBasicDetails> categoryProducts = [];
List<imProductBasicDetails> categoryProductsSearchResults = [];
Map<int, imProductBasicDetails> categoryProductsSearchResultsMap = {};


List<stockPositionProductDetails> stockPositionCategoryProductList = [];
List<stockPositionProductDetails> stockPositionCategoryProductsSearchResultList = [];
Map<int, stockPositionProductDetails> stockPositionCategoryProductsSearchResultsMap = {};
Map<int, stockPositionProductDetails> stockPositionCategoryProductMap = {};

int stockPositionCategoryProductSKUToUpdate = 0;
late stockPositionProductDetails stockPositionCategoryProductToUpdate;

int stockPositionProductSKUToUpdate = 0;
late stockPositionProductDetails stockPositionProductToUpdate;

String imBarCodeToSearch = '';
bool imProductFound = false;
bool imProductUpdateInProgress = false;

late String categorySelected;
bool storeLoadingSuccessful = false;
List<dynamic> homeCategories = <dynamic>[];
Map<String, dynamic> categoryNameCategoryDetailsMap = <String, dynamic>{};

double cartTotal = 0.0;
bool clearCartEnabled = false;
bool processingCartUpdate = false;
bool retrievingCustomerInvoices = false;
int cartProductCount = 0;
double cartItemQty = 0;
int skuToUpdate = 0;
int imSKUToUpdate = 0;
String imProductUpdateStatus = '';
String productBarCodeInput = '';
String selectedSupplierToShowStockInwards = 'KIRANAWALA';
String selectedSupplierToShowPayments = 'KIRANAWALA';
int  paymentCountForSelectedSupplier = 0;
num totalPaymentForSelectedSupplier = 0.0;


String imSelectedCategory = 'NOCATEGORY';
String imSelectedBrand = 'NOBRAND';

List<String> categorySearchResults = [];

List<String> productBrands = [];
List <String> productCategories = [];


List<imProductBasicDetails> productListForCategory = [];
Map<int,imProductBasicDetails> productMapForCategory = {};
Map<String,Map<int,imProductBasicDetails>> categoryNameToProductMapForCategory = {};

// FocusNode productBarcodeInputFocusNode = new FocusNode();
// FocusNode BarCodeTextFormFieldFocusNode = new FocusNode();
// FocusNode clearCartButtonFocusNode = new FocusNode();
// FocusNode proceedToPaymentButtonFocusNode = new FocusNode();
// FocusNode printBillButtonFocusNode = new FocusNode();
//
// FocusNode cartOptionsButtonFocusNode = new FocusNode();
//
//
// FocusScopeNode cartProductsListViewFocusNode = new FocusScopeNode();
double requiredQty = 1;
bool searchingBarCode = false;
bool imSearchingBarCode = false;
bool processingCart = false;
ProductBasicDetails productSearchResult =
ProductBasicDetails('', 0, 0, '', '', '', '','INACTIVE' '', '', '','INACTIVE');
stockPositionProductDetails productSearchResult2 =
stockPositionProductDetails('', 0, 0, '', '', '', '', '', '', '',0,0,0,'','','','',0,0,'N/A',
    'N/A','N/A','N/A');
imProductBasicDetails imProductSearchResult =
imProductBasicDetails('', 0, 0, '', '', '', '', '', '', '','','','','','INACTIVE','N/A');

stockPositionProductDetails stockPositionProductSearchResult =
stockPositionProductDetails('', 0, 0, '', '', '', '', '', '', '',0,0,0,'','','','',0,0,'N/A',
    'N/A','N/A','INACTIVE');
String noSKUProductBarCode = 'N/A';

List<FocusNode> _focusNodes = [];
// final ItemScrollController itemScrollController = ItemScrollController();
//
// /// Controller to scroll a certain number of pixels relative to the current
// /// scroll offset.
// final ScrollOffsetController scrollOffsetController = ScrollOffsetController();
// final ItemPositionsListener itemPositionsListener = ItemPositionsListener.create();

class CartDetails {
  late List<CartProduct> cartProducts;
  late double cartTotal;
  late int cartProductCount;
  late double cartItemCount;
  late String cartId;

  CartDetails(this.cartProducts, this.cartTotal, this.cartProductCount,
      this.cartItemCount, this.cartId);
}

Map<String, dynamic> cart1 = {};
Map<String, dynamic> cart2 = {};
Map<String, dynamic> cart3 = {};
Map<String, dynamic> cart4 = {};

bool cart1OnHold = false;
bool cart2OnHold = false;
bool cart3OnHold = false;
bool cart4OnHold = false;

int cartsOnHold = 0;


// openURL(String setUrl) {
//   return html.window.open(
//       setUrl,
//       '_blank',
//       'location:yes'
//   );
// }

bool updateNameOptionEnabled = false;
bool updatePriceOptionEnabled = false;
bool overWritePriceOptionEnabled = false;
bool udpateCategoryOptionEnabled = false;
bool updateBrandOptionEnabled = false;

// class CartProduct {
//   String productName;
//   String productSKU;
//   String productBarCode;
//   num productPrice;
//   String productImageURL;
//   num qtyInCart;
//   int timeStamp;
//   String productCategory;
//   String productBrand;
//
//   CartProduct(this.productName, this.productSKU, this.productBarCode,
//       this.productPrice, this.productImageURL, this.qtyInCart,this.timeStamp,this.productCategory, this.productBrand);
// }

class Brand {
  Brand(this.brandId, this.brandName);
  String brandId;
  String brandName;
}

class Category {
  Category(this.categoryId, this.categoryName);
  num categoryId;
  String categoryName;
}

String selectedBrand = '';
String selectedCategory = '';


bool retrievingCategories = false;
bool stockInwardUploadSuccessful = true;


String brandName = 'SELECT BRAND';

List<Brand> brands = [];
List<String> brandSearchResults = [];
//Category selectedCBrand;
bool retrievingBrands = false;

String selectedCategoryName = 'NO CATEGORY';
String selectedBrandName = 'NO BRAND';
String selectedImageURL = 'https://firebasestorage.googleapis.com/v0/b/oshop-21421.appspot.com/o/organization%2Fkiranawala.jpg?alt=media&token=07614d66-6dbc-4e09-a2c5-7db7bf4efdad';

double customerWalletBalance = 0;
List<dynamic> customerWalletBalanceHistory = [];

List<dynamic> productListFromRetrievedCustomerInvoice = [];
Map<dynamic, dynamic> retrievedCustomerInvoiceDetails = {};


List<dynamic> productSnapshotList = [];
Map<dynamic, dynamic> productSnapshotMap = {};

List<dynamic> ICProductSnapshotList = [];
Map<dynamic, dynamic> ICProductSnapshotMap = {};

List<dynamic> imProductSnapshotList = [];
late Map<dynamic, dynamic> imProductSnapshotMap = {};

List<ProductBasicDetails> productBasicDetailsList = [];
Map<int,ProductBasicDetails> productCodeToProductBasicDetailsMap = {};
Map<String,ProductBasicDetails> productBarCodeToProductBasicDetailsMap = {};


List<imProductBasicDetails> imProductBasicDetailsList = [];
Map<int,imProductBasicDetails> imProductCodeToProductBasicDetailsMap = {};
Map<String,imProductBasicDetails> imProductBarCodeToProductBasicDetailsMap = {};

List<ICProductBasicDetails> ICProductBasicDetailsList = [];
List<ICProductBasicDetails> ICProductBasicDetailsInStockList = [];
List<ICProductBasicDetails> ICProductBasicDetailsOutOfStockList = [];

List<ICProductBasicDetails> ICProductBasicDetailsSearchResultList = [];
Map<int,ICProductBasicDetails> ICProductSKUToProductBasicDetailsMap = {};
Map<String,ICProductBasicDetails> ICProductBarCodeToProductBasicDetailsMap = {};
List<ICProductBasicDetails> ICProductBasicDetailsSearchResultDisplayList = [];

List<ICProductBasicDetails> ICProductBasicDetailsSearchResultInStockList = [];
List<ICProductBasicDetails> ICProductBasicDetailsSearchResultOutOfStockList = [];


int ICProductBasicDetailsInStockCount = 0;
int ICProductBasicDetailsOutOfStockCount = 0;
int ICProductBasicDetailsStockCount = 0;

bool ProductBasicDetailsLoading = true;
bool ProductBasicDetailsAvailable = false;

int ICProductBasicDetailsSearchResultsInStockCount = 0;
int ICProductBasicDetailsSearchResultsOutOfStockCount = 0;
int ICProductBasicDetailsSearchResultsStockCount = 0;

bool ICProductBasicDetailsSearchResultsShowInStock = false;
bool ICProductBasicDetailsSearchResultsShowOutOfStock = false;
bool ICProductBasicDetailsSearchResultsShowAll = false;

String imRecentStockOutwardDate = 'N/A';
String imProductCreationTimeStamp = 'N/A';
bool confirmIMProductDeletion = false;

bool productSnapshotListAvailable = false;
bool productSnapshotListLoading = false;

bool imProductSnapshotListAvailable = false;
bool imProductSnapshotListLoading = false;



late bool productSnapshotUpdateAvailable;
late bool productUpdateInProgress = false;

String selectedUploadImagePath = '';
String selectedUploadImageName = '';


String newProductBarCode = 'N/A';
int newProductSKU = 0;
String newProductName = 'PRODUCT NAME';
double newProductPrice = 1.0;
String newProductImageURL = 'https://firebasestorage.googleapis.com/v0/b/oshop-21421.appspot.com/o/organization%2Fkiranawala.jpg?alt=media&token=07614d66-6dbc-4e09-a2c5-7db7bf4efdad';
String newProductBrand = 'NO BRAND';
String newProductCategory = 'NO CATEGORY';
String newProductRecentStockOutwardDate = 'N/A';
String newProductRecentStockOutwardTime = 'N/A';
String newProductRecentStockOutwardTimeStamp = 'N/A';
int newProductRecentStockOutwardTimeAsMilliSecondsSinceEpoch = 0;
num newProductStockInwardTillDate = 0;
num newProductStockOutwardTillDate = 0;
String newProductRecentStockInwardDate = 'N/A';
String newProductRecentStockInwardTime = 'N/A';
String newProductRecentStockPositionResetDate = 'N/A';
String newProductRecentStockPositionResetTime ='N/A';
num newProductRecentStockInwardQty = 0;

String nextBarCode = '';
bool nextBarCodeAvailable = false;

bool newProductBarCodeAvailable = false;
bool newProductNameAvailable = false;
bool newProductPriceAvailable = false;
bool newProductImageAvailable = false;

bool productNameAvailable = false;
/////END- INVENTORY MANAGER///////

List<dynamic> stockInwardForSupplier = [];
List<dynamic> supplierInvoicesForDate = [];

//Stock Inward For Date Aggregated By Supplier
Map<String,List<dynamic>> stockInwardForSupplierByDate = {};
List<dynamic> stockInwardForDateBySupplierList = [];
Map<String,List<dynamic>> stockInwardForDateAggregatedBySupplierMap = {};

List<dynamic> inwardProductListForSupplierForDate = [];
Map<String,dynamic> inwardProductSummaryForSupplierForDate = {};
bool uploadingImage = false;

double totalSupplierStockInwardMRPValue = 0;
double totalSupplierStockInwardLandingValue = 0;
double totalSupplierStockInwardItemCount = 0;
double totalSupplierStockInwardGrossAmount = 0;
double totalSupplierStockInwardGrossMargin = 0;
double totalSupplierStockInwardSchemeDiscount = 0;

String sgstSlab = '0';
String cgstSlab = '0';
String igstSlab = '0';
String cessSlab = '0';
String inwardQuantity = '1.0';
bool grossUnitPriceEntered = false;

TextEditingController grossUnitPriceInputTextEditingController =  TextEditingController();
TextEditingController grossTotalPriceInputTextEditingController =  TextEditingController();
TextEditingController inwardQuantityInputTextEditingController =  TextEditingController();
TextEditingController grossValueInputTextEditingController =  TextEditingController();
TextEditingController cgstSlabInputTextEditingController =  TextEditingController();
TextEditingController sgstSlabInputTextEditingController =  TextEditingController();
TextEditingController igstSlabInputTextEditingController =  TextEditingController();
TextEditingController cessSlabInputTextEditingController =  TextEditingController();
TextEditingController landingPriceInputTextEditingController =  TextEditingController();
TextEditingController schemeDiscountInputTextEditingController =  TextEditingController();
TextEditingController schemeDiscountAsPercentageInputTextEditingController =  TextEditingController();
TextEditingController taxableAmountInputTextEditingController =  TextEditingController();

List<dynamic> stockInwardForSupplierByDateSummary = [];

double stockInwardTillDate = 0;
late String recentStockInwardDate;
late String recentStockInwardTime;
double recentStockInwardQty = 0;
String recentStockInwardSupplier = 'N/A';
Map<dynamic,dynamic> stockInwardInvoiceList = <dynamic,dynamic>{};
Map<dynamic,dynamic> prodcutStockInwardInvoiceMap = <dynamic,dynamic>{};
bool retrievingStockInwardDetails = false;
bool retrievingStockOutwardDetails = false;

dynamic selectedStockInwardInvoiceDetails;

bool retrievingProductStockInwardHistory = false;
Map<String, CartDetails > cartsOnHoldMap = {};
List<dynamic> cartsOnHoldList = [];

bool singleProductStockInwardInProgress = false;
bool singleProductInfoUpdateInProgress = false;

late String singleProductStockInwardStockInwardDate;

List<CartProduct> cartProducts = <CartProduct>[];
Map<String, CartProduct> cartProductMap = <String, CartProduct>{};

TextEditingController productBarCodeTextEditingController = new TextEditingController();
TextEditingController noBarCodeProductPriceTextEditingController = new TextEditingController();


TextEditingController _looseItemQtyInputTextEditingController = new TextEditingController();
TextEditingController _cartItemQtyUpdateTextEditingController = new TextEditingController();
TextEditingController _noBarCodeProductPriceInputTextEditingController = new TextEditingController();

String noBarCodePOSProductName = 'NOBARCODE';
double noBarCodePOSProductPrice = 0.0;

int highlightedPOSTextBasedSearchResultItemIndex = 0;
bool inventoryManagerSearchMode = false;
bool pointOfSaleSearchMode = false;
bool inventoryManagerSingleProductMode = false;
String searchTextInput = '';
TextEditingController searchTextInputTextEditingController = TextEditingController();
List<stockPositionProductDetails> stockPositionTextSearchResultList = [];


List<stockPositionProductDetails> textBasedSearchResultList = [];
Map<int,stockPositionProductDetails> textBasedSearchResultMap = {};

Map<String, dynamic > customerInvoiceMap = {};
List<dynamic > customerInvoiceList = [];
Map<dynamic, dynamic> selectedCustomerDetails = {};
dynamic selectedStockOutwardInvoice = {};
dynamic stockOutwardInvoiceDetails = {};
int highlightedRetrievedCustomerInvoiceListViewItemIndex = 0;


bool newProductSKUAvailable = false;


String messageText = 'Nothing to Show';

bool HomePageMode = true;
bool InventoryManagerMode = false;
bool PointOfSaleMode = false;

String selectedCartProductImage = 'https://firebasestorage.googleapis.com/v0/b/oshop-21421.appspot.com/o/organization%2Fkiranawala.jpg?alt=media&token=07614d66-6dbc-4e09-a2c5-7db7bf4efdad';
double selectedCartProductPrice = 1.0;
double selectedCartProductQty = 1.0;
String selectedCartProductName = '';
bool onlineStoreCategoriesAvailable = false;
Map<dynamic,dynamic> stockInward = <dynamic, dynamic>{};

Map<String,double> stockInwardByDate = <String, double>{};
Map<String, double> stockOutwardByDate = <String, double>{};
Map<String, double> terminalSalePosition = <String, double>{};
Map<String,double> productSalePosition = <String, double>{};
Map<String,double> productStockInward = <String, double>{};

int stockInwardProductCount  = 0;
double stockInwardItemCount = 0;
double stockInwardTotalAmount = 0;
late int selectedSKUForStockInwardHistory;
late int selectedSKU;

bool retrievingProductsNode = false;
bool retrievingStoreDetails = false;
bool onlineStoresLoaded = false;

Map<String, ProductDetails> productMap = {};

int highlightedTextBasedSearchResultItemIndex = 0;
int highlightedCategoryProductsListItemIndex = 0;

class StoreDetails
{
  String storeName;
  String storeContactNumber;
  String storeAddress;
  String storeLocality;
  String storePINCode;
  String storeGST;
  String storeFSSAI;
  double storeMinimumOrderValue;

  String storeId;
  int displayPosition;

  StoreDetails(this.storeName,this.storeContactNumber, this.storeAddress, this.storeLocality, this.storePINCode, this.storeGST, this.storeFSSAI, this.storeMinimumOrderValue, this.storeId, this.displayPosition);

}

StoreDetails selectedStoreDetails = StoreDetails(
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

String onlineOrderDateYear  = '';
String onlineOrderDateMonth = '';
String onlineOrderDateDay = '';
num onlineOrderCount = 0.0;
String selectedOnlineOrderDateAsDDMMYYYY = '';
String selectedOnlineStore = 'N/A';
String selectedOnlineSalePositionDateAsddMMyyyy = 'N/A';
String selectedOnlineSalePositionDay = 'N/A';
String selectedOnlineSalePositionMonth = 'N/A';
String selectedOnlineSalePositionYear = 'N/A';
String selectedOnlineSalePositionDate = 'N/A';

String productNode = 'KIRANAWALA_STORE_11';
bool retrievingProductDetails = false;
bool fullProductBasicDetailsMapAvailable = false;

bool imRetrievingProductDetails = false;
Map<dynamic,dynamic> selectedCustomerOutwardInvoiceMap = {};

Map<String, dynamic> homeCategoryNameCategoryDetailsMap = <String,dynamic>{};
Map<String, bool> categoryProductsAvailable = <String, bool>{};
List<ProductDetails> productsForCategory = [];
List<ProductDetails> allProducts = [];
List<String> productNames = [];
Map<String, List<imProductBasicDetails>> categoryProductListMap = <String, List<imProductBasicDetails>>{};
Map<String, Map<String, ProductDetails>> categoryProductNameMap = {};

List<String> paymentStatusList = ['PAID', 'PENDING'];
List<String> paymentModes = ['CASH', 'UPI', 'CHEQUE'];
List<dynamic> posAndroidBilledProducts = [];
int posAndroidSelectedPaymentModeIndex = 0;
String posAndroidSelectedPaymentMode = 'CASH';
String posAndroidPaymentStatus = 'PAID';
String posAndroidInvoiceId = 'N/A';
String posAndroidCustomerMobileNumber = 'N/A';
List<String>  posAndroidPaymentModeList = ['CASH', 'BANK-CARD', 'FOOD-CARD', 'UPI', 'CREDIT'];
List<String> posAndroidNoSKUBarCodeList = [];
Map<int,String> posAndroidNoSKUBarCodeMap = {};

Widget textContainer(String buttonText, double containterWidth, Color backgroundColor){
  return Container(
    decoration: BoxDecoration(
      color:backgroundColor,
      shape:
      BoxShape.rectangle,
      borderRadius:
      BorderRadius
          .circular(8.0),
      border: Border.all(
          color:
          Colors.black),
     ),
    width:containterWidth,
    child: Text(
      buttonText,
      maxLines: 2,
      textAlign: TextAlign.center,
      style: TextStyle(
          color: Colors.black,
          fontSize: 16.0,
          fontWeight: FontWeight.bold,
          fontFamily: "Montserrat"),
    ),
  );
}

Widget elevatedSquareButton(String buttonText, double buttonWidth){
  return Container(
    decoration: BoxDecoration(color:Colors.blueGrey,
      shape:
      BoxShape.rectangle,
      borderRadius:
      BorderRadius
          .circular(8.0),
      border: Border.all(
          color:
          Colors.black),
    ),
    width:buttonWidth,
    child: ElevatedButton(
      style: ElevatedButton.styleFrom(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8.0),
        ),
      ),
      onPressed:(){
      },
      child: Text(
        buttonText,
        maxLines: 2,
        textAlign: TextAlign.center,
        style: TextStyle(
            color: Colors.black,
            fontSize: 16.0,
            fontWeight: FontWeight.bold,
            fontFamily: "Montserrat"),
      ),
    ),
  );
}

@pragma('vm:entry-point')
playRemoveFromCartSoundFromCache() async {
  final audioPlayer = AudioPlayer();
  audioPlayer.play(AssetSource('sounds/button-4.mp3'));
}

@pragma('vm:entry-point')
playSaveToCartSoundFromCache() async {
  final audioPlayer = AudioPlayer();
  audioPlayer.play(AssetSource('sounds/button-8.mp3'));
}

@pragma('vm:entry-point')
playAddToCartSoundFromCache() async {
  final audioPlayer = AudioPlayer();
  audioPlayer.play(AssetSource('sounds/button-14.mp3'));
}

@pragma('vm:entry-point')
playUpdateCartItemSoundFromCache() async {
  final audioPlayer = AudioPlayer();
  audioPlayer.play(AssetSource('sounds/button-10.m'
      'p3'));
}

@pragma('vm:entry-point')
playWarningSoundFromCache() async {
  final audioPlayer = AudioPlayer();
  audioPlayer.play(AssetSource('sounds/beep-02.mp3'));
}

playSoundFromCache() async {
  final audioPlayer = AudioPlayer();
  audioPlayer.play(AssetSource('sounds/button-14.mp3'));
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(HomeApp());
}

/// Entry point for the example application.
class HomeApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Messaging Example App',
      // theme: ThemeData.dark(),
      routes: {
        '/': (context) => VerticalButtonsScreen(),
      },
    );
  }
}

class VerticalButtonsScreen extends StatefulWidget {
  const VerticalButtonsScreen({super.key});

  @override
  State<VerticalButtonsScreen> createState() => _VerticalButtonsScreenState();
}

class _VerticalButtonsScreenState extends State<VerticalButtonsScreen> {
  String _message = 'SELECT A MODULE TO CONTINUE!';
  int _focusedButtonIndex = 0;
  final List<FocusNode> _focusNodes = List.generate(3, (index) => FocusNode());
  final FocusNode _keyboardFocusNode = FocusNode(debugLabel: 'KeyboardListener');

  @override
  void initState() {
    super.initState();
    _focusToFirstButton();

    for (var node in _focusNodes) {
      node.addListener(_onFocusChange);
    }
  }

  void _onFocusChange() {
    if (_focusNodes.any((node) => node.hasFocus)) {
      _keyboardFocusNode.requestFocus();
    }
  }

  void _focusToFirstButton() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      setState(() {
        _focusedButtonIndex = 0;
        _focusNodes[0].requestFocus();
        _keyboardFocusNode.requestFocus();
      });
    });
  }

  @override
  void dispose() {
    for (var node in _focusNodes) {
      node.removeListener(_onFocusChange);
      node.dispose();
    }
    _keyboardFocusNode.dispose();
    super.dispose();
  }

  void _onButtonPressed(int buttonNumber) {
    switch (buttonNumber) {
      case 1:
        _navigateToPointOfSale();
        break;
      case 2:
        _navigateToInventoryManager();
        break;
      case 3:
        _navigateToReports();
        break;
    }
  }

  // Navigation methods
  void _navigateToPointOfSale() {
    setState(() {
      _message = 'POINT-OF-SALE SELECTED!';
    });
    print('POINT-OF-SALE SELECTED!');

    // NAVIGATION SYNTAX OPTIONS:

    // Option 1: Navigator.push (basic navigation)
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const PointOfSaleAndroid()),
    );

    // Option 2: Navigator.pushNamed (using routes)
    // Navigator.pushNamed(context, '/pos');

    // Option 3: Navigator.push with custom transition
    /*
    Navigator.push(
      context,
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) => const PointOfSaleScreen(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(opacity: animation, child: child);
        },
      ),
    );
    */

    // Option 4: Navigator.pushReplacement (replace current screen)
    // Navigator.pushReplacement(
    //   context,
    //   MaterialPageRoute(builder: (context) => const PointOfSaleScreen()),
    // );

    // Option 5: Navigator.pushAndRemoveUntil (clear navigation stack)
    /*
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => const PointOfSaleScreen()),
      (route) => false,
    );
    */
  }

  void _navigateToInventoryManager() {
    setState(() {
      _message = 'INVENTORY MANAGER SELECTED!';
    });
    print('INVENTORY MANAGER SELECTED!');

    // Navigation syntax for inventory manager
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const InventoryManager()),
    );
  }

  void _navigateToReports() {
    setState(() {
      _message = 'REPORTS SELECTED!';
    });
    print('REPORTS SELECTED!');

    // Navigation syntax for reports
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const ReportsScreen()),
    );
  }

  void _handleKeyEvent(RawKeyEvent event) {
    if (event is RawKeyDownEvent) {
      final logicalKey = event.logicalKey;

      if (logicalKey == LogicalKeyboardKey.arrowDown) {
        _moveFocus(1);
      } else if (logicalKey == LogicalKeyboardKey.arrowUp) {
        _moveFocus(-1);
      } else if (logicalKey == LogicalKeyboardKey.tab) {
        if (event.isShiftPressed) {
          _moveFocus(-1);
        } else {
          _moveFocus(1);
        }
      } else if (logicalKey == LogicalKeyboardKey.enter ||
          logicalKey == LogicalKeyboardKey.space) {
        _onButtonPressed(_focusedButtonIndex + 1);
      }
    }
  }

  void _moveFocus(int direction) {
    setState(() {
      _focusedButtonIndex = (_focusedButtonIndex + direction) % 3;
      if (_focusedButtonIndex < 0) _focusedButtonIndex = 2;
      _focusNodes[_focusedButtonIndex].requestFocus();
    });
  }

  Widget _buildHalfWidthButton(int buttonNumber, String buttonText) {
    final index = buttonNumber - 1;
    final isFocused = _focusNodes[index].hasFocus;

    return SizedBox(
      width: MediaQuery.of(context).size.width * 0.5,
      child: ElevatedButton(
        focusNode: _focusNodes[index],
        onPressed: () => _onButtonPressed(buttonNumber),
        style: ElevatedButton.styleFrom(
          backgroundColor: isFocused ? Colors.white : Colors.blue,
          foregroundColor: isFocused ? Colors.blue : Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
            side: BorderSide(
              color: isFocused ? Colors.blue : Colors.transparent,
              width: 2,
            ),
          ),
          textStyle: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w500,
          ),
          elevation: isFocused ? 8 : 4,
        ),
        child: Text(buttonText),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Focus(
      focusNode: _keyboardFocusNode,
      onKey: (node, event) {
        _handleKeyEvent(event);
        return KeyEventResult.handled;
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            'BUSINESS MANAGEMENT SYSTEM',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          backgroundColor: Colors.blue[700],
          foregroundColor: Colors.white,
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                _message,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue[700],
                ),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 40),

              const Text(
                'KEYBOARD CONTROLS:\n↑/↓ ARROWS, TAB, ENTER/SPACE',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 30),

              _buildHalfWidthButton(1, 'POINT-OF-SALE'),

              const SizedBox(height: 20),

              _buildHalfWidthButton(2, 'INVENTORY MANAGER'),

              const SizedBox(height: 20),

              _buildHalfWidthButton(3, 'REPORTS'),
            ],
          ),
        ),
      ),
    );
  }
}

// PLACEHOLDER SCREENS - REPLACE WITH YOUR ACTUAL SCREENS

class PointOfSaleScreen extends StatelessWidget {
  const PointOfSaleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('POINT-OF-SALE'),
        backgroundColor: Colors.blue[700],
        foregroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: const Center(
        child: Text(
          'POINT-OF-SALE MODULE\n\nThis is your Point-of-Sale screen.\nReplace this with your actual POS content.',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}

class InventoryManagerScreen extends StatelessWidget {
  const InventoryManagerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('INVENTORY MANAGER'),
        backgroundColor: Colors.green[700],
        foregroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: const Center(
        child: Text(
          'INVENTORY MANAGER MODULE\n\nThis is your Inventory Manager screen.\nReplace this with your actual inventory content.',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}

class ReportsScreen extends StatelessWidget {
  const ReportsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('REPORTS'),
        backgroundColor: Colors.orange[700],
        foregroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: const Center(
        child: Text(
          'REPORTS MODULE\n\nThis is your Reports screen.\nReplace this with your actual reports content.',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}