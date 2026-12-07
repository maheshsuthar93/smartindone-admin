class PaginationModel {
  final int page;
  final int limit;
  final int total;
  final int totalPages;
  final Map<String, dynamic>? analytics;

  PaginationModel({
    required this.page,
    required this.limit,
    required this.total,
    required this.totalPages,
    this.analytics,
  });

  factory PaginationModel.fromJson(Map<String, dynamic> json) {
    return PaginationModel(
      page: json['page'] ?? 1,
      limit: json['limit'] ?? 10,
      total: json['total'] ?? 0,
      totalPages: json['totalPages'] ?? 1,
      analytics: json['analytics'] == null
          ? null
          : Map<String, dynamic>.from(json['analytics'] as Map),
    );
  }
}
