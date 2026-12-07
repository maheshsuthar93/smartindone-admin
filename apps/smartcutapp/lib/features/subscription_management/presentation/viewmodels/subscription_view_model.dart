import 'package:flutter/foundation.dart';

import '../../data/models/subscription_models.dart';
import '../../domain/usecases/get_company_subscription.dart';
import '../../domain/usecases/submit_invoice_payment.dart';

class SubscriptionViewModel extends ChangeNotifier {
  SubscriptionViewModel({
    required this.getCompanySubscription,
    required this.submitInvoicePayment,
  });

  final GetCompanySubscription getCompanySubscription;
  final SubmitInvoicePayment submitInvoicePayment;

  SubscriptionSummaryModel? _summary;
  String? _error;
  bool _isLoading = false;
  bool _isSubmitting = false;

  SubscriptionSummaryModel? get summary => _summary;
  String? get error => _error;
  bool get isLoading => _isLoading;
  bool get isSubmitting => _isSubmitting;

  Future<void> load() async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    try {
      final result = await getCompanySubscription();
      result.match(
        (failure) => _error = failure.message,
        (summary) => _summary = summary,
      );
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> submitPayment({
    required String invoiceId,
    required Map<String, dynamic> data,
  }) async {
    _isSubmitting = true;
    _error = null;
    notifyListeners();
    var succeeded = false;
    try {
      final result = await submitInvoicePayment(
        invoiceId: invoiceId,
        data: data,
      );
      result.match((failure) => _error = failure.message, (response) {
        succeeded = response.success;
        if (!response.success) _error = response.message;
      });
      if (succeeded) await load();
    } finally {
      _isSubmitting = false;
      notifyListeners();
    }
    return succeeded;
  }
}
