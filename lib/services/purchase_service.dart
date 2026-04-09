import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:in_app_purchase/in_app_purchase.dart';

import 'storage_service.dart';

class PurchaseService {
  PurchaseService(this._storageService);

  static const String premiumProductId = 'premium_upgrade';

  final StorageService _storageService;
  final InAppPurchase _inAppPurchase = InAppPurchase.instance;

  StreamSubscription<List<PurchaseDetails>>? _subscription;
  ProductDetails? _productDetails;
  bool _storeAvailable = false;
  bool _premiumUnlocked = false;
  bool _purchasePending = false;
  VoidCallback? onChanged;

  ProductDetails? get productDetails => _productDetails;
  bool get storeAvailable => _storeAvailable;
  bool get premiumUnlocked => _premiumUnlocked;
  bool get purchasePending => _purchasePending;

  Future<void> initialize() async {
    _premiumUnlocked = await _storageService.loadPremiumUnlocked();
    _storeAvailable = await _inAppPurchase.isAvailable();

    if (!_storeAvailable) {
      onChanged?.call();
      return;
    }

    final response = await _inAppPurchase.queryProductDetails({
      premiumProductId,
    });
    if (response.productDetails.isNotEmpty) {
      _productDetails = response.productDetails.first;
    }

    _subscription = _inAppPurchase.purchaseStream.listen(
      _handlePurchaseUpdates,
      onError: (Object error) {
        _purchasePending = false;
        debugPrint('Purchase stream error: $error');
        onChanged?.call();
      },
    );
    onChanged?.call();
  }

  Future<bool> buyPremium() async {
    if (!_storeAvailable || _productDetails == null) {
      return false;
    }

    _purchasePending = true;
    onChanged?.call();
    final param = PurchaseParam(productDetails: _productDetails!);
    return _inAppPurchase.buyNonConsumable(purchaseParam: param);
  }

  Future<void> restorePurchases() async {
    if (_storeAvailable) {
      _purchasePending = true;
      onChanged?.call();
      await _inAppPurchase.restorePurchases();
    }
  }

  Future<void> _handlePurchaseUpdates(
    List<PurchaseDetails> purchaseDetailsList,
  ) async {
    for (final purchase in purchaseDetailsList) {
      if (purchase.productID != premiumProductId) {
        continue;
      }

      if (purchase.status == PurchaseStatus.purchased ||
          purchase.status == PurchaseStatus.restored) {
        final isValid = await _validatePurchase(purchase);
        if (isValid) {
          _premiumUnlocked = true;
          await _storageService.savePremiumUnlocked(true);
        }
      }

      if (purchase.status == PurchaseStatus.error ||
          purchase.status == PurchaseStatus.canceled) {
        debugPrint('Purchase not completed: ${purchase.error}');
      }

      if (purchase.pendingCompletePurchase) {
        await _inAppPurchase.completePurchase(purchase);
      }
    }

    _purchasePending = false;
    onChanged?.call();
  }

  Future<bool> _validatePurchase(PurchaseDetails purchase) async {
    // Keep this hook so server-side receipt validation can be added safely later.
    debugPrint(
      'Validation hook called for purchase ${purchase.purchaseID ?? 'unknown'}',
    );
    return true;
  }

  Future<void> dispose() async {
    await _subscription?.cancel();
  }
}
