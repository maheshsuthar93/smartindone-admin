import 'subscription_models.dart';

class SubscriptionDashboardModel {
  const SubscriptionDashboardModel({
    required this.counts,
    required this.totalSubscribedCompanies,
    required this.activeSubscriptions,
    required this.expiringSubscriptions,
    required this.licensedFactories,
    required this.mrr,
    required this.arr,
    required this.outstandingInvoices,
    required this.verifiedPayments,
    required this.subscriptions,
  });

  final Map<String, int> counts;
  final int totalSubscribedCompanies;
  final int activeSubscriptions;
  final int expiringSubscriptions;
  final List<SubscriptionCurrencyCount> licensedFactories;
  final List<SubscriptionCurrencyAmount> mrr;
  final List<SubscriptionCurrencyAmount> arr;
  final List<SubscriptionCurrencyAmount> outstandingInvoices;
  final List<SubscriptionCurrencyAmount> verifiedPayments;
  final List<CompanySubscriptionModel> subscriptions;

  factory SubscriptionDashboardModel.fromJson(Map<String, dynamic> json) {
    final countsJson = json['counts'] as Map? ?? const {};
    return SubscriptionDashboardModel(
      counts: countsJson.map(
        (key, value) => MapEntry(key.toString(), _asInt(value)),
      ),
      totalSubscribedCompanies: _asInt(json['totalSubscribedCompanies']),
      activeSubscriptions: _asInt(json['activeSubscriptions']),
      expiringSubscriptions: _asInt(json['expiringSubscriptions']),
      licensedFactories: _listOf(
        json['licensedFactories'],
        SubscriptionCurrencyCount.fromJson,
      ),
      mrr: _listOf(json['mrr'], SubscriptionCurrencyAmount.fromJson),
      arr: _listOf(json['arr'], SubscriptionCurrencyAmount.fromJson),
      outstandingInvoices: _listOf(
        json['outstandingInvoices'],
        SubscriptionCurrencyAmount.fromJson,
      ),
      verifiedPayments: _listOf(
        json['verifiedPayments'],
        SubscriptionCurrencyAmount.fromJson,
      ),
      subscriptions: _listOf(
        json['subscriptions'],
        (value) => CompanySubscriptionModel.fromJson(value),
      ),
    );
  }
}

class SubscriptionCurrencyAmount {
  const SubscriptionCurrencyAmount({
    required this.currency,
    required this.amount,
  });

  final String currency;
  final String amount;

  factory SubscriptionCurrencyAmount.fromJson(Map<String, dynamic> json) =>
      SubscriptionCurrencyAmount(
        currency: json['currency']?.toString() ?? 'INR',
        amount: json['amount']?.toString() ?? '0',
      );
}

class SubscriptionCurrencyCount {
  const SubscriptionCurrencyCount({
    required this.currency,
    required this.count,
  });

  final String currency;
  final int count;

  factory SubscriptionCurrencyCount.fromJson(Map<String, dynamic> json) =>
      SubscriptionCurrencyCount(
        currency: json['currency']?.toString() ?? 'INR',
        count: _asInt(json['count']),
      );
}

int _asInt(Object? value) => switch (value) {
  int number => number,
  num number => number.toInt(),
  String text => int.tryParse(text) ?? 0,
  _ => 0,
};

List<T> _listOf<T>(Object? value, T Function(Map<String, dynamic>) parse) =>
    (value as List? ?? const [])
        .whereType<Map>()
        .map((item) => parse(Map<String, dynamic>.from(item)))
        .toList();
