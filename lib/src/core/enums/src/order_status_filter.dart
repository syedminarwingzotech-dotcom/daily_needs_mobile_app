/// Filter tabs on Order History (MA-04).
enum OrderStatusFilter {
  all,
  active,
  delivered,
}

extension OrderStatusFilterExtension on OrderStatusFilter {
  String get apiValue => name;
}
