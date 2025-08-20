import 'dart:async';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:hive/hive.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:in_app_purchase_storekit/in_app_purchase_storekit.dart';
import 'package:in_app_purchase_storekit/store_kit_wrappers.dart';
import 'package:pushcount/presentation/subscription/model/purchase_model.dart';
import 'package:pushcount/routes/pages.dart';
import 'package:pushcount/service/hive_service.dart';

class SubscriptionController extends GetxController {
  final InAppPurchase _inAppPurchase = InAppPurchase.instance;
//   List<String> productIds = [];

  final bool _kAutoConsume = Platform.isIOS || true;

  static const String _kConsumableId = '30_days_sub';
  List<String> productIds = <String>[
    _kConsumableId,
  ];
  final RxList<ProductDetails> products = <ProductDetails>[].obs;
  late StreamSubscription<List<PurchaseDetails>> _subscription;
  var isLoading = true.obs;
  var errorMessage = ''.obs;
  var selectedBundleId = ''.obs;

  @override
  void onInit() {
    super.onInit();
    _initialize();
  }

  Future<void> _initialize() async {
    // Listen for purchase updates
    final Stream<List<PurchaseDetails>> purchaseUpdated = _inAppPurchase.purchaseStream;
    _subscription = purchaseUpdated.listen((List<PurchaseDetails> purchaseDetailsList) {
      _onPurchaseUpdated(purchaseDetailsList);
    }, onDone: () {
      _subscription.cancel();
    }, onError: (error) {
      if (kDebugMode) print('Purchase Stream Error: $error');
    });
  }

  Future<void> restorePurchases() async {
       print("restorePurchases called");
    try {
      await _inAppPurchase.restorePurchases();
    } catch (e) {
      print("Exception while restoring purchases: $e");
    }
  }

  Future<void> loadProducts({List<String>? productId}) async {
    final bool isAvailable = await _inAppPurchase.isAvailable();

    if (!isAvailable) {
      products.value = <ProductDetails>[];
      return;
    }

    if (Platform.isIOS) {
      final InAppPurchaseStoreKitPlatformAddition iosPlatformAddition =
          _inAppPurchase.getPlatformAddition<InAppPurchaseStoreKitPlatformAddition>();
      await iosPlatformAddition.setDelegate(ExamplePaymentQueueDelegate());
    }
    if (productId != null) {
      productIds.assignAll(productId);
    }
    final ProductDetailsResponse response =
        await _inAppPurchase.queryProductDetails(productIds.toSet());
    if (response.notFoundIDs.isNotEmpty) {
      if (kDebugMode) print('Products not found: ${response.notFoundIDs}');
    }

    products.assignAll(response.productDetails);
  }

