import 'dart:async';
import 'package:get/get.dart';
import 'package:in_app_purchase/in_app_purchase.dart';

class SubscriptionController extends GetxController {
  final InAppPurchase _iap = InAppPurchase.instance;
  final isAvailable = false.obs;
  final products = <ProductDetails>[].obs;
  final purchases = <PurchaseDetails>[].obs;
  final isSubscribed = false.obs;

  StreamSubscription<List<PurchaseDetails>>? _subscription;

  final productIds = {'monthly_sub', 'yearly_sub'};

  @override
  void onInit() {
    initStoreInfo();
    _subscription = _iap.purchaseStream.listen((purchaseDetailsList) {
      _handlePurchaseUpdates(purchaseDetailsList);
    });
    super.onInit();
  }

  Future<void> initStoreInfo() async {
    final available = await _iap.isAvailable();
    isAvailable.value = available;

    if (!available) return;

    final response = await _iap.queryProductDetails(productIds);
    if (response.error != null) return;

    products.assignAll(response.productDetails);
  }

  void buyProduct(ProductDetails productDetails) {
    final purchaseParam = PurchaseParam(productDetails: productDetails);
    _iap.buyNonConsumable(purchaseParam: purchaseParam);
  }

  void _handlePurchaseUpdates(List<PurchaseDetails> purchasesList) {
    for (var purchase in purchasesList) {
      if (purchase.status == PurchaseStatus.purchased ||
          purchase.status == PurchaseStatus.restored) {
        isSubscribed.value = true;
        _iap.completePurchase(purchase);
      }
    }
    purchases.assignAll(purchasesList);
  }

  @override
  void onClose() {
    _subscription?.cancel();
    super.onClose();
  }
}