  Future<void> buyProduct({required String productId}) async {
    try {
      if (Platform.isIOS) {
        await loadProducts(productId: [productId]);
      }
      // selectedBundleId.value = bundleId;
      var product = products.singleWhere(
        (element) => element.id == productId,
      );
      final PurchaseParam purchaseParam = PurchaseParam(productDetails: product);
      // if(product.subScr)
      // await _inAppPurchase.buyConsumable(
      //     purchaseParam: purchaseParam, autoConsume: true);
      isLoading.value = true;
      await _inAppPurchase.buyNonConsumable(
        purchaseParam: purchaseParam,
      );
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  void _onPurchaseUpdated(List<PurchaseDetails> purchaseDetailsList) async {
    isLoading.value = false;
    for (final PurchaseDetails purchaseDetails in purchaseDetailsList) {
      if (purchaseDetails.status == PurchaseStatus.purchased ||
          purchaseDetails.status == PurchaseStatus.restored) {
        if (kDebugMode) {
          print("Purchase completed: ${purchaseDetails.productID}");
        }
        HiveService.instance
            .savePurchase(
          PurchaseModel(
            productId: purchaseDetails.productID,
            isPurchased: true,
            purchaseDate: DateTime.now(),
          ),
        )
            .then((_) {
          Get.offNamed(Routes.mainWrapper);
        });
      }
      if (purchaseDetails.status == PurchaseStatus.error) {
        if (kDebugMode) print("Purchase Error: ${purchaseDetails.error}");
      }
    }
  }

  @override
  void onClose() {
    _subscription.cancel();
    super.onClose();
  }
}

class ExamplePaymentQueueDelegate implements SKPaymentQueueDelegateWrapper {
  @override
  bool shouldContinueTransaction(
      SKPaymentTransactionWrapper transaction, SKStorefrontWrapper storefront) {
    return true;
  }

  @override
  bool shouldShowPriceConsent() {
    return false;
  }
}

// // lib/presentation/subscription/controller/subscription_controller.dart
// import 'dart:async';
// import 'package:get/get.dart';
// import 'package:in_app_purchase/in_app_purchase.dart';
// import 'package:shared_preferences/shared_preferences.dart';

// class SubscriptionController extends GetxController {
//   final InAppPurchase _inAppPurchase = InAppPurchase.instance;
//   final String productId = '30_days_sub'; // Your iOS subscription ID

//   final RxBool isAvailable = false.obs;
//   final Rx<ProductDetails?> productDetails = Rx<ProductDetails?>(null);
//   final RxBool isPremium = false.obs;
//   final RxBool isLoading = true.obs;
//   final RxString errorMessage = ''.obs;

//   late StreamSubscription<List<PurchaseDetails>> _subscription;

//   @override
//   void onInit() {
//     super.onInit();
//     initStoreInfo();
//     _subscription = _inAppPurchase.purchaseStream.listen(_onPurchaseUpdate);
//     loadPremiumStatus();
//   }

//   Future<void> initStoreInfo() async {
//     try {
//       isAvailable.value = await _inAppPurchase.isAvailable();
//       if (!isAvailable.value) {
//         errorMessage.value = 'In-app purchases not available';
//         isLoading.value = false;
//         return;
//       }

//       final Set<String> ids = {productId};
//       final ProductDetailsResponse response =
//           await _inAppPurchase.queryProductDetails(ids);

//       if (response.notFoundIDs.isNotEmpty) {
//         errorMessage.value =
//             'Product not found: ${response.notFoundIDs.join(', ')}';
//       }

//       if (response.productDetails.isNotEmpty) {
//         productDetails.value = response.productDetails.first;
//       }

//       isLoading.value = false;
//     } catch (e) {
//       errorMessage.value = 'Error fetching products: $e';
//       isLoading.value = false;
//     }
//   }

//   Future<void> onSubscriptionPressed() async {
//     try {
//       if (productDetails.value == null) {
//         errorMessage.value = 'Product not loaded yet';
//         return;
//       }

//       final purchaseParam =
//           PurchaseParam(productDetails: productDetails.value!);
//       await _inAppPurchase.buyNonConsumable(purchaseParam: purchaseParam);
//     } catch (e) {
//       errorMessage.value = 'Purchase failed: $e';
//     }
//   }

//   Future<void> onRestorePurchasePressed() async {
//     try {
//       await _inAppPurchase.restorePurchases();
//     } catch (e) {
//       errorMessage.value = 'Restore failed: $e';
//     }
//   }

//   Future<void> _onPurchaseUpdate(List<PurchaseDetails> purchases) async {
//     for (final purchase in purchases) {
//       if (purchase.status == PurchaseStatus.purchased ||
//           purchase.status == PurchaseStatus.restored) {
//         await _verifyAndEnablePremium(purchase);
//       } else if (purchase.status == PurchaseStatus.error) {
//         errorMessage.value = 'Purchase error: ${purchase.error?.message}';
//       }

//       if (purchase.pendingCompletePurchase) {
//         await _inAppPurchase.completePurchase(purchase);
//       }
//     }
//   }

//   Future<void> _verifyAndEnablePremium(PurchaseDetails purchase) async {
//     // For production, add server-side verification here
//     if (purchase.productID == productId) {
//       final prefs = await SharedPreferences.getInstance();
//       await prefs.setBool('is_premium_user', true);
//       isPremium.value = true;
//       Get.back(); // Close subscription screen after successful purchase
//     }
//   }

//   Future<void> loadPremiumStatus() async {
//     final prefs = await SharedPreferences.getInstance();
//     isPremium.value = prefs.getBool('is_premium_user') ?? false;
//   }

//   @override
//   void onClose() {
//     _subscription.cancel();
//     super.onClose();
//   }
// }
